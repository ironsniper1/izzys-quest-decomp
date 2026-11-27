/*
 * vepc.c - the VEP source-file compiler (see vepc.h).
 */
#include "vepc.h"
#include "vep.h"
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

/* ------------------------------------------------------------------------------------------------ strings */

static void vs_set(VepStr *s, const char *t)
{   /* orig: 1010:b294 (String = const char *) */
    size_t n = t ? strlen(t) : 0;
    if (n + 1 > s->cap) { s->cap = (n + 16) & ~(size_t)15; s->s = (char *)realloc(s->s, s->cap); }
    if (s->s) { if (n) memcpy(s->s, t, n); s->s[n] = 0; s->n = n; }
}
static void vs_add(VepStr *s, const char *t)
{   /* orig: 1010:b492 (String += const char *) */
    size_t n = t ? strlen(t) : 0;
    if (s->n + n + 1 > s->cap) { s->cap = (s->n + n + 16) & ~(size_t)15; s->s = (char *)realloc(s->s, s->cap); }
    if (s->s) { if (n) memcpy(s->s + s->n, t, n); s->n += n; s->s[s->n] = 0; }
}
static const char *vs(const VepStr *s) { return s->s ? s->s : ""; }
static void vs_free(VepStr *s) { free(s->s); s->s = NULL; s->n = s->cap = 0; }

/* DS:0a87 - the MSVC ctype table: 1 upper, 2 lower, 4 digit, 8 space, 0x10 punct, 0x20 control */
static int c_upper(int c) { return c >= 'A' && c <= 'Z'; }
static int c_lower(int c) { return c >= 'a' && c <= 'z'; }
static int c_digit(int c) { return c >= '0' && c <= '9'; }
static int c_alnum(int c) { return c_upper(c) || c_lower(c) || c_digit(c); }
static int c_space(int c) { return c == ' ' || (c >= 9 && c <= 13); }
static int c_cntrl(int c) { return (c >= 0 && c < 32) || c == 127; }
static int c_bracket(int c) { return c == '(' || c == ')' || c == '[' || c == ']'; }
static void upcase(char *s) { for (; *s; s++) if (c_lower((unsigned char)*s)) *s = (char)(*s - 0x20); }

static void warn(VepCompiler *c, int code, const char *fmt, const char *arg)
{   /* VetVM +0xb2 / +0xb6 callback (callback_Thunk0e) */
    char msg[400];
    snprintf(msg, sizeof msg, fmt, arg);
    c->warnings++;
    if (c->warn) c->warn(c->warnCtx, code, msg);
}

/* ------------------------------------------------------------------------------------------------ input */

typedef struct Src { FILE *f; const char *mem; size_t pos, len; } Src;

static int src_get(Src *s)
{   /* istream::get in text mode: CR LF -> LF */
    int ch;
    if (s->f) { ch = fgetc(s->f); if (ch == '\r') { int d = fgetc(s->f); if (d == '\n') return '\n'; if (d != EOF) ungetc(d, s->f); } return ch; }
    if (s->pos >= s->len) return EOF;
    ch = (unsigned char)s->mem[s->pos++];
    if (ch == '\r' && s->pos < s->len && s->mem[s->pos] == '\n') ch = (unsigned char)s->mem[s->pos++];
    return ch;
}

static int src_getline(Src *s, char *buf, int cap)
{   /* istream::getline(buf, 256, '\n'): 0 = fail (nothing extracted, or the line did not fit) */
    int n = 0, ch;
    for (;;) {
        if (n == cap - 1) { buf[n] = 0; return 0; }
        ch = src_get(s);
        if (ch == EOF) { buf[n] = 0; return n > 0; }
        if (ch == '\n') { buf[n] = 0; return 1; }
        buf[n++] = (char)ch;
    }
}

