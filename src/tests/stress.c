/*
 * stress.c - play the game unattended to find bugs.
 *   stress <gamedir> <seeds> <minutes per game>   (scratch .ini / .sav files go to the current folder;
 *   STRESS_FIRST=n starts at seed n, for running several in parallel)
 * Each game: the intro, a name, START GAME, then every 1-2 s a click on something clickable (sometimes anywhere),
 * now and then a typed key, a save + reload into a second Game (the variables must survive), and a New Game.
 * Reported: VET runtime errors, missing takes / pictures, stalls (nothing clickable, no take or narration running
 * and no node change for 60 s), nodes visited, and the AVIs / medal scenes / announcements seen.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../game.h"

static long g_errors;
static char g_lastError[200];
static void on_error(void *ctx, VetVM *vm, const char *msg)
{
    (void)ctx; (void)vm;
    g_errors++;
    strncpy(g_lastError, msg, sizeof g_lastError - 1);
}

static int g_aviRequests; static char g_aviLast[64];
static int fake_avi(void *ctx, const char *path, int x, int y, int w, int h)
{   /* a pretend player: every request "plays" for 2 s (the harness ends it) */
    (void)ctx; (void)x; (void)y; (void)w; (void)h;
    g_aviRequests++; strncpy(g_aviLast, path, sizeof g_aviLast - 1);
    return 1;
}

static unsigned rnd(unsigned *s) { *s = *s * 1103515245u + 12345u; return (*s >> 16) & 0x7fff; }

static int clickables(Game *g, int cand[64][2])
{
    int n = 0, i, k;
    for (i = 0; i < UI_HOTSPOTS; i++)
        if ((g->ui.bi->hotspotsEnabled & (1u << i)) && g->ui.spot[i].active && n < 64) {
            cand[n][0] = (g->ui.spot[i].x[0] + g->ui.spot[i].x[3]) / 2; cand[n][1] = (g->ui.spot[i].y[0] + g->ui.spot[i].y[3]) / 2; n++;
        }
    for (k = 0x21; k < 0x65; k++) {
        const StageSlot *q = &g->stage.slot[k];
        if (g->ui.cur[k - 0x20] > 1 && (q->flags & 1) && q->bounds.right > q->bounds.left && n < 64) {
            cand[n][0] = (q->bounds.left + q->bounds.right) / 2; cand[n][1] = (q->bounds.top + q->bounds.bottom) / 2; n++;
        }
    }
    return n;
}

static Game g, g2;
static unsigned char visited[4096];

