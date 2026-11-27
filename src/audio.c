/*
 * audio.c - the wave mixer (see audio.h).
 */
#include "audio.h"
#include <stdlib.h>
#include <string.h>

static void part_free(WavePart *p) { free(p->data); p->data = NULL; p->len = 0; }

static WavePart part_copy(const uint8_t *data, uint32_t len)
{   /* skip the header: RIFF -> 0x2c bytes, "MONO"/"STER" -> 8 bytes (1010:12e4 case A1) */
    WavePart p = { NULL, 0 };
    uint32_t skip = (len >= 4 && (data[0] == 'R' || data[0] == 'r')) ? 0x2c : 8;
    if (len <= skip) return p;
    p.len = len - skip;
    p.data = (uint8_t *)malloc(p.len);
    if (!p.data) { p.len = 0; return p; }
    memcpy(p.data, data + skip, p.len);
    return p;
}

void wave_init(WaveMixer *m, int speechVolume, int musicVolume, int masterVolume)
{
    memset(m, 0, sizeof *m);
    m->speechVolume = speechVolume; m->musicVolume = musicVolume; m->masterVolume = masterVolume;
}

static void channel_clear(WaveChannel *c)
{   /* (orig: audio_ReleaseChannel releases the assets) */
    int i;
    part_free(&c->part);
    for (i = c->next; i < c->queued; i++) part_free(&c->queue[i]);
    c->queued = c->next = 0; c->pos = 0; c->active = 0;
}

void wave_shutdown(WaveMixer *m) { wave_stop(m, -1); }

void wave_play(WaveMixer *m, int channel, const uint8_t *data, uint32_t len, int volume, unsigned mode)
{   /* orig: 1010:8e80 wave_PlayStream (1010:5a6a sfx_Register / 1010:5b18 sfx_Lookup feed it from game.c) */
    WaveChannel *c;
    int v;
    if (channel < 0 || channel >= WAVE_CHANNELS || !data) return;
    c = &m->ch[channel];
    if (volume < 1) volume = 1; else if (volume > 8) volume = 8;
    v = volume + ((mode & 4) ? m->musicVolume : m->speechVolume);
    if (v > 8) v = 8;
    v -= 1;
    if (v < 1) v = 1;
    if ((mode & 8) && c->active) {                       /* append a part */
        if (c->queued < WAVE_QUEUE) c->queue[c->queued++] = part_copy(data, len);
        return;
    }
    if (c->active) channel_clear(c);
    c->part = part_copy(data, len);
    c->pos = 0;
    c->level = v;
    c->mono = (mode & 1) ? 1 : 2;
    c->loop = (mode & 4) ? 1 : 0;
    c->queued = c->next = 0;
    c->active = c->part.len > 0;
}

void wave_stop(WaveMixer *m, int channel)
{   /* orig: 1010:919e audio_StopChannel / 1010:8ac8 wave_Stop */
    int i;
    if (channel == -1) { for (i = 0; i < WAVE_CHANNELS; i++) channel_clear(&m->ch[i]); return; }
    if (channel >= 0 && channel < WAVE_CHANNELS) channel_clear(&m->ch[channel]);
}

int wave_busy(const WaveMixer *m, int channel) { return channel >= 0 && channel < WAVE_CHANNELS && m->ch[channel].active; }

void wave_mix(WaveMixer *m, int16_t *out, int frames)
{   /* orig: 1010:924a, 1010:0e54 - the mixer pass (one waveOut buffer of 1838 frames per call there; any size here) */
    int ci, f;
    memset(out, 0, sizeof(int16_t) * 2 * (size_t)frames);          /* 1000:0010 clear */
    for (ci = 0; ci < WAVE_CHANNELS; ci++) {
        WaveChannel *c = &m->ch[ci];
        int level, shift;
        if (!c->active) continue;
        level = c->level + m->masterVolume;
        if (level > 8) level = 8;
        if (level < 1) level = 1;
        shift = 8 - level;
        for (f = 0; f < frames && c->active; f++) {
            uint32_t need = c->mono == 1 ? 1 : 2;
            if (c->pos + need > c->part.len) {                       /* part finished */
                if (c->loop) c->pos = 0;
                else if (c->next < c->queued) { part_free(&c->part); c->part = c->queue[c->next]; c->queue[c->next].data = NULL; c->next++; c->pos = 0; }
                else { channel_clear(c); break; }
                if (c->pos + need > c->part.len) { channel_clear(c); break; }
            }
            if (c->mono == 1) {
                int16_t s = (int16_t)(((uint16_t)c->part.data[c->pos] << 8) ^ 0x8000);
                int v = s >> shift;
                out[2 * f] = (int16_t)(out[2 * f] + v);
                out[2 * f + 1] = (int16_t)(out[2 * f + 1] + v);
            } else {
                int16_t l = (int16_t)(((uint16_t)c->part.data[c->pos] << 8) ^ 0x8000);
                int16_t r = (int16_t)(((uint16_t)c->part.data[c->pos + 1] << 8) ^ 0x8000);
                out[2 * f] = (int16_t)(out[2 * f] + (l >> shift));
                out[2 * f + 1] = (int16_t)(out[2 * f + 1] + (r >> shift));
            }
            c->pos += need;
        }
    }
}
