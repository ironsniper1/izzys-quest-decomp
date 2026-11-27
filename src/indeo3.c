/*
 * indeo3.c - the Indeo Video 3.2 decoder (see indeo3.h).
 */
#include "indeo3.h"
#include "third_party/indeo3data.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { H_SPLIT = 0, V_SPLIT = 1, INTRA_NULL = 2, INTER_DATA = 3 };
enum { BS_8BIT_PEL = 1 << 1, BS_KEYFRAME = 1 << 2, BS_MV_Y_HALF = 1 << 4, BS_MV_X_HALF = 1 << 5, BS_NONREF = 1 << 8, BS_BUFFER = 9 };
enum { ERR_NONE = 0, ERR_BAD_DATA = -1, ERR_OUT_OF_DATA = -2, ERR_UNSUPPORTED = -3 };
#define CELL_STACK_MAX 20

typedef struct Cell { int xpos, ypos, width, height, tree; const int8_t *mv; } Cell;   /* positions/sizes in 4-pixel units */

static uint8_t requant_tab[8][128];

static void build_requant_tab(void)
{   /* the prediction is re-quantised when a cell uses a coarser codebook than the one that made its reference */
    static const int8_t offsets[8] = { 1, 1, 2, -3, -3, 3, 4, 4 };
    static const int8_t deltas[8]  = { 0, 1, 0,  4,  4, 1, 0, 1 };
    int i, j;
    for (i = 0; i < 8; i++) {
        int step = i + 2;
        for (j = 0; j < 128; j++) requant_tab[i][j] = (uint8_t)((j + offsets[i]) / step * step + deltas[i]);
    }
    requant_tab[0][127] = 126;                        /* keep the results 7-bit */
    requant_tab[1][119] = 118; requant_tab[1][120] = 118;
    requant_tab[2][126] = 124; requant_tab[2][127] = 124;
    requant_tab[6][124] = 120; requant_tab[6][125] = 120; requant_tab[6][126] = 120; requant_tab[6][127] = 120;
    requant_tab[1][7] = 10;                           /* as Intel's binary decoders do */
    requant_tab[4][8] = 10;
}

/* ------------------------------------------------------------------------------------------------ helpers */

static uint16_t rd16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
static uint32_t rd32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }
static uint64_t rd64(const uint8_t *p) { return (uint64_t)rd32(p) | ((uint64_t)rd32(p + 4) << 32); }
static void wr16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }
static void wr32(uint8_t *p, uint32_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24); }
static void wr64(uint8_t *p, uint64_t v) { wr32(p, (uint32_t)v); wr32(p + 4, (uint32_t)(v >> 32)); }

/* bytes are 7-bit, so packed adds never carry between them */
static void avg32(uint8_t *dst, const uint8_t *a, const uint8_t *b) { wr32(dst, ((rd32(a) + rd32(b)) >> 1) & 0x7F7F7F7Fu); }
static void avg64(uint8_t *dst, const uint8_t *a, const uint8_t *b) { wr64(dst, ((rd64(a) + rd64(b)) >> 1) & 0x7F7F7F7F7F7F7F7Full); }
static uint64_t replicate64(uint64_t a) { a &= 0x00FF00FF00FF00FFull; return a | (a << 8); }   /* b0 b0 b2 b2 ... */
static uint32_t replicate32(uint32_t a) { a &= 0x00FF00FFu; return a | (a << 8); }
static void fill64(uint8_t *dst, uint64_t pix, int n, ptrdiff_t stride) { for (; n > 0; n--, dst += stride) wr64(dst, pix); }
static void copy_block4(uint8_t *dst, const uint8_t *src, ptrdiff_t stride, int h) { for (; h > 0; h--, dst += stride, src += stride) memcpy(dst, src, 4); }

static int get_bits(Indeo3 *d, int n)
{   /* MSB first; past the end of the plane's data it reads zeros (a resync can jump beyond it in a damaged file) */
    int v = 0;
    while (n--) {
        int bit = d->bitPos < d->bitEnd ? (d->bits[d->bitPos >> 3] >> (7 - (d->bitPos & 7))) & 1 : 0;
        v = (v << 1) | bit;
        d->bitPos++;
    }
    return v;
}

