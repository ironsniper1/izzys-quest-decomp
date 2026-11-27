#include "vet.h"

#include <stdlib.h>
#include <string.h>

/* ---------------------------------------------------------------- MSVC rand (orig: 1000:0af0 / 1000:0ad8) */

static uint32_t g_seed = 1;
int  vet_msvc_rand(void) { g_seed = g_seed * 0x343FDu + 0x269EC3u; return (int)((g_seed >> 16) & 0x7FFF); }
void vet_msvc_srand(unsigned seed) { g_seed = seed; }

/* ---------------------------------------------------------------- code cursor (orig: 1010:d6xx-d8xx code_*) */

/* The Code class is a byte buffer with a read cursor; VetCode keeps data/len/pos and these helpers read it.
 * orig: 1010:d76c, 1010:d81c, 1010:d874, 1010:d882, 1010:d890, 1010:d8bc, 1010:d8ec, 1010:d6f2 - code_ReadWordB,
 * code_ReadWordA, code_Tell, code_Length, code_Skip, code_Seek, code_SetLength, code_CurrentPtr */
static int code_read_byte(VetCode *c, uint8_t *b)
{   /* orig: 1010:d708 code_ReadByte */
    *b = 0;
    if (c->pos < c->len && c->len != 0 && c->pos >= 0) { *b = c->data[c->pos++]; return 1; }
    return 0;
}

static int code_read_word(VetCode *c, int16_t *w)
{   /* orig: 1010:d7c4 / d76c / d81c code_ReadWord* */
    if (c->len - 2 < c->pos || c->len == 0 || c->pos < 0) return 0;
    *w = rd_i16(c->data + c->pos);
    c->pos += 2;
    return 1;
}

/* "89 c c" punctuation test: if the next token is punctuation `ch`, consume it and return 1. */
static int code_take_punct(VetCode *c, char ch)
{
    int16_t save = c->pos;
    uint8_t t, p, p2;
    if (code_read_byte(c, &t) && t == 0x89 && code_read_byte(c, &p) && (p & 0x7F) == ch) {
        code_read_byte(c, &p2);
        return 1;
    }
    c->pos = save;
    return 0;
}

/* ---------------------------------------------------------------- token helpers */

static int16_t skip_balanced(VetCode *c, char close, char open)
{
    /* orig: 1018:3468 vet_SkipBalanced - returns the position of the matching closing punctuation token */
    int depth = 1, ok;
    int16_t at;
    do {
        uint8_t t, p;
        at = c->pos;
        ok = code_read_byte(c, &t);
        if (!ok) break;
        switch (t) {
        case 0x81: case 0x83: case 0x84: case 0x86: case 0x87: c->pos += 2; break;
        case 0x82: case 0x85: break;
        case 0x89:
            code_read_byte(c, &p); c->pos += 1;
            p &= 0x7F;
            if (p == open) depth++; else if (p == close) depth--;
            break;
        default: c->pos = at; ok = 0; break;
        }
    } while (ok && depth > 0);
    return at;
}

typedef struct VetOp { char ch; int prec; int assign; int negate; int jitter; } VetOp;

static int read_operator(const VetVM *vm, VetCode *c, VetOp *op)
{
    /* orig: 1018:3cd0 vet_ReadOperator - "87 c f": c = char|0x80, f bit0 assign/or-equal, bit1 negate rhs,
     * bit2 target jitter. Returns 0 if the next token is not an operator. */
    uint8_t t, ch, f;
    memset(op, 0, sizeof *op);
    if (!code_read_byte(c, &t) || t != 0x87) return 0;
    if (!code_read_byte(c, &ch)) return 0;
    op->ch = (char)(ch & 0x7F);
    if (code_read_byte(c, &f)) {
        op->assign = (f & 1) != 0;
        op->jitter = (f & 4) != 0;
        op->negate = (f & 2) != 0;
    }
    if (op->assign && op->ch == 0) op->ch = '=';
    if (vm->exprMode == 0) {
        if (op->ch == 0) return 1;
        op->prec = (op->ch == '&' || op->ch == '|') ? 1 : 2;
        return 1;
    }
    switch (op->ch) {
    case '|': op->prec = 3; break;
    case '&': op->prec = 4; break;
    case '=': op->prec = 8; break;
    case '<': case '>': op->prec = 9; break;
    case '+': case '-': op->prec = op->assign ? 1 : 0xb; break;
    case '*': case '/': op->prec = op->assign ? 1 : 0xc; break;
    default: op->prec = 0; break;
    }
    return 1;
}

/* ---------------------------------------------------------------- variables */

