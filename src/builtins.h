/*
 * builtins.h - the 22 VEP built-in functions (the game rules), callable from IZZY.VET as NAME(arg).
 * orig: registered by 1008:cbd8 RegisterVepBuiltins; handlers 1010:ba3a..cdc4 (vepfn_*).
 * Their data tables come from the data segment (DS:05da competitions, DS:09bc..0a2a counters/tables).
 */
#ifndef IZZY_BUILTINS_H
#define IZZY_BUILTINS_H

#include "vet.h"

/* UI/controller state the built-ins read and write (orig: the hotspot/control object at Game+0x14). */
typedef struct IzzyUi {
    uint16_t controlPressed;   /* +0x17e: bits of control-panel buttons pressed */
    uint16_t hotspotClicked;   /* +0x180: bits of hotspots clicked */
    uint16_t hotspotsEnabled;  /* +0x184: set by SET_HOTSPOTS */
    int16_t  message;          /* +0x18a: set by SHOW_MESSAGE */
    int16_t  saveGameOk;       /* +0x192: set by SAVE_GAME_OK */
    int16_t  nameLen[5];       /* DS:2096: player name lengths, 1..4 (PLAYER_NAME_OK) */
    /* host hooks (optional): the control object's virtuals +0x28 / +0x44 / +0x48 */
    void (*setPanel)(void *ctx, int panelId);
    void (*setDefaultControls)(void *ctx, int mask);
    void (*setControls)(void *ctx, int controls);
    void *ctx;
} IzzyUi;

typedef struct IzzyRules {
    VetVM  *vm;
    IzzyUi  ui;
    /* cached node indexes (orig DS:09bc..09e0) */
    int16_t gold, silver, bronze, bonus, suncatcher, competeCard, morphCard, coribaCard;
    int16_t item[5];                       /* ITEM_1..ITEM_5 */
    int16_t viewGold, viewSilver, viewBronze, leftComp, rightComp, compWinner;
    /* decks (orig DS:2470 competitions, DS:24d4 medals) and their counters (DS:09e2, DS:09e4..09e8) */
    int16_t compDeck[50], compNext;
    int16_t medalDeck[3][30], medalNext[3];
    int16_t playedIntro;                   /* DS:09ea */
} IzzyRules;

/* Initialise the rule state with the data segment's initial values and bind all 22 built-ins to the VM. */
void izzy_rules_init(IzzyRules *r, VetVM *vm);

/* Competition table (DS:05da, 50 entries): winner (1 left / 2 right / 0 never drawn), left id, right id. */
typedef struct IzzyCompetition { int16_t winner, left, right; } IzzyCompetition;
extern const IzzyCompetition izzy_competitions[50];

#endif