/* cell data bytes sit in the stream right after the byte holding the current code; the code reader jumps
 * over them once it reaches the next byte boundary */
#define UPDATE_BITPOS(n) do { d->skipBits += (n); d->needResync = 1; } while (0)
#define RESYNC_BITSTREAM do { if (d->needResync && !(d->bitPos & 7)) { d->bitPos += d->skipBits; d->skipBits = 0; d->needResync = 0; } } while (0)

/* ------------------------------------------------------------------------------------------------ cells */

static int mv_ok(const Iv3Plane *p, const Cell *c, int mvx, int mvy)
{   /* -1: the extra line above the picture may be used */
    return !((c->ypos << 2) + mvy < -1 || (c->xpos << 2) + mvx < 0 ||
             ((c->ypos + c->height) << 2) + mvy > p->height || ((c->xpos + c->width) << 2) + mvx > p->width);
}

static int copy_cell(Indeo3 *d, Iv3Plane *p, const Cell *c)
{   /* the cell from the other buffer, moved by its motion vector */
    int mvy = c->mv ? c->mv[0] : 0, mvx = c->mv ? c->mv[1] : 0, y, h = c->height << 2, w = c->width << 2;
    ptrdiff_t off = (ptrdiff_t)(c->ypos << 2) * p->pitch + (c->xpos << 2);
    uint8_t *dst = p->pixels[d->bufSel] + off;
    const uint8_t *src;
    if (!mv_ok(p, c, mvx, mvy)) return ERR_BAD_DATA;
    src = p->pixels[d->bufSel ^ 1] + off + (ptrdiff_t)mvy * p->pitch + mvx;
    for (y = 0; y < h; y++, dst += p->pitch, src += p->pitch) memmove(dst, src, (size_t)w);
    return 0;
}

