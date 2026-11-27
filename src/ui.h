/*
 * ui.h - the game's UI object (orig: Game+0x14, vtable 1008:c89c, built by 1008:5fce): hotspots placed by the
 * TAKE Spot (B3) command, mouse hit testing and clicks. The control panel itself is reconstructed separately.
 *
 * Hotspot table (UI +0x3266, 17 entries x 0x16 bytes): 4 corners (x, y) in the order the take gives them
 * (top-left, top-right, bottom-left, bottom-right), +0x10 id, +0x12 active, +0x14 kind (cursor shape 1/2).
 */
#ifndef IZZY_UI_H
#define IZZY_UI_H

#include "stage.h"
#include "builtins.h"
#include "resource.h"

#define UI_HOTSPOTS 17

typedef struct UiHotspot { int16_t x[4], y[4]; int16_t id, active, kind; } UiHotspot;

#define UI_CONTROLS 70
#define UI_STATES   5
#define UI_DS_SIZE  0x2960          /* the data segment image the control texts point into */

/* one control state (UI +0x4ae + (ctrl*5+state)*0x20), as defined by 1008:970c */
typedef struct UiControlDef {
    int16_t ctrl, state; int32_t res; int16_t x, y, depth; uint16_t flags;
    int32_t text; int16_t font, dx, dy, align;
} UiControlDef;

typedef struct UiState {
    IzzyUi   *bi;                  /* the built-ins' view: controlPressed (+0x17e), hotspotClicked (+0x180),
                                      hotspotsEnabled (+0x184), message (+0x18a), name lengths (DS:2096) */
    UiHotspot spot[UI_HOTSPOTS];
    Stage    *stage;
    VetVM    *vm;
    const NeResources *res;
    const UiControlDef *def[UI_CONTROLS][UI_STATES];
    int16_t  cur[UI_CONTROLS];     /* +0x232 shown state (-1 = never set) */
    int16_t  want[UI_CONTROLS];    /* +0x34a wanted state */
    int16_t  ctrlId[UI_CONTROLS];  /* +0x2be control number (or -n: hotspot n) */
    int16_t  enabled[0x48];        /* +0xf2 + 2*k */
    int16_t  defEnabled[0x48];     /* +0x66 + 2*k */
    uint16_t mask186, mask188;     /* +0x186 / +0x188 */
    int16_t  editWant, editCur;    /* +0x18c / +0x18e: player whose name is being typed (0 = none) */
    int16_t  active;               /* +0x190: the panel follows SET_CONTROL_PANEL once a take or narration ran */
    int16_t  panel;                /* +0x3d6 */
    int16_t  savedPanel;           /* DS:0592 */
    int16_t  lastMessage;          /* DS:0594 */
    int16_t  lastPlayer, lastNamePlayer, last0458, last045a, last045c, lastTurns;   /* DS:0452 0596 0458 045a 045c 0456 */
    int16_t  nPlayers;             /* DS:0454 */
    int32_t  lastScore[4][4];      /* DS:20b8 / 20cc / 20e0 / 20f4 */
    int16_t  blinkOn, blinkWait;   /* DS:20b4 / 20b6 */
    int16_t  node[14];             /* DS:0570..058a cached node indexes (N_PLAYERS .. EASTER_EGG) */
    uint8_t  ds[UI_DS_SIZE];       /* DS image: names at 0x1ff6 + 0x20*n (n = 1..4, 0 = current player), ... */
    int16_t  controlState;         /* +0x182 */
    int16_t  u46a, u4e;
    const char *iniPath;           /* izzy.ini (high scores); NULL = keep them in memory only */            /* +0x46a / +0x4e: saved with the game (meaning unknown) */
    int16_t  refreshTimer;         /* +0x3de: clicks are ignored while it runs (5 UI ticks) */
    int16_t  cursorKind;           /* +0x47a: 0 arrow, 1 hand */
} UiState;

/* orig: 1008:5fce ui_ctor + 1008:98ae ui_BuildControlTable. dgroup = the EXE's initial data segment (or NULL). */
void ui_init(UiState *u, IzzyUi *bi, Stage *st, VetVM *vm, const NeResources *res, const uint8_t *dgroup, size_t dgroupLen);
/* orig: 1008:7fe2 - SET_CONTROL_PANEL (panel ids 0, 2, 3, 4, 7..13; 1 = restore, 5 = keep, 6 = un-select) */
void ui_set_panel(UiState *u, int panel);
/* orig: 1008:955a / 1008:95ac - SET_DEFAULT_CONTROLS / SET_CONTROLS masks */
void ui_set_default_controls(UiState *u, unsigned mask);
void ui_set_controls(UiState *u, unsigned mask);
/* orig: 1008:b674 - show control ctrl in state; 1 if a bitmap is shown */
int  ui_set_control_state(UiState *u, int state, int ctrl);
/* orig: 1008:8604 - HUD texts; force = 1 rewrites all */
void ui_update_hud(UiState *u, int force);
/* High scores (10 entries: names DS:2278, score strings DS:23b8, values DS:241c).
 * orig: the [SCORE] reads in 1008:5fce, 1008:6fa8 insert (UI +0xc4), 1008:718e save (UI +0xc8). */
void ui_scores_load(UiState *u);
void ui_scores_insert(UiState *u, const char *name, int32_t score);
void ui_scores_save(UiState *u);
/* orig: 1008:7408 - a typed character (WM_CHAR) */
void ui_char(UiState *u, int ch);
/* orig: 1008:bc0a - add a hotspot in the first free entry; 1 on success */
int  ui_spot_add(UiState *u, int id, int kind, const int16_t xy[8]);
/* orig: 1008:bcbc - remove hotspot `id`, or all when id == 0 */
int  ui_spot_remove(UiState *u, int id);
/* orig: 1008:bd7e - point in hotspot i (rectangle fast path, else the polygon) */
int  ui_spot_contains(const UiState *u, int i, int x, int y);
/* orig: 1008:93a4 - > 0 control number, < 0 -(hotspot index + 1), 0 nothing */
int  ui_hit_test(const UiState *u, const Stage *st, int x, int y);
/* orig: 1008:94a0 game_HandleInput (+ 1008:9520 SelectChannel). Returns the hit (see ui_hit_test);
 * for a hotspot the caller plays the Sfx registered for channel (index + 1). */
int  ui_click(UiState *u, const Stage *st, int x, int y);
/* orig: 1008:7a60 ui_SetCursor (cursor shape part) */
void ui_mouse_move(UiState *u, const Stage *st, int x, int y);
/* orig: 1008:9614 - the UI tick (every 167 ms): counts the click lock-out down */
void ui_tick(UiState *u);

#endif
