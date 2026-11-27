/*
 * vep_tool.c - the script toolchain from the command line.
 *   vep_tool decompile IZZY.VET out.VP0     write the compiled script as programmer source
 *   vep_tool compile <base>                 vet_LoadOrCompile: base.VEP or base.VP0-9 + base.VW0-9 -> base.VET
 *   vep_tool build in.VP0 out.VET           compile one programmer script (version 5)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../vet.h"
#include "../vepc.h"

static void say(void *ctx, int code, const char *msg) { (void)ctx; (void)code; fprintf(stderr, "%s\n", msg); }

int main(int argc, char **argv)
{
    static VetVM vm;
    if (argc == 4 && strcmp(argv[1], "decompile") == 0) {
        FILE *f;
        int n;
        if (vet_load(&vm, argv[2]) != 0) { fprintf(stderr, "cannot read %s\n", argv[2]); return 1; }
        f = fopen(argv[3], "wb");
        if (!f) { fprintf(stderr, "cannot write %s\n", argv[3]); return 1; }
        n = vep_decompile(&vm, f);
        fclose(f);
        printf("%d script nodes of %d written to %s\n", n, vm.nodeCount, argv[3]);
        return 0;
    }
    if (argc == 3 && strcmp(argv[1], "compile") == 0) {
        int r = vepc_load_or_compile(&vm, argv[2], say, NULL);
        if (r == 0) printf("%s.VET: %d nodes, start %s\n", argv[2], vm.nodeCount, vm.nodes[vm.startNode].name);
        return r == 0 ? 0 : 1;
    }
    if (argc == 4 && strcmp(argv[1], "build") == 0) {
        size_t tl = 0, len = 0;
        char *t = (char *)izzy_read_file(argv[2], &tl), *z;
        uint8_t *img;
        FILE *f;
        if (!t) { fprintf(stderr, "cannot read %s\n", argv[2]); return 1; }
        z = (char *)realloc(t, tl + 1); if (!z) return 1; t = z; t[tl] = 0;
        img = vepc_compile_text(t, 5, &len, say, NULL);
        if (!img || !(f = fopen(argv[3], "wb"))) return 1;
        fwrite(img, 1, len, f); fclose(f);
        printf("%s: %ld bytes\n", argv[3], (long)len);
        return 0;
    }
    fprintf(stderr, "usage: vep_tool decompile <in.VET> <out.VP0> | compile <base> | build <in.VP0> <out.VET>\n");
    return 2;
}