int vet_get_variable(const VetVM *vm, int node, int index, int16_t *value, int16_t *jitter)
{
    /* orig: 1018:39ca vet_GetVariable */
    const VetNode *n;
    if (!vm->nodes || node < 0 || node >= vm->nodeCount) return 0;
    n = &vm->nodes[node];
    if (index < 1) { *value = n->value; *jitter = n->jitter; return 1; }
    if (n->arrCount <= (index - 1) * 2) { *value = 0; *jitter = 0; return 1; }
    *value = n->arr[(index - 1) * 2];
    *jitter = n->arr[(index - 1) * 2 + 1];
    return 1;
}

int vet_store_variable(VetVM *vm, int node, int index, int16_t value, int16_t jitter)
{
    /* orig: 1018:3a8a vet_StoreVariable. Indexes 1..0x1FFF address array elements; the array is created and
     * grown on demand (orig: 1018:38b0 vet_EnsureArray) - IZZY.VET itself ships with no arrays at all.
     * Any other index stores the scalar. A change marks the VM running. */
    VetNode *n;
    if (!vm->nodes || node < 0 || node >= vm->nodeCount) return 0;
    n = &vm->nodes[node];
    if (index < 1 || index > 0x1FFF) {
        if (n->value == value && n->jitter == jitter) return 1;
        n->value = value; n->jitter = jitter;
    } else {
        if (n->arrCount < index * 2) {
            int16_t *grown = (int16_t *)realloc(n->arr, sizeof(int16_t) * 2 * (size_t)index);
            if (!grown) return 0;
            memset(grown + n->arrCount, 0, sizeof(int16_t) * (size_t)(index * 2 - n->arrCount));
            n->arr = grown;
            n->arrCount = (int16_t)(index * 2);
        }
        if (n->arr[(index - 1) * 2] == value && n->arr[(index - 1) * 2 + 1] == jitter) return 1;
        n->arr[(index - 1) * 2] = value;
        n->arr[(index - 1) * 2 + 1] = jitter;
    }
    vm->running = 1;
    return 1;
}

static int16_t apply_jitter(const VetVM *vm, int16_t v, int16_t j)
{   /* value + rand()%(j+1) - rand()%(j+1), as in vet_EvalVariableRef */
    if (j > 0) {
        int r1 = vm->rand(), r2;
        v = (int16_t)(v + r1 % (j + 1));
        r2 = vm->rand();
        v = (int16_t)(v - r2 % (j + 1));
    }
    return v;
}

/* ---------------------------------------------------------------- expressions */

static int eval_expr(VetVM *vm, int16_t *out, int minPrec, int16_t end, int16_t start, VetCode *c);

static int eval_operand(VetVM *vm, int16_t *out, VetCode *c)
{
    /* orig: 1018:3524 vet_EvalVariableRef - variable, VAR[index], BUILTIN(arg), or literal */
    uint8_t t;
    int16_t node, idx = 0, arg = 0, j = 0;
    *out = 0;
    if (!code_read_byte(c, &t)) return 0;
    if (t == 0x84) return code_read_word(c, out);              /* literal */
    if (t != 0x83 || !code_read_word(c, &node)) return 0;      /* variable reference */

    if (code_take_punct(c, '[')) {                             /* VAR[expr] */
        int16_t inner = c->pos, close = skip_balanced(c, ']', '['), after = c->pos;
        if (inner < close) eval_expr(vm, &idx, 0, close, inner, c);
        c->pos = after;
        if (!vet_get_variable(vm, node, idx, out, &j)) return 1;
        *out = apply_jitter(vm, *out, j);
        return 1;
    }
    if (code_take_punct(c, '(')) {                             /* BUILTIN(expr) */
        int16_t inner = c->pos, close = skip_balanced(c, ')', '('), after = c->pos;
        if (inner < close) eval_expr(vm, &arg, 0, close, inner, c);
        c->pos = after;
        if (node >= 0 && node < vm->nodeCount && vm->nodes[node].builtinFn)
            *out = vm->nodes[node].builtinFn(vm->nodes[node].builtinCtx, vm, node, arg);
        return 1;
    }
    if (vet_get_variable(vm, node, 0, out, &j)) { *out = apply_jitter(vm, *out, j); return 1; }
    return 0;
}

static int16_t apply_binary(char ch, int orEqual, int16_t a, int16_t b)
{
    /* the operator switch of 1018:3e62 vet_EvalExpression */
    switch (ch) {
    case '|': return (a >= 100 || b >= 100) ? 100 : 0;
    case '&': return (a >= 100 && b >= 100) ? 100 : 0;
    case '-': return (int16_t)(a - b);
    case '+': return (int16_t)(a + b);
    case '*': return (int16_t)(a * b);
    case '/': return b != 0 ? (int16_t)(a / b) : a;
    case '!': return a != b ? 100 : 0;
    case '<': return (a < b || (orEqual && a == b)) ? 100 : 0;
    case '>': return (a > b || (orEqual && a == b)) ? 100 : 0;
    case '=': return a == b ? 100 : 0;
    default:  return orEqual ? (a == b ? 100 : 0) : a;
    }
}

