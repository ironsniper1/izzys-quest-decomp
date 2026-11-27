/*
 * game.h - the game object: VET script VM + take player + narration + stage, driven by one idle step.
 *
 * orig: the Game object (Game+4 stage, +8 take player, +0x14 UI/hotspots, +0x1c wave player, +0x20 VM,
 * +0x24 60 Hz clock) and the TakePlayer (1010:2d1a take_Player_ctor). The idle step 1008:5bfc game_Idle runs
 * game_ProcessStep every call and alternates vet_Step (TIME unit 6 ticks) and engine_FrameUpdate.
 * The clock is in 60 Hz ticks (1008:5e66 timer_Update: accumulated timeGetTime * 60 / 1000).
 */
#ifndef IZZY_GAME_H
#define IZZY_GAME_H

#include "scene.h"
#include "builtins.h"
#include "ui.h"
#include "audio.h"

/* MIDI goes to the host (orig: MCI "sequencer" through the UI object: +0x20 1008:9358 ui_MidiOpen names the
 * file, +0x24 1008:8e34 ui_MidiCommand runs a command). The host gets these operations: */
enum {
    GAME_MIDI_PLAY = 1,     /* play data from the start ("open sequencer!%s alias music" + "play music from 0") */
    GAME_MIDI_STOP,         /* "stop music" + "close music" */
    GAME_MIDI_PAUSE,        /* remember "status music position", "stop music" */
    GAME_MIDI_RESUME,       /* "play music from <position>" */
    GAME_MIDI_LOOP_ON,      /* restart when it ends (the original polls "status music mode" each tick) */
    GAME_MIDI_LOOP_OFF
};
/* ui_MidiCommand numbers (game_midi): */
enum { MIDI_CMD_POLL = 1, MIDI_CMD_PLAY, MIDI_CMD_STOP, MIDI_CMD_PAUSE, MIDI_CMD_RESUME, MIDI_CMD_LOOP_ON, MIDI_CMD_LOOP_OFF };

typedef struct GameAudio {
    void *ctx;
    void (*midi)(void *ctx, int op, const char *name, const uint8_t *data, size_t len);   /* data only for PLAY */
    /* AVI (TAKE B7; orig: UI +0xac 1008:7bae through MCI): start playing path in the rectangle; return 1 if it
     * plays - the host then calls game_avi_finished() when it ends. */
    int  (*playAvi)(void *ctx, const char *path, int x, int y, int w, int h);
    /* stop the AVI early (orig: UI +0xb0, a click or the pointer on the top 20 rows skips it); the host then
     * calls game_avi_finished() as usual */
    void (*stopAvi)(void *ctx);
} GameAudio;