static int decode_cell_data(Indeo3 *d, const Cell *cell, uint8_t *block, uint8_t *ref_block, ptrdiff_t row_offset,
                            int h_zoom, int v_zoom, int mode, const vqEntry *delta[2], const int swap_quads[2],
                            const uint8_t **data_ptr, const uint8_t *last_ptr)
{
    int x, y, line, num_lines, rle_blocks = 0, skip_flag = 0, is_top_of_cell, is_first_row = 1;
    unsigned code, dyad1, dyad2;
    uint8_t *dst, *ref;
    const vqEntry *delta_tab;
    uint64_t pix64;
    ptrdiff_t blk_row_offset = (row_offset << (2 + v_zoom)) - (cell->width << 2), line_offset = v_zoom ? row_offset : 0;
    (void)d;
    if ((cell->height & v_zoom) || (cell->width & h_zoom)) return ERR_BAD_DATA;

    for (y = 0; y < cell->height; is_first_row = 0, y += 1 + v_zoom) {
        for (x = 0; x < cell->width; x += 1 + h_zoom) {
            ref = ref_block;
            dst = block;
            if (rle_blocks > 0) {                         /* a run of blocks copied from the reference */
                if (mode <= 4) {
                    if (cell->mv || !skip_flag) copy_block4(dst, ref, row_offset, 4 << v_zoom);
                } else if (mode == 10 && !cell->mv) {
                    pix64 = rd64(ref);
                    if (is_first_row) {                   /* the top line of a cell: replicate and interpolate */
                        pix64 = replicate64(pix64);
                        fill64(dst + row_offset, pix64, 7, row_offset);
                        avg64(dst, ref, dst + row_offset);
                    } else fill64(dst, pix64, 8, row_offset);
                }
                rle_blocks--;
            } else {
                for (line = 0; line < 4;) {
                    num_lines = 1;
                    is_top_of_cell = is_first_row && !line;
                    delta_tab = mode <= 4 ? delta[line & 1] : delta[1];   /* modes 1/4 alternate the two codebooks */
                    if (*data_ptr >= last_ptr) return ERR_OUT_OF_DATA;
                    code = *(*data_ptr)++;
                    if (code < 248) {
                        if (code < delta_tab->num_dyads) {     /* two dyads */
                            if (*data_ptr >= last_ptr) return ERR_OUT_OF_DATA;
                            dyad1 = *(*data_ptr)++;
                            dyad2 = code;
                            if (dyad1 >= delta_tab->num_dyads || dyad1 >= 248) return ERR_BAD_DATA;
                        } else {                                /* a quad: two dyads in one byte */
                            code -= delta_tab->num_dyads;
                            dyad1 = code / delta_tab->quad_exp;
                            dyad2 = code % delta_tab->quad_exp;
                            if (swap_quads[line & 1]) { unsigned t = dyad1; dyad1 = dyad2; dyad2 = t; }
                        }
                        if (mode <= 4) {                        /* 4x4 (and 4x8: the odd lines interpolated) */
                            wr16(dst + line_offset,     (rd16(ref)     + (uint16_t)delta_tab->deltas[dyad1]) & 0x7F7F);
                            wr16(dst + line_offset + 2, (rd16(ref + 2) + (uint16_t)delta_tab->deltas[dyad2]) & 0x7F7F);
                            if (mode >= 3) {
                                if (is_top_of_cell && !cell->ypos) memcpy(dst, dst + row_offset, 4);
                                else avg32(dst, ref, dst + row_offset);
                            }
                        } else if (mode == 10 && !cell->mv) {   /* 8x8 intra: even lines coded, odd ones interpolated */
                            if (is_top_of_cell) {
                                wr32(dst + row_offset,     (replicate32(rd32(ref))     + (uint32_t)delta_tab->deltas_m10[dyad1]) & 0x7F7F7F7Fu);
                                wr32(dst + row_offset + 4, (replicate32(rd32(ref + 4)) + (uint32_t)delta_tab->deltas_m10[dyad2]) & 0x7F7F7F7Fu);
                            } else {
                                wr32(dst + row_offset,     (rd32(ref)     + (uint32_t)delta_tab->deltas_m10[dyad1]) & 0x7F7F7F7Fu);
                                wr32(dst + row_offset + 4, (rd32(ref + 4) + (uint32_t)delta_tab->deltas_m10[dyad2]) & 0x7F7F7F7Fu);
                            }
                            if (is_top_of_cell && !cell->ypos) memcpy(dst, dst + row_offset, 8);
                            else avg64(dst, ref, dst + row_offset);
                        } else if (mode == 10) {                /* 8x8 inter: two lines per delta, pixels doubled */
                            wr32(dst,                  (rd32(dst)                  + (uint32_t)delta_tab->deltas_m10[dyad1]) & 0x7F7F7F7Fu);
                            wr32(dst + 4,              (rd32(dst + 4)              + (uint32_t)delta_tab->deltas_m10[dyad2]) & 0x7F7F7F7Fu);
                            wr32(dst + row_offset,     (rd32(dst + row_offset)     + (uint32_t)delta_tab->deltas_m10[dyad1]) & 0x7F7F7F7Fu);
                            wr32(dst + row_offset + 4, (rd32(dst + row_offset + 4) + (uint32_t)delta_tab->deltas_m10[dyad2]) & 0x7F7F7F7Fu);
                        } else {                                /* mode 11: 4x8 inter */
                            wr16(dst,                  (rd16(dst)                  + (uint16_t)delta_tab->deltas[dyad1]) & 0x7F7F);
                            wr16(dst + 2,              (rd16(dst + 2)              + (uint16_t)delta_tab->deltas[dyad2]) & 0x7F7F);
                            wr16(dst + row_offset,     (rd16(dst + row_offset)     + (uint16_t)delta_tab->deltas[dyad1]) & 0x7F7F);
                            wr16(dst + row_offset + 2, (rd16(dst + row_offset + 2) + (uint16_t)delta_tab->deltas[dyad2]) & 0x7F7F);
                        }
                    } else {                                    /* RLE escapes */
                        switch (code) {
                        case 0xFC:                              /* copy the rest of this block and the next one */
                            skip_flag = 0; rle_blocks = 1; code = 253;
                            /* fall through */
                        case 0xFF: case 0xFE: case 0xFD:        /* copy 2 / 3 / 4 - line lines */
                            num_lines = 257 - (int)code - line;
                            if (num_lines <= 0) return ERR_BAD_DATA;
                            if (mode <= 4) copy_block4(dst, ref, row_offset, num_lines << v_zoom);
                            else if (mode == 10 && !cell->mv) {
                                pix64 = rd64(ref);
                                if (is_top_of_cell) {
                                    pix64 = replicate64(pix64);
                                    fill64(dst + row_offset, pix64, (num_lines << 1) - 1, row_offset);
                                    avg64(dst, ref, dst + row_offset);
                                } else fill64(dst, pix64, num_lines << 1, row_offset);
                            }
                            break;
                        case 0xFB:                              /* a counted run of copied or skipped blocks */
                            if (*data_ptr >= last_ptr) return ERR_OUT_OF_DATA;
                            code = *(*data_ptr)++;
                            rle_blocks = (int)(code & 0x1F) - 1;
                            if (code >= 64 || rle_blocks < 0) return ERR_BAD_DATA;
                            skip_flag = code & 0x20;
                            num_lines = 4 - line;
                            if (mode >= 10 || (cell->mv || !skip_flag)) {
                                if (mode <= 4) copy_block4(dst, ref, row_offset, num_lines << v_zoom);
                                else if (mode == 10 && !cell->mv) {
                                    pix64 = rd64(ref);
                                    if (is_top_of_cell) {
                                        pix64 = replicate64(pix64);
                                        fill64(dst + row_offset, pix64, (num_lines << 1) - 1, row_offset);
                                        avg64(dst, ref, dst + row_offset);
                                    } else fill64(dst, pix64, num_lines << 1, row_offset);
                                }
                            }
                            break;
                        case 0xF9:                              /* skip this block and the next */
                            skip_flag = 1; rle_blocks = 1;
                            /* fall through */
                        case 0xFA:                              /* skip this block */
                            if (line) return ERR_BAD_DATA;
                            num_lines = 4;
                            if (cell->mv && mode <= 4) copy_block4(dst, ref, row_offset, num_lines << v_zoom);
                            break;
                        default:
                            return ERR_UNSUPPORTED;
                        }
                    }
                    line += num_lines;
                    ref += row_offset * (num_lines << v_zoom);
                    dst += row_offset * (num_lines << v_zoom);
                }
            }
            block += 4 << h_zoom;
            ref_block += 4 << h_zoom;
        }
        ref_block += blk_row_offset;
        block += blk_row_offset;
    }
    return ERR_NONE;
}

