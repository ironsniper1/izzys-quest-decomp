/*
 * vep.h - the VEP source compiler (text -> the VET byte code that vet.c runs).
 *
 * The shipped game runs the precompiled IZZY.VET, but it still compiles VEP source at run time for the
 * {expression} arguments of TAKE statements (orig: 1008:d25a take_ParseVepExpr -> 1018:6866
 * take_CompileVepExpr -> 1018:28c8 vep_CompileStatement -> 1018:3e62 vet_EvalExpression).
 *
 * Expression byte code (as in .VET files):
 *   83 lo hi   variable = node index          84 lo hi  literal
 *   87 c f     operator c|0x80; f = 0x80 | 1 '=' seen | 2 '-' after the operator | 4 '%' (jitter)
 *   89 c c     ( ) [ ]  (the character |0x80, twice)
 */
#ifndef IZZY_VEP_H
#define IZZY_VEP_H

#include "vet.h"

/* Compile one expression/statement body. `kind` != 0 is emitted first (statement kind byte).
 * Identifiers that name no node are dropped, as in the original. Returns the byte count, or -1 if `cap`
 * is too small. orig: 1018:28c8 vep_CompileStatement, 1010:e32e vep_ReadOperatorToken, 1010:e268 vep_ReadIdentifier */
int vep_compile_statement(const VetVM *vm, uint8_t kind, const char *text, uint8_t *out, int cap);
/* the same with a caller-supplied name lookup (node index or -1) - the source compiler's sorted name table */
int vep_compile_statement_with(int (*find)(void *ctx, const char *name), void *ctx, uint8_t kind, const char *text, uint8_t *out, int cap);

/* Compile and evaluate an expression. orig: 1018:6866 take_CompileVepExpr. Returns 1 on success. */
int vep_eval_text(VetVM *vm, const char *text, int16_t *out);

/* A TAKE {expression}: "<expr> + <k>" -> eval(expr) + atoi(k) (k: up to 5 characters).
 * orig: 1008:d25a take_ParseVepExpr. Returns 1 on success. */
int vep_eval_take_expr(VetVM *vm, const char *text, int32_t *out);

#endif
