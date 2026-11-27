#include "take.h"

#include <stdlib.h>
#include <string.h>

int take_open(TakeReader *r, const uint8_t *data, size_t len)
{
    memset(r, 0, sizeof *r);
    if (len < 8 || memcmp(data, "TAKE", 4) != 0) return -1;
    r->data = data;
    r->len = len;
    r->pos = 8;   /* orig: game_ProcessStep sets readPtr = data + 8 */
    return 0;
}

static int rd(TakeReader *r, uint8_t *b) { if (r->pos >= r->len) return 0; *b = r->data[r->pos++]; return 1; }

static int read_delimited(TakeReader *r, uint8_t closer, char *out, size_t cap)
{   /* orig: 1008:d200 take_ReadString (9A..9B) and the 9C..9D expression text */
    size_t n = 0;
    uint8_t b;
    for (;;) {
        if (!rd(r, &b)) return 0;
        if (b == closer) break;
        if (n + 1 < cap) out[n++] = (char)b;
    }
    out[n] = 0;
    return 1;
}

int take_next(TakeReader *r, TakeStmt *s)
{
    /* orig: 1010:0944 take_ParseStatement */
    uint8_t b;
    memset(s, 0, sizeof *s);
    if (r->ended) return TAKE_EOF;
    if (!rd(r, &b)) return TAKE_ERR;
    if (b == 0x90) {                                   /* start time */
        uint8_t lo, hi;
        if (!rd(r, &lo) || !rd(r, &hi)) return TAKE_ERR;
        s->time = (int16_t)(lo | (hi << 8));
        if (!rd(r, &b)) return TAKE_ERR;
    }
    s->op = b;
    if (b == TK_END) { r->ended = 1; return TAKE_EOF; }
    if (!((b >= 0xA0 && b <= 0xA5) || (b >= 0xB0 && b <= 0xB7) || (b >= 0xC0 && b <= 0xC3)))
        return TAKE_ERR;                               /* "Invalid Take Command" */
    for (;;) {                                         /* arguments until FE (orig: take_TokenClass classes) */
        TakeArg *a;
        if (!rd(r, &b)) return TAKE_ERR;               /* "File ends unexpected-Load...Cmnd" */
        if (b == 0xFE) return TAKE_OK;
        if (s->nargs >= TAKE_MAX_ARGS) return TAKE_ERR;
        a = &s->args[s->nargs++];
        if (b >= 0x81 && b <= 0x89) { a->type = TA_INT; a->v = b - 0x80; continue; }   /* small constants 1..9 */
        switch (b) {
        case 0x8A: { uint8_t v; if (!rd(r, &v)) return TAKE_ERR; a->type = TA_INT; a->v = v; break; }
        case 0x8B: {
            if (r->pos + 2 > r->len) return TAKE_ERR;
            a->type = TA_INT; a->v = rd_i16(r->data + r->pos); r->pos += 2; break;
        }
        case 0x8D: {
            if (r->pos + 4 > r->len) return TAKE_ERR;
            a->type = TA_INT; a->v = rd_i32(r->data + r->pos); r->pos += 4; break;
        }
        case 0x90: {
            if (r->pos + 2 > r->len) return TAKE_ERR;
            a->type = TA_TIME; a->v = rd_i16(r->data + r->pos); r->pos += 2; break;
        }
        case 0x91: { uint8_t v; if (!rd(r, &v)) return TAKE_ERR; a->type = TA_FLAG; a->v = v; break; }
        case 0x92: {                                   /* 16-bit flag word (orig: LoadPathCmnd reads two bytes) */
            if (r->pos + 2 > r->len) return TAKE_ERR;
            a->type = TA_FLAG; a->v = (uint16_t)rd_i16(r->data + r->pos); r->pos += 2; break;
        }
        case 0x9A: a->type = TA_STR;  if (!read_delimited(r, 0x9B, a->s, sizeof a->s)) return TAKE_ERR; break;
        case 0x9C: a->type = TA_EXPR; if (!read_delimited(r, 0x9D, a->s, sizeof a->s)) return TAKE_ERR;
                   if (r->eval) a->evaluated = r->eval(r->evalCtx, a->s, &a->v);   /* evaluated now, as in the original */
                   break;
        default: return TAKE_ERR;                      /* "Invalid data type-Load...Cmnd" */
        }
    }
}

const char *take_op_name(uint8_t op)
{
    switch (op) {
    case TK_VEP: return "Vep";   case TK_AUDIO: return "Audio"; case TK_SFX: return "Sfx";
    case TK_DONE: return "Done"; case TK_CLEAR: return "Clear"; case TK_CUE: return "Cue";
    case TK_DROP: return "Drop"; case TK_BACK: return "Back";   case TK_SHOW: return "Show";
    case TK_SPOT: return "Spot"; case TK_HIDE: return "Hide";   case TK_STAR: return "Star";
    case TK_FADE: return "Fade"; case TK_AVI: return "Avi";
    case TK_PAL: return "Pal";   case TK_GRID: return "Grid";   case TK_CEL: return "Cel";
    case TK_PATH: return "Path"; case TK_END: return "End";
    default: return "?";
    }
}