static int decode_cell(Indeo3 *d, Iv3Plane *p, Cell *cell, const uint8_t *data_ptr, const uint8_t *last_ptr)
{   /* one VQ cell: descriptor byte (mode, codebook), then the coded blocks. Returns the bytes used. */
    const uint8_t *start = data_ptr;
    unsigned code;
    int mode, vq_index, prim, second, x, err, swap_quads[2];
    ptrdiff_t off;
    uint8_t *block, *ref_block = NULL;
    const vqEntry *delta[2];
    if (data_ptr >= last_ptr) return ERR_OUT_OF_DATA;
    code = *data_ptr++;
    mode = (int)(code >> 4);
    vq_index = (int)(code & 0xF);
    off = (ptrdiff_t)(cell->ypos << 2) * p->pitch + (cell->xpos << 2);
    block = p->pixels[d->bufSel] + off;

    if (!cell->mv) ref_block = block - p->pitch;                /* intra: predict from the line above */
    else if (mode >= 10) {                                      /* inter 10/11: start from the moved cell */
        if (copy_cell(d, p, cell) < 0) return ERR_BAD_DATA;
    } else {                                                    /* inter 0-4: the moved reference */
        int mvy = cell->mv[0], mvx = cell->mv[1];
        if (!mv_ok(p, cell, mvx, mvy)) return ERR_BAD_DATA;
        ref_block = p->pixels[d->bufSel ^ 1] + off + (ptrdiff_t)mvy * p->pitch + mvx;
    }

    if (mode == 1 || mode == 4) {                               /* two codebooks from the alternative table */
        code = d->altQuant[vq_index];
        prim = (int)(code >> 4) + d->cbOffset;
        second = (int)(code & 0xF) + d->cbOffset;
    } else {
        vq_index += d->cbOffset;
        prim = second = vq_index;
    }
    if (prim >= 24 || second >= 24) return ERR_BAD_DATA;
    delta[0] = &vq_tab[second];
    delta[1] = &vq_tab[prim];
    swap_quads[0] = second >= 16;
    swap_quads[1] = prim >= 16;

    if (vq_index >= 8 && ref_block)                             /* requantise the prediction line */
        for (x = 0; x < cell->width << 2; x++) ref_block[x] = requant_tab[vq_index & 7][ref_block[x] & 127];

    switch (mode) {
    case 0: case 1: case 3: case 4:
        if (mode >= 3 && cell->mv) return ERR_BAD_DATA;
        err = decode_cell_data(d, cell, block, ref_block, p->pitch, 0, mode >= 3, mode, delta, swap_quads, &data_ptr, last_ptr);
        break;
    case 10: case 11:
        if (mode == 10 && !cell->mv)
            err = decode_cell_data(d, cell, block, ref_block, p->pitch, 1, 1, mode, delta, swap_quads, &data_ptr, last_ptr);
        else {
            if (mode == 11 && !cell->mv) return ERR_BAD_DATA;
            err = decode_cell_data(d, cell, block, block, p->pitch, mode == 10, 1, mode, delta, swap_quads, &data_ptr, last_ptr);
        }
        break;
    default:
        return ERR_UNSUPPORTED;
    }
    if (err) return err;
    return (int)(data_ptr - start);
}

