/*
 * render.h - the 8-bit software renderer (orig: the Stage object: 640x480 8-bit DIB, palette, shadow tables).
 */
#ifndef IZZY_RENDER_H
#define IZZY_RENDER_H

#include "cels.h"

#define SCREEN_W 640
#define SCREEN_H 480

typedef struct RgbPal { uint8_t r[256], g[256], b[256]; } RgbPal;

typedef struct Screen {
    uint8_t px[SCREEN_W * SCREEN_H];      /* top-down here; the original's DIB is bottom-up */
    RgbPal  pal;
    uint8_t shadow[10][256];              /* orig: Stage+0x1f1e effectRemap; pixel 0xF6+k uses shadow[k] */
} Screen;

typedef struct ClipRect { int left, top, right, bottom; } ClipRect;

/* Load an 8-bit BMP (background) into the screen and its palette. Returns 0 on success. */
int  render_load_bmp(Screen *s, const uint8_t *bmp, size_t len);

/* orig: 1018:9f3a stage_BuildShadowTables - for palette entries 1..245 and levels k = 0..9, the nearest entry
 * (1..245) to the colour scaled by (11-k)/12, distance 2*dR^2 + 4*dG^2 + dB^2. */
void render_build_shadow_tables(Screen *s);
/* Same, from another palette (the Stage builds them from the scene palette, not the faded one on screen). */
void render_build_shadow_tables_from(Screen *s, const RgbPal *pal);

/* orig: 1018:cfa8 sprite_DrawMMP1 - draw an MMP1 cel with its top-left at (leftFx, topFx) in 22.10 fixed point,
 * scaled by `scale` (1024 = 1:1, clamped to 0..0xFFF), clipped to `clip`. Pixel 0 is transparent;
 * 0xF6..0xFE darken the background through the shadow tables. */
void render_draw_mmp1(Screen *s, const Cel *c, int32_t leftFx, int32_t topFx, int32_t scale, const ClipRect *clip);

/* Write the screen as an 8-bit BMP file. Returns 0 on success. */
int  render_save_bmp(const Screen *s, const char *path);

#endif
