/*
 * savegame.c - saved games (see savegame.h for the format).
 */
#include "savegame.h"
#include <stdlib.h>
#include <string.h>

static void w16(FILE *f, int v) { fputc(v & 0xff, f); fputc((v >> 8) & 0xff, f); }
static void wstr(FILE *f, const char *s) { if (s) fputs(s, f); fputc(0, f); }   /* orig: 1010:b6c2 (str_AppendChar = str_WriteToStream) */
static int  r16(FILE *f, int16_t *v) { int a = fgetc(f), b = fgetc(f); if (a == EOF || b == EOF) return 0; *v = (int16_t)(a | (b << 8)); return 1; }
static int  rstr(FILE *f, char *buf, size_t cap)
{   /* orig: 1010:b71e str_ReadFromStream - up to the NUL (or end of file) */
    size_t n = 0; int c;
    while ((c = fgetc(f)) != EOF && c != 0) if (n + 1 < cap) buf[n++] = (char)c;
    buf[n] = 0;
    return c != EOF || n > 0;
}
static void wcode(FILE *f, const VetCode *c)
{   /* orig: 1010:d908 code_WriteToStream - u16 length + bytes */
    w16(f, c->data ? c->len : 0);
    if (c->data && c->len > 0) fwrite(c->data, 1, (size_t)c->len, f);
}
static int skipcode(FILE *f) { int16_t n; if (!r16(f, &n)) return 0; if (n > 0) fseek(f, n, SEEK_CUR); return 1; }

static int find_exact(const VetVM *vm, const char *name)
{
    int i;
    for (i = 0; i < vm->nodeCount; i++) if (vm->nodes[i].name && strcmp(vm->nodes[i].name, name) == 0) return i;
    return -1;
}

static void save_variables(const VetVM *vm, FILE *f)
{   /* orig: 1018:6c80 vet_SaveVariables */
    int i, n = 0;
    w16(f, vm->nodeCount);
    w16(f, vm->startNode);
    for (i = 0; i < vm->nodeCount; i++) if (vm->nodes[i].value || vm->nodes[i].jitter || vm->nodes[i].arrCount) n++;
    w16(f, n);
    for (i = 0; i < vm->nodeCount; i++) {
        const VetNode *p = &vm->nodes[i];
        int k;
        if (!(p->value || p->jitter || p->arrCount)) continue;
        wstr(f, p->name);
        w16(f, p->value); w16(f, p->jitter); w16(f, p->arrCount); w16(f, p->type);
        for (k = 0; k < p->arrCount; k++) w16(f, p->arr[k]);
    }
}

int vet_save_game(const VetVM *vm, const VetSaveExtras *x, const char names[SAVE_PLAYERS][32], FILE *f)
{   /* orig: 1018:69be vet_SaveGame */
    const VetNode *cur = (vm->currentNode >= 0 && vm->currentNode < vm->nodeCount) ? &vm->nodes[vm->currentNode] : NULL;
    static const VetCode none = { NULL, 0, 0 };
    int i;
    if (!f) return 0;
    fwrite(SAVE_MAGIC, 1, strlen(SAVE_MAGIC), f);
    w16(f, vm->version);
    for (i = 0; i < SAVE_PLAYERS; i++) {
        size_t n = strlen(names[i]);
        if (n > 31) n = 31;
        fputc((int)n, f);
        fwrite(names[i], 1, n, f);
    }
    w16(f, x->f1d2); w16(f, x->f1d4); w16(f, x->f1d6); w16(f, x->f1d8); w16(f, vm->pc);
    wstr(f, x->lastJump);
    w16(f, x->state1ea); w16(f, vm->setDone); w16(f, vm->depth);
    for (i = 0; i < 16; i++) { w16(f, vm->stackNode[i]); w16(f, vm->stackPos[i]); }
    wstr(f, cur ? cur->name : "");
    wstr(f, cur ? cur->desc : "");
    wcode(f, cur ? &cur->code1 : &none);
    wcode(f, cur ? &cur->code2 : &none);
    wstr(f, cur ? cur->s1 : "");
    wstr(f, x->str54);
    wstr(f, x->str60);
    wstr(f, cur ? cur->s2 : "");
    w16(f, x->nodeFlag2); w16(f, x->nodeFlag4); w16(f, vm->currentNode);
    save_variables(vm, f);
    return ferror(f) ? 0 : 1;
}