static int cell_fits(const Iv3Plane *p, const Cell *c)
{
    return c->xpos + c->width <= (p->width >> 2) && c->ypos + c->height <= (p->height >> 2);
}

#define SPLIT_CELL(size) ((size) > 2 ? ((((size) + 2) >> 2) << 1) : 1)

static int parse_bintree(Indeo3 *d, Iv3Plane *p, int code, Cell *ref_cell, int depth, int strip_width)
{   /* the motion-compensation tree, then the VQ tree: split, intra/null, inter/data */
    Cell cur;
    int used;
    if (depth <= 0) return ERR_BAD_DATA;
    cur = *ref_cell;
    if (code == H_SPLIT) {
        cur.height = SPLIT_CELL(ref_cell->height);
        ref_cell->ypos += cur.height;
        ref_cell->height -= cur.height;
        if (ref_cell->height <= 0 || cur.height <= 0) return ERR_BAD_DATA;
    } else if (code == V_SPLIT) {
        if (cur.width > strip_width) cur.width = (cur.width <= (strip_width << 1) ? 1 : 2) * strip_width;   /* strips first */
        else cur.width = SPLIT_CELL(ref_cell->width);
        ref_cell->xpos += cur.width;
        ref_cell->width -= cur.width;
        if (ref_cell->width <= 0 || cur.width <= 0) return ERR_BAD_DATA;
    }

    while (d->bitEnd - d->bitPos >= 2) {
        RESYNC_BITSTREAM;
        if (d->bitEnd - d->bitPos < 2) return ERR_BAD_DATA;
        switch (code = get_bits(d, 2)) {
        case H_SPLIT:
        case V_SPLIT:
            if (parse_bintree(d, p, code, &cur, depth - 1, strip_width)) return ERR_BAD_DATA;
            break;
        case INTRA_NULL:
            if (!cur.tree) {                                    /* MC tree: intra, enter the VQ tree */
                cur.mv = NULL;
                cur.tree = 1;
            } else {                                            /* VQ tree: null cell = copy (code 1 "skip" alike) */
                RESYNC_BITSTREAM;
                code = get_bits(d, 2);
                if (code >= 2) return ERR_BAD_DATA;
                if (!cell_fits(p, &cur)) return ERR_BAD_DATA;
                return copy_cell(d, p, &cur);
            }
            break;
        case INTER_DATA:
            if (!cur.tree) {                                    /* MC tree: a motion vector index byte */
                unsigned idx;
                if (!d->needResync) d->nextCellData = d->bits + ((d->bitPos + 7) >> 3);
                if (d->nextCellData >= d->lastByte) return ERR_BAD_DATA;
                idx = *d->nextCellData++;
                if ((int)idx >= d->numVectors) return ERR_BAD_DATA;
                cur.mv = d->mcVectors + idx * 2;
                cur.tree = 1;
                UPDATE_BITPOS(8);
            } else {                                            /* VQ tree: the cell's data */
                if (!d->needResync) d->nextCellData = d->bits + ((d->bitPos + 7) >> 3);
                if (!cell_fits(p, &cur)) return ERR_BAD_DATA;
                used = decode_cell(d, p, &cur, d->nextCellData, d->lastByte);
                if (used < 0) return ERR_BAD_DATA;
                UPDATE_BITPOS(used << 3);
                d->nextCellData += used;
                return 0;
            }
            break;
        }
    }
    return ERR_BAD_DATA;
}