static int trim_header(VepCompiler *c)
{   /* orig: 1010:e8f6 vep_TrimLine - "@NAME" alone on the line: the line becomes NAME (upper case) and 1 is returned */
    char *b = c->line;
    int i = 0, s, e, k;
    while (b[i] && b[i] < ' ') i++;
    if (!b[i] || b[i] != '@') return 0;
    i++;
    while (b[i] && b[i] < ' ') i++;
    s = i;
    if (!b[i]) return 0;
    for (e = s; b[e] && b[e] >= '!'; e++)
        if (!(c_alnum((unsigned char)b[e]) || b[e] == '_' || b[e] == '.')) return 0;
    for (k = e; b[k]; k++) if (b[k] >= '!') return 0;
    for (k = 0; s < e; k++, s++) { char ch = b[s]; if (c_lower((unsigned char)ch)) ch = (char)(ch - 0x20); b[k] = ch; }
    b[k] = 0;
    return 1;
}

static void parse_header(VepCompiler *c)
{   /* orig: 1010:e9d6 vep_ParseHeader - a leading keyword sets the section and is removed */
    static const struct { const char *kw; int sec; } k[] = {
        {"DESC:", 0x80}, {"SHOW:", 2}, {"SET:", 4}, {"LOOP:", 8}, {"LOC:", 0x20}, {"AUTHOR:", 0x40}, {"TAKE:", 0x81}, {"START:", 0x82} };
    char w[256];
    int n = 0, i, sec = 0;
    while (c->line[n] && c->line[n] >= '!' && n < 255) { w[n] = c->line[n]; n++; }
    w[n] = 0;
    upcase(w);
    for (i = 0; i < (int)(sizeof k / sizeof k[0]); i++) if (strcmp(w, k[i].kw) == 0) { sec = k[i].sec; break; }
    if (sec) {
        int j = 0;
        c->section = sec;
        while (c->line[n] && c->line[n] <= ' ') n++;
        while (c->line[n]) c->line[j++] = c->line[n++];
        c->line[j] = 0;
    }
}

static int read_line(VepCompiler *c, Src *s)
{   /* orig: 1010:ec4a vep_ReadSourceLine. Returns 0 at the end of the file. */
    int n;
    c->lineNo++;
    c->eof = !src_getline(s, c->line, 256);
    if (c->eof) return 0;
    n = (int)strlen(c->line);
    while (n > 0 && c->line[n - 1] <= 0x1f && c->line[n - 1] >= 0) n--;
    c->line[n] = 0;
    if (trim_header(c)) { c->section = 1; return 1; }
    if (c->section == 1) c->section = 0x10;
    {
        int i = 0, j = 0;
        while (i < n && c->line[i] <= ' ' && c->line[i] > 0) i++;
        while (c->line[i]) c->line[j++] = c->line[i++];
        c->line[j] = 0;
    }
    if (!c->line[0]) c->section = 0x10;                 /* a blank line ends the section */
    else parse_header(c);
    return 1;
}

static void read_block(VepCompiler *c, Src *s, VepStr *dst)
{   /* orig: 1018:0e2e vep_ReadChar - "{ ... }" text (may start on the keyword line), CR LF kept */
    char chunk[260];
    int open = 0, done = 0, i, ch;
    for (i = 0; c->line[i] && c->line[i] != '{'; i++) ;
    if (c->line[i] == '{') { vs_add(dst, c->line + i + 1); open = 1; }
    while (!done) {
        int n = 0;
        while (n < 0xfe) {
            ch = src_get(s);
            if (ch == EOF) { done = 1; break; }
            if (ch == '{') { open = 1; continue; }
            if (ch == '}') { done = 1; break; }
            if (open) { if (ch == '\n') chunk[n++] = '\r'; chunk[n++] = (char)ch; }
        }
        if (n) { chunk[n] = 0; vs_add(dst, chunk); }
    }
}

/* ------------------------------------------------------------------------------------------------ nodes */

static VepSrcNode *find_node(VepCompiler *c, int create, const char *name)
{   /* orig: 1018:0338 vep_ParseNodeHeader */
    int i;
    for (i = 0; i < c->count; i++)
        if (izzy_stricmp(vs(&c->nodes[i].name), name) == 0) {
            if (!c->dupIsError) return &c->nodes[i];
            warn(c, 0, "duplicate node @%s", name);          /* 1018:7c9a */
            c->errors++;
            return NULL;
        }
    if (!create) return NULL;
    if (c->count == c->cap) {
        c->cap = c->cap ? c->cap * 2 : 256;
        c->nodes = (VepSrcNode *)realloc(c->nodes, sizeof *c->nodes * (size_t)c->cap);
        if (!c->nodes) return NULL;
    }
    memset(&c->nodes[c->count], 0, sizeof c->nodes[0]);
    vs_set(&c->nodes[c->count].name, name);
    return &c->nodes[c->count++];
}

