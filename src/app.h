/*
 * app.h - the application shell around the Game: izzy.ini options, the main menu commands, quitting.
 *
 * orig: MAINWNDPROC 1008:0446 (WM_COMMAND / WM_CLOSE), app_InitInstance 1008:1a20 (the menu check marks from
 * [OPTIONS]), app_LoadSettings 1008:574e ([Options] Override8Bit), ui_ctor 1008:5fce ([OPTIONS] INTRO), and the
 * string table 0x1b59..0x1b6d (app_LoadString 1008:5bce).
 *
 * The Windows dialogs (MessageBox, GetOpenFileName / GetSaveFileName, the About box) are host callbacks.
 */
#ifndef IZZY_APP_H
#define IZZY_APP_H

#include "game.h"

/* the menu resource (MENU 0x7c): Game / Sound / About */
enum {
    APP_CMD_NEW_GAME   = 0x65,  /* &New Game */
    APP_CMD_SAVE_GAME  = 0x67,  /* &Save Game */
    APP_CMD_LOAD_GAME  = 0x68,  /* &Load Game */
    APP_CMD_EXIT       = 0x6a,  /* E&xit (posts WM_CLOSE) */
    APP_CMD_ABOUT      = 0x6b,  /* &About (dialog 0x67) */
    APP_CMD_VOLUME_LOW = 0x6d,  /* Volume Low    -> VOLUME = -2 */
    APP_CMD_VOLUME_MED = 0x6e,  /* Volume Medium -> VOLUME = -1 */
    APP_CMD_VOLUME_HIGH= 0x6f,  /* Volume High   -> VOLUME = 0 */
    APP_CMD_MUSIC      = 0x70   /* Music Playing (toggle) */
};

/* string table ids */
enum {
    APP_STR_QUIT = 0x1b59, APP_STR_SAVE_FIRST, APP_STR_NO_AVI, APP_STR_OLD_AVI, APP_STR_NO_WAV, APP_STR_NO_WAVEMAPPER,
    APP_STR_NO_16BIT, APP_STR_NOT_256, APP_STR_CHAMPION, APP_STR_SAVE_ERROR, APP_STR_SAVE_OPEN, APP_STR_LOAD_ERROR,
    APP_STR_LOAD_OPEN, APP_STR_START_OVER, APP_STR_NO_ENGINE, APP_STR_NO_CDROM, APP_STR_INSERT_CD, APP_STR_CLOSE_DOOR,
    APP_STR_INSERT_CD2, APP_STR_INSERT_CD3, APP_STR_TYPE_NAME
};
const char *app_string(int id);     /* NULL for an unknown id */

/* MessageBox styles used (the answers are IDYES 6 / IDNO 7 / IDRETRY 4 / IDCANCEL 2 / IDOK 1) */
enum { APP_MB_OK = 0x30, APP_MB_YESNO = 0x24, APP_MB_YESNO_WARN = 0x34, APP_MB_RETRYCANCEL = 5 };
enum { APP_ID_OK = 1, APP_ID_CANCEL = 2, APP_ID_RETRY = 4, APP_ID_YES = 6, APP_ID_NO = 7 };

typedef struct AppSettings {
    int volume;        /* [OPTIONS] VOLUME, default "0": 0 high, -1 medium, -2 low (Game +0x30 / DS:1a32) */
    int music;         /* [OPTIONS] MUSIC, default "1" (Game +0x32 / DS:1a34) */
    int intro;         /* [OPTIONS] INTRO, default "1" (UI +0xc: AVIs cannot be skipped) */
    int override8Bit;  /* [Options] Override8Bit = "true" (default "FALSE"; Game +0x34) */
} AppSettings;

void app_load_settings(AppSettings *s, const char *iniPath);
void app_save_settings(const AppSettings *s, const char *iniPath);   /* VOLUME and MUSIC, written on quit */
void app_apply_settings(Game *g, const AppSettings *s);

typedef struct AppHost {
    void *ctx;
    int  (*message)(void *ctx, int strId, const char *text, int style);         /* MessageBox -> APP_ID_* */
    int  (*choose_file)(void *ctx, int save, char *path, size_t cap);          /* "*.SGE" dialog; 0 = cancelled */
    void (*about)(void *ctx);
    void (*check_menu)(void *ctx, int cmd, int checked);                       /* CHECKMENUITEM */
    void (*quit)(void *ctx);                                                   /* DestroyWindow / PostQuitMessage */
} AppHost;

typedef struct App {
    Game        game;
    AppSettings settings;
    AppHost     host;
    char        savePath[600];   /* DS:0062: the last file name (".SGE" appended when it has no extension) */
    int         closed;          /* DS:002c */
} App;

/* game_open + the settings (and the menu check marks) */
int  app_open(App *a, const char *gameDir, unsigned seed);
void app_close(App *a);
/* a WM_COMMAND; returns 1 if handled */
int  app_command(App *a, int cmd);
/* WM_CLOSE: "Do you really want to quit?", offer to save, write the options; returns 1 if the app quits */
int  app_request_quit(App *a);
/* game_idle; returns 0 once the game asked to close (after the credits) and host.quit was called */
int  app_idle(App *a, int32_t now);
/* save / load to a path with no dialogs (0 on failure) */
int  app_save_to(App *a, const char *path);
int  app_load_from(App *a, const char *path);

#endif