static int eval_expr(VetVM *vm, int16_t *out, int minPrec, int16_t end, int16_t start, VetCode *c)
{
    /* orig: 1018:3e62 vet_EvalExpression - precedence climbing over [start, end) */
    int16_t savedLen = c->len, resume;
    int ok;
    c->len = end;
    c->pos = start;
    if (code_take_punct(c, '(')) {                             /* parenthesised primary */
        int16_t inner = c->pos, close = skip_balanced(c, ')', '('), after = c->pos;
        ok = 0;
        if (inner < close) ok = eval_expr(vm, out, 0, close, inner, c);
        c->pos = after;
        c->len = end;
    } else {
        ok = eval_operand(vm, out, c);
    }
    resume = c->pos;
    while (ok) {
        VetOp op;
        int16_t rhs = 0;
        int more = read_operator(vm, c, &op);
        if (!more || minPrec >= op.prec) break;
        if (!eval_expr(vm, &rhs, op.prec, end, c->pos, c)) break;
        resume = c->pos;
        if (op.negate) rhs = (int16_t)-rhs;
        *out = apply_binary(op.ch, op.assign, *out, rhs);
    }
    c->len = savedLen;
    c->pos = resume;
    return ok;
}

int vet_eval(VetVM *vm, VetCode *code, int16_t *out)
{
    return eval_expr(vm, out, 0, code->len, code->pos, code);
}

/* ---------------------------------------------------------------- statements */

int vet_exec_statement(VetVM *vm, VetCode *c)
{
    /* orig: 1018:40ec vet_ExecStatement - "VAR[idx] op= expr ..." or a bare expression (e.g. a built-in call) */
    int16_t start = c->pos, node = 0, idx = 0, val = 0, jit = 0, oldVal, oldJit;
    uint8_t t;
    int isVar = code_read_byte(c, &t) && t == 0x83 && code_read_word(c, &node);
    VetOp op;
    int targetJitter = 0;

    if (isVar) {
        if (code_take_punct(c, '[')) {
            int16_t inner = c->pos, close = skip_balanced(c, ']', '['), after = c->pos;
            if (inner < close) eval_expr(vm, &idx, 0, close, inner, c);
            c->pos = after;
        }
        isVar = vet_get_variable(vm, node, idx, &val, &jit);
    }
    if (!isVar) return 1;
    oldVal = val; oldJit = jit;

    if (!read_operator(vm, c, &op)) {                          /* expression statement */
        int16_t ignored;
        c->pos = start;
        eval_expr(vm, &ignored, 0, c->len, c->pos, c);
        return 1;
    }
    do {
        int16_t rhs = 0;
        int16_t *tgt;
        targetJitter |= op.jitter;
        tgt = targetJitter ? &jit : &val;
        if (eval_expr(vm, &rhs, 0, c->len, c->pos, c)) {
            if (op.negate) rhs = (int16_t)-rhs;
            switch (op.ch) {
            case '=': case 0: if (op.assign || op.jitter) *tgt = rhs; break;
            case '+': if (rhs != 0) *tgt = (int16_t)(*tgt + rhs); break;
            case '-': if (rhs != 0) *tgt = (int16_t)(*tgt - rhs); break;
            case '*': if (rhs != 1) *tgt = (int16_t)(*tgt * rhs); break;
            case '/': if (rhs != 0 && rhs != 1) *tgt = (int16_t)(*tgt / rhs); break;
            default: break;
            }
        }
    } while (read_operator(vm, c, &op));

    if (val != oldVal || jit != oldJit) {
        vet_store_variable(vm, node, idx, val, jit);
        if (node >= 0 && node < vm->nodeCount && vm->nodes[node].watchFn)
            vm->nodes[node].watchFn(vm->nodes[node].watchCtx, vm, node);
    }
    return 1;
}

/* ---------------------------------------------------------------- loader */

static char *read_cstr(const uint8_t *b, size_t len, size_t *p)
{
    size_t q = *p;
    char *s;
    while (q < len && b[q]) q++;
    s = (char *)malloc(q - *p + 1);
    if (s) { memcpy(s, b + *p, q - *p); s[q - *p] = 0; }
    *p = q < len ? q + 1 : len;
    return s;
}

static int read_code(const uint8_t *b, size_t len, size_t *p, VetCode *c)
{   /* orig: 1010:d95a code_ReadFromStream - u16 length + bytes */
    uint16_t n;
    if (*p + 2 > len) return 0;
    n = rd_u16(b + *p); *p += 2;
    if (*p + n > len) return 0;
    c->data = b + *p; c->len = (int16_t)n; c->pos = 0;
    *p += n;
    return 1;
}

