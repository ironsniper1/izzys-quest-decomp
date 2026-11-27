/*
 * dat.h - the IZZY.DIR / IZZYCDn.DAT asset archive.
 *
 * IZZY.DIR  : sorted array of 18-byte records { char name[13]; u8 disc; u32 offset; }  (count = size / 18)
 *             orig: 1010:798e dat_LookupTake loads it whole and binary-searches it with _fstricmp.
 * IZZYCDn.DAT: groups ("takes"), each 0x800-aligned, starting with 24-byte entries
 *             { char name[16]; u32 size; u32 offset_from_group; } terminated by an empty name.
 *             orig: 1010:9c06 dat_OpenGroup, 1010:a15c dat_ReadFile (reads in 0x1000-byte chunks).
 */
#ifndef IZZY_DAT_H
#define IZZY_DAT_H

#include "izzy_common.h"

#define DAT_DIR_RECORD 18
#define DAT_GROUP_ENTRY 24

typedef struct DatDirEntry {
    char     name[14];   /* 13 bytes on disk + terminator */
    uint8_t  disc;       /* 1 = on IZZYCD1.DAT; 0 = not on this disc */
    uint32_t offset;     /* byte offset of the group in the .DAT */
} DatDirEntry;

typedef struct DatDir {
    DatDirEntry *entries;
    size_t       count;
} DatDir;

typedef struct DatFileEntry {
    char     name[17];
    uint32_t size;
    uint32_t offset;     /* from the start of the group */
} DatFileEntry;

typedef struct DatGroup {
    uint32_t      base;  /* group offset in the .DAT */
    DatFileEntry *files;
    size_t        count;
} DatGroup;

/* Load IZZY.DIR. Returns 0 on success. (orig return codes of dat_LookupTake: 2 = alloc, 3 = read) */
int  dat_dir_load(DatDir *dir, const char *dirPath);
void dat_dir_free(DatDir *dir);

/* Binary search by take name, case-insensitive. Returns the entry or NULL (orig: dat_LookupTake returns 1). */
const DatDirEntry *dat_dir_lookup(const DatDir *dir, const char *takeName);

/* Read the file table of the group at `offset` in an open .DAT stream. Returns 0 on success. */
int  dat_group_open(DatGroup *g, void *datFile /* FILE* */, uint32_t offset);
void dat_group_free(DatGroup *g);

/* Find a file in a group (case-insensitive, like the original _fstricmp scan). */
const DatFileEntry *dat_group_find(const DatGroup *g, const char *fileName);

/* Read a file's bytes from the .DAT into a malloc'd buffer. Returns NULL on failure. */
uint8_t *dat_read(void *datFile, const DatGroup *g, const DatFileEntry *e);

#endif
