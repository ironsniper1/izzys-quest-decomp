/*
 * vep.c - VEP source compiler: expressions/statement bodies (see vep.h).
 */
#include "vep.h"
#include <stdlib.h>
#include <string.h>

/* DS:0a87 MSVC ctype table: 1 upper, 2 lower, 4 digit, 8 space */
static int c_space(char c) { return c == ' ' || (c >= 9 && c <= 13); }
static int c_alnum(char c) { return (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'); }
static int c_bracket(char c) { return c == '(' || c == ')' || c == '[' || c == ']'; }

static int read_operator_token(const char *s, int *pos, char *ch, int *assign, int *jitter, int *negate)
{   /* orig: 1010:e32e vep_ReadOperatorToken - a run of operator characters (spaces inside are skipped):
     * the first char is the operator, '=' sets assign, '%' jitter, a later '-' negates the operand, a later
     * '+' is accepted and anything else after the first char is ignored */
    int r = 0;
    char c;
    *ch = 0; *assign = 0; *jitter = 0; *negate = 0;
    while ((c = s[*pos]) != 0 && c_space(c)) (*pos)++;
    for (;;) {
        c = s[*pos];
        if (c == 0 || c_alnum(c) || c_bracket(c)) return r;
        if (!c_space(c)) {
            if (c == '%') { *jitter = 1; r = 1; }
            else if (c == '=') { *assign = 1; r = 1; }
            else if (*ch == 0 && !*assign) { *ch = c; r = 1; }
            else if (c == '-') { *negate = 1; r = 1; }
            else if (c == '+') r = 1;
        }
        (*pos)++;
    }
}

static int read_identifier(const char *s, int *pos, char *buf)
{   /* orig: 1010:e268 vep_ReadIdentifier - letters/digits/'.'/'_' (31 kept); 1 = identifier, 0 = number/empty */
    int n = 0, digits = 1;
    char c;
    while ((c = s[*pos]) != 0 && c_space(c)) (*pos)++;
    while ((c = s[*pos]) != 0 && (c_alnum(c) || c == '.' || c == '_')) {
        if (!(c >= '0' && c <= '9')) digits = 0;
        if (n < 31) buf[n++] = c;
        (*pos)++;
    }
    buf[n] = 0;
    return digits ? 0 : (n > 0);
}

static int find_node(const VetVM *vm, const char *name)
{   /* orig: binary search of the sorted node names (VetVM +0x2de / +0x2e2) */
    int i;
    for (i = 0; i < vm->nodeCount; i++) if (vm->nodes[i].name && strcmp(vm->nodes[i].name, name) == 0) return i;
    return -1;
}

static int find_vm(void *ctx, const char *name) { return find_node((const VetVM *)ctx, name); }

int vep_compile_statement(const VetVM *vm, uint8_t kind, const char *text, uint8_t *out, int cap)
{
    return vep_compile_statement_with(find_vm, (void *)vm, kind, text, out, cap);
}

int vep_compile_statement_with(int (*find)(void *ctx, const char *name), void *ctx, uint8_t kind, const char *text, uint8_t *out, int cap)
{   /* orig: 1018:28c8 vep_CompileStatement */
    int n = 0, pos = 0, len = (int)strlen(text);
    /* orig: 1010:d432, 1010:d36e, 1010:d6de - code_AppendByte / code_AppendWord / code_Reset */
#define EMIT(b) do { if (n >= cap) return -1; out[n++] = (uint8_t)(b); } while (0)
    if (len == 0) return 0;
    if (kind) EMIT(kind);
    do {
        char ch, buf[32];
        int assign, jitter, negate;
        while (text[pos] && c_space(text[pos])) pos++;
        if (c_bracket(text[pos])) {
            ch = text[pos++];
            EMIT(0x89); EMIT(ch | 0x80); EMIT(ch | 0x80);
        } else if (read_operator_token(text, &pos, &ch, &assign, &jitter, &negate)) {
            EMIT(0x87); EMIT((uint8_t)ch | 0x80);
            EMIT(0x80 | (assign ? 1 : 0) | (negate ? 2 : 0) | (jitter ? 4 : 0));
        } else if (read_identifier(text, &pos, buf)) {
            int node = find(ctx, buf);
            if (node >= 0) { EMIT(0x83); EMIT(node & 0xff); EMIT((node >> 8) & 0xff); }
        } else if (buf[0]) {
            int v = atoi(buf);
            EMIT(0x84); EMIT(v & 0xff); EMIT((v >> 8) & 0xff);
        }
    } while (pos < len);
#undef EMIT
    return n;
}

int vep_eval_text(VetVM *vm, const char *text, int16_t *out)
{   /* orig: 1018:6866 take_CompileVepExpr */
    uint8_t code[512];
    VetCode c;
    int n = vep_compile_statement(vm, 0, text, code, (int)sizeof code);
    *out = 0;
    if (n < 0) return 0;
    c.data = code; c.len = (int16_t)n; c.pos = 0;
    if (n == 0) return 1;
    return vet_eval(vm, &c, out);
}

int vep_eval_take_expr(VetVM *vm, const char *text, int32_t *out)
{   /* orig: 1008:d25a take_ParseVepExpr */
    char expr[41], num[6];
    const char *plus = strchr(text, '+');
    int16_t v = 0;
    size_t el = plus ? (size_t)(plus - text) : strlen(text);
    if (el > 40) el = 40;
    memcpy(expr, text, el); expr[el] = 0;
    num[0] = 0;
    if (plus) { strncpy(num, plus + 1, 5); num[5] = 0; }
    vep_eval_text(vm, expr, &v);
    *out = (int32_t)atoi(num) + v;
    return 1;
}
