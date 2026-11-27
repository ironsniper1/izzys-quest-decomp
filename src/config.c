/*
 * config.c - a minimal Windows-style INI reader / writer (see config.h).
 */
#include "config.h"
#include "izzy_common.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int is_section(const char *line, const char *section)
{
    size_t n = strlen(section);
    char buf[128];
    if (line[0] != '[') return 0;
    if (n >= sizeof buf) return 0;
    memcpy(buf, line + 1, n); buf[n] = 0;
    return izzy_stricmp(buf, section) == 0 && line[n + 1] == ']';
}

static int key_value(const char *line, const char *key, const char **value)
{   /* "key=value" -> 1 */
    const char *eq = strchr(line, '=');
    size_t n;
    char buf[128];
    if (!eq) return 0;
    n = (size_t)(eq - line);
    while (n && (line[n - 1] == ' ' || line[n - 1] == '\t')) n--;
    if (n >= sizeof buf) return 0;
    memcpy(buf, line, n); buf[n] = 0;
    if (izzy_stricmp(buf, key) != 0) return 0;
    *value = eq + 1;
    while (**value == ' ' || **value == '\t') (*value)++;
    return 1;
}

size_t ini_get(const char *file, const char *section, const char *key, const char *def, char *out, size_t cap)
{
    FILE *f = fopen(file, "r");
    char line[512];
    int in = 0;
    if (f) {
        while (fgets(line, sizeof line, f)) {
            const char *v;
            line[strcspn(line, "\r\n")] = 0;
            if (line[0] == '[') { in = is_section(line, section); continue; }
            if (in && key_value(line, key, &v)) {
                strncpy(out, v, cap - 1); out[cap - 1] = 0;
                fclose(f);
                return strlen(out);
            }
        }
        fclose(f);
    }
    strncpy(out, def ? def : "", cap - 1); out[cap - 1] = 0;
    return strlen(out);
}

int ini_set(const char *file, const char *section, const char *key, const char *value)
{
    size_t len = 0, cap = 0, i;
    char *text = NULL, *outbuf;
    FILE *f = fopen(file, "rb");
    int in = 0, done = 0, sawSection = 0;
    size_t outLen = 0, outCap;
    if (f) {
        int c;
        while ((c = fgetc(f)) != EOF) {
            if (len + 1 >= cap) { cap = cap ? cap * 2 : 4096; text = (char *)realloc(text, cap); if (!text) { fclose(f); return -1; } }
            text[len++] = (char)c;
        }
        fclose(f);
    }
    outCap = len + strlen(section) + strlen(key) + strlen(value) + 16;
    outbuf = (char *)malloc(outCap);
    if (!outbuf) { free(text); return -1; }
#define PUT(s, n) do { memcpy(outbuf + outLen, (s), (n)); outLen += (n); } while (0)
    for (i = 0; i < len;) {
        size_t e = i, ll;
        char line[512];
        const char *v;
        while (e < len && text[e] != '\n') e++;
        ll = e - i; if (ll >= sizeof line) ll = sizeof line - 1;
        memcpy(line, text + i, ll); line[ll] = 0;
        if (ll && line[ll - 1] == '\r') line[ll - 1] = 0;
        if (line[0] == '[') {
            if (in && !done) { PUT(key, strlen(key)); PUT("=", 1); PUT(value, strlen(value)); PUT("\r\n", 2); done = 1; }
            in = is_section(line, section);
            if (in) sawSection = 1;
        } else if (in && !done && key_value(line, key, &v)) {
            PUT(key, strlen(key)); PUT("=", 1); PUT(value, strlen(value)); PUT("\r\n", 2); done = 1;
            i = e < len ? e + 1 : e;
            continue;
        }
        PUT(text + i, (e < len ? e + 1 : e) - i);
        i = e < len ? e + 1 : e;
    }
    if (!done) {
        if (outLen && outbuf[outLen - 1] != '\n') PUT("\r\n", 2);   /* the file's last line had no line break */
        if (!sawSection) { PUT("[", 1); PUT(section, strlen(section)); PUT("]\r\n", 3); }
        PUT(key, strlen(key)); PUT("=", 1); PUT(value, strlen(value)); PUT("\r\n", 2);
    }
#undef PUT
    free(text);
    f = fopen(file, "wb");
    if (!f) { free(outbuf); return -1; }
    fwrite(outbuf, 1, outLen, f);
    fclose(f);
    free(outbuf);
    return 0;
}
