# Third-party code

## `indeo3data.h` — Indeo Video 3 codebook tables (from FFmpeg)

- **Source:** `libavcodec/indeo3data.h` from FFmpeg (https://github.com/FFmpeg/FFmpeg), downloaded 2026-11-24.
- **Copyright:** (c) 2009–2011 Maxim Poliakovski.
- **Licence:** GNU Lesser General Public License, version 2.1 or later. The licence header is kept in the file. The full text is at https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html.
- **Changes:** FFmpeg's `#include "config.h"` is replaced by a `HAVE_BIGENDIAN 0` default, and the header comment notes where the file came from.
- **Used by:** `src/indeo3.c`, the game's Indeo 3.2 video decoder. Only the data tables come from FFmpeg; the decoder code in `indeo3.c` was written for this project.

If you distribute builds that include this file, the LGPL applies to it. Keep this notice and the licence text with them, and make the source of this file available.
