/*
 * indeo3.h - an Indeo Video 3.2 ('IV32') decoder for the game's 40 AVI files.
 *
 * The original game played them through MCI and Intel's codec; modern Windows no longer has a working one, so the
 * port decodes them itself. The bitstream (frame header, binary-tree cells, motion vectors, VQ deltas with RLE
 * escapes, modes 0/1/3/4/10/11) is decoded as Intel's codec does; the 24 VQ codebooks come from FFmpeg
 * (third_party/indeo3data.h, LGPL 2.1).
 *
 * Pictures are YUV 4:1:0 with 7-bit samples (two frame buffers, one predicting the other); iv3_to_bgr converts
 * the last decoded picture to 24-bit BGR.
 */
#ifndef IZZY_INDEO3_H
#define IZZY_INDEO3_H

#include <stdint.h>
#include <stddef.h>

typedef struct Iv3Plane {
    uint8_t *buffers[2];      /* each with one extra line on top (the INTRA prediction line, 0x40) */
    uint8_t *pixels[2];
    int      width, height, pitch;
} Iv3Plane;

typedef struct Indeo3 {
    int      width, height;   /* the picture */
    Iv3Plane planes[3];       /* Y, U, V */
    int      bufSel;          /* the buffer the last frame went to */
    int      frames, errors;
    /* per frame */
    uint16_t frameFlags;
    int      cbOffset;
    const uint8_t *altQuant;
    /* per plane bit reader */
    const uint8_t *bits; int bitPos, bitEnd;
    int      skipBits, needResync;
    const uint8_t *nextCellData, *lastByte;
    const int8_t  *mcVectors; int numVectors;
} Indeo3;

int  iv3_init(Indeo3 *d, int width, int height);   /* 0 on success */
void iv3_free(Indeo3 *d);
/* one compressed frame: 1 = a new picture, 0 = nothing to show (a null/sync frame), -1 = bad data */
int  iv3_decode(Indeo3 *d, const uint8_t *buf, size_t len);
/* the current picture as 24-bit BGR rows (BT.601), top-down */
void iv3_to_bgr(const Indeo3 *d, uint8_t *bgr, int stride);

#endif
