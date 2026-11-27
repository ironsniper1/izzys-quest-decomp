/*
 * game.c - the game object (see game.h).
 */
#include "game.h"
#include "savegame.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* orig: 1010:85e0 path_Resolve - file type from the first two extension letters (a 3-digit extension is a
 * numbered audio part): 0 sound (WA WV AB SX), 1 BM, 2 AN, 3 DE, 4 TK, 5 SM, 6 AV, 7 MI, 8 other */
int game_file_type(const char *name)
{
    static const char *ext[] = { "WA", "WV", "AB", "SX", "BM", "AN", "DE", "TK", "SM", "AV", "MI" };
    static const int type[] = { 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7 };
    const char *d = strrchr(name, '.');
    size_t i;
    if (!d) return 8;
    if (d[1] >= '0' && d[1] <= '9' && d[2] >= '0' && d[2] <= '9' && d[3] >= '0' && d[3] <= '9') return 0;
    for (i = 0; i < sizeof ext / sizeof ext[0]; i++)
        if (d[1] && d[2] && izzy_stricmp((char[3]){ d[1], d[2], 0 }, ext[i]) == 0) return type[i];
    return 8;
}

/* a file from the current take's groups, else the shared MIA group (orig: the asset manager's lookups) */
static uint8_t *game_read(Game *g, const char *name, size_t *len)
{
    int i;
    for (i = 0; i < g->scene.ngroups; i++) {
        const DatFileEntry *e = dat_group_find(&g->scene.groups[i], name);
        if (e) { *len = e->size; return dat_read(g->dat, &g->scene.groups[i], e); }
    }
    {
        const DatDirEntry *d = dat_dir_lookup(&g->dir, "MIA.TKE");
        DatGroup grp;
        uint8_t *r = NULL;
        if (d && dat_group_open(&grp, g->dat, d->offset) == 0) {
            const DatFileEntry *e = dat_group_find(&grp, name);
            if (e) { *len = e->size; r = dat_read(g->dat, &grp, e); }
            dat_group_free(&grp);
        }
        return r;
    }
}

/* ------------------------------------------------------------------------------------------------ takes */

static int stage_uses(const Stage *st, const uint8_t *d)
{
    int s;
    if (st->bgPending == d) return 1;
    for (s = 0; s < STAGE_SLOTS; s++) {
        const StageSlot *p = &st->slot[s];
        if (p->pendPack == d || p->pendDib == d || p->dib == d || (p->havePack && p->pack.data == d)) return 1;
    }
    return 0;
}

static void game_purge_cache(Game *g)
{   /* orig: asset_Release reference counts (1010:...) - free what no slot holds any more */
    int i, n = 0;
    for (i = 0; i < g->cache.nfiles; i++) {
        if (stage_uses(&g->stage, g->cache.files[i].data)) g->cache.files[n++] = g->cache.files[i];
        else free(g->cache.files[i].data);
    }
    g->cache.nfiles = n;
}

int game_jump_to_take(Game *g, const char *name)
{   /* orig: 1010:1c8c take_JumpToTake; 1010:3afe take_LoadTake: a missing take plays "MIA" ("Missing Take") */
    char base[16];
    const char *dot;
    size_t n;
    {   /* UI +0xa4 (1008:c2d6): the first take of the CREDITS node arms the quit, the next one quits */
        const char *s2 = (g->vm.currentNode >= 0 && g->vm.currentNode < g->vm.nodeCount) ? g->vm.nodes[g->vm.currentNode].s2 : NULL;
        if (s2 && izzy_stricmp(s2, "CREDITS") == 0) {
            if (g->creditsRunning) {
                wave_stop(&g->wave, -1);
                game_pause(g);
                g->quitRequested = 1;                         /* PostMessage(0x401) */
                return 1;
            }
            g->creditsRunning = 1;
        }
    }
    g->queued = 0;
    g->more = 0;
    dot = strrchr(name, '.');
    n = dot ? (size_t)(dot - name) : strlen(name);
    if (n > 12) n = 12;
    memcpy(base, name, n); base[n] = 0;
    strncpy(g->takeName, base, sizeof g->takeName - 1);
    if (g->haveScene) { scene_close(&g->scene); g->haveScene = 0; }
    game_purge_cache(g);
    if (scene_open(&g->scene, &g->stage, &g->vm, &g->dir, g->dat, base) != 0) {
        g->takesMissing++;
        if (scene_open(&g->scene, &g->stage, &g->vm, &g->dir, g->dat, "MIA") != 0) {
            g->takeMode = 0; g->more = 1;                     /* take_LoadTake status 6 */
            return 0;
        }
    }
    g->haveScene = 1;
    g->takeMode = 1;
    /* orig: 1010:1290 take_SetMusicMode(1) once the take's files are in (immediately here): default view, re-sync armed */
    take_SetDefaultView(&g->stage);
    g->musicPending = 1;
    g->loadState = 5;
    g->takesStarted++;
    return 1;
}

