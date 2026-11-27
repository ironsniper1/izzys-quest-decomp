#include "builtins.h"

#include <string.h>

/* ---------------------------------------------------------------- data segment tables */

/* DS:05da, 20 bytes per entry; words 0..2 (the rest are copies of the winner id and two far pointers) */
const IzzyCompetition izzy_competitions[50] = {
    {1, 1, 2}, {2, 1, 2}, {1, 3, 4}, {2, 3, 4}, {0, 5, 6}, {0, 5, 6}, {1, 7, 8}, {2, 7, 8},
    {1, 21, 19}, {2, 21, 19}, {1, 13, 6}, {1, 14, 1}, {2, 14, 1}, {1, 1, 18}, {2, 1, 18},
    {1, 14, 16}, {2, 14, 16}, {1, 1, 11}, {2, 1, 11}, {1, 12, 15}, {2, 12, 15}, {1, 13, 17},
    {2, 13, 17}, {2, 16, 7}, {1, 16, 7}, {2, 10, 1}, {1, 10, 1}, {1, 16, 19}, {2, 16, 19},
    {1, 1, 24}, {2, 1, 24}, {1, 19, 10}, {2, 19, 10}, {1, 17, 8}, {2, 17, 8}, {1, 9, 19},
    {2, 9, 19}, {1, 1, 5}, {1, 1, 22}, {2, 1, 22}, {2, 23, 1}, {2, 23, 1}, {2, 23, 5},
    {2, 23, 5}, {2, 1, 5}, {2, 1, 5}, {1, 16, 15}, {2, 16, 15}, {1, 19, 24}, {2, 19, 24},
};

/* HIDE_EASTER_EGGS counts per player count 1..4 (DS:09ec, 09f6, 0a00, 0a0a, 0a14, 0a1e; index 0 unused) */
static const int16_t eggType2[5] = {0, 10, 10, 10, 10};
static const int16_t eggType3[5] = {0, 20, 20, 20, 20};
static const int16_t eggType4[5] = {0, 35, 35, 35, 35};
static const int16_t eggBonus[5] = {0, 10, 10, 10, 10};
static const int16_t eggType1[5] = {0, 10, 10, 10, 10};
static const int16_t eggType5[5] = {0, 10, 10, 10, 10};

/* ---------------------------------------------------------------- VM helpers (orig: 1018:3be6 1018:5d4e 1018:5db2 1018:5b44 1018:5b64) */

static int16_t lookup(VetVM *vm, const char *name)
{   /* orig: 1018:3be6 vet_LookupIndex - binary search by name; nodeCount+1 when missing */
    int i = vet_find(vm, name);
    return (int16_t)(i >= 0 ? i : vm->nodeCount + 1);
}

static int16_t cached(VetVM *vm, int16_t *slot, const char *name)
{   /* the built-ins look a name up only while its cached index is still 0 */
    if (*slot == 0) { int i = vet_find(vm, name); if (i >= 0) *slot = (int16_t)i; }
    return *slot;
}

static int16_t read_elem(VetVM *vm, int16_t node, int index)
{   /* orig: 1018:5d4e, 1018:33fa - vet_ReadElement (and its variant that also returns found) - value + jitter noise */
    int16_t v = 0, j = 0;
    if (vet_get_variable(vm, node, index, &v, &j) && j > 0) {
        v = (int16_t)(v + vm->rand() % (j + 1));
        v = (int16_t)(v - vm->rand() % (j + 1));
    }
    return v;
}

static void write_elem(VetVM *vm, int16_t node, int index, int16_t value)
{   /* orig: 1018:5b44 vet_WriteElement / 1018:5b64 vet_WriteScalar (jitter 0) */
    vet_store_variable(vm, node, index, value, 0);
}

static void clear_input(IzzyUi *u) { u->controlPressed = 0; u->hotspotClicked = 0; }

