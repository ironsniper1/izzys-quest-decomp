/*
 * app.c - the application shell (see app.h).
 */
#include "app.h"
#include "config.h"
#include "izzy_common.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ------------------------------------------------------------------------------------------------ strings */

static const char *const k_strings[] = {   /* STRINGTABLE 0x1b59.. (blocks 0x1b6 / 0x1b7) */
    "Do you really want to quit?",
    "Do you want to save your game?",
    "AVI video support not found.\nPlease install Pagemaster again.",
    "The AVI version installed on your system is outdated.\nPlease install Pagemaster again.",
    "WAV audio support not found.\nCheck your sound card installation.",
    "Unable to access WaveMapper audio support.\nCheck your sound card installation.",
    "Your audio card or drivers do not support 16 bit stereo sound.",
    "System is not in 256 color mode.\nPlease check your Windows setup.",
    "You're the new champion!\nPlease enter your name in the high score list.",
    "An error occurred while saving your file.\nCheck the disk and try again.",
    "Unable to save file.\nCheck the disk and try again.",
    "An error occurred while opening your file.\nCheck the disk and try again.",
    "Unable to open file.",
    "Do you really want to start over?",
    "Unable to run the StoryGame Engine..\nTry closing some other applications.",
    "Unable to find your CD-ROM drive.\nCheck your CD-ROM Installation Manual.",
    "Please put the Izzy's Adventure CD in the CD-ROM drive.",
    "Please close the CD-ROM drive door.\nTo exit press CANCEL.",
    "Please put the Izzy's Adventure CD in the CD-ROM drive.",
    "Please put the Izzy's Adventure CD in the CD-ROM drive.",
    "Please type your name in the highlighted box."
};

const char *app_string(int id)
{   /* orig: 1008:5bce app_LoadString (LoadString into a buffer of the Game) */
    if (id < APP_STR_QUIT || id > APP_STR_TYPE_NAME) return NULL;
    return k_strings[id - APP_STR_QUIT];
}

/* ------------------------------------------------------------------------------------------------ settings */

static int ini_int(const char *ini, const char *section, const char *key, const char *def)
{   /* GetPrivateProfileString + atoi (1000:3848) */
    char buf[16];
    ini_get(ini, section, key, def, buf, sizeof buf);
    return atoi(buf);
}

void app_load_settings(AppSettings *s, const char *ini)
{
    char buf[16];
    s->volume = ini_int(ini, "OPTIONS", "VOLUME", "0");           /* 1008:1d2c (app_InitInstance) */
    if (s->volume != -2 && s->volume != -1) s->volume = 0;
    s->music = ini_int(ini, "OPTIONS", "MUSIC", "1");
    s->intro = ini_int(ini, "OPTIONS", "INTRO", "1");             /* ui_ctor */
    ini_get(ini, "Options", "Override8Bit", "FALSE", buf, sizeof buf);   /* app_LoadSettings: _fstricmp with "true" */
    s->override8Bit = izzy_stricmp(buf, "true") == 0;
}

void app_save_settings(const AppSettings *s, const char *ini)
{   /* WM_CLOSE: itoa (1000:7ff0) + WritePrivateProfileString */
    char buf[16];
    sprintf(buf, "%d", s->volume); ini_set(ini, "OPTIONS", "VOLUME", buf);
    sprintf(buf, "%d", s->music);  ini_set(ini, "OPTIONS", "MUSIC", buf);
}

void app_apply_settings(Game *g, const AppSettings *s)
{
    g->wave.masterVolume = s->volume;                             /* Game +0x30 */
    g->musicOn = s->music != 0;                                   /* Game +0x32 */
    g->noSkipAvi = s->intro;                                      /* UI +0xc */
    g->override8Bit = s->override8Bit;                            /* Game +0x34 */
}

static void check(App *a, int cmd, int on) { if (a->host.check_menu) a->host.check_menu(a->host.ctx, cmd, on); }

static void show_volume(App *a)
{
    check(a, APP_CMD_VOLUME_HIGH, a->settings.volume == 0);
    check(a, APP_CMD_VOLUME_MED, a->settings.volume == -1);
    check(a, APP_CMD_VOLUME_LOW, a->settings.volume == -2);
}