typedef struct Game {
    Screen    screen;
    Stage     stage;
    VetVM     vm;
    IzzyRules rules;
    UiState   ui;
    NeResources exe;          /* IZZY.EXE: control bitmaps, fonts, the initial data segment */
    struct { uint8_t *data; size_t len; int volume; } sfx[17];   /* Sfx (A2) registry by id 1..16 (TakePlayer +0x72) */
    Scene     scene;
    SceneCache cache;         /* files shared by successive takes, purged when no slot uses them */
    DatDir    dir;
    FILE     *dat;
    GameAudio audio;
    WaveMixer wave;           /* Game+0x1c */
    int32_t   now;            /* Game+0x24: 60 Hz clock */
    int       idleParity;     /* DS:0278 */
    /* take player (TakePlayer +0x36 / +0x5c / +0x5d / asset +0x25c) */
    int       more;           /* 1 = no statement left (moreStatements) */
    int       playMode;       /* +0x5c: 1 = take statements advance only while the VM is busy */
    int       takeMode;       /* +0x5d: 1 = a take, 0 = narration commands (ExecuteNextVepCmnd) */
    int       loadState;      /* 5 = loaded, waiting to start; 2 = running */
    int       haveScene;
    char      takeName[16];   /* +0x5e */
    int32_t   takeClock, takeLast;
    int       musicPending;   /* TakePlayer +0x18c (set by take_SetMusicMode(1)) */   /* ref154: elapsed take ticks and the clock value they were measured at */
    /* narration channels (+0x170 picture, +0x15e voice, +0x17e queued bits; DS:059c / 059d / 2448) */
    char      picture[16], voice[16];
    unsigned  queued;
    int       picState, voiceState;
    int32_t   picStart;
    long      takesStarted, takesMissing;
    int       aviPlaying;     /* UI +0x26 */
    int       noSkipAvi;      /* UI +0xc: izzy.ini [OPTIONS] INTRO (default 1) - clicks do not skip AVIs */
    int       aviSkipped;     /* UI +0x1e: the pointer is in the top 20 rows (skip once) */
    int       musicOn;        /* Game +0x32: [OPTIONS] MUSIC, the "Music Playing" menu item */
    int       override8Bit;   /* Game +0x34: [Options] Override8Bit = "true" */
    char      midiNext[16];   /* UI +0x1b2: the file named by ui_MidiOpen */
    char      midiFile[16];   /* DS:0294: the file the sequencer holds */
    int       midiOpen, midiLoop, midiPaused;   /* DS:0364 / 0366 / 0368 */
    int       creditsRunning; /* UI +0x52: a take started while the VM's S2 (VM +0x6c) is "CREDITS" */
    int       quitRequested;  /* WM 0x401 posted: the credits ended or were clicked away - the host closes */
    int       scriptFixes;    /* how many game_fix_script edits applied (not in the original) */
    int       paused;         /* Game +0x48 (game_Pause): the clock, the mixer and the steps stop */
    int       rebase;         /* timer_Resume re-bases the clock on the next idle */
    int32_t   clockBase;      /* host time - game clock */
    int32_t   uiTickAt;       /* host time / 10 of the last UI tick (DS:027a, every 167 ms) */
    char      gameDir[512];
    char      iniPath[600];   /* izzy.ini: high scores (and options) */
} Game;

/* Load IZZY.DIR / IZZYCD1.DAT / IZZY.VET from `dir`, start a new game at @START. 0 on success. */
int  game_open(Game *g, const char *dir, unsigned seed);
void game_close(Game *g);
/* orig: 1008:5bfc game_Idle - one idle pass at clock `now` (60 Hz ticks). */
void game_idle(Game *g, int32_t now);
/* orig: 1010:1c8c take_JumpToTake (+ the synchronous part of 1010:3afe take_LoadTake). 1 if a take started. */
int  game_jump_to_take(Game *g, const char *name);
/* A mouse click at (x, y) (orig: WM_LBUTTONUP -> UI vtable +0x3c). Returns the ui_click result. */
int  game_click(Game *g, int x, int y);
void game_mouse_move(Game *g, int x, int y);
/* A typed character (orig: WM_CHAR -> UI vtable +0xdc). */
void game_char(Game *g, int ch);
/* Pull rames frames of 22050 Hz 16-bit stereo sound. */
void game_audio_mix(Game *g, int16_t *out, int frames);
/* Save / load (orig: MAINWNDPROC Save / Open: vet_SaveGame + UI +0xcc 1008:7290; vet_LoadState + UI +0xd4 1008:6e14 +
 * UI +0xd0 1008:7334). The file is the VM block (savegame.h) followed by the UI block. 1 on success. */
int  game_save(Game *g, FILE *f);
int  game_load(Game *g, FILE *f);
/* The host's AVI ended (orig: MM_MCINOTIFY -> 1008:7ea6). */
void game_avi_finished(Game *g);

/* orig: 1008:9358 ui_MidiOpen (name, MIDI_CMD_PLAY) / 1008:8e34 ui_MidiCommand (name NULL) */
void game_midi(Game *g, const char *name, int cmd);
/* orig: 1008:5e14 game_Pause / 1008:5dac timer_Resume - the clock stops, MIDI pauses (4) and resumes (5) */
void game_pause(Game *g);
void game_resume(Game *g);
/* orig: MAINWNDPROC "New Game" after the prompts - vet_Restart, UI +0xd4, and the controls cleared */
void game_new_game(Game *g);
/* Not in the original: fixes to IZZY.VET's logic (applied by game_open; see game.c). Returns the number applied. */
int  game_fix_script(Game *g);

#endif
