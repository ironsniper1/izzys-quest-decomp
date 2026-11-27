/*
 * scene.c - TAKE statements -> Stage (see scene.h). scene_exec follows take_ExecuteStatement (1010:12e4)
 * case by case on the argument block the Load*Cmnd readers fill (take_decode).
 */
#include "scene.h"
#include "vep.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const SceneFile *scene_file(Scene *sc, const char *name)
{   /* orig: 1010:6ef0 audio_LoadTrack (asset manager) - load once per scene, keep for its lifetime */
    int i, g;
    SceneFile *files = sc->cache ? sc->cache->files : sc->files;
    int *nfiles = sc->cache ? &sc->cache->nfiles : &sc->nfiles;
    int cap = sc->cache ? (int)(sizeof sc->cache->files / sizeof sc->cache->files[0]) : SCENE_MAX_FILES;
    if (!name || !*name) return NULL;
    for (i = 0; i < *nfiles; i++) if (izzy_stricmp(files[i].name, name) == 0) return &files[i];
    if (*nfiles >= cap) return NULL;
    for (g = 0; g < sc->ngroups; g++) {
        const DatFileEntry *e = dat_group_find(&sc->groups[g], name);
        if (e) {
            SceneFile *f = &files[*nfiles];
            f->data = dat_read(sc->dat, &sc->groups[g], e);
            if (!f->data) return NULL;
            f->len = e->size;
            strncpy(f->name, name, sizeof f->name - 1); f->name[sizeof f->name - 1] = 0;
            (*nfiles)++;
            return f;
        }
    }
    sc->missing++;
    return NULL;
}

static int scene_eval(void *c, const char *expr, int32_t *out)
{   /* {expr} arguments are evaluated when the statement is parsed (1008:d25a take_ParseVepExpr) */
    Scene *sc = c;
    if (!sc->vm) return 0;
    return vep_eval_take_expr(sc->vm, expr, out);
}

/* orig: 1010:1204 take_IsSlotUnusedLater - 1 when no later Path shows the slot (seq != 0) before a Clear,
 * a Cel for the same slot, or the end of the take */
static int slot_unused_later(const Scene *sc, int slot)
{
    TakeReader r = sc->run.r;
    TakeStmt s;
    TakeFields f;
    r.eval = NULL;                       /* the lookahead must not evaluate (it only compares constants) */
    for (;;) {
        if (take_next(&r, &s) != TAKE_OK) return 1;
        if (s.op == TK_CLEAR) return 1;
        take_decode(&s, &f);
        if (s.op == TK_CEL && take_field(&f, TF_S6) == slot) return 1;
        if (s.op == TK_PATH && take_field(&f, TF_ARG1) == slot && take_field(&f, TF_ARG2) != 0) return 0;
    }
}

