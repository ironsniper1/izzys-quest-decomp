/*
 * take.h - TAKE scene scripts (.DEF): parser and time-driven runner.
 *
 * File: "TAKE" u32 length, then statements:
 *   [90 lo hi]  start time in 60 Hz ticks since the take began (sign-extended; orig TakePlayer+0x38)
 *   op          A0..A5, B0..B7, C0..C3;  FF = end of take
 *   args...     8A u8 | 8B i16 | 8D i32 | 9A str 9B | 9C expr-text 9D | 91/92 flag-byte | 90 u16 (time arg)
 *   FE          end of statement
 * orig: 1010:0944 take_ParseStatement + the Load*Cmnd argument readers; 1010:12e4 take_ExecuteStatement;
 *       1010:2486 game_ProcessStep (per-tick driver).
 * Command names are the developers' own, from the readers' error strings ("...-Load<Name>Cmnd").
 */
#ifndef IZZY_TAKE_H
#define IZZY_TAKE_H

#include "izzy_common.h"

enum TakeOp {
    TK_VEP = 0xA0, TK_AUDIO = 0xA1, TK_SFX = 0xA2, TK_DONE = 0xA3, TK_CLEAR = 0xA4, TK_CUE = 0xA5,
    TK_DROP = 0xB0, TK_BACK = 0xB1, TK_SHOW = 0xB2, TK_SPOT = 0xB3, TK_HIDE = 0xB4, TK_STAR = 0xB5,
    TK_FADE = 0xB6, TK_AVI = 0xB7,
    TK_PAL = 0xC0, TK_GRID = 0xC1, TK_CEL = 0xC2, TK_PATH = 0xC3,
    TK_END = 0xFF
};

enum TakeArgType { TA_INT, TA_STR, TA_EXPR, TA_FLAG, TA_TIME };

typedef struct TakeArg {
    uint8_t type;
    int32_t v;          /* TA_INT / TA_FLAG / TA_TIME */
    char    s[64];      /* TA_STR (file name) / TA_EXPR (VEP expression source text, e.g. "STATE1 + 0") */
    int     evaluated;  /* TA_EXPR: v holds the value computed when the statement was parsed */
} TakeArg;

#define TAKE_MAX_ARGS 16

typedef struct TakeStmt {
    uint8_t op;
    int32_t time;       /* start time in ticks (0 when the statement has no 90 prefix) */
    int     nargs;
    TakeArg args[TAKE_MAX_ARGS];
} TakeStmt;

typedef struct TakeReader {
    const uint8_t *data; size_t len, pos;
    int ended;          /* saw FF (orig: TakePlayer->moreStatements) */
    /* optional: evaluates {expr} arguments while parsing, as the original does (1008:d25a take_ParseVepExpr) */
    int (*eval)(void *ctx, const char *expr, int32_t *out);
    void *evalCtx;
} TakeReader;

enum { TAKE_OK = 1, TAKE_EOF = 0, TAKE_ERR = -1 };

/* Open a take in memory (checks the "TAKE" header). Returns 0 on success. */
int  take_open(TakeReader *r, const uint8_t *data, size_t len);
/* Parse the next statement. TAKE_OK, TAKE_EOF (FF reached), or TAKE_ERR (bad token / truncated). */
int  take_next(TakeReader *r, TakeStmt *s);
const char *take_op_name(uint8_t op);

/* Integer value of argument i (expressions: the trailing "+ k" constant; variables are host-evaluated). */
int32_t take_arg_int(const TakeStmt *s, int i);
const char *take_arg_str(const TakeStmt *s, int i);   /* first string argument from index i on, or "" */
/* Index (into args) of the n-th integer/expression argument, or -1 (the readers' "iVar == n" numbering). */
int  take_nth_int(const TakeStmt *s, int n, int32_t def);
/* The TakePlayer argument block (+0x3e..+0x55) as the Load*Cmnd readers fill it. Offsets in b[]:
 *   0 arg1, 2 arg2 (lo), 4 arg2 hi, 6 +0x44, 8/10/12/14 argString[0/2/4/6], 16 +0x4e, 18 +0x50, 20 +0x52, 22 +0x54.
 * Strings are copied into the block at a per-command offset (up to 13 characters), overlapping later fields. */
