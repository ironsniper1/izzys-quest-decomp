/*
 * ui.c - hotspots and clicks (see ui.h).
 */
#include "ui.h"
#include "config.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>

#define DSTEXT(o) (0x10000L + (o))
#include "ui_controls.inc"

static void fmt_number(char *s, long v)
{   /* ltoa + orig: 1008:6efa - thousands commas */
    int len, groups, out;
    sprintf(s, "%ld", v);
    len = (int)strlen(s);
    if (len <= 0) return;
    groups = (len - 1) / 3; out = groups + len;
    if (groups && out < 10) {
        s[out] = 0;
        for (; groups; groups--) {
            s[out - 1] = s[len - 1]; s[out - 2] = s[len - 2]; len -= 3; s[out - 3] = s[len];
            out -= 4; s[out] = ',';
        }
    }
}

static int16_t read_elem(UiState *u, int nodeSlot, int index)
{   /* orig: 1018:5d4e / 1018:5db2 (vet_RandomPickA / B): jittered read of node[index] */
    int16_t v = 0, j = 0;
    int node = u->node[nodeSlot];
    if (!u->vm || node <= 0) return 0;
    if (vet_get_variable(u->vm, node, index, &v, &j) && j > 0) {
        int (*rnd)(void) = u->vm->rand ? u->vm->rand : vet_msvc_rand;
        int a = rnd() % (j + 1), b = rnd() % (j + 1);
        v = (int16_t)(v + a - b);
    }
    return v;
}

static char *ds_str(UiState *u, int off) { return (char *)u->ds + off; }
static char *name_of(UiState *u, int p) { return ds_str(u, 0x1ff6 + 0x20 * p); }

enum { N_PLAYERS, N_TURNS, N_PLAYER, N_GOLD, N_SILVER, N_BRONZE, N_BONUS, N_SUNCATCHER, N_COMPETE, N_MORPH,
       N_CORIBA, N_LEFT, N_RIGHT, N_EGG };

void ui_init(UiState *u, IzzyUi *bi, Stage *st, VetVM *vm, const NeResources *res, const uint8_t *dgroup, size_t dgroupLen)
{   /* orig: 1008:5fce ui_ctor, 1008:98ae ui_BuildControlTable, 1008:8bb0 (variable cache); the definitions made by
     * 1008:970c, 1008:9780, 1008:97b8, 1008:97ea, 1008:984c are the generated table in ui_controls.inc */
    static const char *names[14] = { "N_PLAYERS", "N_TURNS", "PLAYER", "GOLD", "SILVER", "BRONZE", "BONUS",
        "SUNCATCHER", "COMPETE_CARD", "MORPH_CARD", "CORIBA_CARD", "PLAYER_LEFT", "PLAYER_RIGHT", "EASTER_EGG" };
    size_t i;
    int k;
    memset(u, 0, sizeof *u);
    u->bi = bi; u->stage = st; u->vm = vm; u->res = res;
    ui_spot_remove(u, 0);
    if (dgroup) memcpy(u->ds, dgroup, dgroupLen < UI_DS_SIZE ? dgroupLen : UI_DS_SIZE);
    for (k = 0; k < UI_CONTROLS; k++) u->cur[k] = -1;
    for (i = 0; i < sizeof g_controls / sizeof g_controls[0]; i++) {
        const UiControlDef *d = &g_controls[i];
        if (d->ctrl >= 0 && d->ctrl < UI_CONTROLS && d->state >= 0 && d->state < UI_STATES) u->def[d->ctrl][d->state] = d;
    }
    {   /* 1008:97ea calls from 98ae: the font strips, bitmaps 402 / 403 in slots 0x66 / 0x67 */
        static const UiControlDef fonts[2] = { { 68, 2, 402, 0, 0, 0x7ffd, 0, 0, 1, 0, 0, 0 }, { 69, 2, 403, 0, 0, 0x7ffd, 0, 0, 1, 0, 0, 0 } };
        u->def[68][2] = &fonts[0]; u->def[69][2] = &fonts[1];
    }
    for (i = 0; i < sizeof g_controlIds / sizeof g_controlIds[0]; i++) {
        int c = (g_controlIds[i][0] - 0x2be) / 2;
        if (c >= 0 && c < UI_CONTROLS) u->ctrlId[c] = g_controlIds[i][1];
    }
    for (k = 0; k < 14; k++) if (vm) { int n = vet_find(vm, names[k]); u->node[k] = (int16_t)(n > 0 ? n : 0); }
    u->savedPanel = (int16_t)rd_i16(u->ds + 0x592);
    u->lastPlayer = u->last0458 = u->last045a = u->last045c = -1;
    if (st) { ui_set_control_state(u, 2, 68); ui_set_control_state(u, 2, 69); }  /* the two font strips */
}