static void add_text(VepStr *dst, char *line, int upper)
{   /* "\r\n" between lines, the line upper-cased (SHOW/SET/LOOP) and right-trimmed */
    int n = (int)strlen(line);
    if (dst->n) vs_add(dst, "\r\n");
    if (upper) upcase(line);
    while (n > 0 && line[n - 1] < '!') n--;
    line[n] = 0;
    vs_add(dst, line);
}

static void add_prose(VepStr *dst, const char *line, int blank)
{   /* the description text: a blank line -> a paragraph break, else one space (two after . : ! ?), none after ' ' '-' */
    if (dst->n) {
        if (blank) vs_add(dst, "\r\n\r\n");
        else {
            char last = dst->s[dst->n - 1];
            if (last != ' ' && last != '-') vs_add(dst, (last == '.' || last == ':' || last == '!' || last == '?') ? "  " : " ");
        }
    }
    vs_add(dst, line);
}

static int read_programmer(VepCompiler *c, Src *s)
{   /* orig: 1018:07fc vep_CompileFile */
    VepSrcNode *n = NULL;
    int blank = 0;
    c->section = 0x10;
    while (read_line(c, s)) {
        if (!c->line[0]) { blank = 1; continue; }
        switch (c->section) {
        case 0x10: if (n) add_prose(&n->desc, c->line, blank); break;
        case 1:    n = find_node(c, 1, c->line); break;
        case 2:    if (n) add_text(&n->show, c->line, 1); break;
        case 4:    if (n) add_text(&n->set, c->line, 1); break;
        case 8:    if (n) add_text(&n->loop, c->line, 1); break;
        case 0x20: if (n) add_text(&n->loc, c->line, 0); break;
        case 0x40: if (n) read_block(c, s, &n->author); break;
        case 0x80: if (n) read_block(c, s, &n->desc); break;
        case 0x81: case 0x82:
            if (n) {
                if (!n->take.n) { int k = (int)strlen(c->line); upcase(c->line); while (k > 0 && c->line[k - 1] < '!') k--; c->line[k] = 0; vs_set(&n->take, c->line); }
                if (c->section == 0x81) n->takeFlag = 1; else n->startFlag = 1;
            }
            break;
        }
        blank = 0;
    }
    return 1;
}

static int read_writer(VepCompiler *c, Src *s)
{   /* orig: 1018:0574 vep_ReadSourceFile - only text, LOC, AUTHOR and DESC; nodes must exist */
    VepSrcNode *n = NULL;
    int blank = 0;
    c->section = 0x10;
    while (read_line(c, s)) {
        if (!c->line[0]) { blank = 1; continue; }
        switch (c->section) {
        case 1:    n = find_node(c, 0, c->line); break;
        case 0x10: if (n) add_prose(&n->desc, c->line, blank); break;
        case 0x20: if (n) add_text(&n->loc, c->line, 0); break;
        case 0x40: if (n) read_block(c, s, &n->author); break;
        case 0x80: if (n) read_block(c, s, &n->desc); break;
        }
        blank = 0;
    }
    return 1;
}

int vepc_read_programmer(VepCompiler *c, FILE *f) { Src s = { f, NULL, 0, 0 }; return f ? read_programmer(c, &s) : 0; }
int vepc_read_writer(VepCompiler *c, FILE *f) { Src s = { f, NULL, 0, 0 }; return f ? read_writer(c, &s) : 0; }

void vepc_init(VepCompiler *c) { /* orig: 1018:1204 vet_VM_ctor (the compiler half) */ memset(c, 0, sizeof *c); c->section = 0x10; }

void vepc_free(VepCompiler *c)
{   /* orig: 1018:2454 vep_FreeCompilerState, 1018:2292 vet_FreeNodes, 1010:dd42 vet_FlushPending, 1018:1564 vet_Reset */
    int i;
    for (i = 0; i < c->count; i++) {
        VepSrcNode *n = &c->nodes[i];
        vs_free(&n->name); vs_free(&n->show); vs_free(&n->set); vs_free(&n->loop);
        vs_free(&n->desc); vs_free(&n->loc); vs_free(&n->author); vs_free(&n->take);
    }
    for (i = 0; i < c->nnames; i++) free(c->names[i]);
    free(c->nodes); free(c->names);
    memset(c, 0, sizeof *c);
}

