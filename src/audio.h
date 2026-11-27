/*
 * audio.h - the game's 3-channel software wave mixer (orig: the WavePlayer at Game+0x1c).
 *
 * Sources are raw 8-bit unsigned PCM at 22050 Hz: "MONO" (1 byte per frame) or "STER" (2 bytes, left then
 * right) streams, or the data of a RIFF WAVE file. Output is 16-bit signed stereo at 22050 Hz (the original's
 * normal mode; its 8-bit mono fallback for old cards is not reproduced).
 * Each source sample becomes ((s << 8) ^ 0x8000) >> (8 - level) and is added into the output without
 * clamping (orig: 1000:0038 audio_MixU8, 1000:0170 audio_MixS16 - the "S16" one mixes 8-bit stereo pairs).
 * Play modes (wave_PlayStream's flags): 1 mono (else stereo), 4 loop (and use the music volume), 8 append to
 * the channel's queue of parts (up to 150) instead of restarting it.
 */
#ifndef IZZY_AUDIO_H
#define IZZY_AUDIO_H

#include "izzy_common.h"

#define WAVE_CHANNELS 3
#define WAVE_QUEUE 150
#define WAVE_RATE 22050

typedef struct WavePart { uint8_t *data; uint32_t len; } WavePart;

typedef struct WaveChannel {
    int active;                  /* +0x0e */
    int mono;                    /* +0x26: 1 mono, 2 stereo */
    int loop;                    /* +0x32 */
    int level;                   /* +0x2c: 1..8 */
    WavePart part;               /* the part playing (start / length) */
    uint32_t pos;                /* byte position in it */
    WavePart queue[WAVE_QUEUE];  /* +0xe6 / +0x7ee */
    int queued, next;            /* +0xef6 / +0xefc */
} WaveChannel;

typedef struct WaveMixer {
    WaveChannel ch[WAVE_CHANNELS];
    int speechVolume, musicVolume;   /* DS:05be / DS:05c0 added to a part's volume */
    int masterVolume;                /* the AudioMgr's +0x30 added at mix time */
} WaveMixer;

void wave_init(WaveMixer *m, int speechVolume, int musicVolume, int masterVolume);
void wave_shutdown(WaveMixer *m);
/* orig: 1010:8e80 wave_PlayStream - data: a RIFF WAVE file, or a "MONO"/"STER" stream (len includes the
 * header); the mixer keeps its own copy. volume 1..8; mode as above. */
void wave_play(WaveMixer *m, int channel, const uint8_t *data, uint32_t len, int volume, unsigned mode);
/* orig: 1010:919e audio_StopChannel (channel -1 = all, 1010:8ac8 wave_Stop) */
void wave_stop(WaveMixer *m, int channel);
int  wave_busy(const WaveMixer *m, int channel);
/* orig: 1010:924a - mix `frames` stereo frames into out (interleaved L/R) */
void wave_mix(WaveMixer *m, int16_t *out, int frames);

#endif
