/*
 * avi_dump.c - decode a game AVI with the built-in Indeo 3.2 decoder.
 *   avi_dump <file.avi> [out_prefix [frame ...]]   prints the stream info and decode results; writes
 *                                                  out_prefix_<frame>.bmp for each frame number given
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../avi.h"
#include "../indeo3.h"

static void save_bmp(const char *path, const uint8_t *bgr, int w, int h)
{   /* 24-bit bottom-up */
    int stride = (w * 3 + 3) & ~3, y;
    uint32_t size = 54 + (uint32_t)stride * (uint32_t)h;
    uint8_t hd[54] = { 'B', 'M' };
    FILE *f = fopen(path, "wb");
    uint8_t pad[3] = { 0, 0, 0 };
    if (!f) return;
#define W32(o, v) do { hd[o] = (uint8_t)(v); hd[o + 1] = (uint8_t)((v) >> 8); hd[o + 2] = (uint8_t)((v) >> 16); hd[o + 3] = (uint8_t)((v) >> 24); } while (0)
    W32(2, size); W32(10, 54); W32(14, 40); W32(18, (uint32_t)w); W32(22, (uint32_t)h);
    hd[26] = 1; hd[28] = 24;
    fwrite(hd, 1, 54, f);
    for (y = h - 1; y >= 0; y--) { fwrite(bgr + (size_t)y * (size_t)w * 3, 1, (size_t)w * 3, f); fwrite(pad, 1, (size_t)(stride - w * 3), f); }
    fclose(f);
}

int main(int argc, char **argv)
{
    Avi a;
    Indeo3 d;
    int i, k, shown = 0, nulls = 0;
    uint8_t *bgr;
    if (argc < 2 || avi_open(&a, argv[1]) != 0) { fprintf(stderr, "usage: avi_dump <file.avi> [out_prefix [frame ...]]\n"); return 2; }
    if (iv3_init(&d, (int)a.width, (int)a.height) != 0) return 1;
    bgr = (uint8_t *)malloc((size_t)a.width * a.height * 3);
    for (i = 0; i < a.nframes; i++) {
        int r = a.frames[i].size ? iv3_decode(&d, a.data + a.frames[i].offset, a.frames[i].size) : 0;
        if (r == 0) nulls++;
        if (r > 0) shown++;
        for (k = 3; k < argc; k++)
            if (atoi(argv[k]) == i) {
                char p[1024];
                iv3_to_bgr(&d, bgr, (int)a.width * 3);
                snprintf(p, sizeof p, "%s_%03d.bmp", argv[2], i);
                save_bmp(p, bgr, (int)a.width, (int)a.height);
            }
    }
    printf("%s: %ux%u %.4s %.2f fps, %d frames (%d decoded, %d null, %d errors), audio %d Hz %d-bit x%d, %u ms\n",
           argv[1], a.width, a.height, (const char *)&a.handler, (double)a.rate / a.scale, a.nframes, shown, nulls, d.errors,
           a.sampleRate, a.bits, a.channels, avi_duration_ms(&a));
    free(bgr);
    iv3_free(&d);
    avi_close(&a);
    return d.errors ? 1 : 0;
}
