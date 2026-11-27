/*
 * resource.h - resources of the NE executable (the control-panel bitmaps, the fonts, the palette).
 * orig: 1008:b86c res_Lock (FindResource RT_BITMAP / LoadResource / LockResource), 1008:b8f8 res_Unlock.
 * NE layout: "NE" header at [0x3c]; resource table at NE+0x24: u16 alignShift, then types
 * { u16 typeId (0x8000|n), u16 count, u32 0, count x { u16 off, u16 len, u16 flags, u16 id, u32 0 } }, 0.
 */
#ifndef IZZY_RESOURCE_H
#define IZZY_RESOURCE_H

#include "izzy_common.h"

typedef struct NeResources { uint8_t *exe; size_t len; size_t table; int shift; } NeResources;

#define RT_BITMAP_ 2

int  res_open(NeResources *r, const char *exePath);     /* 0 on success */
void res_close(NeResources *r);
/* Integer-id resource of `type`; returns a pointer into the file (a packed DIB for bitmaps) or NULL. */
const uint8_t *res_find(const NeResources *r, int type, int id, size_t *len);

#endif