int main(int argc, char **argv)
{
    int seeds = argc > 2 ? atoi(argv[2]) : 3, s, problems = 0;
    long minutes = argc > 3 ? atol(argv[3]) : 20;
    if (argc < 2) { fprintf(stderr, "usage: stress <gamedir> [seeds] [minutes]\n"); return 2; }
    int first = getenv("STRESS_FIRST") ? atoi(getenv("STRESS_FIRST")) : 1;
    for (s = first; s < first + seeds; s++) {
        unsigned seed = (unsigned)s * 2654435761u + 7;
        int32_t t, lastChange = 0, end;
        int lastNode = -1, names = 0, saves = 0, loads = 0, newGames = 0, avis = 0, stalls = 0, clicks = 0, i, n;
        long takesAt = 0, missingAt = 0;
        char lastTake[16] = "", ini[600];
        int avisSeen = 0, comps = 0, medalScenes = 0, announce[4] = { 0, 0, 0, 0 };
        g_errors = 0; g_lastError[0] = 0;
        if (game_open(&g, argv[1], (unsigned)s) != 0) { printf("seed %d: cannot open\n", s); return 1; }
        snprintf(ini, sizeof ini, "_c_stress%d.ini", s);   /* in the current folder, not the game's */ remove(ini);
        g.ui.iniPath = ini;
        g.vm.onError = on_error;
        g.audio.playAvi = fake_avi; g_aviRequests = 0;
        end = (int32_t)(12000 + minutes * 3600);
        for (t = 0; t <= end; t++) {
            const char *node;
            game_idle(&g, t); game_idle(&g, t);
            if (g.vm.currentNode != lastNode) {
                lastNode = g.vm.currentNode; lastChange = t;
                if (lastNode >= 0 && lastNode < 4096) visited[lastNode] = 1;
                node = lastNode >= 0 ? g.vm.nodes[lastNode].name : "";
                if (!strncmp(node, "COMP_VIDEO_", 11)) comps++;
                if (!strncmp(node, "ACCEPT_SHOW_", 12) && strstr(node, "_R") == NULL && strlen(node) > 18) medalScenes++;
            }
            if (strcmp(lastTake, g.takeName) != 0) {
                strcpy(lastTake, g.takeName); lastChange = t;
                if (!strcmp(lastTake, "SIZ00011")) announce[1]++;
                if (!strcmp(lastTake, "SIZ00012")) announce[2]++;
                if (!strcmp(lastTake, "SIZ00013")) announce[3]++;
            }
            if (g.aviPlaying) { if (++avisSeen % 120 == 0) game_avi_finished(&g); }   /* end the pretend video after 2 s */
            node = g.vm.currentNode >= 0 ? g.vm.nodes[g.vm.currentNode].name : "";
            if (!strcmp(node, "ENTER_NAMES") && t % 300 == 0 && names < 40) {   /* type a name, press START */
                const char *nm = (names & 1) ? "zed" : "Abigail";
                for (i = 0; nm[i]; i++) game_char(&g, nm[i]);
                names++;
            }
            if (t > 12000 && t % (60 + (int)(rnd(&seed) % 60)) == 0) {
                int cand[64][2];
                n = clickables(&g, cand);
                if (n && rnd(&seed) % 10) { int k = (int)(rnd(&seed) % (unsigned)n); game_click(&g, cand[k][0], cand[k][1]); clicks++; }
                else { game_click(&g, (int)(rnd(&seed) % 640), (int)(rnd(&seed) % 480)); clicks++; }
                game_mouse_move(&g, (int)(rnd(&seed) % 640), (int)(rnd(&seed) % 480));
                if (rnd(&seed) % 40 == 0) game_char(&g, 'a' + (int)(rnd(&seed) % 26));
                if (rnd(&seed) % 25 == 0) game_char(&g, 8);
            }
            if (t > 15000 && t % 9000 == 4500) {                       /* save, load into a second game, compare */
                char sp[700]; FILE *f; int ok = 0, okl = 0, diff = 0, k;
                snprintf(sp, sizeof sp, "_c_stress%d.sav", s);
                if ((f = fopen(sp, "wb")) != NULL) { ok = game_save(&g, f); fclose(f); }
                saves++;
                if (ok && game_open(&g2, argv[1], 99) == 0) {
                    g2.ui.iniPath = ini;
                    if ((f = fopen(sp, "rb")) != NULL) { okl = game_load(&g2, f); fclose(f); }
                    for (k = 0; k < g.vm.nodeCount; k++)
                        if (g.vm.nodes[k].type == 2 && g.vm.nodes[k].value != g2.vm.nodes[k].value && strcmp(g.vm.nodes[k].name, "TIME")) diff++;
                    if (!okl || diff) { printf("seed %d t=%ld: save/load %s, %d variables differ\n", s, (long)t, okl ? "ok" : "FAILED", diff); problems++; }
                    else loads++;
                    for (k = 0; k < 600; k++) { game_idle(&g2, k); game_idle(&g2, k); }
                    game_close(&g2);
                }
            }
            if (t > 20000 && t % 54000 == 27000) { game_new_game(&g); newGames++; lastChange = t; }
            {   /* a stall: nothing to click, nothing playing, no change for 60 s */
                int cand[64][2];
                if (t - lastChange > 3600) {
                    n = clickables(&g, cand);
                    if (n == 0 && g.more && vet_get_busy(&g.vm) == 0 && !g.vm.running) {
                        printf("seed %d t=%ld: STALL at node %s take %s (busy %x, more %d)\n", s, (long)t, node, g.takeName, vet_get_busy(&g.vm), g.more);
                        stalls++; problems++;
                    }
                    lastChange = t;
                }
            }
        }
        (void)takesAt; (void)missingAt; (void)avis;
        n = 0; for (i = 0; i < 4096; i++) n += visited[i];
        printf("seed %d: %ld min, %d clicks, %ld takes (%ld missing), %d competition videos (%d requested), %d medal scenes, announcements gold %d silver %d bronze %d, "
               "%d saves / %d reloads ok, %d new games, VET errors %ld%s%s, stalls %d, nodes visited so far %d\n",
               s, minutes, clicks, g.takesStarted, g.takesMissing, comps, g_aviRequests, medalScenes, announce[1], announce[2], announce[3],
               saves, loads, newGames, g_errors, g_errors ? ": " : "", g_lastError, stalls, n);
        if (g_errors) problems++;
        game_close(&g);
    }
    printf("%d problems\n", problems);
    return problems ? 1 : 0;
}