int vet_load(VetVM *vm, const char *path)
{
    size_t len;
    uint8_t *b = izzy_read_file(path, &len);
    if (!b) { memset(vm, 0, sizeof *vm); return -1; }
    return vet_load_buffer(vm, b, len);
}

int vet_load_buffer(VetVM *vm, uint8_t *blob, size_t len)
{
    /* orig: 1018:2e58 vet_ReadCompiled */
    size_t p = 6;
    int i;
    memset(vm, 0, sizeof *vm);
    vm->rand = vet_msvc_rand;
    vm->exprMode = 1;
    vm->blob = blob;
    if (!vm->blob || len < 6) return -1;
    vm->version = rd_u16(vm->blob);
    vm->exprMode = vm->version > 4;   /* orig: vet_LoadOrCompile - precedence only for VET version > 4 */
    vm->nodeCount = rd_i16(vm->blob + 2);
    vm->startNode = rd_i16(vm->blob + 4);
    vm->nodes = (VetNode *)calloc(vm->nodeCount > 0 ? (size_t)vm->nodeCount : 1, sizeof(VetNode));
    if (!vm->nodes) return -2;
    for (i = 0; i < vm->nodeCount; i++) {
        VetNode *n = &vm->nodes[i];
        int k;
        if (p >= len) return -3;
        n->name = read_cstr(vm->blob, len, &p);
        if (p + 8 > len) return -3;
        n->value = rd_i16(vm->blob + p);
        n->jitter = rd_i16(vm->blob + p + 2);
        n->arrCount = rd_i16(vm->blob + p + 4);
        n->type = rd_i16(vm->blob + p + 6);
        p += 8;
        if (n->arrCount > 0) {
            if (p + 2 * (size_t)n->arrCount > len) return -3;
            n->arr = (int16_t *)malloc(2 * (size_t)n->arrCount);
            for (k = 0; k < n->arrCount; k++) n->arr[k] = rd_i16(vm->blob + p + 2 * k);
            p += 2 * (size_t)n->arrCount;
        }
        if (n->type == 1) {
            n->desc = read_cstr(vm->blob, len, &p);
            if (!read_code(vm->blob, len, &p, &n->code1) || !read_code(vm->blob, len, &p, &n->code2)) return -3;
            n->s1 = read_cstr(vm->blob, len, &p);
            n->s2 = read_cstr(vm->blob, len, &p);
            if (p + 8 > len) return -3;
            n->flags = rd_i16(vm->blob + p);
            n->v16 = rd_i16(vm->blob + p + 2);
            n->v1a = rd_i16(vm->blob + p + 4);
            n->next = rd_i16(vm->blob + p + 6);   /* VetScript +0x18: successor node */
            p += 8;
        }
    }
    vm->timeVar = (int16_t)vet_find(vm, "TIME");
    vm->currentNode = -1;
    return p == len ? 0 : 1;   /* 1 = parsed, but trailing bytes remain */
}

/* ---------------------------------------------------------------- statement splitter */

typedef struct VetStmt {
    int16_t kind, label;
    VetCode cond, expr;   /* condition bytes after 0x82, statement bytes after 0x85 */
} VetStmt;

static int split_statement(VetCode *c, VetStmt *s)
{
    /* orig: 1018:44b2 vet_ExecBlock - read tokens up to 0x88; returns the statement kind (0 at end of code) */
    int16_t condStart = 0, condLen = 0, exprStart = 0, exprLen = 0;
    memset(s, 0, sizeof *s);
    for (;;) {
        uint8_t t;
        if (!code_read_byte(c, &t)) break;
        switch (t) {
        case 0x81: if (!code_read_word(c, &s->kind)) goto done; break;
        case 0x82:
            if (exprStart && !exprLen) exprLen = c->pos - exprStart;
            if (!condStart) condStart = c->pos;
            break;
        case 0x83: case 0x84: case 0x87: case 0x89: c->pos += 2; break;
        case 0x85:
            if (condStart && !condLen) condLen = c->pos - condStart;
            if (!exprStart) exprStart = c->pos;
            break;
        case 0x86: if (!code_read_word(c, &s->label)) goto done; break;
        case 0x88:
            if (condStart && !condLen) condLen = c->pos - condStart - 1;
            if (exprStart && !exprLen) exprLen = c->pos - exprStart - 1;
            goto done;
        default: break;
        }
    }
done:
    s->cond.data = c->data + condStart; s->cond.len = condLen; s->cond.pos = 0;
    s->expr.data = c->data + exprStart; s->expr.len = exprLen; s->expr.pos = 0;
    return s->kind;
}