/* ------------------------------------------------------------------------------------------------ statements */

static int next_token(const char *s, int *pos, VepStr *tok)
{   /* orig: 1010:e44a vep_NextToken - a run of word characters (alnum . _ @) or of other characters (a bracket
     * ends a run); ' ' is appended unless a control character (end of the line) follows. Returns that ' ' or 0. */
    char buf[260];
    int n = 0, ch, trail;
    while ((ch = (unsigned char)s[*pos]) != 0 && (c_space(ch) || c_cntrl(ch))) (*pos)++;
    if (ch) {
        int cls = c_alnum(ch) || ch == '.' || ch == '_' || ch == '@', cls2;
        for (;;) {
            if (n < 0xfe) buf[n++] = (char)ch;
            (*pos)++;
            ch = (unsigned char)s[*pos];
            cls2 = c_alnum(ch) || ch == '.' || ch == '_' || ch == '@';
            if (ch == 0 || cls2 != cls || c_space(ch) || c_cntrl(ch) || c_bracket(ch)) break;
        }
    }
    trail = (!c_cntrl(ch) || ch == 9) ? ' ' : 0;
    buf[n] = (char)trail;
    if (trail) buf[n + 1] = 0;
    vs_set(tok, buf);
    return trail;
}

enum { K_EXPR = 1, K_TARGET = 2, K_COND = 4, K_NOT = 8, K_GOTO = 0x10, K_GOSUB = 0x20, K_RETURN = 0x40, K_LOOP = 0x80, K_INIT = 0x100 };

static unsigned classify(VepCompiler *c, const char *s, int *pos, VepStr *target, VepStr *action, VepStr *cond)
{   /* orig: 1010:e5c2 vep_ClassifyStatement - one line: the keyword bits, the condition, the expression, the target */
    static VepStr tok;
    unsigned k = 0;
    int inTarget = 0, inCond = 0;
    vs_set(target, ""); vs_set(action, ""); vs_set(cond, "");
    for (;;) {
        int tc = next_token(s, pos, &tok), add = 1;
        if (tok.n) {
            const char *t = tok.s;
            if (tc == 0) {
                if (izzy_stricmp(t, "NOT") == 0) vs_set(&tok, " < 100");
                else if (izzy_stricmp(t, "RETURN") == 0) { k |= K_RETURN; add = 0; }
                else if (izzy_stricmp(t, "LOOP") == 0) { k |= K_LOOP; add = 0; }
                else if (izzy_stricmp(t, "INITIALIZE") == 0) { k |= K_INIT; add = 0; }
                else if (strcmp(t, "@") == 0) vs_set(&tok, c->curName);
            } else if (!izzy_stricmp(t, "IF ") || !izzy_stricmp(t, "ON ") || !izzy_stricmp(t, "WHEN ") || !izzy_stricmp(t, "WHILE ")) {
                k |= K_COND; inCond = 1; add = 0; inTarget = 0;
            } else if (!izzy_stricmp(t, "UNTIL ")) {
                k = (k | K_COND) ^ K_NOT; inCond = 1; add = 0; inTarget = 0;
            } else if (!izzy_stricmp(t, "NOT ")) vs_set(&tok, "100 > ");
            else if (!izzy_stricmp(t, "GOTO ")) { k |= K_GOTO; inTarget = 1; add = 0; }
            else if (!izzy_stricmp(t, "GOSUB ")) { k |= K_GOSUB; inTarget = 1; add = 0; }
            else if (!izzy_stricmp(t, "RETURN ")) { k |= K_RETURN; add = 0; }
            else if (!izzy_stricmp(t, "LOOP ")) { k |= K_LOOP; add = 0; }
            else if (!izzy_stricmp(t, "INITIALIZE ")) { k |= K_INIT; add = 0; }
            else if (!strcmp(t, "@ ")) { vs_set(&tok, c->curName); vs_add(&tok, " "); }
            else if (!izzy_stricmp(t, "THEN ")) { add = 0; inCond = 0; }
            if (add) {
                if (inTarget) { vs_add(target, tok.s); k |= K_TARGET; }
                else { vs_add(inCond ? cond : action, tok.s); k |= K_EXPR; }
            }
        }
        if (tc == 0) return k;
    }
}

