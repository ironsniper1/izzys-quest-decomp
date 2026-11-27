/*
 * izzy_common.h - shared helpers for the Izzy's Quest for Olympic Gold (1995) reconstruction.
 *
 * Portable C99. The original is 16-bit Win16 code (MSVC 1.5x, far data), so:
 *   - every on-disk integer is little-endian and read through the rd_* helpers below;
 *   - the original "int" is 16 bits: int16_t is used wherever the original stored an int.
 * Comments of the form "orig: 1018:82aa anim_LoadCelPack" name the function in IZZY.EXE this code
 * reconstructs (see tools/decomp/names.csv and tools/decomp/out/IZZY/*.c).
 */
#ifndef IZZY_COMMON_H
#define IZZY_COMMON_H

#include <stddef.h>
#include <stdint.h>

static inline uint16_t rd_u16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
static inline int16_t  rd_i16(const uint8_t *p) { return (int16_t)rd_u16(p); }
static inline uint32_t rd_u32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }
static inline int32_t  rd_i32(const uint8_t *p) { return (int32_t)rd_u32(p); }

/* Case-insensitive ASCII compare, like MSVC _fstricmp (orig: 1000:1252): returns <0, 0, >0. */
int izzy_stricmp(const char *a, const char *b);

/* Read a whole file into a malloc'd buffer. Returns NULL on failure; *len receives the size. */
uint8_t *izzy_read_file(const char *path, size_t *len);

#endif