/* the control slot of (ctrl, state): 970c gives ctrl + 0x20; 97ea gives an explicit slot (the fonts) */
static int def_slot(const UiControlDef *d) { return d->ctrl >= 68 ? (d->ctrl == 68 ? 0x66 : 0x67) : d->ctrl + 0x20; }

int ui_set_control_state(UiState *u, int state, int ctrl)
{   /* orig: 1008:b674 game_SetControlState */
    const UiControlDef *d = NULL;
    const uint8_t *bmp = NULL;
    int s, slot = 0;
    if (ctrl < 0 || ctrl >= UI_CONTROLS) return 0;
    if (u->cur[ctrl] == state) return 1;
    u->cur[ctrl] = (int16_t)state;
    for (s = state < UI_STATES ? state : UI_STATES - 1; s >= 0; s--) if (u->def[ctrl][s]) { d = u->def[ctrl][s]; break; }
    if (!d || !u->stage) return 0;
    slot = def_slot(d);
    if (d->res > 0 && d->res < 0x10000 && u->res) bmp = res_find(u->res, RT_BITMAP_, (int)d->res, NULL);   /* 1008:b86c res_Lock */
    if (!bmp) take_SetSlotDib(u->stage, slot, NULL);
    else {
        int y = d->y;
        if (ctrl == 11 && u->cur[0] == 0 && u->def[0][2]) y += 0x1e0 - u->def[0][2]->y;   /* panel hidden: drop down */
        take_SetSlotDib(u->stage, slot, bmp);
        stage_SetSlotPosition(u->stage, slot, d->x, y);
        stage_SetSlotDepth(u->stage, slot, d->depth);
        stage_SetSlotFlags(u->stage, slot, 1, d->flags);
    }
    stage_SetSlotText(u->stage, slot, d->text >= 0x10000 ? ds_str(u, (int)(d->text - 0x10000)) : NULL,
                      d->font, d->dx, d->dy, (unsigned)d->align);
    return bmp != NULL;
}

void ui_set_default_controls(UiState *u, unsigned mask)
{   /* orig: 1008:955a game_SetControlMask */
    int i; unsigned bit = 1;
    u->mask188 = (uint16_t)mask;
    for (i = 0; i < 0x33; i++, bit = (bit << 1) & 0xffff) {
        if (mask & bit) { u->enabled[i + 1] = 1; u->defEnabled[i + 1] = 1; }
        else u->defEnabled[i + 1] = 0;
    }
}

void ui_set_controls(UiState *u, unsigned mask)
{   /* orig: 1008:95ac */
    int i; unsigned bit = 1;
    u->mask186 = (uint16_t)mask;
    for (i = 0; i < 0x33; i++, bit = (bit << 1) & 0xffff) u->enabled[i + 1] = (mask & bit) ? 1 : u->defEnabled[i + 1];
}