static int16_t eval_cond(VetVM *vm, VetStmt *s)
{
    int16_t v = 0;
    VetCode c = s->cond;
    eval_expr(vm, &v, 0, c.len, 0, &c);
    return v;
}

static void report(VetVM *vm, const char *msg)
{
    if (vm->onError) vm->onError(vm->hookCtx, vm, msg);
}

static void set_named(VetVM *vm, const char *name, int16_t v)
{   /* orig: 1018:5b90 (misnamed vet_CallBuiltin): store a value into the variable called `name` */
    int n = vet_find(vm, name);
    if (n >= 0) vet_store_variable(vm, n, 0, v, 0);
}

static void reset_variables(VetVM *vm)
{   /* orig: 1018:593c vet_InitGlobals (also the variable part of 1018:5f2e vet_NewGame) */
    int i;
    for (i = 0; i < vm->nodeCount; i++) { vm->nodes[i].value = 0; vm->nodes[i].jitter = 0; }
    vm->depth = 0;
    set_named(vm, "TRUE", 100);
    set_named(vm, "FALSE", 0);
    set_named(vm, "TIME", 0);
}

/* ---------------------------------------------------------------- node control */

void vet_enter_node(VetVM *vm, int node)
{   /* orig: 1018:4644 vet_EnterNode - only script nodes (type 1) can be entered */
    if (node < 0 || node >= vm->nodeCount || vm->nodes[node].type != 1) return;
    vm->currentNode = (int16_t)node;
    vm->nodes[node].code1.pos = 0;
    vm->nodes[node].code2.pos = 0;
}

void vet_new_game(VetVM *vm, unsigned seed)
{   /* orig: 1018:5f2e - enter the start node, clear variables, seed rand with timeGetTime */
    vet_enter_node(vm, vm->startNode);
    reset_variables(vm);
    vm->pc = 0; vm->setDone = 0; vm->returning = 0; vm->looping = 0;
    vm->running = 1;
    vet_msvc_srand(seed);
}

int vet_run_set(VetVM *vm)
{
    /* orig: 1018:4822 vet_RunCode - the SET block allows EXPR, IF and INITIALIZE only */
    VetNode *n;
    VetCode c;
    int ok = 1;
    if (vm->currentNode < 0) return 0;
    n = &vm->nodes[vm->currentNode];
    c = n->code1; c.pos = 0;
    for (;;) {
        VetStmt s;
        int k = split_statement(&c, &s);
        if (k == 0) break;
        if (k == VK_EXPR) ok = vet_exec_statement(vm, &s.expr);
        else if (k == (VK_IF | VK_EXPR)) { if (eval_cond(vm, &s) > 99) ok = vet_exec_statement(vm, &s.expr); }
        else if (k == VK_INIT) reset_variables(vm);
        else report(vm, "Set Error -- GOTO, GOSUB, RETURN and LOOP are allowed only in the LOOP block");
    }
    vm->setDone = 1;
    return ok;
}