int32_t take_arg_int(const TakeStmt *s, int i)
{
    const char *e, *p;
    if (i < 0 || i >= s->nargs) return 0;
    if (s->args[i].type != TA_EXPR || s->args[i].evaluated) return s->args[i].v;
    e = s->args[i].s;                       /* "NAME + k": the constant part; the variable needs the VM */
    p = strrchr(e, '+');
    if (!p) p = strrchr(e, '-');
    if (!p) return 0;
    return (*p == '-' ? -1 : 1) * (int32_t)strtol(p + 1, NULL, 10);
}

/* ---------------------------------------------------------------- the Load*Cmnd readers */

typedef struct ReaderRule {
    uint8_t op;
    int8_t ints[12]; int8_t nints;   /* field offset of the n-th integer; nints < 0: every integer -> ints[0] */
    int8_t str;                      /* where the string goes (-1 none) */
    int8_t flag;                     /* where a 91/92 flag goes */
    int8_t time;                     /* where a 90 time goes (u16; the following word stays 0) */
    uint16_t def4e;
} ReaderRule;

static const ReaderRule g_rules[] = {
    /* A1 Audio: channel, volume, "file", flag */          { 0xA1, { TF_ARG1, TF_4E }, 2, TF_ARG2, TF_50, -1, 0 },
    /* A2 Sfx:   id, volume, "file" */                     { 0xA2, { TF_ARG1, TF_4E }, 2, TF_ARG2, -1, -1, 0 },
    /* B0 Drop:  level, t= */                              { 0xB0, { TF_ARG1 }, -1, -1, -1, TF_ARG2, 0 },
    /* B1 Back:  "file" */                                 { 0xB1, { 0 }, 0, TF_ARG1, -1, -1, 0 },
    /* B2 Show:  t= */                                     { 0xB2, { 0 }, 0, -1, -1, TF_ARG1, 0 },
    /* B3 Spot:  id, mode, n, 4 corners (x, y), flag */    { 0xB3, { TF_ARG1, TF_ARG2, TF_ARG2HI, TF_44, TF_S0, TF_S2, TF_S4, TF_S6,
                                                                     TF_4E, TF_50, TF_52, TF_54 }, 12, -1, TF_ARG2, -1, 0 },
    /* B5 Star:  n */                                      { 0xB5, { TF_ARG1 }, -1, -1, -1, -1, 0 },
    /* B6 Fade:  level, t= */                              { 0xB6, { TF_ARG1 }, -1, -1, -1, TF_ARG2, 0 },
    /* B7 Avi:   x, y, w, h, "file" */                     { 0xB7, { TF_ARG1, TF_ARG2, TF_ARG2HI, TF_44 }, 4, TF_S0, -1, -1, 0 },
    /* C0 Pal:   "file" */                                 { 0xC0, { 0 }, 0, TF_ARG1, -1, -1, 0 },
    /* C1 Grid:  W H tlx trx ty blx brx by scale */        { 0xC1, { TF_ARG1, TF_ARG2, TF_ARG2HI, TF_44, TF_S0, TF_S2, TF_S4, TF_S6, TF_4E }, 9, -1, -1, -1, 0 },
    /* C2 Cel:   slot, scale (0x400), "file" */            { 0xC2, { TF_S6, TF_4E }, 2, TF_ARG1, -1, -1, 0x400 },
    /* C3 Path:  slot seq dir x y z, t=, flag */           { 0xC3, { TF_ARG1, TF_ARG2, TF_ARG2HI, TF_44, TF_S0, TF_S2 }, 6, -1, TF_4E, TF_S4, 0 },
};

static void put16(TakeFields *f, int off, int32_t v) { f->b[off] = (uint8_t)v; f->b[off + 1] = (uint8_t)(v >> 8); }

void take_decode(const TakeStmt *s, TakeFields *f)
{
    size_t r;
    int i, n = 0;
    memset(f, 0, sizeof *f);                     /* the readers clear 6 dwords from arg1 */
    for (r = 0; r < sizeof g_rules / sizeof g_rules[0]; r++) if (g_rules[r].op == s->op) break;
    if (r == sizeof g_rules / sizeof g_rules[0]) return;
    if (g_rules[r].def4e) put16(f, TF_4E, g_rules[r].def4e);
    for (i = 0; i < s->nargs; i++) {
        const TakeArg *a = &s->args[i];
        const ReaderRule *q = &g_rules[r];
        switch (a->type) {
        case TA_INT: case TA_EXPR:
            if (q->nints < 0) put16(f, q->ints[0], take_arg_int(s, i));
            else if (n < q->nints) put16(f, q->ints[n], take_arg_int(s, i));
            n++;
            break;
        case TA_FLAG: if (q->flag >= 0) put16(f, q->flag, a->v); break;
        case TA_TIME: if (q->time >= 0) { put16(f, q->time, (uint16_t)a->v); put16(f, q->time + 2, 0); } break;
        case TA_STR:
            if (q->str >= 0) {
                size_t k, lim = sizeof f->b - (size_t)q->str - 1;
                if (lim > 13) lim = 13;
                for (k = 0; k < lim && a->s[k]; k++) f->b[q->str + k] = (uint8_t)a->s[k];
                f->b[q->str + k] = 0;
            }
            break;
        default: break;
        }
    }
}