static int decode_plane(Indeo3 *d, Iv3Plane *p, const uint8_t *data, int32_t size, int strip_width)
{   /* u32 motion vector count, the vectors (int8 y, x), then the tree bitstream */
    Cell cell;
    uint32_t n;
    if (size < 4) return ERR_BAD_DATA;
    n = rd32(data); data += 4; size -= 4;
    if (n > 256 || (int32_t)(n * 2) > size) return ERR_BAD_DATA;
    d->numVectors = (int)n;
    d->mcVectors = n ? (const int8_t *)data : NULL;
    d->bits = data + n * 2;
    d->bitPos = 0;
    d->bitEnd = (size - (int32_t)n * 2) * 8;
    d->skipBits = 0;
    d->needResync = 0;
    d->lastByte = data + size;
    cell.xpos = cell.ypos = 0;
    cell.width = p->width >> 2;
    cell.height = p->height >> 2;
    cell.tree = 0;
    cell.mv = NULL;
    return parse_bintree(d, p, INTRA_NULL, &cell, CELL_STACK_MAX, strip_width);
}

/* ------------------------------------------------------------------------------------------------ frames */

int iv3_init(Indeo3 *d, int width, int height)
{
    static int tabs;
    /* luma: the picture size (even); chroma: a quarter of it, rounded up to 4; rows padded to 16 bytes */
    int lw = (width + 1) & ~1, lh = (height + 1) & ~1, cw = ((lw >> 2) + 3) & ~3, ch = ((lh >> 2) + 3) & ~3, k, b;
    if (!tabs) { build_requant_tab(); tabs = 1; }
    memset(d, 0, sizeof *d);
    if (width <= 0 || height <= 0 || width > 4096 || height > 4096) return -1;
    d->width = width; d->height = height;
    for (k = 0; k < 3; k++) {
        Iv3Plane *p = &d->planes[k];
        p->width = k ? cw : lw;
        p->height = k ? ch : lh;
        p->pitch = (p->width + 15) & ~15;
        for (b = 0; b < 2; b++) {
            p->buffers[b] = (uint8_t *)calloc((size_t)p->pitch * (size_t)(p->height + 1), 1);
            if (!p->buffers[b]) { iv3_free(d); return -1; }
            memset(p->buffers[b], 0x40, (size_t)p->pitch);    /* the intra prediction line: mid grey */
            p->pixels[b] = p->buffers[b] + p->pitch;
        }
    }
    return 0;
}

void iv3_free(Indeo3 *d)
{
    int k;
    for (k = 0; k < 3; k++) { free(d->planes[k].buffers[0]); free(d->planes[k].buffers[1]); }
    memset(d, 0, sizeof *d);
}