static int game_execute_next_vep_cmnd(Game *g);

static int game_process_step(Game *g)
{   /* orig: 1010:2486 game_ProcessStep */
    int r = 1;
    if (g->loadState == 5) {                                 /* first step of a loaded take */
        g->more = 0;
        g->takeClock = 0; g->takeLast = g->now;              /* ref_SetSecond */
        g->loadState = 2;
        return 1;
    }
    if (g->more) return 0;
    if (g->takeMode == 0) return game_execute_next_vep_cmnd(g);
    if (g->takeMode == 1) {
        if (!g->haveScene) return 0;
        g->takeClock += g->now - g->takeLast; g->takeLast = g->now;    /* ref_SwapSecond */
        if (g->playMode == 1 && vet_get_busy(&g->vm) == 0) return 1;
        if (!g->ui.active) { g->ui.active = 1; ui_set_panel(&g->ui, 5); }   /* 1010:12e4: the panel wakes with the take */
        r = scene_tick(&g->scene, g->takeClock);
        if (r <= 0) {                                         /* FF: take over (1010:12e4 tail) */
            vet_set_busy(&g->vm, 0, 0xd);
            g->more = 1;
            r = r < 0 ? 0 : 1;
        }
        return r;
    }
    return 1;
}

/* ------------------------------------------------------------------------------------------------ narration */

static int game_execute_next_vep_cmnd(Game *g)
{   /* orig: 1010:0f0c ExecuteNextVepCmnd - the picture (3 s) and the voice of a narration page */
    int32_t ms = g->now * 1000 / 60;
    if (g->queued & 1) {
        if (g->picture[0] == 0) { g->picState = 0; vet_set_busy(&g->vm, 0, 8); }
        else g->picState = 1;
    }
    if (g->picState == 1) {
        size_t len;
        uint8_t *bmp = game_read(g, g->picture, &len);
        if (!bmp) bmp = game_read(g, "MISSING.BMP", &len);
        if (bmp) {
            if (g->cache.nfiles < (int)(sizeof g->cache.files / sizeof g->cache.files[0])) {   /* keep it in the cache */
                SceneFile *f = &g->cache.files[g->cache.nfiles++];
                strncpy(f->name, g->picture, sizeof f->name - 1); f->data = bmp; f->len = len;
            }
            if (!g->ui.active) { g->ui.active = 1; ui_set_panel(&g->ui, 5); }
            take_ShowPicture(&g->stage, bmp);
            take_SetAnimRunning(&g->stage, 1);
            g->picState = 2;
            g->picStart = ms;
        }
    }
    if (g->picState == 2 && (uint32_t)(ms - g->picStart) > 3000) { g->picState = 0; vet_set_busy(&g->vm, 0, 8); }
    if (g->queued & 2) {
        if (g->voice[0] == 0) { g->voiceState = 0; vet_set_busy(&g->vm, 0, 4); }
        else g->voiceState = 1;
    }
    if (g->voiceState == 1) {
        size_t len;
        uint8_t *wav = game_read(g, g->voice, &len);
        if (wav) wave_play(&g->wave, 0, wav, (uint32_t)len, 8, (len > 0x18 && rd_i16(wav + 0x16) < 2) ? 1 : 0);
        free(wav);
        g->voiceState = 2;
    }
    if (g->voiceState == 2 && !wave_busy(&g->wave, 0)) {
        g->voiceState = 0; vet_set_busy(&g->vm, 0, 4);
    }
    if (g->voiceState == 0 && g->picState == 0) {
        g->more = 1;
        if (g->playMode == 1) vet_set_busy(&g->vm, 0, 0xc);
    }
    g->queued = 0;
    return 1;
}