int16_t take_field(const TakeFields *f, int off) { return (int16_t)(f->b[off] | (f->b[off + 1] << 8)); }
int32_t take_field32(const TakeFields *f, int off) { return (int32_t)((uint32_t)(uint16_t)take_field(f, off) | ((uint32_t)(uint16_t)take_field(f, off + 2) << 16)); }
const char *take_field_str(const TakeFields *f, int off) { return (const char *)f->b + off; }

int take_nth_int(const TakeStmt *s, int n, int32_t def)
{
    /* the Load*Cmnd readers number integer and expression arguments in order, apart from strings/flags/times */
    int i;
    for (i = 0; i < s->nargs; i++)
        if (s->args[i].type == TA_INT || s->args[i].type == TA_EXPR) { if (n-- == 0) return i; }
    (void)def;
    return -1;
}

int32_t take_typed_arg(const TakeStmt *s, int type, int32_t def)
{
    int i;
    for (i = 0; i < s->nargs; i++) if (s->args[i].type == type) return s->args[i].v;
    return def;
}

const char *take_arg_str(const TakeStmt *s, int i)
{
    for (; i < s->nargs; i++) if (s->args[i].type == TA_STR) return s->args[i].s;
    return "";
}

/* ---------------------------------------------------------------- runner */

int take_runner_start(TakeRunner *t, const uint8_t *data, size_t len, const TakeHost *host)
{
    memset(t, 0, sizeof *t);
    if (host) t->host = *host;
    if (take_open(&t->r, data, len) != 0) return -1;
    t->r.eval = t->host.eval; t->r.evalCtx = t->host.ctx;
    t->status = take_next(&t->r, &t->cur);
    t->have = (t->status == TAKE_OK);
    return t->status == TAKE_ERR ? -1 : 0;
}

static void execute(TakeRunner *t, const TakeStmt *s)
{
    /* orig: 1010:12e4 take_ExecuteStatement - opcode dispatch (Cue A5, Star B5 and Pal C0 are no-ops there) */
    TakeHost *h = &t->host;
    if (h->exec) {                       /* the host reproduces take_ExecuteStatement from the reader fields */
        TakeFields f;
        take_decode(s, &f);
        h->exec(h->ctx, s, &f);
        t->executed++;
        return;
    }
    switch (s->op) {
    case TK_AUDIO: if (h->audio) h->audio(h->ctx, take_arg_int(s, 0), take_arg_str(s, 1), take_arg_int(s, 2), take_arg_int(s, 3)); break;
    case TK_SFX:   if (h->sfx) h->sfx(h->ctx, take_arg_int(s, 0), take_arg_str(s, 1), take_arg_int(s, 2)); break;
    case TK_DONE:  if (h->done) h->done(h->ctx); break;
    case TK_CLEAR: if (h->clear) h->clear(h->ctx); break;
    case TK_BACK:  if (h->background) h->background(h->ctx, take_arg_str(s, 0)); break;
    case TK_SHOW:  if (h->show) h->show(h->ctx, s->nargs ? take_arg_int(s, 0) : 0); break;
    case TK_HIDE:  if (h->hide) h->hide(h->ctx); break;
    case TK_SPOT:  if (h->spot) h->spot(h->ctx, s); break;
    case TK_DROP: case TK_FADE: if (h->fade) h->fade(h->ctx, take_arg_int(s, 0), take_arg_int(s, 1)); break;
    case TK_AVI:   if (h->avi) h->avi(h->ctx, take_arg_int(s, 0), take_arg_int(s, 1), take_arg_int(s, 2), take_arg_int(s, 3), take_arg_str(s, 4)); break;
    case TK_GRID:  if (h->grid) h->grid(h->ctx, s); break;
    case TK_CEL:   if (h->cel) {   /* LoadCelCmnd: 1st integer = slot, 2nd = scale (default 0x400), string = file */
                       int i0 = take_nth_int(s, 0, 0), i1 = take_nth_int(s, 1, 0);
                       h->cel(h->ctx, i0 >= 0 ? take_arg_int(s, i0) : 0, take_arg_str(s, 0), i1 >= 0 ? take_arg_int(s, i1) : 0x400);
                   } break;
    case TK_PATH:  if (h->path) h->path(h->ctx, s); break;
    case TK_VEP:   if (h->vep) h->vep(h->ctx, s); break;
    default: break;   /* Cue, Star, Pal */
    }
    t->executed++;
}

int take_runner_tick(TakeRunner *t, int32_t now)
{
    /* orig: take_ExecuteStatement returns early while now < statement time; game_ProcessStep calls it per tick */
    while (t->have && t->cur.time <= now) {
        execute(t, &t->cur);
        t->status = take_next(&t->r, &t->cur);
        t->have = (t->status == TAKE_OK);
    }
    if (t->status == TAKE_ERR) return -1;
    return t->have ? 1 : 0;
}