/* ------------------------------------------------------------------------------------------------ names */

static char *vepc_strdup(const char *s) { size_t n = strlen(s) + 1; char *d = (char *)malloc(n); if (d) memcpy(d, s, n); return d; }

static int name_cmp(const char *a, const char *b)
{   /* orig: 1010:b118 str_Compare - REPE CMPSB (unsigned bytes) */
    return strcmp(a, b);
}

static int name_find(VepCompiler *c, const char *name)
{   /* orig: 1018:2b26 vet_FindNode - binary search of the sorted table (VetVM +0x2de / +0x2e2) */
    int lo = 0, hi = c->nnames - 1;
    while (lo <= hi) {
        int mid = (lo + hi) >> 1, r = name_cmp(c->names[mid], name);
        if (r == 0) return mid;
        if (r < 0) lo = mid + 1; else hi = mid - 1;
    }
    return -1;
}
static int name_find_cb(void *ctx, const char *name) { return name_find((VepCompiler *)ctx, name); }

static void name_add(VepCompiler *c, const char *name)
{   /* orig: 1010:ddbe vet_BuildRuntime(1, name) - sorted insert, duplicates kept once */
    int lo = 0, hi = c->nnames;
    if (!name || !*name) return;
    while (lo < hi) {
        int mid = (lo + hi) >> 1, r = name_cmp(c->names[mid], name);
        if (r == 0) return;
        if (r < 0) lo = mid + 1; else hi = mid;
    }
    if (c->nnames == c->ncap) {
        c->ncap = c->ncap ? c->ncap * 2 : 512;
        c->names = (char **)realloc(c->names, sizeof *c->names * (size_t)c->ncap);
        if (!c->names) return;
    }
    memmove(c->names + lo + 1, c->names + lo, sizeof *c->names * (size_t)(c->nnames - lo));
    c->names[lo] = vepc_strdup(name);
    c->nnames++;
}

static void add_identifiers(VepCompiler *c, const char *s)
{   /* orig: 1018:19e4 vet_InitRuntimeNames - every run of alnum . _ that is not all digits (31 characters kept) */
    int i = 0;
    for (;;) {
        char w[32];
        int n = 0, digits = 1, ch;
        while ((ch = (unsigned char)s[i]) != 0 && !c_alnum(ch)) i++;
        while ((ch = (unsigned char)s[i]) != 0 && (c_alnum(ch) || ch == '.' || ch == '_')) {
            if (!c_digit(ch)) digits = 0;
            if (n < 31) w[n++] = (char)ch;
            i++;
        }
        if (n && !digits) { w[n] = 0; name_add(c, w); }
        if (!s[i]) return;
    }
}

static void build_names(VepCompiler *c)
{   /* orig: 1018:1764 vet_Start - the node names and every identifier of the SET and LOOP statements */
    VepStr target = {0}, action = {0}, cond = {0};
    int i, k;
    for (i = 0; i < c->count; i++) {
        VepSrcNode *n = &c->nodes[i];
        c->curName = vs(&n->name);                       /* orig: 1010:dbe4 vet_SetCurrentNode */
        name_add(c, c->curName);
        for (k = 0; k < 2; k++) {
            const char *t = vs(k ? &n->loop : &n->set);
            int pos = 0, len = (int)strlen(t);
            while (pos < len) {
                classify(c, t, &pos, &target, &action, &cond);
                add_identifiers(c, vs(&cond));
                add_identifiers(c, vs(&action));
            }
        }
    }
    vs_free(&target); vs_free(&action); vs_free(&cond);
}

/* ------------------------------------------------------------------------------------------------ code */