/* ------------------------------------------------------------------------------------------------ open / close */

int app_open(App *a, const char *gameDir, unsigned seed)
{   /* app_InitInstance: the window, the menu checks from [OPTIONS], then the engine (app_LoadSettings) */
    AppHost host = a->host;
    memset(a, 0, sizeof *a);
    a->host = host;
    if (game_open(&a->game, gameDir, seed) != 0) return -1;
    app_load_settings(&a->settings, a->game.iniPath);
    app_apply_settings(&a->game, &a->settings);
    show_volume(a);
    check(a, APP_CMD_MUSIC, a->settings.music != 0);
    return 0;
}

void app_close(App *a) { game_close(&a->game); }

static int ask(App *a, int id, int style)
{
    if (!a->host.message) return style == APP_MB_YESNO || style == APP_MB_YESNO_WARN ? APP_ID_NO : APP_ID_CANCEL;
    return a->host.message(a->host.ctx, id, app_string(id), style);
}

/* ------------------------------------------------------------------------------------------------ save / load */

int app_save_to(App *a, const char *path)
{   /* ofstream (1000:2868, mode 0x82 binary|out); vet_SaveGame + UI +0xcc */
    FILE *f = fopen(path, "wb");
    int ok;
    if (!f) return 0;
    ok = game_save(&a->game, f);
    if (fclose(f) != 0) ok = 0;
    return ok;
}

static int load_checked(App *a, FILE *f)
{   /* Not in the original: vet_LoadState writes into the running game as it reads, so a damaged file left a
     * half-loaded game behind after "An error occurred while opening your file". Read it into a scratch game
     * first; only a file that loads completely is then loaded into the real one. */
    static Game probe;
    int ok = 0;
    long start = ftell(f);
    if (game_open(&probe, a->game.gameDir, 1) == 0) {
        probe.ui.iniPath = a->game.ui.iniPath;
        ok = game_load(&probe, f);
        game_close(&probe);
    }
    if (!ok || fseek(f, start, SEEK_SET) != 0) return 0;
    a->closed = 0;
    return game_load(&a->game, f);
}

int app_load_from(App *a, const char *path)
{   /* ifstream (1000:23fe, mode 0xa1); the UI resets, vet_LoadState, UI +0xd4 / +0xd0 */
    FILE *f = fopen(path, "rb");
    int ok;
    if (!f) return 0;
    ok = load_checked(a, f);
    fclose(f);
    return ok;
}

static int choose(App *a, int save)
{   /* GetSaveFileName / GetOpenFileName with "*.SGE" (1008:387e), flags 2 (overwrite prompt) / 0x1800 (must exist).
     * With no extension typed, ".SGE" is appended (strchr '.', 1000:08ce). */
    a->savePath[0] = 0;
    if (!a->host.choose_file || !a->host.choose_file(a->host.ctx, save, a->savePath, sizeof a->savePath - 5)) return 0;
    if (save && !strchr(a->savePath, '.')) strcat(a->savePath, ".SGE");
    return 1;
}

static void save_loop(App *a)
{   /* "Do you want to save your game?" -> save until it works, the dialog is cancelled or Cancel is pressed */
    int done;
    do {
        done = 1;
        if (!choose(a, 1)) break;
        {
            FILE *f = fopen(a->savePath, "wb");
            if (!f) { ask(a, APP_STR_SAVE_OPEN, APP_MB_OK); continue; }
            if (!game_save(&a->game, f) | (fclose(f) != 0))
                if (ask(a, APP_STR_SAVE_ERROR, APP_MB_RETRYCANCEL) == APP_ID_RETRY) done = 0;
        }
    } while (!done);
    a->game.rules.ui.saveGameOk = 0;
}

static void offer_save(App *a)
{
    if (a->game.rules.ui.saveGameOk && ask(a, APP_STR_SAVE_FIRST, APP_MB_YESNO) == APP_ID_YES) save_loop(a);
}

