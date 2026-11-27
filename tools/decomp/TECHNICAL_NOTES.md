> **Note on paths:** these notes were written while the project lived in one working folder next to the game files. In this repository, `decomp\` is now `tools\decomp\`, `src\build.cmd` / `src\build_win.cmd` are `tools\build.cmd` / `tools\build_win.cmd` (they build into `build\`), and test output goes to `build\test-output\` instead of `converted\`. See the main README for current usage.

# Izzy's Quest for Olympic Gold (1995): decompilation workspace

## Layout
- `bin/`: working copies of the executables (originals in the CD root are untouched); `SHA256SUMS.txt` holds their hashes
- `notes/*.neinfo.txt`: NE header dumps (segments, imports, exports), made by `..\tools\Get-NEInfo.ps1`
- `..\extracted\IZZYCD1\`: every asset from `IZZYCD1.DAT` (677 groups / 6,116 files, plus `manifest.csv`), made by `..\tools\Extract-IzzyDat.ps1`

## Target: IZZY.EXE
- **Format:** Win16 NE, made for Windows 3.1, linker 5.60, so most likely MS Visual C++ 1.5x, written in C++ (mangled export names)
- **Heap:** MicroQuill SmartHeap (statically linked, which means a lot of library code to identify and skip)
- **Credits strings:** Mammoth Micro Productions, U.S. Gold
- **Code:** segments 1–5 (about 250 KB of code); segment 7 is DGROUP (data, the auto data segment)
- **Entry point:** 1:052C (CRT startup, which then calls WinMain)
- **Imports:** KERNEL, GDI, USER, WIN87EM, MSVIDEO, COMMDLG, MMSYSTEM, TOOLHELP
- **Exported window and dialog procs** (good starting anchors):
  - `MAINWNDPROC`, `TEXTPROC`, `MENUPROC`
  - `STARTUP`, `PATHDLG`, `VARDLG`, `GOBDLG`, `JUMPDLG`, `EXITDLG`, `ABOUT`
  - `VARDLG`, `GOBDLG` and `JUMPDLG` look like leftover debug or level-select dialogs
- **Resources:** everything after offset 0x3E000, roughly 520 KB

`AUTOIZZY.EXE` is the autorun launcher. It is also NE and has 6 code segments. It's decompiled into `out\AUTOIZZY\` (1,431 functions, none failed).

### Key functions identified in IZZY.EXE
`ghidra_scripts\ApplyIzzyNames.java` applies 42 names to the Ghidra project; they're already applied and appear in `out\IZZY\*.c`. To rerun it:
`analyzeHeadless ghidra_project Izzy -process IZZY.EXE -noanalysis -scriptPath ghidra_scripts -preScript ApplyIzzyNames.java -postScript ExportDecomp.java out\IZZY`
| Address | Role |
|---|---|
| `1008:0446` | `MAINWNDPROC` |
| `1008:de80` | TAKE bytecode token reader (part of the interpreter cluster `1008:d3aa`–`1010:0944`) |
| `1018:82aa` | load a CELS pack into an animation slot (validates the header and cel offsets) |
| `1018:9172` | set the current cel for a slot (detects `MMP1`) |
| `1018:cfa8` | draw an `MMP1` cel (RLE decode, scaling, clipping, effect remap) |
| `1018:ddba` | sprite draw dispatcher (raw or `MMP1`) |
| `1020:069c` | advance a slot's animation (frame, sequence, direction, delay, motion) |

Global `DAT_1030_0274` is a debug flag that enables the error `MessageBox`es. Rendering goes through MSVIDEO DrawDib, imported by ordinals 102–112.

## Data formats (all confirmed against IZZY.EXE code)
Everything is little-endian. `..\tools\Convert-IzzyAssets.ps1` converts all of these into `..\converted\<group>\`; the decoders are in `..\tools\IzzyConvert.cs`.

### `IZZY.DIR` and `IZZYCD1.DAT`: the asset archive
- **`IZZY.DIR`:** a sorted array of fixed 18-byte records `{ char name[13]; u8 disc; u32 groupOffset }`, one per group (scene). 12,186 bytes ÷ 18 = 677. `dat_LookupTake` (`1010:798e`) loads the file whole and binary-searches it with `_fstricmp`.
- **`IZZYCD1.DAT`:** 677 groups, each aligned to 0x800.
  - Each group starts with a table of `{ char name[16]; u32 size; u32 offsetFromGroupStart }` entries, ending at an empty name.
  - File data is also aligned to 0x800.

### `.DEF`: TAKE scene script (compiled bytecode)
- The header is `"TAKE"` followed by a u32 total length.
- The tokens come from the token reader at `1008:de80`, the script interpreter cluster at `1008:d3aa`–`1010:0944`:

  | Token | Meaning |
  |---|---|
  | `FE` | end of statement |
  | `90 u16` | statement/line prefix |
  | `8A u8`, `8B i16`, `8D i32` | immediate values |
  | `9A … 9B` | filename string, up to 13 characters |
  | `9C … 9D` | expression source text, for example `STATE1 + 0` |
  | `81`–`89`, `91`, `92` | operators and other token classes |

- **Statement layout:** `[90 t] OPCODE args… FE`. A `90 u16` token is a time value (token class 7). It's used as a statement's start time and inside arguments, and listings show it as `t=n`.
- **Interpreter:** opcodes are parsed by `take_ParseStatement` (`1010:0944`), which dispatches to per-opcode argument parsers `1008:d3aa`–`1010:05be`, and run by `take_ExecuteStatement` (`1010:12e4`). Counts below are across all 677 scene scripts:

  | Op | Count | Name in listings | Arguments | Evidence |
  |---|---|---|---|---|
  | `A1` | 2,435 | MIDI | `#ch "x.MID" #n flag` | `"" ` filename = stop; the executor touches the music/wave device |
  | `A2` | 161 | WAVE | `#id "x.WAV" #n` | loads a sound into slot `id` |
  | `A3` | 676 | Done | none | clears the VM's busy bits `0xD` at `VetVM+0x1da` (`vet_SetBusyFlags`): description pending (1), music loading (4), sound loading (8). The script's `BUSY()` built-in tests `flags & 3`. Once per scene. |
  | `A4` | 562 | CLEARSCENE | none | `take_ClearScene`: frees the background, unloads animation slots 1–31, resets the view, clears hotspots |
  | `B0`/`B6` | 0 | FADE | level 0–127, time | `take_Fade` (`1008:496e`); supported but unused in the shipped scenes |
  | `B1` | 670 | BACKGROUND | `"x.BMP"` | one per scene |
  | `B2` | 867 | RUNWAIT | `t` | `take_Wait` (start = now, duration `t`) plus `take_SetAnimRunning(1)`: run the animations for `t` |
  | `B3` | 418 | HOTSPOT | `#id flag #a #b` then 4 corners (x,y) | adds or removes a clickable quad through the hotspot list's virtual methods |
  | `B4` | 869 | ANIMOFF | none | `take_SetAnimRunning(0)`: `engine_FrameUpdate` stops ticking the animation slots (`anim_TickAllSlots`) |
  | `B7` | 40 | VIDEO | `x y w h "x.AVI"` | the CD-root AVIs |
  | `C1` | 13 | VIEW | 8 coordinates + scale (1024 = 1.0) | `take_SetView`; clamps extents |
  | `C2` | 2,582 | LOADANIM | `#slot "x.ANI" #scale` | `anim_LoadCelPack` |
  | `C3` | 4,591 | SPRITE | `#slot {expr}/#seq #dir #x #y #z t= flag` | sprite sequence and position; `{STATEn + k}` reads VET variables |

  Every opcode is traced in `take_ExecuteStatement`. `A5`, `B5` and `C0` are no-ops there. `A0`, `B0` and `B6` are implemented but never used by the shipped scenes.

- **`SPRITE` arguments:** confirmed by rendering. The cel is drawn at `(x − hotX, y − hotY)` with y measured from the top of the screen, and lower z values are drawn first. z = −1 hides the sprite. Sequence 0 is the empty "hidden" sequence in most packs, so sprites whose state is still 0 don't appear.
- **Scene previews:** each scene gets `..\converted\<group>\_scene.png`, its background plus the first frame of every placed sprite, with `STATE` variables assumed to be 0.

- The EXE also contains a text compiler for the source `.TKE` form, with keywords `TAKE: SET: LOOP: DESC: LOC: AUTHOR: SHOW: START:`.
- Converted output is `<NAME>.take.txt`.

### `.ANI`: "CELS" cel pack
The loader is `1018:82aa`, the animation stepper is `1020:069c`, and the set-cel function is `1018:9172`.

```
"CELS" u32 totalLen; char name[16]
@0x18 i32 nCels, nSeq, nDir, nFrames
@0x28 i16 tableA [nSeq*nFrames]         (stored by the loader at -0x6288 but never read: editor-only frame numbering)
      i16 delay  [nSeq*nFrames]         (ticks per frame)
      i16 frame  [nDir*nSeq*nFrames]    cel index at ((dir*nSeq+seq)*nFrames+frame)
      i16 dx[nCels], dy[nCels], hotX[nCels], hotY[nCels], flags[nCels]
      u32 celOffset[nCels]              (from file start; cel 0 is the null cel)
      (every table is padded to an even number of elements)
cel: BITMAPINFOHEADER (biSize=40, 8bpp, biCompression='MMP1', no palette), then data
```

### `MMP1`: cel compression

> **Correction (from the draw code):** a run token `0x80 ≤ b < 0xFF` covers **`b − 0x7E`** pixels, not `b − 0x7F`. `sprite_DrawMMP1` advances by `scaleTable[b − 0x7F]` = `(b − 0x7E)·scale`. With this rule every row of the opaque cels `CACOBO42` (798 rows) and `CCMJGR4` (138 rows) ends exactly at the cel width, and the old rule matched none. The "streaks" described below were my decoder's bug, not lossy encoding. All converted frames and previews have been regenerated.
>
> **Backgrounds:** 569 of the 643 backgrounds are 640×360. The scene occupies the top 360 rows of the 640×480 screen, and the rest is the control-panel area. Previews now draw backgrounds at their native size instead of stretching them.
>
> **Shadow pixels:** `0xF6 + k` darkens whatever is underneath to `(11 − k)/12` of its brightness, through 10 nearest-colour tables built by `stage_BuildShadowTables` (`1018:9f3a`). The distance used is `2·dR² + 4·dG² + dB²` over palette entries 1–245.
The decoder is `1018:cfa8`, which draws with scaling and clipping. The data is a per-row RLE, top row first:
- `b < 0x80`: `b+1` literal pixels follow.
- `0x80 ≤ b < 0xFF`: `b−0x7F` copies of the next byte.
- `0xFF`: end of row.

Pixel `0` is transparent. Pixels `0xF6`–`0xFE` don't draw a colour. Each one picks one of 9 256-byte remap tables at `this+0x1f1e`, applied to the background pixel, which gives shadows and highlights. The converter draws them in their palette colour, or as translucent black with `-EffectsAsShadow`.

The palette comes from the scene BMP. 642 of 646 BMPs share one game palette.

**Verified:** the decoder consumes every cel's data stream exactly to its declared `biSizeImage`, and rows can end before the full width. Some large cels (for example `CACOBO42` and `CCMJGR4`) show horizontal streaks. These are in the encoded data and look like lossy run merging by the original encoder, not a decoding error.

### Audio
- **`.WAV`:** not RIFF. An 8-byte zero preamble, then raw unsigned 8-bit mono PCM at 22,050 Hz. The rate is set as `0x5622` in seg 3.
- **`NAME.000`, `.001`, …:** a streamed track. `.000` starts with `"MONO"` or `"STER"` plus a u32 payload size. The parts are 45,056-byte continuation chunks of 8-bit PCM at 22,050 Hz.

### Other files
- **`INSTALL\*._00`:** "ARCV" compressed archives belonging to the installer. Not needed, because uncompressed copies of IZZY.EXE and IZZY.VET are in the CD root.
### `IZZY.VET`: compiled game-logic script (fully decoded)
- **Loading:** the reader is `1018:2e58`. `1018:0000` compares timestamps and recompiles from the `.VEP` source if it is newer.
- **Source compiler:** `1010:e5c2` classifies statements. The keywords are `IF ON WHEN WHILE UNTIL NOT GOTO GOSUB RETURN LOOP INITIALIZE @label THEN`.
- **Converted output:** the converter writes the whole script as readable pseudo-code to `..\converted\_vet\IZZY.vet.txt`. All 1,315 nodes and every code block parse exactly.

```
u16 version(5); u16 nNodes(1315); u16 startNode(1205 = @START, passed to vet_EnterNode)
node: cstr name; i16 f6, f8, nArr, type; i16 arr[nArr]
  type 2 = variable / group (no body)
  type 1 = script node:
    cstr desc            (often asset hints: "DDBR0001.WAV\r\nMDBR0001.BMP", "MUCIRCUS.MID")
    code code1           (scene setup, e.g. SET_CONTROL_PANEL(CPANEL); STATE1 = 0 ...)
    code code2           (logic body)
    cstr s1; cstr s2     (e.g. s2 = "MIDI")
    i16 v14 (flags: bits 2 and 4 read by vet_EnterNode), v16, v1a, v18 (not read at runtime; compiler link data)
  f6, f8 are always 0 in the shipped file
code: u16 len; tokens[len]
```

Expression tokens:

| Token | Meaning |
|---|---|
| `81 k` | statement-kind flags: 1 expr, 2 label, 4 IF/ON/WHEN/WHILE, 8 UNTIL, 0x10 GOTO, 0x20 GOSUB, 0x40 RETURN, 0x80 LOOP, 0x100 INITIALIZE |
| `82` / `85` | start of a condition / start of a plain expression |
| `83 n` | variable, referenced by node index |
| `84 n` | integer literal |
| `86 n` | label (node) reference |
| `87 c f` | operator: `c` is an ASCII character with the high bit set (`0x80` alone with bit 0 means `=`). Flags `f` (`vet_ReadOperator`, `1018:3cd0`, confirmed from its callers): bit 0 is assignment in statements and "or-equal" in comparisons; bit 1 negates the right-hand side (so `87 80 83` is `= -`, as in `ITEM = -1`); bit 2 makes the statement modify the variable's jitter instead of its value. Precedence: `|` 3, `&` 4, `=` 8, `<` and `>` 9, `+` and `-` 11, `*` and `/` 12, assignment forms 1. Real precedence only applies when the VET version is > 4; older files evaluate flat left to right. |
| `89 c c` | punctuation `( ) [ ]` |
| `88` | end of statement |

- **Variables:**
  - A node's `f6`/`f8` are its value and its jitter range. Every read adds `rand()%(j+1) − rand()%(j+1)`, using the MSVC LCG.
  - `NAME[i]` with `i` ≥ 1 reads `(value, jitter)` pairs from the node's array.
  - `NAME(arg)` calls the built-in stored on the node at `+0x18`/`+0x1c`.
  - After an assignment changes a variable, the node's watcher at `+0x10`/`+0x14` is called.
- **Operand sizes:** confirmed by `vet_SkipBalanced` (`1018:3468`). `81`, `83`, `84`, `86` and `87` take 2 bytes; `82` and `85` take none; `89` takes 1+1.
- **Booleans:** `TRUE = 100`. Comparisons yield 100 or 0 (`vet_EvalExpression`, `1018:3e62`), `&` and `|` treat values ≥ 100 as true, and `!` means not-equal. Arithmetic is `+ - * /`.
- **Scene nodes:** nodes named like the DAT groups (for example `SAC00010`) are those scenes' scripts. Their `STATE1`–`STATE5` variables drive the sprite states that the scene's `.DEF` file places (`C3 #slot {STATE1 + 0} …`).

## Decompiler setup
- Ghidra 12.2 is in `..\tools\ghidra_12.2_PUBLIC`, running on Temurin JDK 25 from `..\tools\jdk-25`. The JDK is set through `JAVA_HOME_OVERRIDE` in `support\launch.properties`.
- Ghidra's settings and cache directories are moved into `..\tools\ghidra_home\` (VMARGS in `launch.properties`). Under `%APPDATA%`, the OSGi (Felix) script loader fails with "data file must be inside the data dir".
- The Ghidra project is `ghidra_project\Izzy.gpr`. `IZZY.EXE` is imported with the NE loader as `x86:LE:16:Protected Mode` and already analyzed.
- Decompiled C is in `out\IZZY\Code1.c`–`Code5.c`, one file per code segment. `functions.csv` lists each function's address, name, size and whether it decompiled.
- `.\Run-Decomp.ps1` re-runs the import, analysis and export. `.\Run-Decomp.ps1 -Gui` opens the Ghidra GUI.

## Reconstructed C source (`..\src\`)
Portable C99. It reads the original files directly and is endian-safe. Every function names the IZZY.EXE function it reconstructs, as `orig: 1018:82aa anim_LoadCelPack`.

| File | What it reconstructs |
|---|---|
| `dat.c` / `dat.h` | `IZZY.DIR` lookup (`dat_LookupTake`), group tables and file reads (`dat_OpenGroup`, `dat_ReadFile`) |
| `cels.c` / `cels.h` | CELS pack load and validation (`anim_LoadCelPack`), frame lookup (`anim_Step` / `anim_NextFrame`), `MMP1` row decode (`sprite_DrawMMP1` without the blitter) |
| `vet.c` / `vet.h` | the VET loader (`vet_ReadCompiled`), variables with jitter, the precedence-climbing evaluator (`vet_EvalExpression`, `vet_EvalVariableRef`, `vet_ReadOperator`, `vet_SkipBalanced`), assignment statements (`vet_ExecStatement`), and the MSVC `rand` LCG |
| `take.c`, `scene.c`, `stage.c`, `render.c` | TAKE scene scripts, the take player, the 104-slot sprite stage and the renderer |
| `builtins.c`, `vep.c`, `savegame.c` | the 22 game-rule built-ins, VEP expressions, saved games |
| `game.c`, `ui.c`, `audio.c`, `resource.c`, `config.c` | the game object and idle loop, the UI object and control panel, the wave mixer and MIDI commands, NE resources, `izzy.ini` |
| `app.c` | the main window's menu commands, options and quitting |
| `vepc.c` | the VEP source compiler and a VET → VEP decompiler |
| `avi.c`, `indeo3.c` | the AVI reader and the Indeo 3.2 video decoder (codebooks from FFmpeg, `third_party\`) |
| `win\izzy_win.c` | `IzzyQuest.exe`, the native Windows front end |
| `tests\selftest.c` | checks every module against the real game files |
| `tests\game_run.c`, `tests\scene_render.c`, `tests\vep_tool.c` | command-line runners |

- **Build:** `build.cmd` compiles with TinyCC 0.9.27 (`..\tools\tcc\`; the zip's SHA-256 is `34a72194…faabb2`), or with gcc/clang if they're on PATH, then runs the self-test.
- **Verified:** all 85 self-test checks pass against the real game files. The first 22 cover the data formats:
  - All 677 directory records are found by binary search, which also confirms the file is sorted, and all 677 groups open.
  - All 2,582 `.ANI` packs validate and all 29,341 cels decode. Both totals match the C# converter's output exactly.
  - Spot checks hold for `credittk` (offset `0x163000`, `CREDITTK.DEF` is `0xC47` bytes) and for `CACCRY51` (header 3/3/1/1, a 187×34 cel, pixel `0xF6` at x=152 in row 0).
  - `IZZY.VET` loads with no trailing bytes: 1,315 nodes, version 5, start node `@START`.
  - Running `SAC00010`'s setup code sets `RING = 4` and `LOCATION = 17`.
  - The setup code of all 588 script nodes executes without errors.
- **Archive quirk:** 14 archive entries have a trailing space in their names (`"CFECRM52.ANI "`, in groups `sfe`/`shc`/`ssl`). No take references them, and the game's exact-name lookup can't reach them.
- **VET interpreter, now complete** (reconstructed from the hidden `vet_Step` at `1018:4d7a`):
  - A node's first code block is its `SET` block. It runs once on entry and allows only expressions, `IF` and `INITIALIZE` (`vet_RunSetBlock`).
  - The second block is the body. Each tick runs body statements until a `GOTO`, `GOSUB`, `RETURN` or `LOOP`, or the end of the body.
  - `GOSUB` pushes (node, position) onto a 16-entry stack. `RETURN` resumes right after the `GOSUB` without rerunning `SET`.
  - `LOOP` stops for this tick and reruns the body from the top next time, so it acts as a wait.
  - When a body runs off its end, execution continues at the node's successor, `VetScript+0x18` (`v18`).
  - `TIME` advances by whole real-time ticks, 6 ms by default.
  - The file ships with no arrays: `NAME[i]` arrays are created and grown on first write (`vet_StoreVariable` / `vet_EnsureArray`).
- **Interpreter tests** (26 checks in total):
  - `ACCEPT_GOLD`: `GOLD[PLAYER] += 1`, then the `GOSUB @ACCEPT_SHOW_GOLD` round trip, then `HELP_MEDAL[PLAYER] = TRUE` after the `RETURN`, then `GOTO @SIZ00011`.
  - A new game from `@START`, with stub built-ins, passes through 18 nodes and waits in a `LOOP` at `ENTER_NAMES`, the player-name screen.
- **TAKE scene scripts (`take.c` / `take.h`):**
  - **Parser:** reconstructs `take_ParseStatement` and the `Load*Cmnd` readers. Each statement is an optional `90` start time (60 Hz ticks since the take began), the opcode, and token arguments up to `FE`; `FF` ends the take.
  - **Runner:** a statement executes once the take clock reaches its start time, as in `take_ExecuteStatement` (`1010:12e4`) driven per tick by `game_ProcessStep` (`1010:2486`). Commands go to host callbacks.
  - **Tests:**
    - all 677 takes parse and end at `FF`;
    - the opcode totals match the earlier C# listings exactly;
    - running `sac00010` produces `Hide`, `Clear`, `Back BAC00010.BMP`, `Cel 1 CACOBO41.ANI 1024`, …, `Audio 9 MUCOR002.MID`, `Sfx 1 FAC00041.WAV`, `Spot 1` (50 statements).
  - **Other run loops:** `take_RunStatements` was really an asset prefetch pass (`take_PrefetchAssets`), and `take_RunUntil` looks ahead for a slot's later use.
- **The 22 built-ins (`builtins.c` / `builtins.h`):** these are the game rules, reconstructed from `vepfn_*` (`1010:ba3a`–`cdc4`) and the data-segment tables.

  | Built-in | Rule |
  |---|---|
  | `INIT_IZZY_GAME` | caches 14 variables (`GOLD`, `SILVER`, `BRONZE`, `BONUS`, `SUNCATCHER`, the three cards, `VIEW_*`, the comp flags) and zeroes them |
  | `HIDE_EASTER_EGGS(n)` | shuffles 100 cells and places item types 6/2/3/1/5/4 = 1/10/20/10/10/35 (type 1 folds into type 4 for one player) into `ITEM_1`–`4[1..25]`, plus 10 bonus flags in `ITEM_5` |
  | `SETS_READY` / `FUSE_SETS` | 3 golds → 1 suncatcher |
  | `HAS_MEDALS` / `CAN_COMPETE` | the player and at least one other player have medals, and the player has a compete card |
  | `MEDAL_TO_WIN` / `MEDAL_TO_LOSE` | the best / worst medal held |
  | `NEXT_MEDAL(k)` | a shuffled 30-card deck per medal type |
  | `NEXT_COMPETITION` | a shuffled 50-card deck over the competition table at `DS:05da` (winner, left, right; entries 5 and 6 are never dealt) |
  | `RND(n)` | `rand()·n >> 15` |
  | `PLAYED_INTRO` | latches 100 |
  | `CONTROL` / `HOTSPOT` / `SET_*` / `SHOW_MESSAGE` / `SAVE_GAME_OK` / `BUSY` / `PLAYER_NAME_OK` | read and write the UI state through an `IzzyUi` host interface |

  - Variable reads in the rules go through `vet_ReadElement`, so they include the variables' jitter noise, as in the original.
  - **Not reconstructed yet:** `INIT_IZZY_GAME`'s call to `vet_InitGlobals` (`1018:593c`), and the exact arguments of the control-object virtuals (`+0x28`/`+0x44`/`+0x48`).
  - **Tests:** egg counts, fusing, medal rank, both deck permutations, `RND`'s range, and a full new game with the real built-ins, which waits at `ENTER_NAMES`. 40 checks in total.
- **Renderer (`render.c` / `render.h`):**
  - 8-bit background loading, the original shadow-table builder, and the `MMP1` sprite draw: 22.10 fixed-point position and scale, clipping, transparency and shadow remap.
  - The self-test composes `sbc00010` (background plus 4 sprites) and writes `converted\_c_render_sbc00010.bmp`.
  - In the 360-row scene area it matches the corrected C# preview except for 1,099 shadow pixels, where the preview only approximates the shadows.
- **Stage (`stage.c` / `stage.h`):** the 104-slot sprite stage, reconstructed from `stage_*` / `anim_*` / `sprite_*` / `blit_*`.
  - **Slot model:** each attribute has a *pending* copy written by setters (`take_SetSlotPack`, `take_SetSlotSeqDir`, `stage_SetSlotPosition`, `…Depth`, `…Scale`, `…Flags`, `…Text`, `take_SetSpritePath`). `anim_TickSlot` applies them once per frame, then `anim_Step` advances frames by their delays, moves sprites by the cels' dx/dy or along a path, and re-sorts the draw order by depth (or by y in perspective mode).
  - **View:** Grid (`C1`) sets a trapezoid (`take_SetView`). `stage_ApplyView` (`1018:960c`) derives the far/near scales and their logs. `anim_ApplyScale` / `anim_UpdateMotion` map view positions to screen positions and back, with a logarithmic depth curve when far and near scales differ.
  - **Drawing:** MMP1 sprites at any scale (the `> 1024` path now fills every covered row, as `1018:c8ec` does); DIB slots 1:1, scaled, opaque or RLE8; slot text cut from the two font strips (glyph tables at `DS:00ee` / `DS:01b0`).
  - **Palette:** `Show` (`B2`) cross-fades into the scene palette and `Drop` / `Fade` (`B0` / `B6`) fade to the solid colour of one palette index (`stage_UpdateWait` / `stage_UpdateFade`). Only the first background ever shown sets the palette (`DS:0a3a` starts at 1); 639 of the 643 backgrounds share that palette anyway.
  - **Frame:** `stage_FrameUpdate` follows `engine_FrameUpdate`, but redraws the whole frame instead of only the dirty rectangles (same picture). Those functions are listed as `equivalent` in `coverage.manual.csv`.
- **Scenes (`scene.c` / `scene.h`):** `take_ExecuteStatement` on top of the stage. `take_decode` reproduces each `Load*Cmnd` reader's argument block (TakePlayer `+0x3e..+0x55`, string overlaps included), and `take_IsSlotUnusedLater` frees packs that won't be shown again. Audio, sound effects, hotspots and AVI go to `SceneHooks`.
- **VEP expressions (`vep.c` / `vep.h`):** TAKE `{expr}` arguments are compiled to VET byte code (`vep_CompileStatement`, `vep_ReadOperatorToken`, `vep_ReadIdentifier`) and evaluated when the statement is parsed, as in `take_ParseVepExpr`. So `{STATE5 * 2}` really is STATE5 × 2.
- **Saved games (`savegame.c` / `savegame.h`):** the `"Izzy_Adv_24:"` format (`vet_SaveGame` / `vet_LoadState` / `vet_LoadGame`). Loading restores every variable and the five player names, then resumes at `MAIN_MENU`.
- **Narration (`vet.c`):** node entry now follows `vet_Step`. A node with flag 2 or 4 jumps to its S2 take (`vepfn_JumpTake`; 795 S2 takes are on disc 1, and 24 nodes use the special S2 `MIDI`). Otherwise its description is narrated page by page (`vet_FormatDescription`: one BMP picture shown for 3 s, one WAV voice and one MID per page; 713 descriptions, 789 pages). The busy flags pace the pages and make `BUSY()` scripts wait. A page holding only a MID (for example `SHOW: STOP.MID`) plays the music without starting a narration (`1018:5222`). Getting this wrong made the medal scenes (`ACCEPT_SHOW_*_nn`) return at once instead of playing their take; the self-test now checks that a gold medal's scene plays for its full 15 seconds.
- **The game (`game.c` / `game.h`):** the take player (`take_JumpToTake`, `game_ProcessStep`, `ExecuteNextVepCmnd`, the narration queue `1010:1eac`) and the idle loop `game_Idle`, which alternates `vet_Step` and the frame update on a 60 Hz clock. A missing take plays `MIA` ("Missing Take") and a missing picture shows `MISSING.BMP`. Files stay in a shared cache while any slot uses them, standing in for the asset manager's reference counts.
  - `game_run.exe <gamedir> <ticks> [out.bmp] [every]` runs the game with no input. From `@START` it plays TITLE and the seven intro takes SIN00010–SIN00070 and reaches the player-name screen (`ENTER_NAMES`, take SUI00000) at tick 11,880 (3.3 minutes). The self-test checks this.
  - Input, hotspots, the control panel, audio and the menus are covered below. Real sound and video output stay with the host: WAVs come out of `game_audio_mix()`, while MIDI and AVI go through `GameAudio` callbacks.
- **UI object (`ui.c` / `ui.h`):** the Game+0x14 object (vtable `1008:c89c`, 75 virtuals, mapped in `names.csv`).
  - **Done:** the Spot (`B3`) hotspot table (17 quads; add, remove, rectangle or polygon hit test), click handling (`game_HandleInput`: a hotspot sets its `HOTSPOT()` bit and plays the Sfx registered for its channel; a control sets its `CONTROL()` bit), the cursor shape and the UI tick.
  - **Control table:** `ui_BuildControlTable` (`1008:98ae`) defines all 196 control states with constant arguments. `decomp\Extract-ControlTable.ps1` lifts them from the assembly into `src\ui_controls.inc`. Each state gives a resource bitmap, position, depth, slot flags, a text pointer into the data segment (player names at `DS:1ff6`, counters at `DS:2108`…), font and text offset. Controls 68 and 69 load bitmaps 402 and 403 into slots 0x66 and 0x67: the two font strips.
  - **Control panel:**
    - **Panels:** `ui_SetPanel` handles panels 2, 4 and 7–13. Each sets a wanted state per control, and `ui_SetControlState` shows it (resource bitmap, position, depth, flags, text).
    - **Masks and HUD:** the `SET_CONTROLS` / `SET_DEFAULT_CONTROLS` masks; the HUD texts (current player, card counts, "LAST TURN", scores with thousands commas, "It's Izzy's turn."); the name editor with its blinking `_`, capitalisation and 140-pixel limit.
    - **Text addresses:** control texts point into an image of the EXE's data segment, so the original addresses work unchanged.
  - **Resources (`resource.c`):** NE resource lookup for the control bitmaps and the two font strips (402: 804×16, 403: 1050×20).
  - **Result:** the port can now be played past the name screen. The self-test types "izzy", clicks START GAME and reaches MAIN_MENU, which shows the world map (take SUI00010) with the stone control panel.
- **Audio (`audio.c` / `audio.h`):** the 3-channel software mixer (`wave_PlayStream`, the mix pass `1010:924a`, `audio_MixU8` / `audio_MixS16`).
  - **Format:** sources are 8-bit `MONO` / `STER` streams or WAVE files at 22,050 Hz, mixed into 16-bit stereo. Each sample is `((s << 8) ^ 0x8000) >> (8 - level)` with no clamping, as in the original.
  - **Take flags:** TAKE `Audio` flag bit 0 queues a part behind the one playing (the intro's twelve 4-second narration parts are queued every 2 seconds and form one continuous 48-second track), bit 1 loops, and bit 2 marks stereo.
  - **Channels:** sound effects play on channel 2, the narration voice on channel 0, and MIDI goes to the host.
  - **Host interface:** `game_audio_mix()` pulls samples, and `GAME_WAV=<file>` makes `game_run` record them.
- **Autoplay:** `GAME_AUTOPLAY=<seed>` makes `game_run` click a random enabled hotspot or control every 2 seconds. A 30-minute run (seed 1) started 1,154 takes and visited 347 script nodes: minigames, items, score screens, history tours and later turns. It had no crashes, no missing takes and no stalls. Autoplay is also how I found and fixed the missing control ids for controls 22 and up. The self-test includes a 5-minute autoplay.
- **MIDI (`game.c`, `game_midi`):** `ui_MidiOpen` / `ui_MidiCommand` (`1008:9358` / `1008:8e34`) drove the MCI sequencer.
  - **Commands:** 1 poll / loop, 2 play, 3 stop, 4 pause, 5 resume, 6 / 7 loop on / off.
  - **Special names:** `OFF.MID` stops, `STOP.MID` pauses and `GO.MID` resumes. Asking for the file that's already playing only resumes it.
  - **Music off:** with the option off (Game `+0x32`), every command becomes a stop.
  - **Files:** the `.MID` files are loose in the game folder, not in `IZZYCD1.DAT`.
  - **Callers:** `game_Pause` / `timer_Resume` pause and resume the music. Narration music loops.
- **Script fixes (`game_fix_script` in `game.c`, not in the original):** IZZY.VET never plays Izzy's bronze-medal announcement. Take `SIZ00013` (voice `DIZ00013`, fanfare `MUPOWER.MID`) and its node exist, but gold ends with `GOTO SIZ00011`, silver with `GOTO SIZ00012`, and bronze with `RETURN`; after a competition, gold and silver `GOSUB` their announcement and bronze doesn't. When the script loads, `ACCEPT_BRONZE`'s last `RETURN` becomes `GOTO SIZ00013` and `LANSE_COMP_BRONZE` gets `GOSUB SIZ00013` before `GOTO END_OF_TURN`. Each edit applies only if the bytes are exactly the shipped ones (`vet_replace_code` / `vet_statements`). IZZY.VET itself is unchanged, so the decompile round trip still matches it byte for byte.
- **Bug hunt (2026-11-27):** `stress.exe <gamedir> [seeds] [minutes]` (`tests\stress.c`) plays unattended. It clicks whatever is clickable or anywhere, types, and runs save/reload/compare and New Game, with a pretend video player. It reports script errors, missing files, stalls, and the medal scenes, announcements and competition videos it sees.
  - **Runs:** nine games, about 4.7 hours of game time, 13,000 clicks, 9,000 takes, 111 saves and 21 New Games, with 12 competitions playing their videos. No script errors, missing takes, stalls or save mismatches.
  - **Damaged saves:** empty, truncated and randomly corrupted save files never crash the game.
  - **Fixed - a failed load left a half-loaded game:** loading writes into the running game as it reads (as in the original), so a rejected file left mixed data behind. The file is now read into a scratch game first (`load_checked` in `app.c`). Self-test: a half-length save is refused and the game is untouched.
  - **Fixed - no pause on focus loss:** the original pauses on `WM_KILLFOCUS` and resumes on `WM_SETFOCUS`, and a video pauses with the game (UI `+0xb4` / `+0xb8`). `IzzyQuest.exe` now does both.
  - **Fixed - Load from the credits:** the original never clears the "credits running" flag (UI `+0x52`), so after New Game or Load from the credits the next click quit the game. It's now cleared on both.
  - **Fixed - video decoder hardening:** in a damaged video, a cell-data skip could push the Indeo 3 bit reader past the end of a plane and read beyond its buffer. It now stops at the end. The 40 game videos are unaffected.
  - **Fixed - `izzy.ini` without a final line break:** if the file's last line had no line break, a new setting was glued onto it. `ini_set` now adds one.
  - **Not available here:** TinyCC's bounds checker (`-b`) crashes at start on 64-bit Windows and isn't built into the 32-bit compiler, so memory checking relied on these runs and code review.
- **App shell (`app.c` / `app.h`):** `MAINWNDPROC` and the settings.
  - **Settings:** `izzy.ini` `[OPTIONS]` holds `VOLUME` (0 / −1 / −2, the master mix level), `MUSIC` and `INTRO` (UI `+0xc`: when set, a click can't skip an AVI), plus `[Options] Override8Bit`. `VOLUME` and `MUSIC` are written back on quit.
  - **Menu:** MENU `0x7c` has Game (New, Save, Load, Exit), Sound (Volume High / Medium / Low, Music Playing) and About. The message strings come from string table `0x1b59`–`0x1b6d`.
  - **New / Load:** both offer to save first when `SAVE_GAME_OK` allows it. Saving retries on a write error.
  - **Quit:** quitting doesn't close at once. `ui_RunCredits` (`1008:76f0`) jumps to node `CREDITS`; `ui_OnTakeJump` (`1008:c2d6`) arms on END_CREDITS' take `CREDITS` and closes on the next take jump. A click during the credits also closes.
  - **Host callbacks:** the Windows dialogs and the menu check marks are `AppHost` callbacks.
  - **Tests:** the self-test reads the options, plays the intro MIDI, turns the music off, and quits through the high scores and credits (the app closes at tick 18,130).
- **Script toolchain (`vepc.c` / `vepc.h`):** the development half of `vet_LoadOrCompile` (`1018:6196`). It's never used by the shipped game, because the `.VEP` sources don't ship.
  - **Inputs:** `.VEP`, or programmer `.VP0`–`9` plus writer `.VW0`–`9` scripts, are compiled when they're newer than the `.VET` (`vet_NeedsRecompile`).
  - **Reconstructed:** the line reader and sections (`vep_ReadSourceLine`, `vep_TrimLine`, `vep_ParseHeader`, `vep_CompileFile`, `vep_ReadSourceFile`, `vep_ReadChar`), the statement classifier (`vep_NextToken`, `vep_ClassifyStatement`), the sorted name table (`vet_Start`, `vet_BuildRuntime`, `vet_InitRuntimeNames`, `vet_FindNode`), code generation (`vep_CompileNode`, `vep_Compile`) and `vet_WriteCompiled`.
  - **Format:** see the header of `vepc.h`. It uses `@NODE` headers, `SHOW:` / `SET:` / `LOOP:` / `TAKE:` sections that end at a blank line, and one statement per line built from IF / UNTIL / THEN / GOTO / GOSUB / RETURN / LOOP / INITIALIZE.
  - **Verified:** `vep_decompile` writes IZZY.VET back out as one programmer script (`converted\_c_izzy.vp0`, 1,134 nodes). Compiling that script reproduces all 176,729 bytes of IZZY.VET exactly; the self-test checks this.
  - **`vep_tool.exe`:** `decompile <in.VET> <out.VP0>`, `build <in.VP0> <out.VET>`, or `compile <base>` (load or compile, as the game would).
- **Playing it on modern Windows (`src\win\izzy_win.c` → `IzzyQuest.exe`):** the original IZZY.EXE is a 16-bit Windows 3.1 program, which 64-bit Windows can't run, so this native front end hosts the reconstructed engine instead.
  - **Build:** `src\build_win.cmd` builds it as a 32-bit program with the bundled `i386-win32-tcc.exe` and puts it next to the game files. It's named `IzzyQuest.exe`, not `izzy.exe`, because Windows ignores case and `izzy.exe` would overwrite the original IZZY.EXE. The engine reads its bitmaps, fonts and cursors from that file.
  - **Run:** double-click `IzzyQuest.exe` in the game folder, or pass the game folder on the command line.
  - **Picture:** the 640×480 stage, scaled to the window and kept at 4:3. F11 or Alt+Enter toggles full screen; Esc leaves it.
  - **Input:** mouse and keyboard, with the original's two cursors loaded from IZZY.EXE.
  - **Sound:** the wave mixer goes out through `waveOut`. MIDI music plays through the Windows MCI sequencer, as the original did.
  - **Menus and dialogs:** the original menus, message boxes and `*.SGE` file dialogs. Quitting plays the credits, as in the original.
  - **Options and saves:** `izzy.ini` and saved games stay in the game folder, or go to `%APPDATA%\IzzysQuest` if that folder is read-only.
  - **Dependencies:** winmm and comdlg32 are loaded at run time, so nothing beyond kernel32, user32 and gdi32 is needed to build.
  - **Videos (`src\avi.c`, `src\indeo3.c`):** all 40 AVIs are 240×180, about 15 fps, Indeo 3.2 video with 8-bit mono 11,025 Hz PCM sound. Windows no longer has a working Indeo codec, so the port decodes them itself and doesn't use MCI.
    - **Why not Windows' own decoder:** a security update unregistered `ir32_32.dll`, and loading it directly crashes in Intel's 1995 `ir32_32original.dll`.
    - **AVI reader:** finds the video frames, which these files tag `0032` instead of `00dc`, and the PCM sound.
    - **Decoder:** handles the frame header, the binary cell tree with motion vectors, and VQ deltas with RLE escapes in modes 0/1/3/4/10/11. Pictures come out as YUV 4:1:0 with 7-bit samples and are converted to RGB.
    - **Codebooks:** the 24 VQ codebooks are FFmpeg's `indeo3data.h` (LGPL 2.1, see `src\third_party\README.md`). The decoder code itself is written for this project.
    - **In the game:** a video is drawn over the stage in the take's rectangle (usually 240×180 at 201,150), and its sound plays on a second `waveOut`.
    - **Ending:** the video ends when the longer of picture and sound ends; a click skips it unless `INTRO` is set. Either way the game is told through `game_avi_finished()`.
    - **Missing files:** one take names `VIDHAN1a.AVI`, which isn't on the disc. It's skipped, as the original's MCI open failed for it too.
    - **`avi_dump.exe <file.avi> [prefix frame…]`** decodes a video and saves frames as BMP files.
    - **Checked:** the self-test decodes all 7,187 frames of the 40 videos (7,131 pictures and 56 "no change" frames) with no errors.
  - **Test mode:** set `IZZY_TEST_LOG=<file>` to log the system calls, and `IZZY_TEST_SECONDS=<n>` with `IZZY_TEST_SHOT=<file.bmp>` to quit after n seconds and save the window. `IZZY_TEST_AVI=<NAME.AVI>` and `IZZY_TEST_MIDI=<NAME.MID>` play one file at start.
  - **Verified on Windows 10 (64-bit):** the window draws the intro, the sound device opens, both cursors load, and MIDI opens and plays. The intro's own `STOP.MID` page pauses the music, as in the original. A video (`VIDBOX1.AVI`) plays in the window with its sound and is released when it ends.
- **Tools:** `scene_render.exe <gamedir> <TAKE> <ticks> <out.bmp> [every]` plays a take and saves frames.
- **Tests:**
  - SBC00010 played through the stage equals the static composition exactly (0 of 307,200 pixels differ).
  - The intro (SIN00010) walks slot 2 from x = −57 to 264 over 312 ticks.
  - `{STATE5 * 2}` and `(STATE1 + 1) * 2 = 8` evaluate correctly.
  - A save round-trips all 1,315 variables.
- **Coverage:** `Get-SourceCoverage.ps1` counts `orig:` markers plus `coverage.manual.csv` (`platform` = Win16/GDI/C++ plumbing, `equivalent` = replaced by an algorithm with the same output, `dead` = no callers).
  - Every game function in segments 2–5 is now accounted for: 77.2% of the code bytes are reconstructed directly, 10.5% equivalent, 11.7% platform and 0.5% dead, with nothing left to do.
  - Platform-only code covers the CD-drive search, the debug trace window (`DS:0274`), the identity palette and the WinMain prologue. Segment 1 (`1000:`) is the MSVC C runtime and iostream library; the port uses the C library instead.

### Hidden functions
Some code is only reached through relocated far-pointer tables, so Ghidra's analysis never found it. `ghidra_scripts\FindHiddenFunctions.java` scans every undisassembled range for 16-bit prologues. It found 73 more functions, including the VET interpreter's main step function, so the totals are now 781 functions, of which 458 are game code. The gaps that remain are mostly strings and tables. The project as it was before this pass is kept in `ghidra_project.bak-before-hidden`.

## Full-decompilation workflow
`names.csv` and `types\` are the source of truth; the Ghidra project is rebuilt from them.

| Step | Command / file |
|---|---|
| Name a function | add or replace rows with `.\Set-Names.ps1 -Rows "1018:1234,name,area,comment"` (one row per address; put "inferred" in the comment when unsure) |
| Classify leftover library code | `.\Classify-Library.ps1` (adds `lib_<crt/ios/shi/fp/dos>_<addr>` names) |
| Struct fields | `types\Stage.known.csv` (hand-named) → `types\Build-StageFields.ps1` → `Stage.fields.csv` |
| Which params get struct types | `types\Build-Params.ps1` → `params.csv` (`params.exclude.txt` lists functions kept untyped) |
| Apply everything + re-export | `.\Update-Decomp.ps1` (names, types, decompiled C, `index.tsv`, `.asm`, progress table) |
| Read a function | `.\Show-Func.ps1 <addr or name> [-Asm] [-MaxLines n]` |
| Progress | `.\Get-DecompProgress.ps1` |

Outputs in `out\IZZY\`: `Code1–5.c` (decompiled C), `Code1–5.asm` (disassembly), `functions.csv`, `index.tsv` (callers, callees, imported APIs and strings per function).

**Fixes applied to the Ghidra project:**
- **Segment 1 decoding:** segment 1 has NE flag `0x2000`, so the loader decoded it as 32-bit code. `ghidra_scripts\FixSeg16.java` forced it back to 16-bit and re-disassembled it. That took the failed decompilations from 13 to 2 and found 25 more functions. The two left are an x87 math entry and its shared exit tail. The pre-fix project is kept in `ghidra_project.bak-before-fixseg16`.
- **Stage struct:** it's applied as a typed first parameter on 32 functions. Fields at offsets ≥ `0x8000`, the per-slot animation tables, are left out of the Ghidra struct, because Ghidra shows their 16-bit wrapped displacements (such as `-0x6b78` = `+0x9488`) as negative indices into the wrong field. Those accesses stay as raw offsets; the real offsets are listed in `Stage.known.csv`.

**Original developer names recovered from strings:**
- The TAKE argument parsers are `LoadAudioCmnd`, `LoadsfxCmnd`, `LoadDropCmnd`, `LoadBackCmnd`, `LoadShowCmnd`, `LoadSpotCmnd`, `LoadStarCmnd`, `LoadFadeCmnd`, `LoadAviCmnd`, `LoadPalCmnd`, `LoadGridCmnd`, `LoadCelCmnd` and `LoadPathCmnd`. Done, Clear, Cue and Hide are handled inline.
- The command runner is `ExecuteNextVepCmnd`.
- All 22 VEP built-ins are named `vepfn_<NAME>`, from `RegisterVepBuiltins` (`1008:cbd8`).

**Status:**
- Every game function (segments 2–5) has a name: 390 of 390. 111 of those names are marked "inferred" in `names.csv` and should be reviewed while writing source.
- Segment 1: 90 identified and 209 classified as library code. 86% of code bytes are identified.
- **Classes:** recovered from constructor vtables. Most have only a virtual deleting destructor, so there are almost no virtual methods.

  | Class | Vtable |
  |---|---|
  | Game | `1008:5fca` |
  | Object (common base) | `1010:2d12` |
  | TakePlayer | `1010:72be` |
  | Asset | `1010:72c2` |
  | VetNode | `1010:b8d2` |
  | Code | `1010:dab0` |
  | VetVM | `1018:82a6` |

- **Struct types:** 10 types, built from `types\<Type>.known.csv`, plus generic fields for observed offsets.

  | Type | Size | Fields | Notes |
  |---|---|---|---|
  | `Stage` | 0xAC18 | 132 in Ghidra, 161 in the CSV | |
  | `TakePlayer` | 0x5BE | 72 | the scene-script player, which is also the game controller (control panel state) |
  | `Game` | — | — | the engine: `stage`, `take`, `hotspots`, `audio` (a `WavePlayer *`), `vm` |
  | `VetVM` | — | 28 | |
  | `VetNode` | 0x24 | — | |
  | `VetScript` | 0x1C | — | |
  | `WavePlayer` | 0x109A | — | |
  | `AudioMgr` | — | — | sound-effect name table at `+0x136` |
  | `String` | — | — | |
  | `Code` | — | — | |

  - Struct fields can be typed `ptr:Type`, for example `TakePlayer.engine` is a `Game *` and `VetScript.code1` is a `Code *`.
  - `types\Build-Fields.ps1 -Type X -Match <regex>` rebuilds a type. It uses `types\Collect-Offsets.ps1`, which collects field offsets and access widths from the matching methods.
- **Typed parameters:**
  - 227 of the 390 game functions have their first parameter typed. Most come from prefix rules in `types\param_rules.csv` (most specific first); a few are hand-set in `params.manual.csv`.
  - Slot-index parameters (range-checked against `0x67`) are renamed `slot` using rename-only `keep` rows.
  - Where the decompiler had split a far `this` into two 16-bit params, `ApplyIzzyTypes` merges them into one 4-byte pointer, keeping the other params' storage. 8 functions needed this.
- **Explicit signatures:** `types\signatures.csv` holds full signatures with explicit packed stack storage, because Ghidra's `__stdcall16far` pads 2-byte params to 4. Only `vet_LoadOrCompile` has one so far; it fixed that function's typing failure.
- **Update pipeline:** `Update-Decomp.ps1` now rebuilds the Stage fields and the params list before every run. `Fix-WrappedFields.ps1` records unresolved wrapped offsets so the next build adds those arrays, which took unresolved accesses from 48 to 6.
- **Wrapped Stage fields:** `types\Fix-WrappedFields.ps1` runs after every export. It rewrites Ghidra's misattributed wrapped Stage accesses to the real field, for example `stage->seq[slot] /*wrap 0x9488*/`. 98 accesses are rewritten; about 20 unusual forms are left as raw expressions, which are correct.
- **Slot `0x65`:** the mouse-cursor sprite (`ui_MoveCursorSprite`), which is why `anim_TickAllSlots` skips it.
- **Known gaps:**
  - The hotspot list and the Asset class (vtable `72c2`) have no struct yet.
  - Many fields are still generic `f_XXXX` or `w_/d_XXXX` names.
  - Return types and most non-`this` parameters are still the decompiler's guesses.

**Next steps:**
- Review the 111 "inferred" names.
- Then start hand-writing C source per subsystem, adding `signatures.csv` entries and naming fields as each function is rewritten. Start with the self-contained ones: CELS/MMP1, the VET loader and evaluator, and the DAT reader.

## First-pass results
- 659 functions; 646 decompiled and 13 failed.
- All 13 failures are in segment 1 (`1000:xxxx`), which holds the CRT and SmartHeap library code.
- All the game's exported window and dialog procedures are in segment 2 (`1008:xxxx`). `MAINWNDPROC` is at `1008:0446` and is 4.8 KB.
- Win16 imports resolve by name (for example `GETPRIVATEPROFILESTRING` and `MESSAGEBOX`).
- Ghidra has no function-ID signature database for 16-bit code, so CRT functions stay unnamed (`FUN_1000_*`) and have to be identified by hand.