static int game_queue_page(Game *g, const char *page)
{   /* orig: 1010:1eac, 1010:1dc8 (line i of the page) - one line per file: BMP -> picture, WAV -> voice, MID -> the MIDI player */
    int any = 0;
    const char *p = page;
    while (*p) {
        char line[64]; size_t n = strcspn(p, "\n");
        int t;
        if (n > sizeof line - 1) n = sizeof line - 1;
        memcpy(line, p, n); line[n] = 0;
        p += strcspn(p, "\n"); if (*p) p++;
        t = game_file_type(line);
        if (t == 7) {                                           /* MID: UI +0x20 (name, 2), then +0x24(6): narration music loops */
            game_midi(g, line, MIDI_CMD_PLAY);
            game_midi(g, NULL, MIDI_CMD_LOOP_ON);
        } else if (t == 1) {
            strncpy(g->picture, line, sizeof g->picture - 1);
            g->more = 0; g->queued |= 1; vet_set_busy(&g->vm, 1, 8); any = 1;
        } else if (t == 0) {
            strncpy(g->voice, line, sizeof g->voice - 1);
            g->more = 0; g->queued |= 2; vet_set_busy(&g->vm, 1, 4); any = 1;
        } else {
            g->more = 1;                                        /* "Unknown file type from vep" */
            return any;
        }
    }
    if (any && !(g->takeMode == 1 && !g->more)) g->takeMode = 0;
    return any;
}

/* VM callbacks (installed by 1010:2d1a take_Player_ctor). orig: 1010:1c26 is the body of cb_interrupt */
static void cb_interrupt(void *c, VetVM *vm, const char *s2)
{   /* orig: 1010:b8d6 -> 1010:1c26 - a new description interrupts the narration still playing */
    Game *g = c; (void)s2;
    g->ui.active = 0;                                     /* UI +0x190 */
    if (vet_get_busy(vm) & 1) {
        wave_stop(&g->wave, 0); wave_stop(&g->wave, 1);
    }
}
static int cb_jump_take(void *c, VetVM *vm, const char *s2)
{   /* orig: 1010:b8ee vepfn_JumpTake */
    vet_set_busy(vm, 0, 1);
    return game_jump_to_take((Game *)c, s2);
}
static int cb_narrate(void *c, VetVM *vm, const char *page, int first)
{   /* orig: 1010:b928 */
    Game *g = c;
    if (first) {
        wave_stop(&g->wave, -1);
        vet_set_busy(vm, 0, 0xd);
        take_Wait(&g->stage, 0);
    }
    return game_queue_page(g, page);
}
static int cb_music(void *c, VetVM *vm, const char *page, int first)
{   /* orig: 1010:b996 - a page holding only a MID */
    (void)vm; (void)first;
    return game_queue_page((Game *)c, page);
}

/* ------------------------------------------------------------------------------------------------ input */

static void hk_spot(void *c, int add, const TakeFields *f)
{   /* Spot (B3): add -> UI vtable +0x18 (1008:bc0a), else +0x1c (1008:bcbc); Clear removes all */
    Game *g = c;
    if (add) {
        int16_t xy[8]; int k;
        static const int off[8] = { TF_44, TF_S0, TF_S2, TF_S4, TF_S6, TF_4E, TF_50, TF_52 };
        for (k = 0; k < 8; k++) xy[k] = take_field(f, off[k]);
        ui_spot_add(&g->ui, take_field(f, TF_ARG1), take_field(f, TF_ARG2HI), xy);
    } else ui_spot_remove(&g->ui, take_field(f, TF_ARG1));
}

static void hk_sfx(void *c, int id, const char *file, int volume)
{   /* Sfx (A2): register the sound for channel id (1010:12e4 case A2; sfx_Register) */
    Game *g = c;
    size_t len; uint8_t *d;
    if (id < 1 || id > 16) return;
    d = game_read(g, file, &len);
    free(g->sfx[id].data);
    g->sfx[id].data = d; g->sfx[id].len = d ? len : 0; g->sfx[id].volume = volume;
}

