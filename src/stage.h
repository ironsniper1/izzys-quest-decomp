/*
 * stage.h - the Stage: 104 sprite slots, their animation, the view (perspective) and the frame composer.
 *
 * The original Stage object (allocated by stage_Init 1008:3ce0) keeps every per-slot attribute in parallel
 * arrays of 104 entries. Most attributes have a *pending* copy written by the TAKE executors and UI code
 * (take_SetSlotPack, stage_SetSlotPosition, ...); anim_TickSlot (1018:99ec) applies the pending copies once
 * per frame, then the frame composer steps the animations (anim_Step 1020:069c) and draws the slots in depth
 * order. This module keeps that model; field comments give the original Stage offsets.
 *
 * Slots: 0 = background (Back B1), 1..0x64 = sprites/UI, 0x65 = mouse cursor (skipped by anim_TickAllSlots,
 * drawn last), 0x66 / 0x67 = the two bitmap fonts used for slot text.
 *
 * Coordinates: a slot's position (x, y) is in *view* units. With the default view (flat) one unit is one
 * screen pixel. The screen position fxX/fxY is 22.10 fixed point (1024 = one pixel); scale 1024 = 1:1.
 */
#ifndef IZZY_STAGE_H
#define IZZY_STAGE_H

#include "render.h"

#define STAGE_SLOTS   0x68
#define SLOT_CURSOR   0x65
#define SLOT_FONT1    0x66
#define SLOT_FONT2    0x67

/* slotFlags (Stage+0x4ea8) */
enum {
    SF_VISIBLE   = 0x0001,   /* has something to draw */
    SF_DIRTY     = 0x0002,   /* changed since the last frame */
    SF_PACK      = 0x0004,   /* a CELS pack is loaded (anim_Step runs) */
    SF_DRAWABLE  = 0x0008,   /* has bits */
    SF_REDRAW    = 0x0010,   /* marked by stage_ComputeDirtyRects */
    SF_DIBUP     = 0x0020,   /* DIB rows are stored bottom-up (set for DIBs, cleared for pack cels) */
    SF_COMPRESSED= 0x0040,   /* MMP1 (sprite) or RLE8 (DIB) */
    SF_OPAQUE    = 0x0080,   /* drawn with a plain copy; hides what is below */
    SF_PERSPECTIVE = 0x1000, /* position is mapped through the view (Path flag bit 0) */
    SF_PATHMODE  = 0x2000,   /* motion follows the path, not the cels' dx/dy (Path flag bit 1); z lifts the sprite */
    SF_MOVING    = 0x4000,   /* path or dx/dy motion active */
    SF_TIMED     = 0x8000    /* keep ticking every 5 ticks even when the frame delay is 0 */
};

typedef struct StageRect { int left, top, right, bottom; } StageRect;