static int load_variables(VetVM *vm, FILE *f)
{   /* orig: 1018:7492 vet_LoadGame - variables matched by name (fast path: same index) */
    int16_t count, start, n, i;
    if (!r16(f, &count) || count == 0) return 0;     /* "no variables" */
    if (!r16(f, &start) || !r16(f, &n)) return 0;
    for (i = 0; i < n; i++) {
        char name[256];
        int16_t v, j, ac, ty, k;
        int node;
        if (!rstr(f, name, sizeof name)) return 0;
        node = (i < vm->nodeCount && vm->nodes[i].name && strcmp(vm->nodes[i].name, name) == 0) ? i : find_exact(vm, name);
        if (!r16(f, &v) || !r16(f, &j) || !r16(f, &ac) || !r16(f, &ty)) return 0;
        if (node >= 0) {
            VetNode *p = &vm->nodes[node];
            p->value = v; p->jitter = j; p->arrCount = ac; p->type = ty;
            free(p->arr); p->arr = NULL;
            if (ac > 0) {
                p->arr = (int16_t *)calloc((size_t)ac, sizeof(int16_t));
                if (!p->arr) return 0;
                for (k = 0; k < ac; k++) if (!r16(f, &p->arr[k])) return 0;
            }
        } else {                                      /* unknown name: skip its array */
            for (k = 0; k < ac; k++) { int16_t dummy; if (!r16(f, &dummy)) return 0; }
        }
    }
    return 1;
}

int vet_load_game(VetVM *vm, VetSaveExtras *x, char names[SAVE_PLAYERS][32], FILE *f, int *showDescription)
{   /* orig: 1018:6e44 vet_LoadState */
    char magic[16], s[512];
    int16_t ver, depth, i, cur;
    int node, ok;
    *showDescription = 0;
    if (!f || fread(magic, 1, strlen(SAVE_MAGIC), f) != strlen(SAVE_MAGIC) || memcmp(magic, SAVE_MAGIC, strlen(SAVE_MAGIC)) != 0)
        return 0;                                     /* "Not a valid Save Game file." */
    if (!r16(f, &ver) || ver < 4) return 0;
    vm->version = (uint16_t)ver;
    for (i = 0; i < SAVE_PLAYERS; i++) {
        int len = fgetc(f);
        if (len == EOF || (len != 0x1f && len > 0x1e)) return 0;
        if (fread(names[i], 1, (size_t)len, f) != (size_t)len) return 0;
        names[i][len] = 0;
    }
    for (i = 0; i < vm->nodeCount; i++) {             /* clear every variable first */
        vm->nodes[i].value = 0; vm->nodes[i].jitter = 0; vm->nodes[i].arrCount = 0;
        free(vm->nodes[i].arr); vm->nodes[i].arr = NULL;
    }
    r16(f, &x->f1d2); r16(f, &x->f1d4); r16(f, &x->f1d6); r16(f, &x->f1d8); r16(f, &vm->pc);
    rstr(f, x->lastJump, sizeof x->lastJump);
    r16(f, &x->state1ea); r16(f, &vm->setDone); r16(f, &depth);
    for (i = 0; i < 16; i++) { r16(f, &vm->stackNode[i]); r16(f, &vm->stackPos[i]); }
    rstr(f, s, sizeof s);                             /* curName */
    rstr(f, x->curDesc, sizeof x->curDesc);           /* the description shown after loading */
    skipcode(f); skipcode(f);                         /* code1 / code2 copies */
    rstr(f, s, sizeof s);                             /* curS1 */
    rstr(f, x->str54, sizeof x->str54);
    rstr(f, x->str60, sizeof x->str60);
    rstr(f, x->curS2, sizeof x->curS2);
    r16(f, &x->nodeFlag2); r16(f, &x->nodeFlag4); r16(f, &cur);
    ok = load_variables(vm, f);
    node = find_exact(vm, "MAIN_MENU");               /* resume at the main menu */
    if (node >= 0) {
        strncpy(x->lastJump, "MAIN_MENU", sizeof x->lastJump - 1);
        vet_enter_node(vm, node);
        vm->setDone = 0; vm->pc = 0; vm->running = 1;
    }
    vm->depth = 0;
    /* the original then plays curS2 / shows curDesc through UI callbacks (VetVM +0x9a / +0xa2 / +0xaa) and
     * marks a description pending (busyFlags |= 1) unless the sound played and the node has no flag 2.
     * Without the callbacks the sound is "not played". */
    if ((x->nodeFlag4 || x->nodeFlag2) && (x->curDesc[0] || x->nodeFlag2)) { *showDescription = 1; vm->busyFlags |= 1; }
    return ok;
}
