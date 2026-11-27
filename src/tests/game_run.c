/*
 * game_run - run the whole game (VET + takes + stage) from @START with no input.
 *   game_run <gamedir> <ticks> [out.bmp] [every]
 * Prints every node change and take start; saves the last frame (or one every `every` ticks).
 */
#include "../game.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static Game g;

int main(int argc, char **argv)
{
    int32_t ticks, t, every = 0;
    int lastNode = -1; long clicks = 0;
    char lastTake[16] = "";
    if (argc < 3) { fprintf(stderr, "usage: game_run <gamedir> <ticks> [out.bmp] [every]\n"); return 2; }
    setvbuf(stdout, NULL, _IONBF, 0);
    ticks = atol(argv[2]);
    if (argc > 4) every = atol(argv[4]);
    if (game_open(&g, argv[1], 1) != 0) { fprintf(stderr, "cannot open the game in %s\n", argv[1]); return 1; }
    FILE *wav = getenv("GAME_WAV") ? fopen(getenv("GAME_WAV"), "wb") : NULL;
    long wavFrames = 0; static int16_t abuf[2 * 800];
    if (wav) { uint8_t hdr[44] = {0}; fwrite(hdr, 1, 44, wav); }
    for (t = 0; t <= ticks; t++) {
        game_idle(&g, t);
        game_idle(&g, t);
        if (wav) { long want = (long)(t + 1) * 22050 / 60 - wavFrames; game_audio_mix(&g, abuf, (int)want); fwrite(abuf, 4, (size_t)want, wav); wavFrames += want; }
        if (getenv("GAME_TYPE") && t == atol(getenv("GAME_TYPE_AT") ? getenv("GAME_TYPE_AT") : "0")) {
            const char *k = getenv("GAME_TYPE");   /* scripted keys; '|' = Enter */
            for (; *k; k++) game_char(&g, *k == '|' ? 13 : *k);
        }
        if (getenv("GAME_AUTOPLAY") && t > 12100 && t % 120 == 0) {   /* random click on something clickable */
            int cand[64][2], n = 0, i, k;
            for (i = 0; i < UI_HOTSPOTS; i++)
                if ((g.ui.bi->hotspotsEnabled & (1u << i)) && g.ui.spot[i].active && n < 64) {
                    cand[n][0] = (g.ui.spot[i].x[0] + g.ui.spot[i].x[3]) / 2; cand[n][1] = (g.ui.spot[i].y[0] + g.ui.spot[i].y[3]) / 2; n++;
                }
            for (k = 0x21; k < 0x65; k++) {
                const StageSlot *q = &g.stage.slot[k];
                if (g.ui.cur[k - 0x20] > 1 && (q->flags & 1) && q->bounds.right > q->bounds.left && n < 64) {
                    cand[n][0] = (q->bounds.left + q->bounds.right) / 2; cand[n][1] = (q->bounds.top + q->bounds.bottom) / 2; n++;
                }
            }
            if (n) {
                static unsigned seed = 0; int c;
                if (!seed) seed = (unsigned)atol(getenv("GAME_AUTOPLAY")) * 2654435761u + 1;
                seed = seed * 1103515245u + 12345u; c = (int)((seed >> 16) % (unsigned)n);
                if (game_click(&g, cand[c][0], cand[c][1]) != 0) clicks++;
            }
        }
        if (getenv("GAME_CLICKS")) {           /* "tick:x,y;tick:x,y;..." */
            const char *q = getenv("GAME_CLICKS");
            while (q && *q) {
                long at = 0; int cx = 0, cy = 0;
                if (sscanf(q, "%ld:%d,%d", &at, &cx, &cy) == 3 && at == t)
                    printf("t=%6ld click %d,%d -> %d\n", (long)t, cx, cy, game_click(&g, cx, cy));
                q = strchr(q, ';'); if (q) q++;
            }
        }
        if (getenv("GAME_CLICK") && t == atol(getenv("GAME_CLICK_AT") ? getenv("GAME_CLICK_AT") : "0")) {
            int cx = 0, cy = 0; sscanf(getenv("GAME_CLICK"), "%d,%d", &cx, &cy);
            printf("t=%6ld click %d,%d -> %d\n", (long)t, cx, cy, game_click(&g, cx, cy));
        }
        if (g.vm.currentNode != lastNode) {
            lastNode = g.vm.currentNode;
            printf("t=%6ld node %s\n", (long)t, g.vm.nodes[lastNode].name);
        }
        if (strcmp(lastTake, g.takeName) != 0 || (g.loadState == 2 && g.takeClock == 0)) {
            if (strcmp(lastTake, g.takeName) != 0) printf("t=%6ld take %s\n", (long)t, g.takeName);
            strcpy(lastTake, g.takeName);
        }
        if (every > 0 && argc > 3 && t % every == 0) {
            char out[1024], base[1000];
            strncpy(base, argv[3], sizeof base - 1); base[sizeof base - 1] = 0;
            if (strlen(base) > 4) base[strlen(base) - 4] = 0;
            sprintf(out, "%s_%06ld.bmp", base, (long)t);
            render_save_bmp(&g.screen, out);
        }
    }
    if (argc > 3 && !every) render_save_bmp(&g.screen, argv[3]);
    if (wav) {   /* RIFF header */
        uint8_t h[44] = { 'R','I','F','F',0,0,0,0,'W','A','V','E','f','m','t',' ',16,0,0,0,1,0,2,0, 0x22,0x56,0,0, 0x88,0x58,1,0, 4,0,16,0, 'd','a','t','a' };
        uint32_t n = (uint32_t)wavFrames * 4, r = n + 36; int i;
        for (i = 0; i < 4; i++) { h[4 + i] = (uint8_t)(r >> (8 * i)); }
        fseek(wav, 0, SEEK_SET); fwrite(h, 1, 40, wav); fputc(n & 255, wav); fputc((n >> 8) & 255, wav); fputc((n >> 16) & 255, wav); fputc(n >> 24, wav); fclose(wav);
    }
    printf("end: node %s, busy %x, takes started %ld (missing %ld), %ld clicks\n", g.vm.nodes[g.vm.currentNode].name,
           vet_get_busy(&g.vm), g.takesStarted, g.takesMissing, clicks);
    game_close(&g);
    return 0;
}
