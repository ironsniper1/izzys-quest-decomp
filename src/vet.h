/*
 * vet.h - the compiled VEP game-logic script (IZZY.VET) and its expression machine.
 *
 * File (orig: 1018:2e58 vet_ReadCompiled):
 *   u16 version(5); u16 nNodes; u16 startNode
 *   node: cstr name; i16 value, jitter, arrCount, type; i16 arr[arrCount]
 *     type 1: cstr desc; code code1; code code2; cstr s1; cstr s2; i16 flags, v16, v1a, v18
 *   code: u16 len; u8 tokens[len]
 *
 * Tokens: 81 k (statement kind) | 82, 85 (expression starts) | 83 n (variable/node n) | 84 v (literal)
 *         86 n (label) | 87 c f (operator) | 88 (end of statement) | 89 c c (punctuation ( ) [ ])
 * Values are 16-bit; booleans are 0 / 100.
 */
#ifndef IZZY_VET_H
#define IZZY_VET_H

#include "izzy_common.h"

typedef struct VetVM VetVM;

/* A built-in called from script as NAME(arg) (orig: node +0x18 fn / +0x1c ctx, set by vet_RegisterBuiltin). */
typedef int16_t (*VetBuiltinFn)(void *ctx, VetVM *vm, int node, int16_t arg);
/* Called after a statement changes a variable (orig: node +0x10 fn / +0x14 ctx). */
typedef void (*VetWatchFn)(void *ctx, VetVM *vm, int node);

typedef struct VetCode {
    const uint8_t *data;
    int16_t len;          /* current limit (code_SetLength) */
    int16_t pos;          /* read position (code_Seek / code_Tell) */
} VetCode;

typedef struct VetNode {
    char    *name;
    int16_t  type;        /* 1 = script node, 2 = variable / group */
    int16_t  value;       /* variable value (index < 1) */
    int16_t  jitter;      /* random range: reads add rand()%(j+1) - rand()%(j+1) */
    int16_t  arrCount;    /* int16 words in arr; elements = arrCount / 2 */
    int16_t *arr;         /* (value, jitter) pairs for NAME[i], i >= 1 */
    /* type 1 only */
    char    *desc, *s1, *s2;
    VetCode  code1, code2;   /* code1 = SET block (run once on entry), code2 = body (run one statement at a time) */
    int16_t  flags, v16, v1a;
    int16_t  next;           /* successor node when the body runs off its end (file field v18) */
    /* host bindings */
    VetBuiltinFn builtinFn; void *builtinCtx;
    VetWatchFn   watchFn;   void *watchCtx;
} VetNode;

struct VetVM {
    uint16_t version;
    int16_t  nodeCount, startNode;
    VetNode *nodes;
    int16_t  exprMode;    /* orig: VetVM +0xbe = (version > 4); 0 = flat precedence (logic 1, everything else 2) */
    int    (*rand)(void); /* defaults to vet_msvc_rand (the original MSVC LCG) */
    uint8_t *blob;        /* file bytes (code blocks point into it) */
    uint8_t *patched[8];  /* code blocks replaced by vet_replace_code (freed with the VM) */
    int      npatched;

    /* interpreter state (orig: VetVM +0x2e6 currentNode, +0x1dc pc, +0x1ec setDone, +0x2dc returning,
     * +0x2d6 running, +0x2d0 looping, +0x2b0/+0x2e8 GOSUB stack, +0x1ee depth, +0x2d2 last TIME tick) */
    int16_t  currentNode;
    int16_t  pc;          /* body position to resume at (set by RETURN) */
    int16_t  setDone;     /* SET block already run for this entry */
    int16_t  returning;   /* entered by RETURN: do not rerun SET */
    int16_t  running;
    int16_t  looping;     /* stopped on a LOOP statement */
    int16_t  stackPos[16], stackNode[16], depth;
    uint32_t lastTick;
    int16_t  timeVar;     /* node index of TIME, or -1 */
    uint16_t busyFlags;   /* +0x1da: bit0/1 description pending, bit2 music loading, bit3 sound loading (TAKE Done clears 0xD) */
    /* host hooks (all optional) */
    void   (*onError)(void *ctx, VetVM *vm, const char *msg);
    void   (*onEnter)(void *ctx, VetVM *vm, int node);   /* called when a node's SET block runs (port convenience) */
    /* the game's callbacks (orig: VetVM +0x92 / +0x9a / +0xa2 / +0xaa, installed by 1010:2d1a take_Player_ctor):
     * entering a node with a description or flag 2 calls onInterrupt(S2) (1010:b8d6 -> 1010:1c26: stop the
     * voice channels if narration is still pending); a node with flag 2 or 4 calls onJumpTake(S2) unless S2 is
     * "MIDI" (1010:b8ee vepfn_JumpTake; non-zero = a take started); description pages go to onNarrate
     * (1010:b928) or, when a page holds only a MID, to onMusic (1010:b996). */
    void   (*onInterrupt)(void *ctx, VetVM *vm, const char *s2);
    int    (*onJumpTake)(void *ctx, VetVM *vm, const char *s2);
    int    (*onNarrate)(void *ctx, VetVM *vm, const char *page, int first);
    int    (*onMusic)(void *ctx, VetVM *vm, const char *page, int first);
    /* narration state (orig: VetVM +0x82 page, +0x8e next offset, +0x2da started; DS:0a2a/0a2c/0a2e mask,
     * DS:0a34 active, DS:25a4 time of the last page) */
    char     narrPage[512];
    int16_t  narrNext;
    uint8_t  narrMask;        /* bit0 BMP, bit1 WAV, bit2 MID in the prepared page */
    int16_t  narrActive;
    uint32_t narrLast;
    int16_t  started;
    uint32_t lastRun;         /* DS:25a0 */
    void    *hookCtx;
};