static void reset_states(UiState *u)
{   /* orig: 1008:85a0 game_ResetControlStates */
    int k;
    for (k = 0; k < 0x44; k++)
        if (u->want[k] < 4) u->want[k] = (int16_t)((u->enabled[k] == 0 || k == 3 || k == 6 || k == 9) ? 0 : 2);
    if (u->bi->message != 0 && 0x30 + u->bi->message < UI_CONTROLS) u->want[0x30 + u->bi->message] = 1;
}

static void refresh_hud(UiState *u)
{   /* orig: 1008:8448 game_RefreshHud */
    int player = read_elem(u, N_PLAYER, 0), k;
    u->want[0] = 2;
    for (k = 1; k < 12; k++) {
        if (u->want[k] >= 4) continue;
        if (k == 3) u->want[k] = read_elem(u, N_COMPETE, player) > 0 ? 2 : 0;
        else if (k == 6) u->want[k] = read_elem(u, N_MORPH, player) > 0 ? 2 : 0;
        else if (k == 9) u->want[k] = read_elem(u, N_CORIBA, player) > 0 ? 2 : 0;
        else u->want[k] = (int16_t)(u->enabled[k] ? 2 : 1);
    }
    for (k = 12; k < 49; k++) u->want[k] = 0;
    for (k = 0x31; k < 0x33; k++) u->want[k] = (int16_t)(k - u->bi->message == 0x30 ? 1 : 0);
    for (k = 0x34; k < 0x44; k++)
        u->want[k] = (int16_t)((rd_i16(u->ds + 0x36a) != 0 && (u->bi->hotspotsEnabled & (1u << (k - 0x34)))) ? 2 : 0);
}

static void last_turn(UiState *u) { if (u->nPlayers == 1) { u->want[0x2e] = 1; u->want[0x2f] = 1; } }

static void pick_name(UiState *u, int nodeSlot, int dst)
{   /* panel 9: PLAYER_LEFT / PLAYER_RIGHT names (5 = LANSE) */
    int p = read_elem(u, nodeSlot, 0);
    if (p >= 1 && p <= 4) strcpy(ds_str(u, dst), name_of(u, p));
    else if (p == 5) strcpy(ds_str(u, dst), "LANSE");
    else *ds_str(u, dst) = 0;
}

void ui_set_panel(UiState *u, int panel)
{   /* orig: 1008:7fe2 ui_SetPanel */
    int k;
    for (k = 0; k < UI_CONTROLS; k++) u->want[k] = u->cur[k];
    if (panel == 0) u->panel = 0;
    else if (panel == 1) u->panel = u->savedPanel;
    else if (panel == 6) { for (k = 0; k < 0x43; k++) if (u->want[k] == 4) u->want[k] = 2; }
    else if (panel != 5) { u->savedPanel = (int16_t)panel; u->panel = (int16_t)panel; }
    u->editWant = 0;                                              /* +0x18c */
    if (u->active) {
        switch (u->panel) {
        case 2: refresh_hud(u); last_turn(u); break;
        case 4: refresh_hud(u); for (k = 22; k < 42; k++) u->want[k] = 1; last_turn(u); break;
        case 7:                                                   /* the name entry */
            reset_states(u);
            for (k = 12; k < 16; k++) {
                if (u->enabled[k] == 0) u->want[k] = (int16_t)(u->bi->nameLen[k - 11] == 0 ? 2 : 3);
                else { u->want[k] = 4; u->editWant = (int16_t)(k - 11); }
            }
            break;
        case 8:
            reset_states(u);
            for (k = 16; k < 20; k++) u->want[k] = (int16_t)((u->bi->hotspotsEnabled & (1u << (k - 16))) ? 3 : 1);
            last_turn(u);
            break;
        case 9:
            refresh_hud(u);
            u->want[20] = 3; u->want[21] = 3;
            pick_name(u, N_LEFT, 0x412); pick_name(u, N_RIGHT, 0x432);
            last_turn(u);
            break;
        case 10: case 11: {
            int a = u->panel == 10 ? 0x2a : 0x2c;
            for (k = 0; k < 0x44; k++) {
                if (u->want[k] >= 4) continue;
                u->want[k] = 0;
                if ((k == a && u->enabled[2]) || (k == a + 1 && u->enabled[11])) u->want[k] = 2;
            }
            if (u->panel == 10) {
                for (k = 0x34; k < 0x44; k++)
                    u->want[k] = (int16_t)((rd_i16(u->ds + 0x36a) != 0 && (u->bi->hotspotsEnabled & (1u << (k - 0x34)))) ? 2 : 0);
                u->want[5] = 1;
            }
            break;
        }
        case 12: ui_scores_save(u); refresh_hud(u); for (k = 22; k < 42; k++) u->want[k] = 2; last_turn(u); break;
        case 13: reset_states(u); last_turn(u); break;
        default: reset_states(u); break;
        }
        ui_update_hud(u, 0);
    }
    for (k = 0; k < UI_CONTROLS - 2; k++) if (u->cur[k] != u->want[k]) ui_set_control_state(u, u->want[k], k);
}