static void hk_audio(void *c, int channel, const char *file, int volume, unsigned flags)
{   /* Audio (A1), orig: 1010:12e4: channels 1..3 are wave streams, higher ones MIDI */
    Game *g = c;
    size_t len; uint8_t *d;
    if (channel >= 1 && channel <= 3) {
        unsigned mode;
        if (!file || !*file) { wave_stop(&g->wave, channel - 1); return; }
        d = game_read(g, file, &len);
        if (!d) return;
        if (flags & 2) mode = 6;                                   /* looping stereo */
        else mode = ((flags & 1) ? 8 : 0) | ((flags & 4) ? 2 : 1); /* 8 = queue the part, 1 = mono */
        wave_play(&g->wave, channel - 1, d, (uint32_t)len, volume, mode);
        free(d);
    } else if (file && *file) {                                     /* UI +0x20 (name, 2); flag 2 -> +0x24(6) loop */
        game_midi(g, file, MIDI_CMD_PLAY);
        if (flags & 2) game_midi(g, NULL, MIDI_CMD_LOOP_ON);
    }
}

void game_audio_mix(Game *g, int16_t *out, int frames)
{   /* game_Pause -> wave_Pause: the waveOut device stops, the channels keep their place */
    if (g->paused) { memset(out, 0, sizeof(int16_t) * 2 * (size_t)frames); return; }
    wave_mix(&g->wave, out, frames);
}

/* ------------------------------------------------------------------------------------------------ MIDI */

static void midi_host(Game *g, int op, const char *name, const uint8_t *data, size_t len)
{
    if (g->audio.midi) g->audio.midi(g->audio.ctx, op, name, data, len);
}

void game_midi(Game *g, const char *name, int cmd)
{   /* orig: 1008:9358 ui_MidiOpen + 1008:8e34 ui_MidiCommand. The original first asks MCI for a sequencer
     * ("sysinfo sequencer quantity wait", DS:0292); here the host decides. */
    if (name && cmd == MIDI_CMD_PLAY) { strncpy(g->midiNext, name, sizeof g->midiNext - 1); g->midiNext[sizeof g->midiNext - 1] = 0; }
    if (!g->musicOn) cmd = MIDI_CMD_STOP;                      /* Game +0x32 == 0: everything stops the music */
    else if (cmd == MIDI_CMD_PLAY) {                           /* the special names */
        if (izzy_stricmp(g->midiNext, "OFF.MID") == 0) cmd = MIDI_CMD_STOP;
        else if (izzy_stricmp(g->midiNext, "STOP.MID") == 0) cmd = MIDI_CMD_PAUSE;
        else if (izzy_stricmp(g->midiNext, "GO.MID") == 0) cmd = MIDI_CMD_RESUME;
        if (cmd != MIDI_CMD_PLAY) g->midiNext[0] = 0;
    }
    switch (cmd) {
    case MIDI_CMD_POLL:                                        /* looping: "status music mode" == stopped -> play from 0 (the host loops) */
        break;
    case MIDI_CMD_PLAY:
        if (!g->midiNext[0]) break;
        if (g->midiOpen && izzy_stricmp(g->midiNext, g->midiFile) == 0) {   /* the same file: resume if paused */
            if (g->midiPaused) { midi_host(g, GAME_MIDI_RESUME, g->midiFile, NULL, 0); g->midiPaused = 0; }
            g->midiNext[0] = 0;
            break;
        }
        if (g->midiOpen) midi_host(g, GAME_MIDI_STOP, g->midiFile, NULL, 0);
        g->midiOpen = g->midiLoop = g->midiPaused = 0;
        {   /* the .MID files are loose in the game folder: MCI opens "<dir>\NAME.MID" (1010:3152 builds the path);
             * with DS:0276 == 0 a file in IZZYCD1.DAT is used */
            size_t len = 0; uint8_t *d = NULL;
            char p[700]; FILE *mf;
            sprintf(p, "%s/%s", g->gameDir, g->midiNext);
            mf = fopen(p, "rb");
            if (mf) {
                long n; fseek(mf, 0, SEEK_END); n = ftell(mf); fseek(mf, 0, SEEK_SET);
                if (n > 0 && (d = (uint8_t *)malloc((size_t)n)) != NULL && fread(d, 1, (size_t)n, mf) != (size_t)n) { free(d); d = NULL; }
                len = n > 0 ? (size_t)n : 0;
                fclose(mf);
            }
            if (!d) d = game_read(g, g->midiNext, &len);
            if (d) {
                strcpy(g->midiFile, g->midiNext);
                midi_host(g, GAME_MIDI_PLAY, g->midiFile, d, len);
                g->midiOpen = 1;
                free(d);
            }
        }
        g->midiNext[0] = 0;
        break;
    case MIDI_CMD_STOP:
        if (g->midiOpen) {
            midi_host(g, GAME_MIDI_STOP, g->midiFile, NULL, 0);
            g->midiFile[0] = 0; g->midiPaused = 0; g->midiOpen = 0;
        }
        break;
    case MIDI_CMD_PAUSE:
        if (g->midiOpen && !g->midiPaused) { midi_host(g, GAME_MIDI_PAUSE, g->midiFile, NULL, 0); g->midiPaused = 1; }
        break;
    case MIDI_CMD_RESUME:
        if (g->midiOpen && g->midiPaused) { midi_host(g, GAME_MIDI_RESUME, g->midiFile, NULL, 0); g->midiPaused = 0; }
        break;
    case MIDI_CMD_LOOP_ON:
        g->midiLoop = 1; if (g->midiOpen) midi_host(g, GAME_MIDI_LOOP_ON, g->midiFile, NULL, 0);
        break;
    case MIDI_CMD_LOOP_OFF:
        g->midiLoop = 0; if (g->midiOpen) midi_host(g, GAME_MIDI_LOOP_OFF, g->midiFile, NULL, 0);
        break;
    }
}