typedef struct StageSlot {
    /* ---- pending (written by setters, applied by anim_TickSlot) ---- */
    int pendPackFlag;  const uint8_t *pendPack; size_t pendPackLen;      /* 0x2948 / 0x2a18 */
    int pendSeqFlag;   int pendSeq, pendDir;                             /* 0x2ae8 / 0x2bb8 / 0x2c88 (dir 1-based) */
    int pendDibFlag;   const uint8_t *pendDib;                           /* 0x2d58 / 0x2e28 (BMP file or DIB) */
    int pendPosFlag;   int32_t pendX, pendY;                             /* 0x2ef8 / 0x2fc8 / 0x3168 */
    int pendScaleFlag; int32_t pendScale;                                /* 0x3308 / 0x33d8 */
    int pendOffFlag;   int pendOffX, pendOffY;                           /* 0x3578 / 0x3648 / 0x3718 */
    int pendDepthFlag; int pendDepth;                                    /* 0x37e8 / 0x38b8 */
    int pendFlagsFlag; unsigned flagsAnd, flagsOr;                       /* 0x3988 / 0x3a58 / 0x3b28 */
    int pendPathFlag;  int32_t pathToX, pathToY; int pathToZ; int32_t pathTime; unsigned pathFlags;
                                                     /* 0x3bf8 / 0x3cc8 / 0x3e68 / 0x4008 / 0x40d8 / 0x4278 */
    int pendTextFlag;  const char *pendText; int pendFont, pendTextDx, pendTextDy, pendTextAlign;
                                                     /* 0x4348 / 0x4418 / 0x45b8 / 0x4688 / 0x4758 / 0x4828 */
    /* ---- live ---- */
    const uint8_t *dib;          /* 0x48f8 handle -> the DIB / BMP data now shown */
    const uint8_t *celDib;       /* 0x49c8 BITMAPINFOHEADER of a DIB cel (NULL for sprite cels) */
    const uint8_t *celBits;      /* 0x4b68 DIB pixel bits */
    const uint8_t *curCel;       /* 0x4d08 current pack cel (BITMAPINFOHEADER + MMP1 data) */
    size_t curCelLen;
    unsigned flags;              /* 0x4ea8 */
    int32_t compression;         /* 0x4f78 DIB biCompression, or '1' for MMP1 sprites */
    int width, height;           /* 0x5118 / 0x51e8 */
    int offX, offY;              /* 0x52b8 / 0x5388 = -hotX / -hotY */
    int depth;                   /* 0x5458 z: draw order key (or lift in path mode) */
    int32_t x, y;                /* 0x5528 / 0x56c8 view position */
    int32_t slotScale;           /* 0x5868 */
    int32_t sortKey;             /* 0x5a08 */
    double dX, dY, dScale;       /* 0x5ba8 / 0x5ee8 / 0x6228 */
    int32_t fxX, fxY;            /* 0x6568 / 0x6708 screen position (22.10) */
    int32_t drawX, drawY;        /* 0x68a8 / 0x6a48 top-left (22.10) */
    int32_t scale;               /* 0x6be8 */
    int32_t orderKey;            /* 0x6d88 key the slot is sorted by in drawOrder */
    const char *text;            /* 0x6f28 */
    int font, textDx, textDy;    /* 0x70c8 / 0x7198 / 0x7268 */
    unsigned textAlign;          /* 0x7338 bit0 on, bit1 centre, bit2 v-centre, bit3 right */
    uint16_t textSum;            /* 0x7408 */
    StageRect bounds;            /* 0x75a8 */
    StageRect textRect;          /* 0x7c28 */
    int32_t pathFromX, pathFromY; int pathFromZ;  /* 0x85e8 / 0x8788 / 0x8928 */
    int32_t pathEndX, pathEndY;   int pathEndZ;   /* 0x89f8 / 0x8b98 / 0x8d38 */
    int32_t pathStart, pathDur;                   /* 0x8e08 / 0x8fa8 */
    /* pack state */
    int nSeq, nDir, nCels, nFrames;               /* 0x9148 / 0x9218 / 0x92e8 / 0x93b8 */
    int seq, dir, frame, cel, celFlags;           /* 0x9488 / 0x9558 / 0x9628 / 0x96f8 / 0x97c8 */
    int32_t nextFrameTime;                        /* 0x9898 */
    int lastSeq;                                  /* 0x9a38 */
    CelPack pack; int havePack;                   /* 0x9b08 / 0x9bd8 and the table pointers 0x9d78..0xaa78 */
} StageSlot;

typedef struct StageView {   /* 0x2924..0x2944 (longs) and 0x46c..0x4ce (doubles) */
    int32_t raw[9]; int dirty;                     /* 0x2924 W H TLx TRx Ty BLx BRx By scale, 0x2922 */
    double w, h, tlx, trx, ty, blx, brx, by;       /* 0x46c..0x4a4 */
    double farScale, logFar, nearScale, logNear;   /* 0x4ac 0x4b4 0x4bc 0x4c4 */
    int flat, curved;                              /* 0x4cc 0x4ce */
} StageView;

typedef struct Stage {
    int initialized, running, animRunning;        /* 0x504 0x500 0x502 */
    int32_t now, lastTick;                        /* 0x4d0 0x4d4 */
    int fillColor;                                /* 0x4d8 (also the fade level argument) */
    int fadeLevel;                                /* 0x4da */
    int32_t waitStart, waitDuration;              /* 0x4dc 0x4e4 */
    int waiting, fading, fadeActive;              /* 0x4e8 0x4ea 0x4ec */
    int needsFullRedraw;                          /* 0x4ee */
    int bgDirty; const uint8_t *bgPending;        /* 0x291e / 0x2920 */
    int bgAnimSlot;                               /* 0x512 */
    StageView view;
    int drawOrder[STAGE_SLOTS];                   /* 0x74d8 */
    StageSlot slot[STAGE_SLOTS];
    const int16_t *fontOffsets[2]; int fontHeight[2];   /* DS:00ee / DS:00ec and DS:01b0 / DS:01ae */
    /* palette: entries 1..245 are the game's; 0 and 246..255 are fixed */
    uint8_t pal[256][3];          /* 0x71e / 0x91e / 0xb1e - scene palette (the shadow tables are built from it) */
    uint8_t palShown[256][3];     /* 0xd1e - colours while not faded (Show / Wait cross-fades into it) */
    uint8_t palFaded[256][3];     /* 0x111e - colours while fading to / faded to the fade colour */
    int paletteVisible;           /* 0x4f2: 1 = palShown is on screen, 0 = faded */
    int bgPaletteDirty;           /* 0x4f8: take the palette from the new background (once, see below) */
    int32_t lastEffectTick;       /* 0x4e0 */
    int paletteLoadsLeft;         /* DS:0a3a = 1: only the first background ever sets the palette */
    Screen *screen;               /* screen->pal is the displayed palette (0x151e / the DIB colour table) */
} Stage;