void ui_update_hud(UiState *u, int force)
{   /* orig: 1008:8604 ui_UpdateHudText */
    int player, v, p;
    if (u->node[N_PLAYER] == 0) return;
    player = read_elem(u, N_PLAYER, 0);
    if (force || u->lastPlayer != player) {
        u->lastPlayer = (int16_t)player;
        if (player >= 1 && player <= 4) strcpy(name_of(u, 0), name_of(u, player)); else *name_of(u, 0) = 0;
        u->last0458 = u->last045a = u->last045c = -1;
    }
    v = read_elem(u, N_COMPETE, player);
    if (force || u->last0458 != v) { u->last0458 = (int16_t)v; if (v < 2) *ds_str(u, 0x2108) = 0; else sprintf(ds_str(u, 0x2108), "%d", v); }
    v = read_elem(u, N_CORIBA, player);
    if (force || u->last045a != v) { u->last045a = (int16_t)v; if (v < 2) *ds_str(u, 0x2118) = 0; else sprintf(ds_str(u, 0x2118), "%d", v); }
    v = read_elem(u, N_MORPH, player);
    if (force || u->last045c != v) { u->last045c = (int16_t)v; if (v < 2) *ds_str(u, 0x2128) = 0; else sprintf(ds_str(u, 0x2128), "%d", v); }
    u->nPlayers = read_elem(u, N_PLAYERS, 0);
    if (u->nPlayers == 1) {
        v = read_elem(u, N_TURNS, 0);
        if (v != u->lastTurns) { u->lastTurns = (int16_t)v; if (v == 1) strcpy(ds_str(u, 0x560), "LAST TURN"); else sprintf(ds_str(u, 0x560), "%d", v); }
    }
    for (p = 1; p <= 4; p++) {
        long gold = read_elem(u, N_GOLD, p) * 1000L, silver = read_elem(u, N_SILVER, p) * 300L;
        long bronze = read_elem(u, N_BRONZE, p) * 100L, bonus = read_elem(u, N_BONUS, p) * 100L;
        long total = read_elem(u, N_SUNCATCHER, p) * 10000L + bonus + bronze + silver + gold;
        long val[4]; int col, base[4] = { 0x2138, 0x2188, 0x21d8, 0x2228 };
        val[0] = gold; val[1] = silver; val[2] = bronze; val[3] = total;
        for (col = 0; col < 4; col++)
            if (force || u->lastScore[p - 1][col] != val[col]) {
                u->lastScore[p - 1][col] = val[col];
                fmt_number(ds_str(u, base[col] + 16 * p), val[col]);
            }
    }
    if (force || u->bi->message != u->lastMessage) {
        if (u->bi->message == 1 && u->lastNamePlayer != u->lastPlayer && u->lastPlayer >= 0 && u->lastPlayer < 5) {
            const char *nm = name_of(u, u->lastPlayer);
            size_t n = strlen(nm);
            u->lastNamePlayer = u->lastPlayer;
            sprintf(ds_str(u, 0x460), "It's %s%s turn.", nm, (n && nm[n - 1] == 's') ? "'" : "'s");
        }
        u->lastMessage = u->bi->message;
    }
    if (u->editWant != u->editCur) {                       /* leave the old name: drop the cursor and trailing blanks */
        int e = u->editCur;
        if (e >= 1 && e <= 4) {
            int len = u->bi->nameLen[e];
            char *nm = name_of(u, e);
            if (u->blinkOn) { nm[len] = 0; u->blinkOn = 0; u->blinkWait = 0; }
            while (len > 0 && (nm[len - 1] == '_' || nm[len - 1] == ' ')) { len--; nm[len] = 0; }
            u->bi->nameLen[e] = (int16_t)len;
        }
        u->editCur = u->editWant;
    }
    if (u->editCur >= 1 && u->editCur <= 4 && u->bi->nameLen[u->editCur] < 0x1f) {   /* the blinking cursor */
        int len = u->bi->nameLen[u->editCur];
        char *nm = name_of(u, u->editCur);
        if (u->blinkWait) { u->blinkWait--; return; }
        u->blinkOn = (int16_t)!u->blinkOn;
        if (u->blinkOn) { nm[len] = '_'; nm[len + 1] = 0; } else nm[len] = 0;
        u->blinkWait = 3;
    }
}