void game_pause(Game *g)
{   /* orig: 1008:5e14 game_Pause */
    g->paused = 1;
    stage_SetRunning(&g->stage, 0);
    game_midi(g, NULL, MIDI_CMD_PAUSE);
}

void game_resume(Game *g)
{   /* orig: 1008:5dac timer_Resume */
    g->paused = 0;
    stage_SetRunning(&g->stage, 1);
    game_midi(g, NULL, MIDI_CMD_RESUME);
    g->rebase = 1;
}

void game_new_game(Game *g)
{   /* orig: MAINWNDPROC case 0x65 after the prompts: vet_Restart, UI +0xd4 (1008:6e14), UI +0x5a / +0xc6 / +0x18e = 0,
     * UI +0x44 SetDefaultControls(0), UI +0x48 SetControls(0) */
    vet_restart(&g->vm);
    g->creditsRunning = 0;
    g->ui.u46a = 0; g->ui.u4e = 0; g->ui.ds[0x282] = 0;           /* 1008:6e14 */
    g->rules.ui.controlPressed = 0;
    g->ui.editCur = 0;
    ui_set_default_controls(&g->ui, 0);
    ui_set_controls(&g->ui, 0);
}

static void hk_avi(void *c, const TakeFields *f)
{   /* Avi (B7). orig: 1008:7bae, 1010:821a, 1010:7c88 - pause, open "<dir>\NAME.AVI" with MCI, play in the
     * rectangle; busy |= 2 until it ends. With no host player it behaves like a failed MCI open: nothing. */
    Game *g = c;
    char path[700];
    if (g->aviPlaying || !g->audio.playAvi) return;
    sprintf(path, "%s/%s", g->gameDir, take_field_str(f, TF_S0));
    if (g->audio.playAvi(g->audio.ctx, path, take_field(f, TF_ARG1), take_field(f, TF_ARG2),
                         take_field(f, TF_ARG2HI), take_field(f, TF_44))) {
        vet_set_busy(&g->vm, 1, 2);
        g->aviPlaying = 1;
    }
}

static void w16f(FILE *f, int v) { fputc(v & 0xff, f); fputc((v >> 8) & 0xff, f); }
static int r16f(FILE *f) { int a = fgetc(f), b = fgetc(f); return (a == EOF || b == EOF) ? 0 : (int16_t)(a | (b << 8)); }

int game_save(Game *g, FILE *f)
{   /* the VM block, then UI +0xcc (1008:7290) */
    static VetSaveExtras x;
    char names[SAVE_PLAYERS][32];
    int i;
    for (i = 0; i < SAVE_PLAYERS; i++) {
        int n = g->rules.ui.nameLen[i];
        if (n < 0 || n > 31) n = 0;
        memcpy(names[i], g->ui.ds + 0x1ff6 + 0x20 * i, 32); names[i][n] = 0;
    }
    if (!vet_save_game(&g->vm, &x, (const char (*)[32])names, f)) return 0;
    w16f(f, g->rules.ui.hotspotsEnabled); w16f(f, g->ui.mask188); w16f(f, g->ui.mask186);
    w16f(f, g->ui.panel); w16f(f, g->ui.u46a); w16f(f, g->ui.u4e);
    fwrite(g->ui.ds + 0x282, 1, 15, f);
    ui_scores_save(&g->ui);                                      /* UI +0xc8 */
    return ferror(f) ? 0 : 1;
}