/* ---------------------------------------------------------------- the 22 built-ins */
#define R ((IzzyRules *)ctx)
#define FN(name) static int16_t name(void *ctx, VetVM *vm, int node, int16_t arg)
#define UNUSED (void)vm; (void)node; (void)arg; (void)ctx

FN(bi_BUSY)          { UNUSED; return (vm->busyFlags & 3) ? 100 : 0; }                           /* orig: 1010:ba3a */

FN(bi_CONTROL)       { UNUSED;                                                                 /* orig: 1010:ba64 */
    if (R->ui.controlPressed & (uint16_t)arg) { clear_input(&R->ui); R->ui.hotspotsEnabled = 0; return 100; }
    return 0; }

FN(bi_HOTSPOT)       { UNUSED;                                                                 /* orig: 1010:bacc */
    if (R->ui.hotspotClicked & (uint16_t)arg) { clear_input(&R->ui); R->ui.hotspotsEnabled = 0; return 100; }
    return 0; }

FN(bi_INIT_IZZY_GAME) {                                                                       /* orig: 1010:bb34 */
    IzzyRules *r = R; int i;
    (void)node; (void)arg;
    if (r->ui.setPanel) r->ui.setPanel(r->ui.ctx, 0);
    if (r->ui.setDefaultControls) r->ui.setDefaultControls(r->ui.ctx, 0);
    if (r->ui.setControls) r->ui.setControls(r->ui.ctx, 0);
    clear_input(&r->ui); r->ui.hotspotsEnabled = 0;
    r->gold = lookup(vm, "GOLD"); r->silver = lookup(vm, "SILVER"); r->bronze = lookup(vm, "BRONZE");
    r->bonus = lookup(vm, "BONUS"); r->suncatcher = lookup(vm, "SUNCATCHER");
    r->competeCard = lookup(vm, "COMPETE_CARD"); r->morphCard = lookup(vm, "MORPH_CARD");
    r->coribaCard = lookup(vm, "CORIBA_CARD");
    r->viewGold = lookup(vm, "VIEW_GOLD"); r->viewSilver = lookup(vm, "VIEW_SILVER");
    r->viewBronze = lookup(vm, "VIEW_BRONZE"); r->leftComp = lookup(vm, "LEFT_COMP_FLAG");
    r->rightComp = lookup(vm, "RIGHT_COMP_FLAG"); r->compWinner = lookup(vm, "COMP_WINNER");
    for (i = 0; i < 36; i++) {
        write_elem(vm, r->viewGold, i, 0); write_elem(vm, r->viewSilver, i, 0); write_elem(vm, r->viewBronze, i, 0);
    }
    for (i = 0; i < 5; i++) {
        write_elem(vm, r->gold, i, 0); write_elem(vm, r->silver, i, 0); write_elem(vm, r->bronze, i, 0);
        write_elem(vm, r->bonus, i, 0); write_elem(vm, r->suncatcher, i, 0); write_elem(vm, r->competeCard, i, 0);
        write_elem(vm, r->morphCard, i, 0); write_elem(vm, r->coribaCard, i, 0);
    }
    r->compNext = 50;                       /* DS:09e2 = 0x32: reshuffle the competition deck on next use */
    return 100;
}

FN(bi_PLAYER_NAME_OK) { UNUSED;                                                               /* orig: 1010:bf1c */
    return (arg >= 1 && arg <= 4 && R->ui.nameLen[arg] >= 1) ? 100 : 0; }

