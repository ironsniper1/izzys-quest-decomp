/*
 * avi.c - the AVI reader (see avi.h).
 */
#include "avi.h"
#include "izzy_common.h"
#include <stdlib.h>
#include <string.h>

static uint32_t u32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }
static uint16_t u16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
#define FCC(a, b, c, d) ((uint32_t)(a) | ((uint32_t)(b) << 8) | ((uint32_t)(c) << 16) | ((uint32_t)(d) << 24))

typedef struct Ctx { Avi *a; int stream, vidStream, audStream, nstreams; size_t audioCap; int fcap; } Ctx;

static int add_frame(Ctx *c, uint32_t off, uint32_t size)
{
    Avi *a = c->a;
    if (a->nframes == c->fcap) {
        c->fcap = c->fcap ? c->fcap * 2 : 256;
        a->frames = (AviFrame *)realloc(a->frames, sizeof *a->frames * (size_t)c->fcap);
        if (!a->frames) return -1;
    }
    a->frames[a->nframes].offset = off;
    a->frames[a->nframes].size = size;
    a->nframes++;
    return 0;
}

static int add_audio(Ctx *c, const uint8_t *p, uint32_t size)
{
    Avi *a = c->a;
    if (a->audioLen + size > c->audioCap) {
        c->audioCap = (a->audioLen + size) * 2 + 65536;
        a->audio = (uint8_t *)realloc(a->audio, c->audioCap);
        if (!a->audio) return -1;
    }
    memcpy(a->audio + a->audioLen, p, size);
    a->audioLen += size;
    return 0;
}

static int walk(Ctx *c, size_t pos, size_t end)
{   /* chunks: id, size, data (padded to even); LISTs nest */
    Avi *a = c->a;
    while (pos + 8 <= end) {
        uint32_t id = u32(a->data + pos), size = u32(a->data + pos + 4);
        size_t body = pos + 8, next = body + size + (size & 1);
        if (body + size > end) size = (uint32_t)(end - body);
        if ((id == FCC('L','I','S','T') || id == FCC('R','I','F','F')) && size >= 4) {
            uint32_t type = u32(a->data + body);
            if (type == FCC('s','t','r','l')) c->stream = c->nstreams++;
            if (walk(c, body + 4, body + size) < 0) return -1;
        } else if (id == FCC('a','v','i','h') && size >= 40) {
            a->width = u32(a->data + body + 32);
            a->height = u32(a->data + body + 36);
        } else if (id == FCC('s','t','r','h') && size >= 32) {
            uint32_t type = u32(a->data + body);
            if (type == FCC('v','i','d','s') && c->vidStream < 0) {
                c->vidStream = c->stream;
                a->handler = u32(a->data + body + 4);
                a->scale = u32(a->data + body + 20);
                a->rate = u32(a->data + body + 24);
            } else if (type == FCC('a','u','d','s') && c->audStream < 0) c->audStream = c->stream;
        } else if (id == FCC('s','t','r','f')) {
            if (c->stream == c->audStream && size >= 16 && u16(a->data + body) == 1) {   /* WAVE_FORMAT_PCM */
                a->channels = u16(a->data + body + 2);
                a->sampleRate = (int)u32(a->data + body + 4);
                a->bits = u16(a->data + body + 14);
            } else if (c->stream == c->vidStream && size >= 40) {
                uint32_t comp = u32(a->data + body + 16);
                if (comp) a->handler = comp;
            }
        } else if (id != FCC('i','d','x','1')) {
            /* stream chunks "NNdc" / "NNdb" / "NNwb" */
            uint8_t d0 = (uint8_t)id, d1 = (uint8_t)(id >> 8);
            if (d0 >= '0' && d0 <= '9' && d1 >= '0' && d1 <= '9') {
                int s = (d0 - '0') * 10 + (d1 - '0');
                uint16_t kind = (uint16_t)(id >> 16);
                /* video: "dc" / "db", or - as in these files - the codec's two characters ("0032" for IV32) */
                if (s == c->vidStream && kind != ('w' | ('b' << 8)) && kind != ('p' | ('c' << 8))) {
                    if (add_frame(c, (uint32_t)body, size) < 0) return -1;
                } else if (s == c->audStream && kind == ('w' | ('b' << 8))) {
                    if (add_audio(c, a->data + body, size) < 0) return -1;
                }
            }
        }
        if (next <= pos) break;
        pos = next;
    }
    return 0;
}

int avi_open_memory(Avi *a, uint8_t *data, size_t len)
{
    Ctx c;
    memset(a, 0, sizeof *a);
    a->data = data; a->len = len;
    if (!data || len < 12 || u32(data) != FCC('R','I','F','F') || u32(data + 8) != FCC('A','V','I',' ')) return -1;
    memset(&c, 0, sizeof c);
    c.a = a; c.stream = -1; c.vidStream = -1; c.audStream = -1;
    if (walk(&c, 0, len) < 0 || c.vidStream < 0 || !a->width || !a->height) return -1;
    if (!a->rate || !a->scale) { a->rate = 15; a->scale = 1; }
    return 0;
}

int avi_open(Avi *a, const char *path)
{
    size_t len;
    uint8_t *d = izzy_read_file(path, &len);
    if (!d) { memset(a, 0, sizeof *a); return -1; }
    if (avi_open_memory(a, d, len) < 0) { avi_close(a); return -1; }
    return 0;
}

void avi_close(Avi *a)
{
    free(a->data); free(a->frames); free(a->audio);
    memset(a, 0, sizeof *a);
}

int avi_frame_at(const Avi *a, uint32_t ms)
{
    uint64_t f = (uint64_t)ms * a->rate / ((uint64_t)a->scale * 1000);
    if (a->nframes <= 0) return -1;
    return f >= (uint64_t)a->nframes ? a->nframes - 1 : (int)f;
}

uint32_t avi_duration_ms(const Avi *a)
{
    uint32_t video = a->rate ? (uint32_t)((uint64_t)a->nframes * a->scale * 1000 / a->rate) : 0, audio = 0;
    if (a->sampleRate > 0 && a->channels > 0 && a->bits > 0)
        audio = (uint32_t)((uint64_t)a->audioLen * 1000 / ((uint64_t)a->sampleRate * a->channels * (a->bits / 8)));
    return video > audio ? video : audio;
}