typedef struct Buf { uint8_t *b; size_t n, cap; } Buf;
static void bput(Buf *b, const void *p, size_t n)
{
    if (b->n + n > b->cap) { b->cap = (b->n + n) * 2 + 1024; b->b = (uint8_t *)realloc(b->b, b->cap); }
    if (b->b) { memcpy(b->b + b->n, p, n); b->n += n; }
}
static void bbyte(Buf *b, int v) { uint8_t x = (uint8_t)v; bput(b, &x, 1); }
static void bword(Buf *b, int v) { uint8_t x[2]; x[0] = (uint8_t)(v & 0xff); x[1] = (uint8_t)((v >> 8) & 0xff); bput(b, x, 2); }
static void bstr(Buf *b, const char *s) { bput(b, s, strlen(s) + 1); }

static void compile_block(VepCompiler *c, const char *text, Buf *code)
{   /* orig: 1018:2620 vep_CompileNode - per line: 81 kind; 82 condition; 85 expression; 86 target; 88 */
    VepStr target = {0}, action = {0}, cond = {0};
    int pos = 0, len = (int)strlen(text);
    uint8_t tmp[4096];
    while (pos < len) {
        unsigned k = classify(c, text, &pos, &target, &action, &cond);
        if (k) {
            int m;
            bbyte(code, 0x81); bword(code, (int)k);
            m = vep_compile_statement_with(name_find_cb, c, 0x82, vs(&cond), tmp, (int)sizeof tmp);
            if (m > 0) bput(code, tmp, (size_t)m);
            m = vep_compile_statement_with(name_find_cb, c, 0x85, vs(&action), tmp, (int)sizeof tmp);
            if (m > 0) bput(code, tmp, (size_t)m);
            if (target.n) {
                int idx = name_find(c, target.s);
                bbyte(code, 0x86);
                if (idx < 0) {
                    idx = c->nnames + 1;
                    warn(c, 4, "Compile warning -- Script references Node %s that dosen't exist.", target.s);   /* 1018:7e14 */
                }
                bword(code, idx);
            }
        }
        bbyte(code, 0x88);
    }
    vs_free(&target); vs_free(&action); vs_free(&cond);
}

uint8_t *vepc_compile(VepCompiler *c, int version, int withDesc, size_t *len)
{   /* orig: 1018:1ad2 vep_Compile, written as 1018:2bdc vet_WriteCompiled does */
    typedef struct { int script, src, prev, next; } Slot;
    Slot *slot;
    Buf out = {0};
    int i, start = 0, prev = -1;
    build_names(c);
    slot = (Slot *)calloc((size_t)(c->nnames > 0 ? c->nnames : 1), sizeof *slot);
    if (!slot) return NULL;
    for (i = 0; i < c->count; i++) {
        int idx = name_find(c, vs(&c->nodes[i].name));
        if (idx < 0) { warn(c, 0xb, "Compile warning -- A node %s, was found in the linked list that was not fould in the table. \nCall the Programmer!.", vs(&c->nodes[i].name)); continue; }
        if (slot[idx].script)
            warn(c, 0xd, "Compile warning -- Found more than one node named %s in your script. It is unlikly that this will work the way you expect", vs(&c->nodes[i].name));
        slot[idx].script = 1; slot[idx].src = i;
        if (prev < 0) start = idx;
        else { slot[idx].prev = prev; slot[prev].next = idx; }
        prev = idx;
    }
    bword(&out, version); bword(&out, c->nnames); bword(&out, start);
    for (i = 0; i < c->nnames; i++) {
        bstr(&out, c->names[i]);
        bword(&out, 0); bword(&out, 0); bword(&out, 0);           /* value, jitter, array length */
        bword(&out, slot[i].script ? 1 : 2);
        if (slot[i].script) {
            VepSrcNode *n = &c->nodes[slot[i].src];
            Buf code = {0};
            c->curName = vs(&n->name);
            bstr(&out, vs(&n->show));
            compile_block(c, vs(&n->set), &code);  bword(&out, (int)code.n); bput(&out, code.b, code.n); code.n = 0;
            compile_block(c, vs(&n->loop), &code); bword(&out, (int)code.n); bput(&out, code.b, code.n);
            free(code.b);
            bstr(&out, withDesc ? vs(&n->desc) : "");
            bstr(&out, vs(&n->take));
            bword(&out, (n->f64 ? 1 : 0) | (n->takeFlag ? 2 : 0) | (n->startFlag ? 4 : 0));
            bword(&out, 0);
            bword(&out, slot[i].prev);
            bword(&out, slot[i].next);
        }
    }
    free(slot);
    *len = out.n;
    return out.b;
}