FN(bi_HIDE_EASTER_EGGS) {                                                                     /* orig: 1010:bf48 */
    IzzyRules *r = R;
    int16_t cell[100], perm[100], bonusCell[25], perm2[25];
    int a, e, t4, bon, t1, t5, k = 0, i, n;
    static const char *names[5] = {"ITEM_1", "ITEM_2", "ITEM_3", "ITEM_4", "ITEM_5"};
    (void)node;
    if (arg < 1 || arg > 4) return 0;
    a = eggType2[arg]; e = eggType3[arg]; t4 = eggType4[arg]; bon = eggBonus[arg]; t5 = eggType5[arg];
    if (arg < 2) { t1 = 0; t4 += eggType1[arg]; } else t1 = eggType1[arg];
    memset(cell, 0, sizeof cell);
    for (i = 0; i < 100; i++) perm[i] = (int16_t)i;
    for (i = 0; i < 100; i++) {                /* swap with (rand() & 0x7fff) * 100 >> 15 */
        int j = (int)(((long)(vm->rand() & 0x7FFF) * 100) >> 15);
        int16_t t = perm[i]; perm[i] = perm[j]; perm[j] = t;
    }
    cell[perm[k++]] = 6;                                       /* one type-6 item */
    for (n = 0; n < a && k < 100; n++) cell[perm[k++]] = 2;
    for (n = 0; n < e && k < 100; n++) cell[perm[k++]] = 3;
    for (n = 0; n < t1 && k < 100; n++) cell[perm[k++]] = 1;
    for (n = 0; n < t5 && k < 100; n++) cell[perm[k++]] = 5;
    for (n = 0; n < t4 && k + n < 100; n++) cell[perm[k + n]] = 4;
    memset(bonusCell, 0, sizeof bonusCell);
    for (i = 0; i < 25; i++) perm2[i] = (int16_t)i;
    for (i = 0; i < 25; i++) {
        int j = (int)(((long)(vm->rand() & 0x7FFF) * 25) >> 15);
        int16_t t = perm2[i]; perm2[i] = perm2[j]; perm2[j] = t;
    }
    for (n = 0; n < bon && n < 25; n++) bonusCell[perm2[n]] = 1;
    for (i = 0; i < 5; i++) r->item[i] = lookup(vm, names[i]);
    for (i = 1; i <= 25; i++) {                               /* ITEM_1..4[location] = 4 cells; ITEM_5 = bonus */
        write_elem(vm, r->item[0], i, cell[4 * (i - 1) + 0]);
        write_elem(vm, r->item[1], i, cell[4 * (i - 1) + 1]);
        write_elem(vm, r->item[2], i, cell[4 * (i - 1) + 2]);
        write_elem(vm, r->item[3], i, cell[4 * (i - 1) + 3]);
        write_elem(vm, r->item[4], i, bonusCell[i - 1]);
    }
    return 100;
}

static int16_t panel_code(int16_t p)
{   /* SET_CONTROL_PANEL argument -> control object panel id */
    static const int16_t map[11] = {0, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13};
    return (p >= 1 && p <= 10) ? map[p] : 0;
}

FN(bi_SET_CONTROL_PANEL) { UNUSED;                                                            /* orig: 1010:c3a8 */
    if (R->ui.setPanel) R->ui.setPanel(R->ui.ctx, panel_code(arg));         /* UI vtable +0x28 (1008:7fe2) */
    R->ui.controlPressed = 0; return 100; }

FN(bi_SET_CONTROLS) { UNUSED;                                                                 /* orig: 1010:c460 */
    if (R->ui.setControls) R->ui.setControls(R->ui.ctx, arg);               /* UI vtable +0x48 (1008:95ac) */
    clear_input(&R->ui); return 100; }

FN(bi_SET_DEFAULT_CONTROLS) { UNUSED;                                                         /* orig: 1010:c4bc */
    if (R->ui.setDefaultControls) R->ui.setDefaultControls(R->ui.ctx, arg);   /* UI vtable +0x44 (1008:955a) */
    clear_input(&R->ui); return 100; }

FN(bi_SET_HOTSPOTS) { UNUSED;                                                                 /* orig: 1010:c518 */
    R->ui.hotspotsEnabled = (uint16_t)arg; R->ui.hotspotClicked = 0; return 100; }

FN(bi_SHOW_MESSAGE) { UNUSED; R->ui.message = arg; return 100; }                             /* orig: 1010:c556 */

FN(bi_SETS_READY) { UNUSED;                                                                   /* orig: 1010:c578 */
    if (arg < 1 || arg > 4) return 0;
    return read_elem(vm, cached(vm, &R->gold, "GOLD"), arg) > 2 ? 100 : 0; }

