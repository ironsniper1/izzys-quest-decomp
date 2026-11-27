#include "dat.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int dat_dir_load(DatDir *dir, const char *dirPath)
{
    /* orig: 1010:798e dat_LookupTake (first call): _lopen, count = _filelength / 0x12, GlobalAlloc, _hread */
    size_t len, i;
    uint8_t *raw = izzy_read_file(dirPath, &len);
    dir->entries = NULL; dir->count = 0;
    if (!raw) return 3;
    dir->count = len / DAT_DIR_RECORD;
    dir->entries = (DatDirEntry *)calloc(dir->count ? dir->count : 1, sizeof(DatDirEntry));
    if (!dir->entries) { free(raw); return 2; }
    for (i = 0; i < dir->count; i++) {
        const uint8_t *r = raw + i * DAT_DIR_RECORD;
        memcpy(dir->entries[i].name, r, 13);
        dir->entries[i].name[13] = 0;
        dir->entries[i].disc = r[13];
        dir->entries[i].offset = rd_u32(r + 14);
    }
    free(raw);
    return 0;
}

void dat_dir_free(DatDir *dir)
{
    free(dir->entries);
    dir->entries = NULL; dir->count = 0;
}

const DatDirEntry *dat_dir_lookup(const DatDir *dir, const char *takeName)
{
    /* orig: 1010:798e dat_LookupTake - binary search over the sorted records with _fstricmp */
    long lo = 0, hi = (long)dir->count - 1;
    while (lo <= hi) {
        long mid = (lo + hi) >> 1;
        int c = izzy_stricmp(takeName, dir->entries[mid].name);
        if (c == 0) return &dir->entries[mid];
        if (c < 0) hi = mid - 1; else lo = mid + 1;
    }
    return NULL;
}

int dat_group_open(DatGroup *g, void *datFile, uint32_t offset)
{
    /* orig: 1010:9c06 dat_OpenGroup - seek to the group, read 24-byte entries until an empty name */
    FILE *f = (FILE *)datFile;
    uint8_t e[DAT_GROUP_ENTRY];
    size_t cap = 16;
    g->base = offset; g->count = 0;
    g->files = (DatFileEntry *)malloc(cap * sizeof(DatFileEntry));
    if (!g->files) return 2;
    if (fseek(f, (long)offset, SEEK_SET) != 0) return 3;
    for (;;) {
        if (fread(e, 1, sizeof e, f) != sizeof e) return 3;
        if (e[0] == 0) break;
        if (g->count == cap) {
            DatFileEntry *n = (DatFileEntry *)realloc(g->files, (cap *= 2) * sizeof(DatFileEntry));
            if (!n) return 2;
            g->files = n;
        }
        memcpy(g->files[g->count].name, e, 16);
        g->files[g->count].name[16] = 0;
        g->files[g->count].size = rd_u32(e + 16);
        g->files[g->count].offset = rd_u32(e + 20);
        g->count++;
    }
    return 0;
}

void dat_group_free(DatGroup *g)
{
    free(g->files);
    g->files = NULL; g->count = 0;
}

const DatFileEntry *dat_group_find(const DatGroup *g, const char *fileName)
{
    /* orig: 1010:a15c dat_ReadFile - linear _fstricmp scan of the group's entries */
    size_t i;
    for (i = 0; i < g->count; i++)
        if (izzy_stricmp(g->files[i].name, fileName) == 0) return &g->files[i];
    return NULL;
}

uint8_t *dat_read(void *datFile, const DatGroup *g, const DatFileEntry *e)
{
    /* orig: 1010:a15c dat_ReadFile - _lseek to group base + offset, _hread in 0x1000-byte chunks */
    FILE *f = (FILE *)datFile;
    uint8_t *buf = (uint8_t *)malloc(e->size ? e->size : 1);
    size_t done = 0;
    if (!buf) return NULL;
    if (fseek(f, (long)(g->base + e->offset), SEEK_SET) != 0) { free(buf); return NULL; }
    while (done < e->size) {
        size_t chunk = e->size - done > 0x1000 ? 0x1000 : e->size - done;
        if (fread(buf + done, 1, chunk, f) != chunk) { free(buf); return NULL; }
        done += chunk;
    }
    return buf;
}
