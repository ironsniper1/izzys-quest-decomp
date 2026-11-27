/*
 * cels.h - CELS animation packs (.ANI) and MMP1 sprite cels.
 *
 * Layout (all little-endian), orig: 1018:82aa anim_LoadCelPack:
 *   "CELS" u32 totalLen; char name[16]
 *   @0x18 i32 nCels, nSeq, nDir, nFrames
 *   @0x28 i16 nextFrame[nSeq*nFrames]   (stored, never read by the engine)
 *         i16 delay    [nSeq*nFrames]
 *         i16 frame    [nDir*nSeq*nFrames]   cel index at ((dir*nSeq + seq)*nFrames + f)
 *         i16 dx[nCels], dy[nCels], hotX[nCels], hotY[nCels], flags[nCels]
 *         u32 celOffset[nCels]               from file start; cel 0 is the null cel
 *   every table is padded to an even element count.
 *   cel = BITMAPINFOHEADER (biSize 40, 8 bpp, biCompression 'MMP1', no palette) + data.
 */
#ifndef IZZY_CELS_H
#define IZZY_CELS_H

#include "izzy_common.h"

#define CELS_MAX_SLOT 0x67   /* slots 1..0x67; slot 0x65 is the mouse cursor */

typedef struct CelPack {
    const uint8_t *data; size_t len;
    int32_t nCels, nSeq, nDir, nFrames;
    const uint8_t *tblNext, *tblDelay, *tblFrame;
    const uint8_t *tblDx, *tblDy, *tblHotX, *tblHotY, *tblFlags;
    const uint8_t *tblOffset;
} CelPack;

typedef struct Cel {
    int32_t width, height;
    uint32_t compression;           /* 0 = raw bottom-up DIB, 'MMP1' = row RLE */
    const uint8_t *bits; size_t bitsLen;
    int16_t hotX, hotY, dx, dy, flags;
} Cel;

enum { CELS_OK = 0, CELS_ERR_HEADER = -1, CELS_ERR_TRUNCATED = -2, CELS_ERR_BADCELS = -3 };

/* Parse and validate a pack in memory (data must stay alive). Mirrors anim_LoadCelPack:
 * header check, table layout, and the per-cel scan that rejects packs with bad cels. */
int cels_open(CelPack *p, const uint8_t *data, size_t len);

/* Cel index for (dir, seq, frame); 0 if out of range (orig: anim_Step / anim_NextFrame bounds checks). */
int cels_frame_cel(const CelPack *p, int dir, int seq, int frame);

/* Next frame whose cel is non-empty after `frame`, wrapping to 0 (orig: 1020:0596 anim_NextFrame). */
int cels_next_frame(const CelPack *p, int dir, int seq, int frame);

/* Frame delay in ticks for (seq, frame) (orig: tblDelay lookup in 1020:069c anim_Step). */
int cels_frame_delay(const CelPack *p, int seq, int frame);

/* Fetch cel i (1..nCels-1). Returns 0 on success. */
int cels_get(const CelPack *p, int i, Cel *out);

/* Decode an MMP1 cel into width*height 8-bit pixels (0 = transparent; 0xF6..0xFE = remap effects).
 * orig: 1018:cfa8 sprite_DrawMMP1 (without its scaling/clipping/remap, which belong to the blitter). */
void mmp1_decode(const Cel *c, uint8_t *pixels);

#endif
