/*
 * vepc.h - the VEP source-file compiler: .VEP / .VP0-9 / .VW0-9 script text -> a compiled .VET.
 *
 * The shipped game only loads IZZY.VET (version 5, built from programmer .VP* and writer .VW* scripts that do
 * not ship). This is the development path of vet_LoadOrCompile, reconstructed so the script toolchain is
 * complete: vep_decompile turns a .VET back into source that this compiler turns into the same bytes.
 *
 * Source format (orig: 1010:ec4a vep_ReadSourceLine, 1010:e8f6 vep_TrimLine, 1010:e9d6 vep_ParseHeader):
 *   @NAME                      a node (alone on its line; the name is upper-cased)
 *   SHOW: text                 a narration line (the node's description; one file name per line)
 *   SET:  / LOOP:              statements, one per line, run on entry / each step
 *   TAKE: NAME  START: NAME    the take (S2); flags 2 / 4
 *   LOC: text   AUTHOR: {..}   DESC: {..}   notes for the writers (not compiled; DESC becomes S1 on request)
 *   other text                 description prose (joined into the DESC text)
 * A section runs until a blank line. Keywords are the first word of a line; SHOW/SET/LOOP/TAKE text is
 * upper-cased. Statements (1010:e5c2 vep_ClassifyStatement):
 *   [LOOP] [INITIALIZE] [RETURN] [IF|ON|WHEN|WHILE|UNTIL <condition>] [THEN] [<expression>] [GOTO|GOSUB <node>]
 *   NOT x -> "100 > x" (x NOT -> "x < 100"); @ -> the current node's name.
 */
#ifndef IZZY_VEPC_H
#define IZZY_VEPC_H

#include "vet.h"
#include <stdio.h>

typedef void (*VepWarnFn)(void *ctx, int code, const char *msg);

typedef struct VepStr { char *s; size_t n, cap; } VepStr;

typedef struct VepSrcNode {
    VepStr name, show, set, loop, desc, loc, author, take;   /* +4 +0x10 +0x1c +0x28 +0x34 +0x40 +0x4c +0x58 */
    int    f64, takeFlag, startFlag;                         /* +0x64 +0x66 +0x68 */
} VepSrcNode;

typedef struct VepCompiler {
    VepSrcNode *nodes; int count, cap;       /* the source nodes in file order (VetVM +8 listA) */
    char **names; int nnames, ncap;          /* the sorted name table (VetVM +0x10 'pending', count +0x1d2) */
    int  section;                            /* VetVM +0xba */
    int  dupIsError;                         /* VetVM +0xbc: programmer scripts reject duplicate nodes */
    int  eof;                                /* VetVM +0xc0 */
    int  lineNo;
    int  errors;                             /* DS:0a28 duplicate nodes */
    int  warnings;
    char line[260];                          /* VetVM +0xc4 */
    const char *curName;                     /* VetVM +0x18: '@' */
    VepWarnFn warn; void *warnCtx;
} VepCompiler;

void vepc_init(VepCompiler *c);
void vepc_free(VepCompiler *c);
/* orig: 1018:07fc vep_CompileFile - a .VEP / .VP* script (nodes, SHOW/SET/LOOP/TAKE/START, text). 1 = read */
int  vepc_read_programmer(VepCompiler *c, FILE *f);
/* orig: 1018:0574 vep_ReadSourceFile - a .VW* writer script: text, LOC, AUTHOR, DESC of existing nodes only */
int  vepc_read_writer(VepCompiler *c, FILE *f);
/* orig: 1018:1764 vet_Start (name table) + 1018:1ad2 vep_Compile + 1018:2bdc vet_WriteCompiled.
 * withDesc: keep the DESC text as S1 (the original's argument; 0 for the shipped file). Returns a malloc'ed .VET image. */
uint8_t *vepc_compile(VepCompiler *c, int version, int withDesc, size_t *len);

/* orig: 1018:6196 vet_LoadOrCompile + 1018:0000 vet_NeedsRecompile. base = path without extension ("dir/IZZY").
 * Loads base.VET unless base.VEP / base.VP0-9 / base.VW0-9 are newer (or it is missing); then compiles them and
 * writes base.VET. Returns 0 on success. */
int  vepc_load_or_compile(VetVM *vm, const char *base, VepWarnFn warn, void *warnCtx);

/* Not in the original: write a compiled VET as one .VP0 programmer script that compiles to the same bytes. */
int  vep_decompile(const VetVM *vm, FILE *out);
/* compile in memory from a source text (one programmer script); returns the .VET image */
uint8_t *vepc_compile_text(const char *text, int version, size_t *len, VepWarnFn warn, void *warnCtx);

#endif
