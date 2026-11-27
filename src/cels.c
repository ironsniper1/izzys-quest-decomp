#include "cels.h"

#include <string.h>

static int32_t even(int32_t n) { return (n & 1) ? n + 1 : n; }

int cels_open(CelPack *p, const uint8_t *data, size_t len)
{
    /* orig: 1018:82aa anim_LoadCelPack */
    size_t pos;
    int32_t l12, l16, i, bad = 0;
    memset(p, 0, sizeof *p);
    if (len < 0x28 || memcmp(data, "CELS", 4) != 0) return CELS_ERR_HEADER;   /* _fstrncmp(pack, "CELS", 4) */
    p->data = data; p->len = len;
    p->nCels = rd_i32(data + 0x18);
    p->nSeq = rd_i32(data + 0x1c);
    p->nDir = rd_i32(data + 0x20);
    p->nFrames = rd_i32(data + 0x24);
    l12 = p->nFrames * p->nSeq;          /* local_12 = [9]*[7] */
    l16 = l12 * p->nDir;                 /* local_16 = local_12*[8] */
    pos = 0x28;
    p->tblNext = data + pos;   pos += 2 * (size_t)even(l12);
    p->tblDelay = data + pos;  pos += 2 * (size_t)even(l12);
    p->tblFrame = data + pos;  pos += 2 * (size_t)even(l16);
    p->tblDx = data + pos;     pos += 2 * (size_t)even(p->nCels);
    p->tblDy = data + pos;     pos += 2 * (size_t)even(p->nCels);
    p->tblHotX = data + pos;   pos += 2 * (size_t)even(p->nCels);
    p->tblHotY = data + pos;   pos += 2 * (size_t)even(p->nCels);
    p->tblFlags = data + pos;  pos += 2 * (size_t)even(p->nCels);
    p->tblOffset = data + pos; pos += 4 * (size_t)p->nCels;
    /* "unexpected end of header": the tables must end inside the pack */
    if (p->nCels < 0 || pos > len || (int64_t)pos >= (int64_t)rd_u32(data + 4)) return CELS_ERR_TRUNCATED;

    /* per-cel scan: offset must be inside the pack ("unexpected end of data").
     * A BITMAPINFOHEADER cel with width < 1 or height <= 0 only counts as a warning; a cel that is not a
     * BITMAPINFOHEADER at all fails the load (the original returns -1 only when that second counter is non-zero). */
    for (i = 0; i < p->nCels; i++) {
        uint32_t off = rd_u32(p->tblOffset + 4 * i);
        if ((int32_t)off < 0 || off >= rd_u32(data + 4) || off >= len) return CELS_ERR_TRUNCATED;
        if (off == 0) continue;
        if (off + 12 > len) return CELS_ERR_TRUNCATED;
        if (rd_u32(data + off) != 0x28) bad++;
        /* else: rd_i32(+4) < 1 || rd_i32(+8) < 1 -> warning only ("Cel pack %d -- %d bad cels") */
    }
    return bad ? CELS_ERR_BADCELS : CELS_OK;
}

int cels_frame_cel(const CelPack *p, int dir, int seq, int frame)
{
    /* orig: 1020:069c anim_Step - cel = frame[(dir*nSeq + seq)*nFrames + frame], 0 if out of range */
    int32_t idx, cel;
    if (seq == 0) return 0;              /* sequence 0 is the hidden sequence */
    if (dir < 0 || dir >= p->nDir || seq < 0 || seq >= p->nSeq || frame < 0 || frame >= p->nFrames) return 0;
    idx = ((int32_t)dir * p->nSeq + seq) * p->nFrames + frame;
    cel = rd_i16(p->tblFrame + 2 * idx);
    return (cel < 0 || cel >= p->nCels) ? 0 : (int)cel;
}

int cels_next_frame(const CelPack *p, int dir, int seq, int frame)
{
    /* orig: 1020:0596 anim_NextFrame - step forward, wrap to 0, skip frames whose cel is 0 */
    int f = frame, cel;
    if (seq == 0) return 0;
    do {
        f++;
        if (f < 0 || f >= p->nFrames) f = 0;
        cel = (f == 0) ? 0 : cels_frame_cel(p, dir, seq, f);
    } while (cel == 0 && f != 0);
    return f;
}

int cels_frame_delay(const CelPack *p, int seq, int frame)
{
    if (seq < 0 || seq >= p->nSeq || frame < 0 || frame >= p->nFrames) return 0;
    return rd_i16(p->tblDelay + 2 * ((int32_t)seq * p->nFrames + frame));
}

int cels_get(const CelPack *p, int i, Cel *out)
{
    uint32_t off, hdr, size;
    memset(out, 0, sizeof *out);
    if (i <= 0 || i >= p->nCels) return -1;
    off = rd_u32(p->tblOffset + 4 * i);
    if (off == 0 || off + 40 > p->len) return -1;
    hdr = rd_u32(p->data + off);                /* biSize (40) */
    out->width = rd_i32(p->data + off + 4);
    out->height = rd_i32(p->data + off + 8);
    out->compression = rd_u32(p->data + off + 16);
    size = rd_u32(p->data + off + 20);
    out->bits = p->data + off + hdr;
    out->bitsLen = (size && off + hdr + size <= p->len) ? size : p->len - (off + hdr);
    out->dx = rd_i16(p->tblDx + 2 * i);
    out->dy = rd_i16(p->tblDy + 2 * i);
    out->hotX = rd_i16(p->tblHotX + 2 * i);
    out->hotY = rd_i16(p->tblHotY + 2 * i);
    out->flags = rd_i16(p->tblFlags + 2 * i);
    return 0;
}

void mmp1_decode(const Cel *c, uint8_t *pixels)
{
    /* orig: 1018:cfa8 sprite_DrawMMP1 - per row, top to bottom:
     *   b <  0x80 : b+1 literal pixels follow            (advance scaleTable[0]    = 1 pixel each)
     *   b <  0xFF : (b - 0x7E) copies of the next byte   (advance scaleTable[b-0x7F] = (b-0x7F+1) pixels)
     *   b == 0xFF : end of row
     * (Verified: with b-0x7E every row of the opaque cels CACOBO42 / CCMJGR4 ends exactly at the cel width.)
     * pixel 0 is transparent; 0xF6..0xFE select background remap tables (shadow/highlight). */
    const uint8_t *s = c->bits, *end = c->bits + c->bitsLen;
    int32_t y;
    memset(pixels, 0, (size_t)c->width * (size_t)c->height);
    for (y = 0; y < c->height && s < end; y++) {
        uint8_t *row = pixels + (size_t)y * (size_t)c->width;
        int32_t x = 0;
        while (s < end) {
            unsigned b = *s++;
            if (b == 0xFF) break;
            if (b < 0x80) {
                unsigned n = b + 1;
                while (n-- && s < end) { uint8_t v = *s++; if (x < c->width) row[x] = v; x++; }
            } else {
                unsigned n = b - 0x7E;
                uint8_t v = s < end ? *s++ : 0;
                while (n--) { if (x < c->width) row[x] = v; x++; }
            }
        }
    }
}