static void scene_exec(void *c, const TakeStmt *s, const TakeFields *f)
{   /* orig: 1010:12e4 take_ExecuteStatement */
    Scene *sc = c;
    Stage *st = sc->st;
    const SceneHooks *h = &sc->hooks;
    switch (s->op) {
    case TK_VEP: case TK_CUE: case TK_STAR: case TK_PAL: break;            /* no-ops in the original */
    case TK_AUDIO:                                                         /* A1 */
        if (take_field(f, TF_ARG1) == 1 && h->sync) h->sync(h->ctx, s->time);   /* musicPending */
        if (h->audio) h->audio(h->ctx, take_field(f, TF_ARG1), take_field_str(f, TF_ARG2),
                               take_field(f, TF_4E), (uint16_t)take_field(f, TF_50));
        break;
    case TK_SFX:                                                           /* A2 */
        if (h->sfx) h->sfx(h->ctx, take_field(f, TF_ARG1), take_field_str(f, TF_ARG2), take_field(f, TF_4E));
        break;
    case TK_DONE: if (h->done) h->done(h->ctx); break;                     /* A3: vet_SetBusyFlags(vm, 0, 0xd) */
    case TK_CLEAR:                                                         /* A4 */
        take_ClearScene(st);
        if (h->spot) h->spot(h->ctx, 0, f);                                /* hotspots->remove(0): all */
        break;
    case TK_DROP: case TK_FADE: take_Fade(st, take_field(f, TF_ARG1), take_field32(f, TF_ARG2)); break;
    case TK_BACK: {                                                        /* B1 */
        const SceneFile *bf = scene_file(sc, take_field_str(f, TF_ARG1));
        if (bf) take_SetBackground(st, bf->data);
        break;
    }
    case TK_SHOW: take_Wait(st, take_field32(f, TF_ARG1)); take_SetAnimRunning(st, 1);            /* B2 */
        if (h->sync) h->sync(h->ctx, s->time);
        break;
    case TK_SPOT: if (h->spot) h->spot(h->ctx, take_field(f, TF_ARG2) != 0, f); break;       /* B3 */
    case TK_HIDE: take_SetAnimRunning(st, 0); break;                                         /* B4 */
    case TK_AVI: if (h->avi) h->avi(h->ctx, f); break;                                       /* B7 */
    case TK_GRID:                                                          /* C1: corners in pixels -> 22.10 */
        take_SetView(st, take_field(f, TF_ARG1), take_field(f, TF_ARG2),
                     (int32_t)take_field(f, TF_ARG2HI) << 10, (int32_t)take_field(f, TF_44) << 10,
                     (int32_t)take_field(f, TF_S0) << 10, (int32_t)take_field(f, TF_S2) << 10,
                     (int32_t)take_field(f, TF_S4) << 10, (int32_t)take_field(f, TF_S6) << 10,
                     take_field(f, TF_4E));
        break;
    case TK_CEL: {                                                         /* C2 */
        const SceneFile *af = scene_file(sc, take_field_str(f, TF_ARG1));
        if (af) {
            int slot = take_field(f, TF_S6);
            take_SetSlotPack(st, slot, af->data, af->len);
            stage_SetSlotScale(st, slot, (uint16_t)take_field(f, TF_4E));
        }
        break;
    }
    case TK_PATH: {                                                        /* C3 */
        int slot = take_field(f, TF_ARG1), seq = take_field(f, TF_ARG2);
        unsigned fl = (uint16_t)take_field(f, TF_4E), pf = 0;
        if (fl & 1) pf |= SF_PERSPECTIVE;
        if (fl & 2) pf |= SF_PATHMODE;
        take_SetSpritePath(st, slot, take_field(f, TF_44), take_field(f, TF_S0), take_field(f, TF_S2),
                           take_field32(f, TF_S4), pf);
        take_SetSlotSeqDir(st, slot, seq, take_field(f, TF_ARG2HI));
        if (seq == 0 && slot_unused_later(sc, slot)) take_SetSlotPack(st, slot, NULL, 0);
        break;
    }
    default: break;
    }
}

int scene_add_group(Scene *sc, const DatDir *dir, const char *groupName)
{
    const DatDirEntry *e;
    if (sc->ngroups >= SCENE_MAX_GROUPS) return -1;
    e = dat_dir_lookup(dir, groupName);
    if (!e || !e->disc) return -1;
    if (dat_group_open(&sc->groups[sc->ngroups], sc->dat, e->offset) != 0) return -1;
    sc->ngroups++;
    return 0;
}

int scene_open(Scene *sc, Stage *st, VetVM *vm, const DatDir *dir, FILE *dat, const char *name)
{
    char grp[32], def[32];
    const DatFileEntry *e;
    TakeHost h;
    SceneHooks keep = sc->hooks;
    SceneCache *cache = sc->cache;
    memset(sc, 0, sizeof *sc);
    sc->hooks = keep; sc->cache = cache;
    sc->st = st; sc->vm = vm; sc->dat = dat;
    sprintf(grp, "%.12s.tke", name);
    sprintf(def, "%.12s.DEF", name);
    if (scene_add_group(sc, dir, grp) != 0) return -1;
    e = dat_group_find(&sc->groups[0], def);
    if (!e) return -1;
    sc->takeData = dat_read(dat, &sc->groups[0], e);
    sc->takeLen = e->size;
    if (!sc->takeData) return -1;
    memset(&h, 0, sizeof h);
    h.ctx = sc;
    h.exec = scene_exec;
    h.eval = scene_eval;
    return take_runner_start(&sc->run, sc->takeData, sc->takeLen, &h) == 0 ? 0 : -1;
}

int scene_tick(Scene *sc, int32_t ticks) { return take_runner_tick(&sc->run, ticks); }

void scene_close(Scene *sc)
{
    int i;
    SceneHooks keep = sc->hooks;
    SceneCache *cache = sc->cache;
    for (i = 0; i < sc->nfiles; i++) free(sc->files[i].data);
    for (i = 0; i < sc->ngroups; i++) dat_group_free(&sc->groups[i]);
    free(sc->takeData);
    memset(sc, 0, sizeof *sc);
    sc->hooks = keep; sc->cache = cache;
}