int game_load(Game *g, FILE *f)
{   /* MAINWNDPROC Open: reset the edit state, vet_LoadState, UI +0xd4 (1008:6e14), UI +0xd0 (1008:7334) */
    static VetSaveExtras x;
    char names[SAVE_PLAYERS][32];
    int i, desc = 0, mask;
    g->ui.editWant = g->ui.editCur = 0;
    g->creditsRunning = 0;                                       /* not in the original (UI +0x52 stays set): a click would quit */
    if (!vet_load_game(&g->vm, &x, names, f, &desc)) return 0;
    for (i = 0; i < SAVE_PLAYERS; i++) {
        size_t n = strlen(names[i]);
        memset(g->ui.ds + 0x1ff6 + 0x20 * i, 0, 32);
        memcpy(g->ui.ds + 0x1ff6 + 0x20 * i, names[i], n);
        g->rules.ui.nameLen[i] = (int16_t)n;
    }
    g->ui.u46a = 0; g->ui.u4e = 0; g->ui.ds[0x282] = 0;           /* 1008:6e14 */
    g->rules.ui.controlPressed = 0;
    (void)r16f(f);                                               /* hotspots (read and dropped) */
    mask = r16f(f); ui_set_default_controls(&g->ui, (unsigned)mask);
    (void)r16f(f); (void)r16f(f);                                /* mask186, panel (dropped) */
    g->ui.u46a = (int16_t)r16f(f); g->ui.u4e = (int16_t)r16f(f);
    if (fread(g->ui.ds + 0x282, 1, 15, f) != 15) return 0;
    ui_update_hud(&g->ui, 1);
    return 1;
}

void game_avi_finished(Game *g)
{   /* orig: 1008:7ea6, 1008:7b42, 1008:7f4a, 1008:7f9e - close the device, clear busy bit 2, resume the wave player */
    if (!g->aviPlaying) return;
    g->aviPlaying = 0;
    vet_set_busy(&g->vm, 0, 2);
}

static void hk_sync(void *c, int32_t time)
{   /* orig: 1010:87ba ref_SetFirst(ref154, statement time) - the first channel-1 Audio / Show re-bases the take clock */
    Game *g = c;
    if (g->musicPending) { g->takeClock = time; g->musicPending = 0; }
}

static void hk_done(void *c) { vet_set_busy(&((Game *)c)->vm, 0, 0xd); }   /* Done (A3) */

static int game_try_skip_avi(Game *g)
{   /* orig: 1008:76b6 (UI +0xe0) - an AVI is playing, no modal (+0x58) and skipping allowed (+0xc == 0): UI +0xb0 stops it */
    if (g->aviPlaying && !g->noSkipAvi) {
        if (g->audio.stopAvi) g->audio.stopAvi(g->audio.ctx);
        return 1;
    }
    return 0;
}

int game_click(Game *g, int x, int y)
{   /* orig: 1008:75a2 (button down: during an AVI that may not be skipped nothing happens, else UI +0xe0) and
     * 1008:94a0 game_HandleInput; a hotspot plays its channel's sound (1010:0e54 take_IsChannelReady) */
    int r;
    if (g->aviPlaying && g->noSkipAvi) return 0;
    if (game_try_skip_avi(g)) return 0;
    if (g->creditsRunning) { g->quitRequested = 1; return 0; }  /* +0x52: a click during the credits quits (0x401) */
    r = ui_click(&g->ui, &g->stage, x, y);
    if (r < 0 && -r <= 16 && g->sfx[-r].data)                 /* channel 2, mono, the registered volume - 1 */
        wave_play(&g->wave, 2, g->sfx[-r].data, (uint32_t)g->sfx[-r].len, g->sfx[-r].volume - 1, 1);
    return r;
}

void game_mouse_move(Game *g, int x, int y)
{   /* orig: 1008:7a60 ui_SetCursor - entering the top 20 rows tries to skip the AVI once */
    if (y < 20) { if (!g->aviSkipped) { g->aviSkipped = 1; game_try_skip_avi(g); } }
    else g->aviSkipped = 0;
    ui_mouse_move(&g->ui, &g->stage, x, y);
}

