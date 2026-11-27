/*
 * config.h - izzy.ini (orig: GetPrivateProfileString / WritePrivateProfileString on "izzy.ini";
 * sections [OPTIONS] and [SCORE]). Keys and sections compare case-insensitively, as in Windows.
 */
#ifndef IZZY_CONFIG_H
#define IZZY_CONFIG_H

#include <stddef.h>

/* Read `key` from `section`; copies `def` when the file, section or key is missing. Returns the length. */
size_t ini_get(const char *file, const char *section, const char *key, const char *def, char *out, size_t cap);
/* Write (or add) `key = value` in `section`. 0 on success. */
int    ini_set(const char *file, const char *section, const char *key, const char *value);

#endif