/* ------------------------------------------------------------------------------------------------ commands */

int app_command(App *a, int cmd)
{   /* orig: MAINWNDPROC WM_COMMAND (1008:0ad1 switch) */
    Game *g = &a->game;
    switch (cmd) {
    case APP_CMD_NEW_GAME:
        game_pause(g);
        if (ask(a, APP_STR_START_OVER, APP_MB_YESNO) != APP_ID_NO) {
            a->closed = 0;
            offer_save(a);
            game_resume(g);
            game_new_game(g);
        } else game_resume(g);
        return 1;
    case APP_CMD_SAVE_GAME:
        game_pause(g);
        if (choose(a, 1)) {
            FILE *f = fopen(a->savePath, "wb");
            if (!f) ask(a, APP_STR_SAVE_OPEN, APP_MB_OK);
            else {
                int ok = game_save(g, f);
                if (fclose(f) != 0) ok = 0;
                if (!ok) ask(a, APP_STR_SAVE_ERROR, 0);
                g->rules.ui.saveGameOk = 0;                          /* UI +0x192 = 0 */
            }
        }
        game_resume(g);
        return 1;
    case APP_CMD_LOAD_GAME:
        game_pause(g);
        offer_save(a);
        if (choose(a, 0)) {
            FILE *f = fopen(a->savePath, "rb");
            if (!f) ask(a, APP_STR_LOAD_OPEN, APP_MB_OK);
            else {
                if (!load_checked(a, f)) ask(a, APP_STR_LOAD_ERROR, 0);   /* the current game is left as it was */
                else g->rules.ui.saveGameOk = 0;
                fclose(f);
            }
        }
        game_resume(g);
        return 1;
    case APP_CMD_EXIT:
        app_request_quit(a);                                         /* PostMessage(WM_CLOSE) */
        return 1;
    case APP_CMD_ABOUT:
        if (a->host.about) a->host.about(a->host.ctx);               /* DialogBox 0x67, ABOUTDLG */
        return 1;
    case APP_CMD_VOLUME_LOW: case APP_CMD_VOLUME_MED: case APP_CMD_VOLUME_HIGH:
        a->settings.volume = cmd == APP_CMD_VOLUME_LOW ? -2 : cmd == APP_CMD_VOLUME_MED ? -1 : 0;
        show_volume(a);
        g->wave.masterVolume = a->settings.volume;                  /* Game +0x30 */
        return 1;
    case APP_CMD_MUSIC:
        a->settings.music = !a->settings.music;
        check(a, APP_CMD_MUSIC, a->settings.music);
        g->musicOn = a->settings.music;                             /* Game +0x32: the next MIDI tick stops it */
        return 1;
    }
    return 0;
}

int app_request_quit(App *a)
{   /* WM_CLOSE (1008:0787) */
    Game *g = &a->game;
    if (a->closed) { if (a->host.quit) a->host.quit(a->host.ctx); return 1; }
    if (ask(a, APP_STR_QUIT, APP_MB_YESNO_WARN) != APP_ID_YES) return 0;
    if (g->aviPlaying && g->audio.stopAvi) g->audio.stopAvi(g->audio.ctx);   /* UI +0xb0 */
    offer_save(a);
    /* orig: 1008:76f0 (UI +0xd8): close the open panels, pause, stop the MIDI, remember the node (UI +0x496) and run
     * the CREDITS node; UI +0x50 = 1; resume. The window stays until the credits post 0x401 (game.quitRequested). */
    game_pause(g);
    game_midi(g, NULL, MIDI_CMD_STOP);
    vet_jump_to(&g->vm, "CREDITS");
    game_resume(g);
    app_save_settings(&a->settings, g->iniPath);
    a->closed = 1;                                                  /* a second WM_CLOSE closes at once */
    return 1;
}

int app_idle(App *a, int32_t now)
{
    game_idle(&a->game, now);
    if (a->game.quitRequested) {                                    /* WM 0x401: DestroyWindow */
        if (a->host.quit) a->host.quit(a->host.ctx);
        return 0;
    }
    return 1;
}