static void hk_set_panel(void *c, int panel) { ui_set_panel(&((Game *)c)->ui, panel); }
static void hk_set_controls(void *c, int mask) { ui_set_controls(&((Game *)c)->ui, (unsigned)mask); }
static void hk_set_default_controls(void *c, int mask) { ui_set_default_controls(&((Game *)c)->ui, (unsigned)mask); }

void game_char(Game *g, int ch) { ui_char(&g->ui, ch); }

/* ------------------------------------------------------------------------------------------------ the game */

/* ------------------------------------------------------------------------------------------------ script fixes */

static int fix_last_statement(VetVM *vm, const char *nodeName, const uint8_t *expect, int expectLen,
                              const uint8_t *with, int withLen, int keepOld)
{   /* replace (keepOld = 0) or insert before (keepOld = 1) the last statement of a node's LOOP block, if it is `expect` */
    int node = vet_find(vm, nodeName), starts[64], n, at;
    const VetCode *c;
    if (node < 0 || vm->nodes[node].type != 1) return 0;
    c = &vm->nodes[node].code2;
    n = vet_statements(c, starts, 64);
    if (n < 1 || n > 64) return 0;
    at = starts[n - 1];
    if (c->len - at != expectLen || memcmp(c->data + at, expect, (size_t)expectLen) != 0) return 0;
    return vet_replace_code(vm, node, 2, at, keepOld ? 0 : expectLen, with, withLen);
}

int game_fix_script(Game *g)
{   /* Not in the original. IZZY.VET never plays Izzy's bronze-medal announcement: take SIZ00013 (DIZ00013.WAV,
     * MUPOWER.MID) and its node exist, but nothing goes there - gold and silver end with GOTO SIZ00011 / SIZ00012
     * (or GOSUB after a competition), bronze with RETURN. These two edits give bronze the same ending.
     * Each applies only when the bytes are exactly the shipped ones. Returns how many were applied. */
    VetVM *vm = &g->vm;
    int siz13 = vet_find(vm, "SIZ00013"), eot = vet_find(vm, "END_OF_TURN"), done = 0;
    uint8_t ret[4] = { 0x81, 0x40, 0x00, 0x88 };                              /* RETURN */
    uint8_t go13[7] = { 0x81, 0x12, 0x00, 0x86, 0, 0, 0x88 };                 /* GOTO SIZ00013 */
    uint8_t goEot[7] = { 0x81, 0x12, 0x00, 0x86, 0, 0, 0x88 };                /* GOTO END_OF_TURN */
    uint8_t sub13[7] = { 0x81, 0x22, 0x00, 0x86, 0, 0, 0x88 };                /* GOSUB SIZ00013 */
    if (siz13 < 0 || eot < 0) return 0;
    go13[4] = sub13[4] = (uint8_t)siz13; go13[5] = sub13[5] = (uint8_t)(siz13 >> 8);
    goEot[4] = (uint8_t)eot; goEot[5] = (uint8_t)(eot >> 8);
    /* a bronze found on the map: ACCEPT_BRONZE ... RETURN  ->  ... GOTO SIZ00013 (which RETURNs to ACCEPT_YES) */
    done += fix_last_statement(vm, "ACCEPT_BRONZE", ret, 4, go13, 7, 0);
    /* a bronze from Lanse's competition: ... GOTO END_OF_TURN  ->  ... GOSUB SIZ00013, GOTO END_OF_TURN */
    done += fix_last_statement(vm, "LANSE_COMP_BRONZE", goEot, 7, sub13, 7, 1);
    return done;
}

