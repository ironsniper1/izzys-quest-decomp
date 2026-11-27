/*
 * scene_render - play a take on the Stage and save frames.
 *   scene_render <gamedir> <TAKE> <ticks> <out.bmp> [every]
 * Runs the take's statements and the 60 Hz frame update for `ticks` ticks; writes the last frame to out.bmp,
 * or every `every` ticks to out_NNNN.bmp when `every` is given.
 */
#include "../scene.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv)
{
    static Screen scr;
    static Stage st;
    static Scene sc;
    DatDir d; FILE *dat; char p[1024];
    int32_t ticks, t, every = 0;
    if (argc < 5) { fprintf(stderr, "usage: scene_render <gamedir> <TAKE> <ticks> <out.bmp> [every]\n"); return 2; }
    ticks = atol(argv[3]);
    if (argc > 5) every = atol(argv[5]);
    sprintf(p, "%s/IZZY.DIR", argv[1]);
    if (dat_dir_load(&d, p) != 0) { fprintf(stderr, "cannot read %s\n", p); return 1; }
    sprintf(p, "%s/IZZYCD1.DAT", argv[1]);
    dat = fopen(p, "rb");
    if (!dat) { fprintf(stderr, "cannot open %s\n", p); return 1; }
    stage_init(&st, &scr);
    if (scene_open(&sc, &st, NULL, &d, dat, argv[2]) != 0) { fprintf(stderr, "cannot open take %s\n", argv[2]); return 1; }
    for (t = 0; t <= ticks; t++) {
        scene_tick(&sc, t);
        stage_FrameUpdate(&st, t);
        if (every > 0 && t % every == 0) {
            char out[1024], base[1000];
            strncpy(base, argv[4], sizeof base - 1); base[sizeof base - 1] = 0;
            if (strlen(base) > 4) base[strlen(base) - 4] = 0;
            sprintf(out, "%s_%04ld.bmp", base, (long)t);
            render_save_bmp(&scr, out);
        }
    }
    if (!every) render_save_bmp(&scr, argv[4]);
    printf("%s: %ld statements, %d files loaded, %ld missing\n", argv[2], sc.run.executed, sc.nfiles, sc.missing);
    if (getenv("SCENE_DUMP")) {
        int s;
        printf("now=%ld anim=%d wait=%d/%ld\n", (long)st.now, st.animRunning, st.waiting, (long)st.waitDuration);
        for (s = 0; s < STAGE_SLOTS; s++) {
            const StageSlot *q = &st.slot[s];
            if (!q->flags && !q->havePack) continue;
            printf("slot %3d flags %04x seq %d dir %d frame %d cel %d nF %d nS %d x %ld y %ld z %d scale %ld next %ld bounds %d,%d-%d,%d\n",
                   s, q->flags, q->seq, q->dir, q->frame, q->cel, q->nFrames, q->nSeq, (long)q->x, (long)q->y, q->depth,
                   (long)q->scale, (long)q->nextFrameTime, q->bounds.left, q->bounds.top, q->bounds.right, q->bounds.bottom);
        }
    }
    scene_close(&sc);
    fclose(dat);
    dat_dir_free(&d);
    return 0;
}