static int ct_alnum(char c) { return (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'); }
static char ct_upper(char c) { return (c >= 'a' && c <= 'z') ? (char)(c - 0x20) : c; }

int vet_format_page(const char *desc, int start, char *page, size_t cap, uint8_t *mask)
{   /* orig: 1018:49c0, 1010:b598 - vet_FormatDescription (lines joined with str_AppendChar 10) */
    char bmp[128] = "", wav[128] = "", mid[128] = "";
    int pos = start, wordStart = start, more = 1;
    page[0] = 0; *mask = 0;
    if (!desc) return 0;
    do {
        char name[124], ext[4], c;
        int nl = 0, xl = 0;
        do { wordStart = pos; c = desc[pos++]; } while (c != 0 && !ct_alnum(c));   /* skip to a word */
        if (c == 0) break;
        while (c != 0 && c > ' ' && c != '.') {                                    /* NAME (123 kept) */
            if (nl < 123) name[nl++] = ct_upper(c);
            c = desc[pos++];
        }
        name[nl] = 0;
        if (c == '.') {                                                             /* .EXT (3 kept) */
            c = desc[pos++];
            while (c != 0 && c > ' ') {
                if (xl < 3) ext[xl++] = ct_upper(c);
                c = desc[pos++];
            }
            if (c == 0) pos--;
        } else if (c == 0) pos--;
        ext[xl] = 0;
        if (nl && xl) {
            char *slot = NULL; const char *suffix = NULL;
            if (strcmp(ext, "BMP") == 0) { slot = bmp; suffix = ".BMP"; }
            else if (strcmp(ext, "WAV") == 0) { slot = wav; suffix = ".WAV"; }
            else if (strcmp(ext, "MID") == 0) { slot = mid; suffix = ".MID"; }
            if (slot) {
                if (slot[0] == 0) { strncpy(slot, name, 120); slot[120] = 0; strcat(slot, suffix); }
                else more = 0;                                                      /* repeated type: next page */
            }
        }
    } while (more);
    if (bmp[0]) { strncpy(page, bmp, cap - 1); page[cap - 1] = 0; *mask |= 1; }
    if (wav[0]) { if (page[0]) strncat(page, "\n", cap - strlen(page) - 1); strncat(page, wav, cap - strlen(page) - 1); *mask |= 2; }
    if (mid[0]) { if (page[0]) strncat(page, "\n", cap - strlen(page) - 1); strncat(page, mid, cap - strlen(page) - 1); *mask |= 4; }
    return page[0] ? wordStart : 0;
}

int vet_step(VetVM *vm, uint32_t nowMs, unsigned tickMs)
{
    /* orig: 1018:4d7a vet_Step */
    VetNode *n;
    VetCode c;
    int jump = 0, toLabel = 0, loop = 0, result = 1;
    int16_t target = 0;

    /* TIME advances by whole ticks of real time */
    if (nowMs < vm->lastTick) vm->lastTick = nowMs;
    else {
        unsigned unit = tickMs ? tickMs : 6;
        uint32_t elapsed = nowMs - vm->lastTick;
        if (elapsed >= unit) {
            uint32_t k = elapsed / unit;
            vm->lastTick += k * unit;
            if (vm->timeVar >= 0) vm->nodes[vm->timeVar].value = (int16_t)(vm->nodes[vm->timeVar].value + k);
        }
    }
    if (!vm->nodes || vm->currentNode < 0) return 1;
    /* throttle: within one tick interval only a running VM steps (DS:25a0) */
    if (nowMs - vm->lastRun < (tickMs ? tickMs : 6)) { if (!vm->running) return 1; }
    else vm->lastRun = nowMs;

    n = &vm->nodes[vm->currentNode];
    if ((vm->pc != 0 || vm->setDone != 0) && vm->returning == 0) {
        /* inside a node: turn the narration pages once the previous page's picture / voice are done */
        if (vm->narrActive && (vm->busyFlags == 0 ||
            (nowMs - vm->narrLast > 499 && (!(vm->narrMask & 2) || !(vm->busyFlags & 4)) &&
             (!(vm->narrMask & 1) || !(vm->busyFlags & 8))))) {
            if (vm->narrNext == 0) { vm->busyFlags &= ~1u; vm->narrActive = 0; }
            else {
                if (vm->onNarrate) vm->onNarrate(vm->hookCtx, vm, vm->narrPage, 0);
                vm->busyFlags |= 1;
                vm->narrNext = (int16_t)vet_format_page(n->desc, vm->narrNext, vm->narrPage, sizeof vm->narrPage, &vm->narrMask);
                vm->narrLast = nowMs;
            }
        }
    } else {
        /* entering a node (or resuming after RETURN) */
        int fresh = vm->setDone == 0, hasDesc = 0, narrated = 0;
        const char *s2 = n->s2 ? n->s2 : "", *desc = n->desc ? n->desc : "";
        int flag2 = (n->flags & 2) != 0, flag4 = (n->flags & 4) != 0;
        if (!vm->returning) {
            hasDesc = desc[0] != 0;
            if ((hasDesc || flag2) && vm->onInterrupt) vm->onInterrupt(vm->hookCtx, vm, s2);
            if (vm->onEnter) vm->onEnter(vm->hookCtx, vm, vm->currentNode);
            vet_run_set(vm);                           /* SET block: once per entry, not after RETURN */
        }
        vm->started = 0;
        if ((flag4 || flag2) && izzy_stricmp(s2, "MIDI") != 0 && vm->onJumpTake)
            vm->started = (int16_t)vm->onJumpTake(vm->hookCtx, vm, s2);
        if (vm->started == 0 && hasDesc && fresh) {
            vm->narrNext = (int16_t)vet_format_page(desc, 0, vm->narrPage, sizeof vm->narrPage, &vm->narrMask);
            if (vm->narrPage[0] == 0) vm->narrNext = 0;
            else {
                /* orig: 1018:5222 - a page holding only a MID plays it and does NOT start a narration (DS:0a34 stays as
                 * it was); only picture / voice pages do (1018:5302). Otherwise a later node with a take (e.g. the medal
                 * scenes after ACCEPT_SHOW_*_R's "SHOW: STOP.MID") would see a finished narration and lose its busy bit. */
                if (vm->narrMask == 4) { if (vm->onMusic) vm->onMusic(vm->hookCtx, vm, vm->narrPage, 1); }
                else {
                    if (vm->onNarrate && vm->onNarrate(vm->hookCtx, vm, vm->narrPage, 1)) narrated = 1;
                    if (vm->narrNext != 0) {
                        vm->narrNext = (int16_t)vet_format_page(desc, vm->narrNext, vm->narrPage, sizeof vm->narrPage, &vm->narrMask);
                        vm->narrLast = nowMs;
                    }
                    vm->narrActive = 1;
                }
            }
        } else vm->narrNext = 0;
        if ((vm->started == 0 && narrated) || flag2) vm->busyFlags |= 1;
    }
    vm->returning = 0;

    n = &vm->nodes[vm->currentNode];
    c = n->code2;
    c.pos = (vm->pc < 0 || vm->pc > c.len) ? 0 : vm->pc;
    vm->pc = 0;
    for (;;) {
        VetStmt s;
        int k = split_statement(&c, &s);
        int16_t cond;
        target = s.label;
        switch (k) {
        case 0: break;
        case VK_EXPR: result = vet_exec_statement(vm, &s.expr); break;
        case VK_IF | VK_EXPR:          if (eval_cond(vm, &s) > 99) result = vet_exec_statement(vm, &s.expr); break;
        case VK_NOT | VK_IF | VK_EXPR: if (eval_cond(vm, &s) < 100) result = vet_exec_statement(vm, &s.expr); break;

        case VK_GOTO | VK_LABEL:                        jump = toLabel = 1; break;
        case VK_IF | VK_GOTO | VK_LABEL | VK_EXPR:      if (eval_cond(vm, &s) > 99) jump = toLabel = 1; break;
        case VK_NOT | VK_IF | VK_GOTO | VK_LABEL | VK_EXPR: if (eval_cond(vm, &s) < 100) jump = toLabel = 1; break;

        case VK_GOSUB | VK_LABEL:
        case VK_IF | VK_GOSUB | VK_LABEL | VK_EXPR:
        case VK_NOT | VK_IF | VK_GOSUB | VK_LABEL | VK_EXPR:
            if (k != (VK_GOSUB | VK_LABEL)) {
                cond = eval_cond(vm, &s);
                if ((k & VK_NOT) ? cond >= 100 : cond < 100) break;
            }
            if (vm->depth > 15) { report(vm, "GOSUB stack overflow"); vm->depth = 0; }
            vm->stackNode[vm->depth] = vm->currentNode;
            vm->stackPos[vm->depth] = c.pos;          /* resume after this statement */
            vm->depth++;
            jump = toLabel = 1;
            break;

        case VK_RETURN:
        case VK_RETURN | VK_IF | VK_EXPR:
        case VK_RETURN | VK_NOT | VK_IF | VK_EXPR:
            if (k != VK_RETURN) {
                cond = eval_cond(vm, &s);
                if ((k & VK_NOT) ? cond >= 100 : cond < 100) break;
            }
            if (vm->depth < 1) { report(vm, "RETURN without GOSUB"); vm->depth = 16; }
            vm->depth--;
            target = vm->stackNode[vm->depth];
            vm->pc = vm->stackPos[vm->depth];
            vm->stackNode[vm->depth] = vm->stackPos[vm->depth] = 0;
            jump = toLabel = 1;
            vm->returning = 1;
            break;

        case VK_LOOP:
        case VK_LOOP | VK_GOTO:
            jump = 1; loop = 1; break;
        case VK_LOOP | VK_IF | VK_EXPR:
        case VK_LOOP | VK_GOTO | VK_IF | VK_EXPR:
            if (eval_cond(vm, &s) > 99) { jump = 1; loop = 1; } break;
        case VK_LOOP | VK_NOT | VK_IF | VK_EXPR:
        case VK_LOOP | VK_GOTO | VK_NOT | VK_IF | VK_EXPR:
            if (eval_cond(vm, &s) < 100) { jump = 1; loop = 1; } break;

        default:
            report(vm, k == VK_INIT ? "INITIALIZE is only allowed in the SET block" : "unknown statement kind");
            break;
        }
        if (k != 0 && !jump) continue;

        if (toLabel) {                       /* GOTO / GOSUB / RETURN */
            vm->looping = 0;
            {
                int keepPc = vm->returning;
                int16_t pc = vm->pc;
                vet_enter_node(vm, target);
                if (keepPc) vm->pc = pc;
            }
            if (!vm->returning) vm->setDone = 0;
            vm->running = 1;
        } else if (loop) {                   /* LOOP: stop here, rerun the body from the top next tick */
            vm->looping = 1;
            vm->running = 0;
        } else {                             /* end of body: continue with the successor node */
            vm->looping = 0;
            vet_enter_node(vm, n->next);
            vm->setDone = 0;
            vm->running = 1;
        }
        return result;
    }
}

void vet_free(VetVM *vm)
{
    int i;
    for (i = 0; vm->nodes && i < vm->nodeCount; i++) {
        free(vm->nodes[i].name); free(vm->nodes[i].arr);
        free(vm->nodes[i].desc); free(vm->nodes[i].s1); free(vm->nodes[i].s2);
    }
    free(vm->nodes); free(vm->blob);
    for (i = 0; i < vm->npatched; i++) free(vm->patched[i]);
    memset(vm, 0, sizeof *vm);
}

int vet_statements(const VetCode *c, int *starts, int max)
{   /* 81 k k, then tokens (83/84/86/87/89 carry two bytes, 82/85 none) up to 88 */
    int i = 0, n = 0;
    while (i < c->len) {
        int b = c->data[i];
        if (b == 0x81) { if (n < max) starts[n] = i; n++; i += 3; continue; }
        if (b == 0x83 || b == 0x84 || b == 0x86 || b == 0x87 || b == 0x89) i += 3;
        else i++;
    }
    return n;
}

int vet_replace_code(VetVM *vm, int node, int block, int at, int len, const uint8_t *ins, int insLen)
{
    VetCode *c;
    uint8_t *d;
    if (node < 0 || node >= vm->nodeCount || vm->nodes[node].type != 1 || vm->npatched >= 8) return 0;
    c = block == 1 ? &vm->nodes[node].code1 : &vm->nodes[node].code2;
    if (at < 0 || len < 0 || at + len > c->len) return 0;
    d = (uint8_t *)malloc((size_t)(c->len - len + insLen) + 1);
    if (!d) return 0;
    memcpy(d, c->data, (size_t)at);
    memcpy(d + at, ins, (size_t)insLen);
    memcpy(d + at + insLen, c->data + at + len, (size_t)(c->len - at - len));
    c->data = d;
    c->len = (int16_t)(c->len - len + insLen);
    vm->patched[vm->npatched++] = d;
    return 1;
}

int vet_find(const VetVM *vm, const char *name)
{
    int i;
    for (i = 0; i < vm->nodeCount; i++)
        if (vm->nodes[i].name && izzy_stricmp(vm->nodes[i].name, name) == 0) return i;
    return -1;
}

uint16_t vet_set_busy(VetVM *vm, int set, uint16_t mask)
{   /* orig: 1018:6052 */
    vm->busyFlags = set ? (uint16_t)(vm->busyFlags | mask) : (uint16_t)(vm->busyFlags & ~mask);
    return vm->busyFlags;
}

uint16_t vet_get_busy(const VetVM *vm) { return vm->busyFlags; }   /* orig: 1018:6082 */

void vet_restart(VetVM *vm)
{   /* orig: 1018:6092 */
    vet_enter_node(vm, vm->startNode);
    vm->setDone = 0; vm->pc = 0; vm->running = 1;
}

static int find_exact(const VetVM *vm, const char *name)
{   /* the original binary-searches the sorted node names with String::Compare */
    int i;
    for (i = 0; i < vm->nodeCount; i++) if (vm->nodes[i].name && strcmp(vm->nodes[i].name, name) == 0) return i;
    return -1;
}

int vet_jump_to(VetVM *vm, const char *name)
{   /* orig: 1018:60c6 */
    int n = find_exact(vm, name);
    if (n < 0) return 0;
    vet_enter_node(vm, n);
    vm->setDone = 0; vm->pc = 0; vm->running = 1;
    return 1;
}

int vet_set_by_name(VetVM *vm, const char *name, int16_t value, int16_t jitter)
{   /* orig: 1018:5c70 */
    int n = find_exact(vm, name);
    if (n < 0) return 0;
    vet_store_variable(vm, n, 0, value, jitter);
    return 1;
}

int16_t vet_read_named(VetVM *vm, const char *name, int index)
{   /* orig: 1018:5e14 - NAME[index] read with its jitter: value + rand()%(j+1) - rand()%(j+1) when j > 0 */
    int16_t v = 0, j = 0;
    int n = find_exact(vm, name);
    if (n < 0) return 0;
    if (vet_get_variable(vm, n, index, &v, &j) && j > 0) {
        int (*rnd)(void) = vm->rand ? vm->rand : vet_msvc_rand;
        int a = rnd() % (j + 1);
        int b = rnd() % (j + 1);
        v = (int16_t)(v + a - b);
    }
    return v;
}
void vet_bind_builtin(VetVM *vm, const char *name, VetBuiltinFn fn, void *ctx)
{   /* orig: 1018:10b8 vet_RegisterBuiltin */
    int i = vet_find(vm, name);
    if (i >= 0) { vm->nodes[i].builtinFn = fn; vm->nodes[i].builtinCtx = ctx; }
}