uint8_t *vepc_compile_text(const char *text, int version, size_t *len, VepWarnFn w, void *ctx)
{
    VepCompiler c;
    Src s;
    uint8_t *r;
    vepc_init(&c);
    c.warn = w; c.warnCtx = ctx;
    c.dupIsError = 1;
    s.f = NULL; s.mem = text; s.pos = 0; s.len = strlen(text);
    read_programmer(&c, &s);
    r = vepc_compile(&c, version, 0, len);
    vepc_free(&c);
    return r;
}

/* ------------------------------------------------------------------------------------------------ load or compile */

static int file_time(const char *p, long long *t)
{
    struct stat st;
    if (stat(p, &st) != 0) return 0;
    *t = (long long)st.st_mtime;
    return 1;
}

static int needs_recompile(const char *base)
{   /* orig: 1018:0000 vet_NeedsRecompile (the original also deletes the stale .VET) */
    char p[1024];
    long long tv, t;
    int i;
    snprintf(p, sizeof p, "%s.VET", base);
    if (!file_time(p, &tv)) return 1;
    snprintf(p, sizeof p, "%s.VEP", base);
    if (file_time(p, &t)) return tv < t;
    for (i = 0; i < 10; i++) {
        snprintf(p, sizeof p, "%s.VP%d", base, i); if (file_time(p, &t) && tv < t) return 1;
        snprintf(p, sizeof p, "%s.VW%d", base, i); if (file_time(p, &t) && tv < t) return 1;
    }
    return 0;
}

static void say(VepCompiler *c, const char *m) { if (c->warn) c->warn(c->warnCtx, 0, m); }

int vepc_load_or_compile(VetVM *vm, const char *base, VepWarnFn w, void *ctx)
{   /* orig: 1018:6196 vet_LoadOrCompile */
    char p[1024];
    VepCompiler c;
    FILE *f;
    int ok = 0, version = 4, i;
    uint8_t *img;
    size_t len;
    snprintf(p, sizeof p, "%s.VET", base);
    if (!needs_recompile(base) && vet_load(vm, p) == 0) return 0;
    vepc_init(&c);
    c.warn = w; c.warnCtx = ctx;
    snprintf(p, sizeof p, "%s.VEP", base);
    if ((f = fopen(p, "r")) != NULL) {
        say(&c, "Reading and compiling .VEP script...");
        c.dupIsError = 1;
        ok = vepc_read_programmer(&c, f);
        fclose(f);
    } else {
        say(&c, "Reading .VP* Programmer scripts...");
        version = 5; c.dupIsError = 1;
        for (i = 0; i < 10; i++) {
            snprintf(p, sizeof p, "%s.VP%d", base, i);
            if ((f = fopen(p, "r")) != NULL) { if (vepc_read_programmer(&c, f)) ok = 1; fclose(f); }
        }
        if (c.errors) { char m[64]; snprintf(m, sizeof m, "%d duplicate nodes in programmer script", c.errors); say(&c, m); }
        say(&c, "Reading .VW* Writer scripts...");
        c.dupIsError = 0;
        for (i = 0; i < 10; i++) {
            snprintf(p, sizeof p, "%s.VW%d", base, i);
            if ((f = fopen(p, "r")) != NULL) { vepc_read_writer(&c, f); fclose(f); }
        }
    }
    if (!ok) { say(&c, "Error reading VEP script."); vepc_free(&c); return -1; }
    say(&c, "Compiling new .VET script...");
    img = vepc_compile(&c, version, 0, &len);
    vepc_free(&c);
    if (!img) return -1;
    snprintf(p, sizeof p, "%s.VET", base);
    if ((f = fopen(p, "wb")) != NULL) { fwrite(img, 1, len, f); fclose(f); }
    return vet_load_buffer(vm, img, len) == 0 ? 0 : -1;
}

/* ------------------------------------------------------------------------------------------------ decompiler */