FN(bi_FUSE_SETS) {                                                                            /* orig: 1010:c5ec */
    IzzyRules *r = R; int16_t fused, owned, golds;
    (void)node;
    if (arg < 1 || arg > 4) return 0;
    cached(vm, &r->gold, "GOLD"); cached(vm, &r->suncatcher, "SUNCATCHER");
    fused = read_elem(vm, r->suncatcher, 0);         /* scalar: suncatchers fused so far */
    owned = read_elem(vm, r->suncatcher, arg);
    golds = read_elem(vm, r->gold, arg);
    if (golds > 2) {                                  /* three golds make one suncatcher */
        write_elem(vm, r->gold, arg, (int16_t)(golds - 3));
        fused++;
        write_elem(vm, r->suncatcher, 0, fused);
        write_elem(vm, r->suncatcher, arg, (int16_t)(fused + owned));
    }
    return fused;
}

FN(bi_HAS_MEDALS) {                                                                           /* orig: 1010:c742 */
    IzzyRules *r = R; (void)node;
    if (arg < 1 || arg > 4) return 0;
    if (read_elem(vm, cached(vm, &r->gold, "GOLD"), arg) || read_elem(vm, cached(vm, &r->silver, "SILVER"), arg) ||
        read_elem(vm, cached(vm, &r->bronze, "BRONZE"), arg)) return 100;
    return 0;
}

FN(bi_CAN_COMPETE) {                                                                          /* orig: 1010:c86e */
    IzzyRules *r = R; int p, mine = 0, others = 0;
    if (read_elem(vm, cached(vm, &r->competeCard, "COMPETE_CARD"), arg) == 0) return 0;
    for (p = 1; p < 5; p++) {
        if (p == arg) mine += bi_HAS_MEDALS(ctx, vm, node, (int16_t)p);
        else others += bi_HAS_MEDALS(ctx, vm, node, (int16_t)p);
    }
    return (mine && others) ? 100 : 0;
}

FN(bi_MEDAL_TO_WIN) {                                                                         /* orig: 1010:c91a: best medal held */
    IzzyRules *r = R; (void)node;
    if (arg < 1 || arg > 4) return 0;
    if (read_elem(vm, cached(vm, &r->gold, "GOLD"), arg)) return 3;
    if (read_elem(vm, cached(vm, &r->silver, "SILVER"), arg)) return 2;
    return read_elem(vm, cached(vm, &r->bronze, "BRONZE"), arg) ? 1 : 0;
}

FN(bi_MEDAL_TO_LOSE) {                                                                        /* orig: 1010:ca52: lowest medal held */
    IzzyRules *r = R; (void)node;
    if (arg < 1 || arg > 4) return 0;
    if (read_elem(vm, cached(vm, &r->bronze, "BRONZE"), arg)) return 1;
    if (read_elem(vm, cached(vm, &r->silver, "SILVER"), arg)) return 2;
    return read_elem(vm, cached(vm, &r->gold, "GOLD"), arg) ? 3 : 0;
}

FN(bi_NEXT_MEDAL) {                                                                           /* orig: 1010:cb88: 30-card deck per type */
    IzzyRules *r = R; int k, i, v; (void)node;
    if (arg < 1 || arg > 3) return 0;
    k = arg - 1;
    if (r->medalNext[k] > 29) {
        for (i = 0; i < 30; i++) r->medalDeck[k][i] = (int16_t)i;
        for (i = 0; i < 30; i++) {
            int j = (int)(((long)(vm->rand() & 0x7FFF) * 30) >> 15);
            int16_t t = r->medalDeck[k][i]; r->medalDeck[k][i] = r->medalDeck[k][j]; r->medalDeck[k][j] = t;
        }
        r->medalNext[k] = 0;
    }
    v = r->medalDeck[k][r->medalNext[k]++];
    return (int16_t)(v + 1);
}