static int32_t sv_get(const UiState *u, int i) { int32_t v; memcpy(&v, u->ds + 0x241c + 4 * i, 4); return v; }
static void sv_set(UiState *u, int i, int32_t v) { memcpy(u->ds + 0x241c + 4 * i, &v, 4); }
static char *score_name(UiState *u, int i) { return (char *)u->ds + 0x2278 + 0x20 * i; }
static char *score_str(UiState *u, int i) { return (char *)u->ds + 0x23b8 + 10 * i; }

static void strip_commas(char *s)
{   /* orig: 1008:6f7e */
    char *d = s;
    do { if (*s != ',') *d++ = *s; } while (*s++);
}

void ui_scores_load(UiState *u)
{   /* orig: the [SCORE] section reads in 1008:5fce ui_ctor (defaults are the game's characters) */
    static const char *defName[10] = { "Coriba", "Rocko", "Flo", "Owen", "Trudy", "Lockerbee", "Scatman", "Martin", "Spartin", "Caruthers" };
    int i;
    for (i = 0; i < 10; i++) {
        char key[16], def[16], buf[32];
        sprintf(key, "NAME%d", i + 1);
        if (u->iniPath) ini_get(u->iniPath, "SCORE", key, defName[i], score_name(u, i), 0x1f);
        else strcpy(score_name(u, i), defName[i]);
        sprintf(key, "SCORE%d", i + 1); sprintf(def, "%d", (10 - i) * 10000);
        if (u->iniPath) ini_get(u->iniPath, "SCORE", key, def, buf, 10); else strcpy(buf, def);
        strip_commas(buf);
        sv_set(u, i, atol(buf));
        fmt_number(score_str(u, i), sv_get(u, i));
    }
}

void ui_scores_insert(UiState *u, const char *name, int32_t score)
{   /* orig: 1008:6fa8 game_ParseResultsTable */
    int i, e = 10, same = 10;
    for (i = 9; i >= 0; i--) {
        if (strcmp(name, score_name(u, i)) == 0) same = i;
        if (sv_get(u, i) <= score) e = i;
    }
    if (e >= 10) return;
    if (e != same) {
        int k;
        if (same <= e) return;                       /* already listed higher */
        k = same - 1; if (k > 8) k = 8;
        for (i = k; i >= e; i--) {
            strcpy(score_name(u, i + 1), score_name(u, i));
            strcpy(score_str(u, i + 1), score_str(u, i));
            sv_set(u, i + 1, sv_get(u, i));
        }
        strncpy(score_name(u, e), name, 0x1f); score_name(u, e)[0x1f] = 0;
    }
    fmt_number(score_str(u, e), score);
    sv_set(u, e, score);
}

