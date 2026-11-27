/*
 * avi.h - a small AVI (RIFF) reader for the game's videos: one video stream and one PCM audio stream.
 * The original played them with MCI "avivideo" (1008:7bae); this reads the frames and the sound for the port.
 */
#ifndef IZZY_AVI_H
#define IZZY_AVI_H

#include <stdint.h>
#include <stddef.h>

typedef struct AviFrame { uint32_t offset, size; } AviFrame;   /* into Avi.data */

typedef struct Avi {
    uint8_t  *data; size_t len;     /* the whole file */
    uint32_t  width, height, handler;   /* handler: the video FOURCC (e.g. 'IV32') */
    uint32_t  rate, scale;          /* frames per second = rate / scale */
    AviFrame *frames; int nframes;
    /* audio: PCM, concatenated */
    uint8_t  *audio; size_t audioLen;
    int       channels, sampleRate, bits;
} Avi;

int  avi_open(Avi *a, const char *path);         /* 0 on success */
int  avi_open_memory(Avi *a, uint8_t *data, size_t len);   /* takes ownership of data */
void avi_close(Avi *a);
/* the frame to show at time t (milliseconds from the start), clamped to the last frame */
int  avi_frame_at(const Avi *a, uint32_t ms);
uint32_t avi_duration_ms(const Avi *a);

#endif