FN(bi_NEXT_COMPETITION) {                                                                     /* orig: 1010:cc6a: 50-card deck */
    IzzyRules *r = R; int i, c; (void)node; (void)arg;
    do {
        if (r->compNext > 49) {
            for (i = 0; i < 50; i++) r->compDeck[i] = (int16_t)i;
            for (i = 0; i < 50; i++) {
                int j = (int)(((long)(vm->rand() & 0x7FFF) * 50) >> 15);
                int16_t t = r->compDeck[i]; r->compDeck[i] = r->compDeck[j]; r->compDeck[j] = t;
            }
            r->compNext = 0;
        }
        c = r->compDeck[r->compNext++];
    } while (izzy_competitions[c].winner < 1);
    write_elem(vm, cached(vm, &r->leftComp, "LEFT_COMP_FLAG"), 0, izzy_competitions[c].left);
    write_elem(vm, cached(vm, &r->rightComp, "RIGHT_COMP_FLAG"), 0, izzy_competitions[c].right);
    write_elem(vm, cached(vm, &r->compWinner, "COMP_WINNER"), 0, izzy_competitions[c].winner);
    return (int16_t)(c + 1);
}

FN(bi_PLAYED_INTRO) { UNUSED; if (arg > 0) R->playedIntro = 100; return R->playedIntro; }    /* orig: 1010:cd82 */

FN(bi_SAVE_GAME_OK) { UNUSED; R->ui.saveGameOk = arg > 0; return 100; }                      /* orig: 1010:cd98 */

FN(bi_RND) { UNUSED;                                                                          /* orig: 1010:cdc4: [0, n) */
    if (arg < 2) return 0;
    return (int16_t)(((long)(vm->rand() & 0x7FFF) * (long)(arg & 0x7FFF)) >> 15); }

#undef FN
#undef R
#undef UNUSED

void izzy_rules_init(IzzyRules *r, VetVM *vm)
{
    static const struct { const char *name; VetBuiltinFn fn; } table[22] = {
        {"BUSY", bi_BUSY}, {"CONTROL", bi_CONTROL}, {"HOTSPOT", bi_HOTSPOT}, {"INIT_IZZY_GAME", bi_INIT_IZZY_GAME},
        {"PLAYER_NAME_OK", bi_PLAYER_NAME_OK}, {"HIDE_EASTER_EGGS", bi_HIDE_EASTER_EGGS},
        {"SET_CONTROL_PANEL", bi_SET_CONTROL_PANEL}, {"SET_CONTROLS", bi_SET_CONTROLS},
        {"SET_DEFAULT_CONTROLS", bi_SET_DEFAULT_CONTROLS}, {"SET_HOTSPOTS", bi_SET_HOTSPOTS},
        {"SHOW_MESSAGE", bi_SHOW_MESSAGE}, {"SETS_READY", bi_SETS_READY}, {"FUSE_SETS", bi_FUSE_SETS},
        {"HAS_MEDALS", bi_HAS_MEDALS}, {"CAN_COMPETE", bi_CAN_COMPETE}, {"MEDAL_TO_WIN", bi_MEDAL_TO_WIN},
        {"MEDAL_TO_LOSE", bi_MEDAL_TO_LOSE}, {"NEXT_MEDAL", bi_NEXT_MEDAL},
        {"NEXT_COMPETITION", bi_NEXT_COMPETITION}, {"PLAYED_INTRO", bi_PLAYED_INTRO},
        {"SAVE_GAME_OK", bi_SAVE_GAME_OK}, {"RND", bi_RND} };
    int i;
    memset(r, 0, sizeof *r);
    r->vm = vm;
    r->compNext = 50;                                   /* DS:09e2 initial value */
    r->medalNext[0] = r->medalNext[1] = r->medalNext[2] = 30;   /* DS:09e4..09e8 */
    for (i = 0; i < 22; i++) vet_bind_builtin(vm, table[i].name, table[i].fn, r);   /* orig: RegisterVepBuiltins */
}