typedef struct TakeFields { uint8_t b[32]; } TakeFields;
enum { TF_ARG1 = 0, TF_ARG2 = 2, TF_ARG2HI = 4, TF_44 = 6, TF_S0 = 8, TF_S2 = 10, TF_S4 = 12, TF_S6 = 14,
       TF_4E = 16, TF_50 = 18, TF_52 = 20, TF_54 = 22 };
/* orig: 1008:d3aa, 1008:d80c, 1008:dbd8, 1008:de80, 1008:e064, 1008:e220, 1008:e588, 1008:e7c8, 1008:ea6e,
 *       1008:ed98, 1010:0000, 1010:02c2, 1010:05be, 1008:d0e8, 1008:d152, 1008:d200 -
 * LoadAudioCmnd, LoadsfxCmnd, LoadDropCmnd, LoadBackCmnd, LoadShowCmnd, LoadSpotCmnd, LoadStarCmnd, LoadFadeCmnd,
 * LoadAviCmnd, LoadPalCmnd, LoadGridCmnd, LoadCelCmnd, LoadPathCmnd and the token helpers take_TokenClass,
 * take_ReadByteArgs, take_ReadString (the token grammar itself is in take_next) */
void take_decode(const TakeStmt *s, TakeFields *f);
int16_t take_field(const TakeFields *f, int off);
int32_t take_field32(const TakeFields *f, int off);
const char *take_field_str(const TakeFields *f, int off);
/* Value of the first TA_TIME / TA_FLAG argument, or def. */
int32_t take_typed_arg(const TakeStmt *s, int type, int32_t def);

/* ---- runner: executes statements when the take clock reaches their start time ---- */
typedef struct TakeHost {
    void *ctx;
    void (*audio)(void *ctx, int channel, const char *file, int volume, int flags);   /* file "" = stop */
    void (*sfx)(void *ctx, int id, const char *file, int volume);
    void (*done)(void *ctx);                                  /* clear busy flags (VetVM +0x1da & ~0xD) */
    void (*clear)(void *ctx);                                 /* free background, unload slots 1..31, reset view */
    void (*background)(void *ctx, const char *file);
    void (*show)(void *ctx, int32_t ticks);                   /* run animations and wait */
    void (*hide)(void *ctx);                                  /* stop animations */
    void (*spot)(void *ctx, const TakeStmt *s);               /* hotspot quad add/remove */
    void (*fade)(void *ctx, int level, int32_t ticks);        /* Drop (B0) / Fade (B6) */
    void (*avi)(void *ctx, int x, int y, int w, int h, const char *file);
    void (*grid)(void *ctx, const TakeStmt *s);               /* view extents + scale */
    void (*cel)(void *ctx, int slot, const char *file, int scale);
    void (*path)(void *ctx, const TakeStmt *s);               /* sprite sequence / position / z */
    void (*vep)(void *ctx, const TakeStmt *s);                /* inline VEP expression */
    int  (*eval)(void *ctx, const char *expr, int32_t *out);  /* {expr} arguments, evaluated at parse time */
    void (*exec)(void *ctx, const TakeStmt *s, const struct TakeFields *f);  /* if set, replaces the callbacks above */
} TakeHost;

typedef struct TakeRunner {
    TakeReader r;
    TakeStmt   cur;
    int        have;     /* cur holds a parsed statement waiting for its time */
    int        status;   /* last take_next result */
    TakeHost   host;
    long       executed;
} TakeRunner;

int  take_runner_start(TakeRunner *t, const uint8_t *data, size_t len, const TakeHost *host);
/* Execute every statement whose start time is <= now (ticks since the take began).
 * Returns 1 while the take has more statements, 0 at its end, -1 on a parse error. */
int  take_runner_tick(TakeRunner *t, int32_t now);

#endif