int iv3_decode(Indeo3 *d, const uint8_t *buf, size_t len)
{
    uint32_t frame_num, word2, check, osize, dsize, starts[3], ends[3];
    const uint8_t *bs;
    int i, j, w, h;
    if (len < 16 + 48) { if (len >= 16) return 0; d->errors++; return -1; }
    frame_num = rd32(buf); word2 = rd32(buf + 4); check = rd32(buf + 8); osize = rd32(buf + 12);
    if ((frame_num ^ word2 ^ osize ^ 0x46524D48u /* "FRMH" */) != check) { d->errors++; return -1; }
    bs = buf + 16;
    if (rd16(bs) != 32) { d->errors++; return -1; }            /* codec version */
    d->frameFlags = rd16(bs + 2);
    dsize = (rd32(bs + 4) + 7) >> 3;
    d->cbOffset = bs[8];
    if (dsize == 16) return 0;                                 /* a sync (null) frame */
    if (dsize > len - 16) dsize = (uint32_t)(len - 16);
    h = rd16(bs + 12); w = rd16(bs + 14);
    if (w != d->width || h != d->height) { d->errors++; return -1; }
    starts[0] = rd32(bs + 16); starts[1] = rd32(bs + 20); starts[2] = rd32(bs + 24);   /* Y, V, U */
    for (j = 0; j < 3; j++) {
        ends[j] = dsize;
        for (i = 2; i >= 0; i--) if (starts[i] < ends[j] && starts[i] > starts[j]) ends[j] = starts[i];
    }
    for (j = 0; j < 3; j++)
        if (starts[j] < 48 || starts[j] >= dsize || ends[j] <= starts[j]) { d->errors++; return -1; }
    d->altQuant = bs + 32;
    if (d->frameFlags & (BS_8BIT_PEL | BS_MV_X_HALF | BS_MV_Y_HALF)) { d->errors++; return -1; }
    d->bufSel = (d->frameFlags >> BS_BUFFER) & 1;
    if (decode_plane(d, &d->planes[0], bs + starts[0], (int32_t)(ends[0] - starts[0]), 40) ||
        decode_plane(d, &d->planes[1], bs + starts[2], (int32_t)(ends[2] - starts[2]), 10) ||   /* U */
        decode_plane(d, &d->planes[2], bs + starts[1], (int32_t)(ends[1] - starts[1]), 10)) {   /* V */
        d->errors++;
        return -1;
    }
    d->frames++;
    return 1;
}

static uint8_t clip8(int v) { return (uint8_t)(v < 0 ? 0 : v > 255 ? 255 : v); }

void iv3_to_bgr(const Indeo3 *d, uint8_t *bgr, int stride)
{   /* samples are 7-bit (x2 for 8-bit); BT.601 studio range */
    const Iv3Plane *py = &d->planes[0], *pu = &d->planes[1], *pv = &d->planes[2];
    int x, y;
    for (y = 0; y < d->height; y++) {
        const uint8_t *ys = py->pixels[d->bufSel] + (ptrdiff_t)y * py->pitch;
        const uint8_t *us = pu->pixels[d->bufSel] + (ptrdiff_t)(y >> 2) * pu->pitch;
        const uint8_t *vs = pv->pixels[d->bufSel] + (ptrdiff_t)(y >> 2) * pv->pitch;
        uint8_t *o = bgr + (ptrdiff_t)y * stride;
        for (x = 0; x < d->width; x++) {
            int Y = ((ys[x] & 0x7F) << 1) - 16, U = ((us[x >> 2] & 0x7F) << 1) - 128, V = ((vs[x >> 2] & 0x7F) << 1) - 128;
            int c = 298 * Y + 128;
            o[3 * x + 2] = clip8((c + 409 * V) >> 8);
            o[3 * x + 1] = clip8((c - 100 * U - 208 * V) >> 8);
            o[3 * x + 0] = clip8((c + 516 * U) >> 8);
        }
    }
}