static void put_expr(const VetVM *vm, const uint8_t *b, int n, FILE *o)
{   /* tokens back to text, separated by spaces; re-reading them gives the same bytes */
    int i = 0;
    while (i < n) {
        int t = b[i];
        if (t == 0x83 && i + 2 < n) {
            int idx = b[i + 1] | (b[i + 2] << 8);
            fprintf(o, " %s", idx < vm->nodeCount ? vm->nodes[idx].name : "?");
            i += 3;
        } else if (t == 0x84 && i + 2 < n) {
            fprintf(o, " %u", (unsigned)(b[i + 1] | (b[i + 2] << 8)));
            i += 3;
        } else if (t == 0x87 && i + 2 < n) {
            int ch = b[i + 1] & 0x7f, f = b[i + 2];
            fputc(' ', o);
            if (ch) fputc(ch, o);
            if (f & 1) fputc('=', o);
            if (f & 4) fputc('%', o);
            if (f & 2) fputc('-', o);
            i += 3;
        } else if (t == 0x89 && i + 2 < n) {
            fprintf(o, " %c", b[i + 1] & 0x7f);
            i += 3;
        } else i++;
    }
}

static void put_block(const VetVM *vm, const VetCode *code, FILE *o)
{
    const uint8_t *b = code->data;
    int i = 0, n = code->len;
    while (i < n) {
        unsigned k = 0;
        int cs = -1, ce = -1, as = -1, ae = -1, target = -1;
        if (b[i] == 0x88) { i++; continue; }                 /* an empty statement cannot be written */
        if (b[i] == 0x81 && i + 2 < n) { k = b[i + 1] | (b[i + 2] << 8); i += 3; }
        while (i < n && b[i] != 0x88) {
            int t = b[i];
            if (t == 0x82) { cs = i + 1; if (as >= 0 && ae < 0) ae = i; i++; continue; }
            if (t == 0x85) { as = i + 1; if (cs >= 0 && ce < 0) ce = i; i++; continue; }
            if (t == 0x86 && i + 2 < n) {
                if (cs >= 0 && ce < 0) ce = i;
                if (as >= 0 && ae < 0) ae = i;
                target = b[i + 1] | (b[i + 2] << 8); i += 3; continue;
            }
            i += (t == 0x83 || t == 0x84 || t == 0x87 || t == 0x89) ? 3 : 1;
        }
        if (cs >= 0 && ce < 0) ce = i;
        if (as >= 0 && ae < 0) ae = i;
        i++;                                                  /* 0x88 */
        if (k & K_LOOP) fputs(" LOOP", o);
        if (k & K_INIT) fputs(" INITIALIZE", o);
        if (k & K_RETURN) fputs(" RETURN", o);
        if (k & K_COND) fputs((k & K_NOT) ? " UNTIL" : ((k & K_LOOP) ? " WHILE" : " IF"), o);
        if (cs >= 0) put_expr(vm, b + cs, ce - cs, o);
        if (as >= 0) { if (k & K_COND) fputs(" THEN", o); put_expr(vm, b + as, ae - as, o); }
        if (target >= 0) {
            fputs((k & K_GOSUB) ? " GOSUB" : " GOTO", o);
            fprintf(o, " %s", target < vm->nodeCount ? vm->nodes[target].name : "?");
        }
        fputc('\n', o);
    }
}

int vep_decompile(const VetVM *vm, FILE *o)
{
    int k = vm->startNode, count = 0;
    fprintf(o, "; decompiled from a version %d .VET (%d nodes)\n\n", vm->version, vm->nodeCount);
    while (k >= 0 && k < vm->nodeCount && vm->nodes[k].type == 1 && count <= vm->nodeCount) {
        const VetNode *n = &vm->nodes[k];
        const char *d = n->desc ? n->desc : "";
        fprintf(o, "@%s\n", n->name);
        while (*d) {
            size_t len = strcspn(d, "\r\n");
            if (len) fprintf(o, "SHOW: %.*s\n", (int)len, d);
            d += len;
            while (*d == '\r' || *d == '\n') d++;
        }
        if (n->code1.len) { fputs("SET:\n", o); put_block(vm, &n->code1, o); }
        if (n->code2.len) { fputs("LOOP:\n", o); put_block(vm, &n->code2, o); }
        if (n->s2 && *n->s2) fprintf(o, "%s %s\n", (n->flags & 4) && !(n->flags & 2) ? "START:" : "TAKE:", n->s2);
        fputc('\n', o);
        count++;
        if (!n->next) break;
        k = n->next;
    }
    return count;
}