/* Statement kinds (flag bits of "81 k"): */
enum { VK_EXPR = 1, VK_LABEL = 2, VK_IF = 4, VK_NOT = 8, VK_GOTO = 0x10, VK_GOSUB = 0x20,
       VK_RETURN = 0x40, VK_LOOP = 0x80, VK_INIT = 0x100 };

/* orig: 1018:4644 vet_EnterNode (+ the state resets done by its callers) */
void vet_enter_node(VetVM *vm, int node);
/* orig: 1018:5f2e "vet_Resume" (really: new game) - enter @START, clear all variables, TRUE/FALSE/TIME */
void vet_new_game(VetVM *vm, unsigned seed);
/* orig: 1018:4822 vet_RunCode - run the current node's SET block (EXPR / IF / INITIALIZE only) */
int  vet_run_set(VetVM *vm);
/* orig: 1018:4d7a vet_Step - one interpreter tick: advance TIME, run SET on entry, then body statements
 * until a GOTO / GOSUB / RETURN / LOOP / end of body. nowMs = current time, tickMs = TIME unit (orig default 6). */
int  vet_step(VetVM *vm, uint32_t nowMs, unsigned tickMs);

int  vet_load(VetVM *vm, const char *path);     /* 0 on success */
int  vet_load_buffer(VetVM *vm, uint8_t *blob, size_t len);   /* takes ownership of blob (malloc'ed) */
void vet_free(VetVM *vm);
/* Not in the original: replace `len` bytes at `at` in a node's code block with `ins` (for script fixes).
 * block 1 = SET, 2 = LOOP. Returns 1 on success. */
int  vet_replace_code(VetVM *vm, int node, int block, int at, int len, const uint8_t *ins, int insLen);
/* The byte offsets of the statements of a code block (each 81 kind ... 88); returns the count. */
int  vet_statements(const VetCode *c, int *starts, int max);
int  vet_find(const VetVM *vm, const char *name);   /* node index or -1 */
void vet_bind_builtin(VetVM *vm, const char *name, VetBuiltinFn fn, void *ctx);

/* orig: 1018:39ca vet_GetVariable / 1018:3a8a vet_StoreVariable */
int  vet_get_variable(const VetVM *vm, int node, int index, int16_t *value, int16_t *jitter);
int  vet_store_variable(VetVM *vm, int node, int index, int16_t value, int16_t jitter);

/* Evaluate one expression starting at code->pos (orig: 1018:3e62 vet_EvalExpression with min precedence 0). */
int  vet_eval(VetVM *vm, VetCode *code, int16_t *out);
/* Execute one assignment / expression statement at code->pos (orig: 1018:40ec vet_ExecStatement). */
int  vet_exec_statement(VetVM *vm, VetCode *code);

int  vet_msvc_rand(void);
/* orig: 1018:49c0 vet_FormatDescription - the next narration page of a description ("NAME.EXT ..."): at most one
 * BMP, WAV and MID, upper-cased, one per line in that order; a repeated type starts the next page.
 * Returns the offset of the following page (0 when this page is empty); *mask = 1 BMP | 2 WAV | 4 MID. */
int  vet_format_page(const char *desc, int start, char *page, size_t cap, uint8_t *mask);
/* orig: 1018:6052 vet_SetBusyFlags (set != 0: OR, else AND NOT) / 1018:6082 vet_GetBusyFlags */
uint16_t vet_set_busy(VetVM *vm, int set, uint16_t mask);
uint16_t vet_get_busy(const VetVM *vm);
/* orig: 1018:6092 vet_Restart - enter the start node and run from its top */
void vet_restart(VetVM *vm);
/* orig: 1018:60c6 vet_JumpToNode (the debug Jump dialog) - 1 if the node exists */
int  vet_jump_to(VetVM *vm, const char *name);
/* orig: 1018:5c70 vet_FindVariable (the debug Variables dialog) - set NAME = value, jitter; 1 if found */
int  vet_set_by_name(VetVM *vm, const char *name, int16_t value, int16_t jitter);
/* orig: 1018:5e14 - NAME[index] read with its jitter (value + rand()%(j+1) - rand()%(j+1) when j > 0) */
int16_t vet_read_named(VetVM *vm, const char *name, int index);
void vet_msvc_srand(unsigned seed);

#endif
