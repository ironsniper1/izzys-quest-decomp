/*
 * savegame.h - saved games (orig: 1018:69be vet_SaveGame, 1018:6c80 vet_SaveVariables, 1018:6e44 vet_LoadState,
 * 1018:7492 vet_LoadGame). All integers little-endian 16-bit; strings NUL-terminated.
 *
 *   "Izzy_Adv_24:"                        12 bytes, no terminator
 *   u16 version                           the VET version (load rejects < 4)
 *   5 x { u8 len (< 32), len chars }      player names (DS:1ff6, 32 bytes each; lengths at DS:2096)
 *   u16 +0x1d2 +0x1d4 +0x1d6 +0x1d8 pc    VM registers
 *   str +0x1de                            last node jumped to
 *   u16 +0x1ea setDone gosubDepth
 *   16 x { u16 gosubNode[i], u16 gosubPos[i] }
 *   str curName, curDesc                  copies of the current node (vet_EnterNode)
 *   code code1, code2                     u16 length + bytes
 *   str curS1, +0x54, +0x60, curS2
 *   u16 nodeFlag2 nodeFlag4 currentNode
 *   u16 nodeCount, startNode, n           then n x { str name, u16 value, jitter, arrCount, type, arrCount x i16 }
 *                                         for every node whose value, jitter or array count is non-zero
 * Loading restores the variables, then enters MAIN_MENU (the saved position itself is not resumed).
 */
#ifndef IZZY_SAVEGAME_H
#define IZZY_SAVEGAME_H

#include <stdio.h>
#include "vet.h"

#define SAVE_MAGIC "Izzy_Adv_24:"
#define SAVE_PLAYERS 5

/* VM state the port does not otherwise model; kept so a save round-trips byte for byte. */
typedef struct VetSaveExtras {
    int16_t f1d2, f1d4, f1d6, f1d8;   /* VetVM +0x1d2..+0x1d8 */
    char    lastJump[64];             /* +0x1de */
    int16_t state1ea;                 /* +0x1ea */
    char    str54[256], str60[256];   /* +0x54, +0x60 */
    int16_t nodeFlag2, nodeFlag4;     /* +0x78 / +0x7a: the current node's flags & 2 / & 4 */
    char    curDesc[512], curS2[256]; /* loaded: the saved node's description and sound name, shown on load */
} VetSaveExtras;

/* Write a save. names: the 5 player names. Returns 1 on success. */
int  vet_save_game(const VetVM *vm, const VetSaveExtras *x, const char names[SAVE_PLAYERS][32], FILE *f);
/* Read a save into a loaded VM. Returns 1 on success, 0 if the file is not a save (or too old).
 * *showDescription is set when the original would open the description box (busyFlags |= 1). */
int  vet_load_game(VetVM *vm, VetSaveExtras *x, char names[SAVE_PLAYERS][32], FILE *f, int *showDescription);

#endif