/* orig: 1008:3ce0 stage_Init (the GDI / WinG parts are the port layer's job). */
void stage_init(Stage *st, Screen *screen);

/* ---- setters (pending state) ---- */
int  take_SetSlotPack(Stage *st, int slot, const uint8_t *ani, size_t len);          /* orig: 1008:4dae */
int  take_SetSlotSeqDir(Stage *st, int slot, int seq, int dir);                      /* orig: 1008:4e76 */
int  take_SetSlotDib(Stage *st, int slot, const uint8_t *dib);                       /* orig: 1008:4b9c */
int  take_SetBackground(Stage *st, const uint8_t *bmp);                              /* orig: 1008:49da */
int  stage_SetSlotPosition(Stage *st, int slot, int32_t x, int32_t y);               /* orig: 1008:5064 */
int  stage_SetSlotDepth(Stage *st, int slot, int depth);                             /* orig: 1008:50bc */
int  stage_SetSlotScale(Stage *st, int slot, int32_t scale);                         /* orig: 1008:50fe */
int  stage_SetSlotFlags(Stage *st, int slot, int set, unsigned mask);                /* orig: 1008:514c */
int  stage_SetSlotText(Stage *st, int slot, const char *text, int font, int dx, int dy, unsigned align); /* orig: 1008:51e2 */
int  take_SetSpritePath(Stage *st, int slot, int32_t x, int32_t y, int z, int32_t ticks, unsigned pathFlags); /* orig: 1008:4ec2 */
int  take_SetView(Stage *st, int32_t w, int32_t h, int32_t tlx, int32_t trx, int32_t ty,
                  int32_t blx, int32_t brx, int32_t by, int32_t scale);               /* orig: 1008:4c64 */
void take_SetDefaultView(Stage *st);                                                 /* orig: 1008:4d70 */
int  take_ClearScene(Stage *st);                                                     /* orig: 1008:4586 */
int  take_SetAnimRunning(Stage *st, int on);                                         /* orig: 1008:54c4 */
int  take_Wait(Stage *st, int32_t ticks);                                            /* orig: 1008:4932 */
int  take_Fade(Stage *st, int level, int32_t ticks);                                 /* orig: 1008:496e */
int  stage_SetRunning(Stage *st, int on);                                            /* orig: 1008:54a8 */
/* Show a picture fitted to the screen in slot 0x1f (NULL removes it). orig: 1008:4a8a take_ResetScene */
int  take_ShowPicture(Stage *st, const uint8_t *dib);
/* Palette entries [start, start+count) (capped at 245) from RGB triples: 1 if any differs. orig: 1008:4668 */
int  stage_PaletteDiffers(const Stage *st, int count, int start, const uint8_t (*rgb)[3]);
/* Set palette entries [start, start+count) (capped at 245); shown at once unless faded. orig: 1008:4780 */
int  stage_SetPaletteRange(Stage *st, int count, int start, const uint8_t (*rgb)[3]);

/* Topmost visible slot 1..0x64 whose bounds contain (x, y), or 0. orig: 1008:5250 */
int  stage_HitTest(const Stage *st, int x, int y);

/* ---- per-frame ---- */
int  anim_TickAllSlots(Stage *st);              /* orig: 1018:9ec2 */
int  anim_TickSlot(Stage *st, int slot);        /* orig: 1018:99ec */
int  anim_Step(Stage *st, int slot);            /* orig: 1020:069c */
/* orig: 1008:5602 engine_FrameUpdate. Advances the clock by (tick - lastTick) while running, applies pending
 * state, steps every animation and redraws the whole screen (the original redraws only dirty rectangles; the
 * resulting picture is the same). */
void stage_FrameUpdate(Stage *st, int32_t tick);
void stage_Compose(Stage *st);                  /* draw every visible slot in order (no stepping) */

#endif
