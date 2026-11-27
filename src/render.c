#include "render.h"

#include <stdio.h>
#include <string.h>

int render_load_bmp(Screen *s, const uint8_t *b, size_t len)
{
    uint32_t off, hdr;
    int32_t w, h, used, x, y, stride;
    if (len < 54 || b[0] != 'B' || b[1] != 'M') return -1;
    off = rd_u32(b + 10); hdr = rd_u32(b + 14);
    w = rd_i32(b + 18); h = rd_i32(b + 22);
    if (rd_u16(b + 28) != 8 || w <= 0 || h == 0) return -2;
    used = (int32_t)rd_u32(b + 46); if (used == 0) used = 256;
    for (x = 0; x < 256; x++) {
        size_t p = 14 + hdr + 4 * (size_t)x;
        int ok = x < used && p + 2 < len;
        s->pal.b[x] = ok ? b[p] : 0; s->pal.g[x] = ok ? b[p + 1] : 0; s->pal.r[x] = ok ? b[p + 2] : 0;
    }
    stride = (w + 3) & ~3;
    memset(s->px, 0, sizeof s->px);
    for (y = 0; y < (h < 0 ? -h : h) && y < SCREEN_H; y++) {
        int32_t srcRow = h > 0 ? h - 1 - y : y;           /* BMPs are bottom-up unless the height is negative */
        const uint8_t *row = b + off + (size_t)srcRow * (size_t)stride;
        if (off + (size_t)(srcRow + 1) * (size_t)stride > len) break;
        for (x = 0; x < w && x < SCREEN_W; x++) s->px[y * SCREEN_W + x] = row[x];
    }
    return 0;
}

void render_build_shadow_tables(Screen *s) { render_build_shadow_tables_from(s, &s->pal); }

void render_build_shadow_tables_from(Screen *s, const RgbPal *pal)
{
    int c, k, j;
    const RgbPal *src = pal;
    RgbPal copy = *src;
    const RgbPal *p = &copy;
    for (k = 0; k < 10; k++) for (c = 0; c < 256; c++) s->shadow[k][c] = (uint8_t)c;
    for (c = 1; c < 0xF6; c++) {
        for (k = 0; k < 10; k++) {
            long r = (long)(11 - k) * p->r[c] / 12, g = (long)(11 - k) * p->g[c] / 12, b = (long)(11 - k) * p->b[c] / 12;
            long dr = r - p->r[c], dg = g - p->g[c], db = b - p->b[c];
            long best = 2 * dr * dr + 4 * dg * dg + db * db;   /* start with the colour itself */
            int bestIdx = c;
            for (j = 1; j < 0xF6; j++) {
                long er = r - p->r[j], eg = g - p->g[j], eb = b - p->b[j];
                long d = 2 * er * er + 4 * eg * eg + eb * eb;
                if (d < best) { best = d; bestIdx = j; }
            }
            s->shadow[k][c] = (uint8_t)bestIdx;
        }
    }
}

void render_draw_mmp1(Screen *s, const Cel *c, int32_t leftFx, int32_t topFx, int32_t scale, const ClipRect *clip)
{
    /* orig: 1018:cfa8 sprite_DrawMMP1. Positions are 22.10 fixed point; scaleTable[n] = (n+1)*scale. */
    const uint8_t *p = c->bits, *end = c->bits + c->bitsLen;
    int32_t yFx = topFx, rowsLeft = c->height;
    int y, x0;
    if (scale < 1) return;
    if (scale > 0xFFF) scale = 0xFFF;
    y = (int)(topFx >> 10);
    x0 = (int)(leftFx >> 10);
    if (x0 < clip->left) x0 = clip->left;
    if (y < clip->top) y = clip->top;
    if (clip->right <= x0 || clip->bottom <= y) return;

    while (rowsLeft-- > 0 && y < clip->bottom && p < end) {
        int nextY;
        yFx += scale;
        nextY = (int)(yFx >> 10);
        if (nextY <= y) {                                   /* row collapsed by downscaling: skip its tokens */
            while (p < end) { unsigned b = *p++; if (b == 0xFF) break; if (b < 0x80) p += b + 1; else p++; }
            continue;
        }
        {
            /* one source row covers dest rows [y0, nextY): one row when scale <= 1024; several when enlarging
             * (orig: 1018:c8ec, the > 1024 path, and 1018:d430, the 1:1 path, decode the same way) */
            int y0 = y, yy;
            int32_t xFx = leftFx;
            int xPrev = x0, literalLeft = 0;
            if (nextY > clip->bottom) nextY = clip->bottom;
            y = nextY;
            for (;;) {
                unsigned b, v, n = 0;
                int xEnd;
                if (p >= end) break;
                if (literalLeft == 0) {
                    b = *p++;
                    if (b == 0xFF) break;
                    if (b < 0x80) literalLeft = (int)b; else n = b - 0x7F;
                    if (p >= end) break;
                    v = *p++;
                } else { literalLeft--; v = *p++; }
                xFx += (int32_t)(n + 1) * scale;                 /* scaleTable[n] */
                xEnd = (int)(xFx >> 10);
                if (xEnd <= xPrev) continue;                     /* still left of the clip/previous pixel */
                if (xEnd > clip->right) xEnd = clip->right;
                if (v != 0) for (yy = y0; yy < nextY; yy++) {
                    uint8_t *row = s->px + (size_t)yy * SCREEN_W;
                    int x;
                    if (v < 0xF6) for (x = xPrev; x < xEnd; x++) row[x] = (uint8_t)v;
                    else for (x = xPrev; x < xEnd; x++) row[x] = s->shadow[v - 0xF6][row[x]];
                }
                xPrev = xEnd;
                if (xPrev >= clip->right) {                      /* skip the rest of the row */
                    if (literalLeft) { p += literalLeft; literalLeft = 0; }
                    while (p < end) { unsigned bb = *p++; if (bb == 0xFF) break; if (bb < 0x80) p += bb + 1; else p++; }
                    break;
                }
            }
        }
    }
}

int render_save_bmp(const Screen *s, const char *path)
{
    FILE *f = fopen(path, "wb");
    uint8_t h[54];
    int i, y;
    uint32_t data = 54 + 1024, size = data + SCREEN_W * SCREEN_H;
    if (!f) return -1;
    memset(h, 0, sizeof h);
    h[0] = 'B'; h[1] = 'M';
    h[2] = (uint8_t)size; h[3] = (uint8_t)(size >> 8); h[4] = (uint8_t)(size >> 16); h[5] = (uint8_t)(size >> 24);
    h[10] = (uint8_t)data; h[11] = (uint8_t)(data >> 8);
    h[14] = 40; h[18] = SCREEN_W & 0xFF; h[19] = SCREEN_W >> 8; h[22] = SCREEN_H & 0xFF; h[23] = SCREEN_H >> 8;
    h[26] = 1; h[28] = 8;
    fwrite(h, 1, 54, f);
    for (i = 0; i < 256; i++) { uint8_t q[4] = { s->pal.b[i], s->pal.g[i], s->pal.r[i], 0 }; fwrite(q, 1, 4, f); }
    for (y = SCREEN_H - 1; y >= 0; y--) fwrite(s->px + (size_t)y * SCREEN_W, 1, SCREEN_W, f);
    fclose(f);
    return 0;
}
