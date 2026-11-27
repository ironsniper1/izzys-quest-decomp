/*
 * resource.c - NE resources (see resource.h).
 */
#include "resource.h"
#include <stdlib.h>

int res_open(NeResources *r, const char *exePath)
{
    size_t ne;
    r->exe = izzy_read_file(exePath, &r->len);
    if (!r->exe || r->len < 0x40) return -1;
    ne = rd_u32(r->exe + 0x3c);
    if (ne + 0x40 > r->len || r->exe[ne] != 'N' || r->exe[ne + 1] != 'E') return -1;
    r->table = ne + (uint16_t)rd_i16(r->exe + ne + 0x24);
    r->shift = (uint16_t)rd_i16(r->exe + r->table);
    return 0;
}

void res_close(NeResources *r) { free(r->exe); r->exe = NULL; }

const uint8_t *res_find(const NeResources *r, int type, int id, size_t *len)
{
    size_t p;
    if (!r->exe) return NULL;
    p = r->table + 2;
    while (p + 8 <= r->len) {
        uint16_t t = (uint16_t)rd_i16(r->exe + p), n = (uint16_t)rd_i16(r->exe + p + 2), i;
        if (t == 0) break;
        p += 8;
        for (i = 0; i < n && p + 12 <= r->len; i++, p += 12) {
            uint16_t off = (uint16_t)rd_i16(r->exe + p), ln = (uint16_t)rd_i16(r->exe + p + 2);
            uint16_t rid = (uint16_t)rd_i16(r->exe + p + 6);
            if (t == (0x8000 | type) && rid == (0x8000 | id)) {
                size_t o = (size_t)off << r->shift, l = (size_t)ln << r->shift;
                if (o + l > r->len) return NULL;
                if (len) *len = l;
                return r->exe + o;
            }
        }
    }
    return NULL;
}
