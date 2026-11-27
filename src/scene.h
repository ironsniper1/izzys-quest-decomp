/*
 * scene.h - plays a take (.DEF) on the Stage: the stage half of take_ExecuteStatement (1010:12e4).
 * Files named by the take are loaded from the take's DAT group (orig: audio_LoadTrack through the asset
 * manager, which also looks in the shared groups; here the caller may give extra groups).
 */
#ifndef IZZY_SCENE_H
#define IZZY_SCENE_H

#include <stdio.h>
#include "dat.h"
#include "take.h"
#include "stage.h"
#include "vet.h"

#define SCENE_MAX_FILES 160
#define SCENE_MAX_GROUPS 4

typedef struct SceneFile { char name[16]; uint8_t *data; size_t len; } SceneFile;

/* The non-stage parts of take_ExecuteStatement, supplied by the game layer (all optional). */
typedef struct SceneHooks {
    void *ctx;
    void (*audio)(void *ctx, int channel, const char *file, int volume, unsigned flags);   /* A1 */
    void (*sfx)(void *ctx, int id, const char *file, int volume);                         /* A2 */
    void (*done)(void *ctx);                                                              /* A3 */
    void (*spot)(void *ctx, int add, const TakeFields *f);                                /* B3; Clear removes all */
    void (*avi)(void *ctx, const TakeFields *f);                                          /* B7 */
    void (*sync)(void *ctx, int32_t time);           /* A1 channel 1 / B2: the take clock may re-sync to 	ime */
} SceneHooks;

/* Optional file cache shared by successive scenes (orig: the asset manager keeps files while referenced). */
typedef struct SceneCache { SceneFile files[1024]; int nfiles; } SceneCache;

typedef struct Scene {
    SceneCache *cache;              /* if set (before scene_open), files live here and outlive the scene */
    SceneHooks hooks;               /* set before scene_open; kept across open/close */
    Stage *st;
    VetVM *vm;                      /* optional: evaluates {VAR + k} arguments */
    FILE *dat;
    DatGroup groups[SCENE_MAX_GROUPS]; int ngroups;
    SceneFile files[SCENE_MAX_FILES]; int nfiles;
    uint8_t *takeData; size_t takeLen;
    TakeRunner run;
    long missing;                   /* files a statement named that were not found */
} Scene;

/* Open take `name` (e.g. "SBC00010") from the group "<name>.tke" in `dir`. Returns 0 on success. */
int  scene_open(Scene *sc, Stage *st, VetVM *vm, const DatDir *dir, FILE *dat, const char *name);
/* Add another group (by directory name) searched for files. */
int  scene_add_group(Scene *sc, const DatDir *dir, const char *groupName);
/* Run the statements due at take time `ticks`; 1 while more remain, 0 at the end, -1 on error. */
int  scene_tick(Scene *sc, int32_t ticks);
void scene_close(Scene *sc);

#endif