void ui_scores_save(UiState *u)
{   /* orig: 1008:718e - every named player's total goes into the table, which is written to izzy.ini */
    int p, i;
    for (p = 1; p <= 4; p++)
        if (u->bi->nameLen[p] != 0) {
            char nm[32]; int n = u->bi->nameLen[p];
            if (n > 31) n = 31;
            memcpy(nm, name_of(u, p), (size_t)n); nm[n] = 0;
            ui_scores_insert(u, nm, u->lastScore[p - 1][3]);
        }
    if (!u->iniPath) return;
    for (i = 0; i < 10; i++) {
        char key[16];
        sprintf(key, "name%d", i + 1);  ini_set(u->iniPath, "SCORE", key, score_name(u, i));
        sprintf(key, "score%d", i + 1); ini_set(u->iniPath, "SCORE", key, score_str(u, i));
    }
}

static int font1_width(const UiState *u, const char *s)
{   /* orig: 1018:e554 - text width in font 1 */
    const int16_t *t = u->stage ? u->stage->fontOffsets[0] : NULL;
    int w = 0;
    if (!t) return 0;
    for (; *s; s++) { unsigned c = (uint8_t)*s; if (c >= 0x20 && c < 0x7f) w += t[c - 0x1f] - t[c - 0x20]; }
    return w;
}

void ui_char(UiState *u, int ch)
{   /* orig: 1008:7408 - typing a player name */
    int e = u->editCur, len, nl;
    char *nm;
    if (e < 1 || e > 4) return;                    /* (the original's space-bar debug cheat is not reproduced) */
    len = u->bi->nameLen[e]; nl = len;
    nm = name_of(u, e);
    if (ch == 8) { if (len > 0) { nl = len - 1; u->bi->nameLen[e] = (int16_t)nl; } }
    else if (ch == 9 || ch == 13) u->bi->hotspotClicked = (uint16_t)(1u << ((e < 4 ? e + 1 : 1) - 1));   /* vtable +0x40 */
    else if (ch > 0x1f && ch < 0x7f && len < 0x1f && (len > 0 || ch > ' ')) {
        char c = (char)ch;
        if (len < 1 || nm[len - 1] == ' ') c = (char)((c >= 'a' && c <= 'z') ? c - 0x20 : c);
        nm[len] = c; nl = len + 1; nm[nl] = 0;
        u->bi->nameLen[e] = (int16_t)nl;
        if (font1_width(u, nm) > 0x8c) { u->bi->nameLen[e] = (int16_t)len; nl = len; }
    }
    if (nl < 0x1f) { nm[nl] = '_'; nm[nl + 1] = 0; u->blinkOn = 1; u->blinkWait = 6; }
}
int ui_spot_add(UiState *u, int id, int kind, const int16_t xy[8])
{   /* orig: 1008:bc0a */
    int i, k;
    for (i = 0; i < UI_HOTSPOTS; i++) {
        if (u->spot[i].id == 0) {
            UiHotspot *h = &u->spot[i];
            h->active = 1; h->id = (int16_t)id; h->kind = (int16_t)kind;
            for (k = 0; k < 4; k++) { h->x[k] = xy[2 * k]; h->y[k] = xy[2 * k + 1]; }
            return 1;
        }
    }
    return 0;
}

int ui_spot_remove(UiState *u, int id)
{   /* orig: 1008:bcbc - cleared entries get -1 corners */
    int i, k, r = id == 0;
    for (i = 0; i < UI_HOTSPOTS; i++) {
        UiHotspot *h = &u->spot[i];
        if (id == 0 || h->id == id) {
            for (k = 0; k < 4; k++) { h->x[k] = -1; h->y[k] = -1; }
            h->id = 0; h->active = 0; h->kind = 0;
            r = 1;
        }
    }
    return r;
}