int game_open(Game *g, const char *dir, unsigned seed)
{
    char p[1024];
    memset(g, 0, sizeof *g);
    strncpy(g->gameDir, dir, sizeof g->gameDir - 1);
    sprintf(p, "%s/IZZY.DIR", dir);
    if (dat_dir_load(&g->dir, p) != 0) return -1;
    sprintf(p, "%s/IZZYCD1.DAT", dir);
    g->dat = fopen(p, "rb");
    if (!g->dat) return -1;
    sprintf(p, "%s/IZZY.VET", dir);
    if (vet_load(&g->vm, p) != 0) return -1;
    g->scriptFixes = game_fix_script(g);
    stage_init(&g->stage, &g->screen);
    g->scene.cache = &g->cache;
    izzy_rules_init(&g->rules, &g->vm);
    sprintf(p, "%s/IZZY.EXE", dir);
    if (res_open(&g->exe, p) == 0) {
        /* the data segment image (NE segment 7, the DGROUP) - its strings and tables back the control texts */
        size_t ne = rd_u32(g->exe.exe + 0x3c), segtab = ne + (uint16_t)rd_i16(g->exe.exe + ne + 0x22);
        int shift = (uint16_t)rd_i16(g->exe.exe + ne + 0x32), dgrp = (uint16_t)rd_i16(g->exe.exe + ne + 0x0e);
        size_t e = segtab + (size_t)(dgrp - 1) * 8, off = (size_t)(uint16_t)rd_i16(g->exe.exe + e) << shift;
        size_t len = (uint16_t)rd_i16(g->exe.exe + e + 2);
        ui_init(&g->ui, &g->rules.ui, &g->stage, &g->vm, &g->exe, off + len <= g->exe.len ? g->exe.exe + off : NULL, len);
    } else ui_init(&g->ui, &g->rules.ui, &g->stage, &g->vm, NULL, NULL, 0);
    wave_init(&g->wave, rd_i16(g->ui.ds + 0x5be), rd_i16(g->ui.ds + 0x5c0), 0);   /* DS:05be / 05c0 */
    sprintf(g->iniPath, "%s/izzy.ini", dir);
    g->ui.iniPath = g->iniPath;
    ui_scores_load(&g->ui);
    g->rules.ui.ctx = g;
    g->rules.ui.setPanel = hk_set_panel;
    g->rules.ui.setControls = hk_set_controls;
    g->rules.ui.setDefaultControls = hk_set_default_controls;
    g->scene.hooks.ctx = g; g->scene.hooks.spot = hk_spot; g->scene.hooks.sfx = hk_sfx; g->scene.hooks.done = hk_done; g->scene.hooks.audio = hk_audio; g->scene.hooks.avi = hk_avi; g->scene.hooks.sync = hk_sync;
    g->vm.hookCtx = g;
    g->vm.onInterrupt = cb_interrupt;
    g->vm.onJumpTake = cb_jump_take;
    g->vm.onNarrate = cb_narrate;
    g->vm.onMusic = cb_music;
    g->musicOn = 1;                                             /* the izzy.ini defaults (app_apply_settings sets them) */
    g->noSkipAvi = 1;
    g->playMode = 1;                                            /* take_Player_ctor: +0x5c = 1, +0x5d = 0 */
    g->takeMode = 0;
    g->more = 1;
    vet_new_game(&g->vm, seed);
    return 0;
}

void game_close(Game *g)
{
    if (g->haveScene) scene_close(&g->scene);
    { int i; for (i = 0; i < g->cache.nfiles; i++) free(g->cache.files[i].data); g->cache.nfiles = 0;
      for (i = 0; i < 17; i++) free(g->sfx[i].data); }
    wave_shutdown(&g->wave);
    res_close(&g->exe);
    vet_free(&g->vm);
    if (g->dat) fclose(g->dat);
    dat_dir_free(&g->dir);
}

void game_idle(Game *g, int32_t now)
{   /* orig: 1008:5bfc, 1018:0f3c, 1018:0f88, 1018:0fd4, 1018:1020 - game_Idle (and the VM callback setters used in game_open);
     * the asset-loading and MIDI pumps it also calls are not part of this port; the wave mix pass runs in game_audio_mix */
    int32_t host = now;
    if (host / 10 != g->uiTickAt) {                            /* the UI tick (+0x50) runs every 167 ms, paused or not */
        g->uiTickAt = host / 10;
        ui_tick(&g->ui);
        game_midi(g, NULL, MIDI_CMD_POLL);                     /* 1008:9614 */
    }
    if (g->rebase) { g->clockBase = host - g->now; g->rebase = 0; }
    if (g->paused) { g->idleParity = 0; return; }             /* +0x48: only the stage redraw (1008:54fc) */
    now = host - g->clockBase;                                 /* timer_Update */
    g->now = now;
    game_process_step(g);
    if (g->idleParity == 0) { vet_step(&g->vm, (uint32_t)now, 6); g->idleParity = 1; }
    else { stage_FrameUpdate(&g->stage, now); g->idleParity = 0; }
}