int ui_spot_contains(const UiState *u, int i, int x, int y)
{   /* orig: 1008:bd7e - CreatePolygonRgn(TL, TR, BR, BL, ALTERNATE) + PtInRegion, or an exclusive rectangle */
    const UiHotspot *h = &u->spot[i];
    int px[4], py[4], k, j, in = 0;
    if (h->y[1] == h->y[0] && h->y[3] == h->y[2] && h->x[2] == h->x[0] && h->x[1] == h->x[3])
        return h->x[0] < x && x < h->x[3] && h->y[0] < y && y < h->y[3];
    px[0] = h->x[0]; py[0] = h->y[0]; px[1] = h->x[1]; py[1] = h->y[1];
    px[2] = h->x[3]; py[2] = h->y[3]; px[3] = h->x[2]; py[3] = h->y[2];
    for (k = 0, j = 3; k < 4; j = k++) {                         /* even-odd rule at the pixel centre */
        double cy = y + 0.5, cx = x + 0.5;
        if ((py[k] > cy) != (py[j] > cy) &&
            cx < (double)(px[j] - px[k]) * (cy - py[k]) / (double)(py[j] - py[k]) + px[k]) in = !in;
    }
    return in;
}

int ui_hit_test(const UiState *u, const Stage *st, int x, int y)
{   /* orig: 1008:93a4 game_HitTestControl */
    int s, i;
    if (u->refreshTimer != 0 || u->bi->controlPressed != 0 || u->bi->hotspotClicked != 0) return 0;
    s = stage_HitTest(st, x, y);
    if (s > 0x20 && s < 0x65 && u->cur[s - 0x20] > 1) {
        int c = u->ctrlId[s - 0x20], on;
        if (c >= 1) on = c < 0x48 && u->enabled[c] != 0;
        else if (c < 0) on = (u->bi->hotspotsEnabled & (1u << (-c - 1))) != 0;
        else on = 0;
        if (c != 0 && on) return c;
    }
    for (i = 0; i < UI_HOTSPOTS; i++)
        if ((u->bi->hotspotsEnabled & (1u << i)) && u->spot[i].active && ui_spot_contains(u, i, x, y)) return -1 - i;
    return 0;
}

int ui_click(UiState *u, const Stage *st, int x, int y)
{   /* orig: 1008:94a0 game_HandleInput */
    int r = ui_hit_test(u, st, x, y);
    if (r > 0) {
        u->bi->controlPressed = (uint16_t)(1u << (r - 1));
        { int k; for (k = 1; k < 0x34; k++) u->enabled[k] = 0; }     /* vtable +0x4c (1008:95f6) */
        ui_set_control_state(u, u->controlState, 4);                  /* vtable +0x58 */
        u->refreshTimer = 5;
    } else if (r < 0) {
        int ch = -r;                            /* orig: 1008:9520 game_SelectChannel */
        if (ch > 0 && ch < 0x12) u->bi->hotspotClicked = (uint16_t)(1u << (ch - 1));
    }
    return r;
}

void ui_mouse_move(UiState *u, const Stage *st, int x, int y)
{   /* orig: 1008:7a60 - shape 1 (hand) over controls and hotspots; a hotspot of kind 1 or 2 uses that shape */
    int r = ui_hit_test(u, st, x, y);
    u->cursorKind = 0;
    if (r > 0) u->cursorKind = 1;
    else if (r < 0) { int k = u->spot[-1 - r].kind; u->cursorKind = (int16_t)((k >= 1 && k <= 2) ? k : 1); }
}

void ui_tick(UiState *u)
{   /* orig: 1008:9614, 1008:75a2, 1008:95f6, 1008:3498 - ui_Tick - (the MCI MIDI pump +0x24 is platform); then the panel is re-evaluated */
    if (u->refreshTimer > 0 && --u->refreshTimer == 0) ui_set_panel(u, 5);
    ui_set_panel(u, 5);
}
