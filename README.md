# izzys-quest-decomp

**Izzy's Quest for Olympic Gold, rebuilt from its machine code as portable C, and playable again on modern Windows.**

This repository holds a source-level decompilation of the 1995 Windows 3.1 CD-ROM game *Izzy's Quest for Olympic Gold*. It also holds a native Windows 10/11 version built on it (`IzzyQuest.exe`), and every tool used to take the original apart and check the result.

> **No game files are included.** The pictures, sounds, music, videos, animations and game scripts belong to their copyright holders. To build the tests or play, you need **your own copy of the original game CD** (see [Getting the game files](#getting-the-game-files)).

---

## Contents

- [The game](#the-game)
- [What this project is](#what-this-project-is)
- [What was done](#what-was-done)
- [Bugs fixed](#bugs-fixed)
- [Repository layout](#repository-layout)
- [Getting the game files](#getting-the-game-files)
- [Setting up the tools](#setting-up-the-tools)
- [Compiling](#compiling)
- [Playing](#playing)
- [Tool reference](#tool-reference)
- [How the engine is organised](#how-the-engine-is-organised)
- [Known limitations](#known-limitations)
- [Legal and third-party notices](#legal-and-third-party-notices)

---

## The game

*Izzy's Quest for Olympic Gold* is a children's adventure game for Windows 3.1, released on CD-ROM in 1995. It stars Izzy, the mascot of the 1996 Atlanta Summer Olympics.

- **Players:** up to four players take turns guiding Izzy around an illustrated world map. Each player types their name at the start.
- **Searching:** clicking places on the map searches them. Gold, silver and bronze medals, compete cards, morph cards and other items are hidden around the world when a game starts. What you find depends on where you click.
- **Medals:** finding a medal plays a short narrated scene about a real moment of Olympic history. There are 30 different scenes for each medal type, dealt like a shuffled deck, so you see every scene before any repeats. Izzy then pops up to announce the medal.
- **Competitions:** these show real Olympic footage, with 40 video clips covering tennis, judo, handball, football, archery, boxing, gymnastics, athletics and more. A rival, Lanse, can also challenge the player for a medal.
- **Scoring:** the game keeps a high-score table, can be saved and loaded (`.SGE` files), and ends with the credits.

The original runs on the game's own "StoryGame Engine": a 16-bit Windows program (`IZZY.EXE`) that plays scene scripts called *takes*, driven by a compiled game-logic script (`IZZY.VET`). **64-bit Windows can't run 16-bit programs at all**, so the original no longer works on today's PCs.

## What this project is

1. **A decompilation.** Every game function in `IZZY.EXE` has been accounted for: either rewritten as readable C99 that does the same thing, or identified as Windows 3.1 plumbing or dead code.
   - Each reconstructed function names the original it came from, for example `/* orig: 1018:4d7a vet_Step */`. That makes it traceable back to the machine code.
2. **A modern Windows version.** `IzzyQuest.exe` runs that engine in a normal window, with picture, sound, MIDI music, video, menus and dialogs.
3. **A toolkit.** It includes the asset extractors, a script compiler and decompiler, the video decoder, test and stress-test programs, and the Ghidra-based decompilation workspace.

The engine is plain, portable C99 with no dependencies; only the front end in `src/win/` is Windows-specific. Everything is checked against the real game data by a self-test of 85 checks.

## What was done

**File formats.** All the game's formats were decoded:

- `IZZY.DIR` and `IZZYCD1.DAT`: the asset archive of 677 groups.
- `.DEF`: compiled TAKE scene scripts.
- `.ANI`: "CELS" animation packs, compressed with "MMP1". There are 2,582 packs holding 29,341 cels, and all of them decode.
- The `MONO` / `STER` streamed audio.
- `IZZY.VET`: the compiled logic script, with 1,315 nodes including 1,134 script nodes.
- The `.SGE` save format, `izzy.ini`, and the EXE's own resources (bitmaps, fonts, cursors, menu, strings).

**The engine, rebuilt function by function:**

- **TAKE player:** the scene-script interpreter and its 60 Hz clock.
- **Stage:** 104 sprite slots, the view and perspective math, palette fades, shadows and text.
- **Renderer:** 8-bit pictures and MMP1 sprites at any scale.
- **VET machine:** the script interpreter for expressions, `IF`, `GOTO`, `GOSUB`, `RETURN` and `LOOP`, the busy flags, and the narration pages.
- **Game rules:** the 22 built-in functions (hiding the medals, the medal and competition decks, fusing medals and so on).
- **UI:** hotspots, the 196-state control panel, the HUD, name entry and the high scores.
- **Sound:** the 3-channel wave mixer, the MIDI command layer, saved games, the menus and option handling, and the quit-through-the-credits sequence.

**Verification.** These checks compare against the original's own data:

- A scene rendered by the engine matches the static composition pixel for pixel (0 of 307,200 pixels differ).
- A save survives a round trip with all 1,315 variables intact.
- `IZZY.VET` was decompiled back into script source, and compiling that source reproduces all **176,729 bytes of the original file exactly**.
- The game plays from the intro to the name screen, the main map, medals, competitions, saving and loading, and the credits.

**Coverage.** Of the game code in `IZZY.EXE` (segments 2–5):

| Status | Share of code bytes |
|---|---|
| Rewritten directly | 77.2% |
| Equivalent (same output, different algorithm) | 10.5% |
| Platform code (Windows 3.1, GDI, MCI) replaced by the front end | 11.7% |
| Dead code | 0.5% |
| Left to do | 0 |

Segment 1 is the Microsoft C runtime and iostream library, replaced by the standard C library.

**Modern Windows version.**

- **Picture:** scaled to the window, with a full-screen mode.
- **Cursors:** the original's own cursors, loaded from its EXE.
- **Sound:** through `waveOut`; MIDI through the Windows MCI sequencer, as the original did.
- **Pausing:** the game pauses when its window loses focus, as the original did.
- **Video:** every one of the 40 videos plays through a **built-in Indeo 3.2 decoder**. Windows' own Indeo codec has been switched off by a Microsoft security update, and the old Intel decoder behind it crashes. The decoder handles all 7,187 video frames without errors.
- **Script tools:** the developers' script compiler (for `.VEP` / `.VP*` / `.VW*` source files, which didn't ship) was reconstructed. A matching decompiler turns `IZZY.VET` back into readable script.

The full technical notes are in [`tools/decomp/TECHNICAL_NOTES.md`](tools/decomp/TECHNICAL_NOTES.md). They cover every format, every reconstructed system, the addresses, and how each was verified.

## Bugs fixed

### Bugs in the original game

These are mistakes in the shipped game. Each fix is marked "not in the original" in the code.

| Bug | Fix |
|---|---|
| **Izzy never announces a bronze medal.** His bronze announcement (take `SIZ00013`, with voice and fanfare) is on the CD, but the game script never plays it. Gold ends with `GOTO SIZ00011` and silver with `GOTO SIZ00012`, but bronze ends with `RETURN`. Winning bronze in a competition skips it the same way. | When the script loads, two statements are corrected in memory (`game_fix_script` in `src/game.c`). They're applied only if the bytes are exactly the shipped ones; `IZZY.VET` on disk is never changed. |
| **New Game or Load from the credits screen.** The "credits are running" flag was never cleared, so the next click quit the game. | The flag is cleared on New Game and on Load. |
| **A failed Load damaged the current game.** Loading writes into the running game as it reads, so a damaged save left a half-loaded game behind after the "error opening your file" message. | The file is first loaded into a scratch copy of the game. Only a file that loads completely touches the real game. |

### Problems with modern Windows

| Problem | Fix |
|---|---|
| 64-bit Windows can't run 16-bit programs. | A native 32-bit Windows front end (`IzzyQuest.exe`). |
| The videos need the Indeo 3.2 codec, which Windows has disabled. | A built-in AVI reader and Indeo 3.2 decoder (`src/avi.c`, `src/indeo3.c`). |
| The game writes `izzy.ini` and saves next to itself, which fails in read-only folders such as Program Files. | It falls back to `%APPDATA%\IzzysQuest`. |
| High-resolution screens. | DPI-aware scaling with the 4:3 shape kept, plus full screen (F11). |

### Bugs found and fixed in this project along the way

- **Medal scenes returning at once.** A music-only narration page was treated as spoken narration, which ended the following scene immediately.
- **Hardening:**
  - the video decoder's bit reader now stops safely at the end of damaged data;
  - `izzy.ini` gets a line break if its last line had none;
  - a video pauses whenever the game pauses (focus loss, dialogs).

**Stress testing.** `stress.exe` played nine unattended games, about 4.7 hours of game time. It made around 13,000 clicks, played 9,000 scenes, ran 111 save/reload comparisons and 21 New Games, and played 12 competition videos. It found no script errors, missing files, stalls or save mismatches. Damaged save files never crash the game.

**Left as in the original:** one competition script asks for `VIDHAN1a.AVI`, which isn't on the CD. That video is skipped, exactly as the original skipped it.

## Repository layout

```
izzys-quest-decomp/
├─ README.md
├─ .gitignore              keeps game files, build output and downloaded tools out of git
├─ src/                    the source code
│  ├─ *.c, *.h             the engine (portable C99, see "How the engine is organised")
│  ├─ ui_controls.inc      the 196 control-panel states, generated from IZZY.EXE's code
│  ├─ win/izzy_win.c       IzzyQuest.exe, the Windows front end
│  ├─ tests/               the self-test and the command-line tools (see "Tool reference")
│  └─ third_party/         FFmpeg's Indeo 3 codebook tables (LGPL 2.1) and their notice
├─ tools/                  every script and tool
│  ├─ build.cmd            builds the command-line tools and runs the self-test
│  ├─ build_win.cmd        builds IzzyQuest.exe
│  ├─ Extract-IzzyDat.ps1, Convert-IzzyAssets.ps1, IzzyConvert.cs,
│  │  Compare-Images.ps1, Get-NEInfo.ps1            asset and EXE inspection scripts
│  ├─ decomp/              the Ghidra decompilation workspace (scripts, names.csv, types,
│  │                       coverage list, Ghidra scripts, TECHNICAL_NOTES.md)
│  └─ tcc/, ghidra_*/, jdk-*/   downloaded tools (not in git - see "Setting up the tools")
└─ build/                  created by the build scripts (not in git)
```

## Getting the game files

You need the files from the original *Izzy's Quest for Olympic Gold* CD-ROM. Copy the **whole CD** into a folder on your PC, for example `C:\Games\Izzy`. The engine needs these files from the CD's top folder:

| File | What it is |
|---|---|
| `IZZY.EXE` | the original program. The engine reads its bitmaps, fonts, cursors and the control-panel data from it, and the decompilation tools analyse it. |
| `IZZY.DIR`, `IZZYCD1.DAT` | the asset archive (pictures, animations, sounds, scene scripts) |
| `IZZY.VET` | the compiled game-logic script |
| `VID*.AVI` (40 files) | the competition videos |
| `*.MID` (14 files) | the music |

Nothing is installed or changed in that folder, apart from `izzy.ini` (options and high scores), your saved games, and `IzzyQuest.exe` if you choose to copy it there. You can point the tools at the folder each time, or set it once:

```powershell
setx IZZY_GAME "C:\Games\Izzy"
```

## Setting up the tools

**To build and play you only need TinyCC.** Ghidra and Java are only needed to redo the decompilation itself.

1. **TinyCC 0.9.27 for Windows** (required). Download `tcc-0.9.27-win64-bin.zip` from the TinyCC download area (https://download.savannah.gnu.org/releases/tinycc/) and extract its `tcc` folder to `tools\tcc`. You should then have `tools\tcc\tcc.exe` and `tools\tcc\i386-win32-tcc.exe`; the second one builds `IzzyQuest.exe`. The archive used during development had SHA-256 `34A721949A2583FDFF725312DA092FA0F5F1F284B702E6F811C6954714FAABB2`.
   - Instead of TinyCC, `tools\build.cmd` also accepts `gcc` or `clang` on your PATH for the command-line tools.
2. **Ghidra 12.2** (optional): https://github.com/NationalSecurityAgency/ghidra/releases. Extract it to `tools\ghidra_12.2_PUBLIC`.
3. **A Java runtime for Ghidra** (optional): Eclipse Temurin 25 from https://adoptium.net. Extract it to `tools\jdk-25`.

## Compiling

Open a command prompt or PowerShell in the repository folder.

**The command-line tools and the self-test:**

```powershell
tools\build.cmd "C:\Games\Izzy"
```

This builds `selftest`, `scene_render`, `game_run`, `vep_tool`, `avi_dump` and `stress` into `build\`, then runs the self-test against your game files. It should end with `ALL PASSED (0 failures)`. The self-test writes its pictures, saves and the decompiled script into `build\test-output\`, never into the game folder. Without a game folder it just builds.

**The Windows version:**

```powershell
tools\build_win.cmd "C:\Games\Izzy"
```

This builds `build\IzzyQuest.exe` and copies it into your game folder. Without a game folder it only builds.

> The program is called `IzzyQuest.exe` and not `izzy.exe` on purpose. Windows ignores upper and lower case in file names, so `izzy.exe` would overwrite the original `IZZY.EXE`, which the engine still reads its pictures and cursors from.

## Playing

Double-click `IzzyQuest.exe` in your game folder. You can also run it from anywhere with the folder as its argument: `IzzyQuest.exe "C:\Games\Izzy"`.

**Controls:**

| | |
|---|---|
| Mouse | everything, as in the original: click places on the map, the stone control panel, SKIP and so on |
| Keyboard | typing player names on the name screen |
| F11 or Alt+Enter | full screen on and off; Esc also leaves full screen |
| Clicking during a video | skips it, unless the `INTRO` option is on (see below) |
| Clicking during the credits | ends them and closes the game |

**Menus.** These are the original's:

- **Game:** New Game, Save Game, Load Game, Exit. New Game and Load Game offer to save first.
- **Sound:** Volume High, Medium and Low, and Music Playing on/off.
- **About.**

Exit asks first, then plays the credits, as the original did.

**Options (`izzy.ini`).** The file lives in the game folder, or in `%APPDATA%\IzzysQuest` if that folder is read-only:

| Section and key | Values |
|---|---|
| `[OPTIONS] VOLUME` | `0` high, `-1` medium, `-2` low (set from the Sound menu) |
| `[OPTIONS] MUSIC` | `1` or `0` (Sound → Music Playing) |
| `[OPTIONS] INTRO` | `1` (default): a click can't skip a video; `0`: it can |
| `[Options] Override8Bit` | `true` or `FALSE`, as in the original |
| `[SCORE] NAMEn`, `SCOREn` | the high-score table |

**Saved games** are `.SGE` files, saved wherever you choose in the Save dialog. By default that's the game folder (or `%APPDATA%\IzzysQuest`).

**Pausing.** The game pauses, music and videos included, whenever its window loses focus, and carries on when you click back into it.

## Tool reference

All C programs are built by `tools\build.cmd` into `build\`. `<game>` is your game folder.

### Programs

| Program | What it does |
|---|---|
| `IzzyQuest.exe [game]` | the Windows version of the game (see [Playing](#playing)) |
| `selftest <game> [output folder]` | the 85-check self-test against the real game files: formats, renderer, stage, scripts, rules, saves, videos, menus, medals |
| `game_run <game> <ticks> [out.bmp] [every]` | runs the whole game without a window for `<ticks>` 60 Hz ticks, printing every script node and take. It saves the last frame, or one every `every` ticks. |
| `scene_render <game> <TAKE> <ticks> <out.bmp> [every]` | plays a single take (for example `SBC00010`) and saves frames |
| `vep_tool decompile <IZZY.VET> <out.VP0>` | writes the compiled game script as readable programmer source |
| `vep_tool build <in.VP0> <out.VET>` | compiles one programmer script into a `.VET` |
| `vep_tool compile <base>` | the original's load-or-compile: `<base>.VEP`, or `<base>.VP0`–`9` plus `<base>.VW0`–`9`, into `<base>.VET` when the sources are newer |
| `avi_dump <file.avi> [prefix frame...]` | decodes a game video with the built-in Indeo 3.2 decoder, prints its details, and saves the listed frames as `prefix_NNN.bmp` |
| `stress <game> [games] [minutes]` | plays unattended to find bugs: it clicks, types, saves and reloads, and starts New Games. It reports script errors, missing files, stalls, medal scenes and videos. Set `STRESS_FIRST=n` to start at game seed `n` (useful for running several in parallel). Scratch files go to the current folder. |

**`game_run` options (environment variables):**

| Variable | Effect |
|---|---|
| `GAME_AUTOPLAY=<seed>` | after the intro, clicks something clickable every 2 seconds |
| `GAME_TYPE=<text>` with `GAME_TYPE_AT=<tick>` | types text at a tick (`\|` is Enter) |
| `GAME_CLICK=x,y` with `GAME_CLICK_AT=<tick>` | one click |
| `GAME_CLICKS=tick:x,y;tick:x,y;...` | a list of clicks |
| `GAME_WAV=<file>` | records the game's sound to a file |

**`IzzyQuest.exe` test mode (environment variables):**

| Variable | Effect |
|---|---|
| `IZZY_TEST_LOG=<file>` | logs what Windows reported: the sound device, MIDI, videos, cursors |
| `IZZY_TEST_SECONDS=<n>` with `IZZY_TEST_SHOT=<file.bmp>` | quits after `n` seconds, saving a picture of the window first. While this is set, the game doesn't pause on focus loss. |
| `IZZY_TEST_AVI=<NAME.AVI>`, `IZZY_TEST_MIDI=<NAME.MID>` | plays that file at start |

### Scripts in `tools\` (PowerShell)

| Script | What it does |
|---|---|
| `Extract-IzzyDat.ps1 [-Source <game>] [-Out <folder>]` | unpacks `IZZYCD1.DAT` into one folder per group (default `build\extracted\IZZYCD1`) |
| `Convert-IzzyAssets.ps1 [-In ...] [-Out ...] [-Group name...]` | turns the extracted files into viewable ones: animations as PNG plus JSON, sounds as WAV, scene scripts as readable `.take.txt` with a preview picture. Default output is `build\converted`. Uses `IzzyConvert.cs`. |
| `Compare-Images.ps1 -A <img> -B <img> [-Rows n]` | counts the pixels that differ between two images |
| `Get-NEInfo.ps1 -Path <IZZY.EXE>` | dumps a 16-bit Windows program's header: segments, imports, exports |

### The decompilation workspace (`tools\decomp\`)

You need Ghidra and Java for the first two scripts.

| Script | What it does |
|---|---|
| `Run-Decomp.ps1 [-Exe <IZZY.EXE>] [-Gui]` | imports `IZZY.EXE` into a Ghidra project (`tools\decomp\ghidra_project`), analyses it, and exports decompiled C and assembly listings to `tools\decomp\out\IZZY\`. `-Gui` opens Ghidra instead. By default it reads `%IZZY_GAME%\IZZY.EXE`. |
| `Update-Decomp.ps1 [-NoExport]` | reapplies the function names from `names.csv` and the structure types from `types\`, re-exports, and prints progress |
| `Show-Func.ps1 <address or name> [-Asm]` | prints one function's decompiled C, or its assembly with `-Asm` |
| `Set-Names.ps1 -Rows "addr,name,area,comment"` | adds or updates function names in `names.csv` (708 of the 781 functions in IZZY.EXE are named) |
| `Get-SourceCoverage.ps1 [-List] [-Area x]` | how much of the game code is reconstructed in `src\`. It counts `orig:` markers plus `coverage.manual.csv`. |
| `Get-DecompProgress.ps1` | naming progress per segment |
| `Classify-Library.ps1` | labels C-runtime library functions in bulk |
| `Extract-ControlTable.ps1` | regenerates `src\ui_controls.inc` from the control-panel code in `IZZY.EXE` |
| `types\*.ps1` | build the structure definitions Ghidra uses (Stage, VetVM, TakePlayer, ...) from observed field offsets |
| `ghidra_scripts\*.java` | Ghidra scripts: apply names and types, export C, assembly and an index, find functions Ghidra missed (`FindHiddenFunctions`), fix 16-bit decoding (`FixSeg16`), and more |

The Ghidra project and its exports are generated from your copy of `IZZY.EXE`, so they're not in git. Run `Run-Decomp.ps1` once to create them; after that, `Show-Func.ps1` and `Get-SourceCoverage.ps1` work.

## How the engine is organised

| File | Reconstructs |
|---|---|
| `dat.c` | the `IZZY.DIR` / `IZZYCD1.DAT` archive |
| `cels.c` | `.ANI` animation packs and MMP1 cel decompression |
| `render.c` | 8-bit pictures, sprites, shadows |
| `stage.c` | the 104-slot stage: animation, motion paths, perspective, palette fades, text |
| `take.c`, `scene.c` | TAKE scene scripts: the parser, and running them on the stage |
| `vet.c` | the VET game-logic interpreter and the narration pages |
| `builtins.c` | the 22 game-rule functions |
| `vep.c`, `vepc.c` | the VEP expression compiler, the full source compiler, and a VET → VEP decompiler |
| `savegame.c` | `.SGE` saved games |
| `ui.c`, `ui_controls.inc` | hotspots, the control panel, the HUD, names, high scores |
| `audio.c` | the 3-channel wave mixer |
| `game.c` | the game object: the take player, narration, MIDI commands, pausing, script fixes |
| `app.c` | the menus, options, saving and loading, quitting through the credits |
| `resource.c`, `config.c` | resources inside `IZZY.EXE`; `izzy.ini` |
| `avi.c`, `indeo3.c` | the AVI reader and the Indeo 3.2 decoder |
| `win/izzy_win.c` | the Windows front end: window, input, sound, MIDI, video, menus, dialogs |

The engine never talks to the operating system directly. Pictures come out of `Game.screen` (640×480, 8-bit, with a palette), and sound comes from `game_audio_mix()`. MIDI, video and dialogs go through small callback structures (`GameAudio`, `AppHost`). That makes a front end for another system (for example SDL) straightforward.

## Known limitations

- **One original glitch kept:** `VIDHAN1a.AVI` doesn't exist on the CD, so that one competition plays without its video, as in the original.
- **Windows only for now:** `IzzyQuest.exe` is the only front end. The engine itself is portable C99.
- **Memory checking:** TinyCC's bounds checker doesn't work on Windows, so memory safety was checked by long stress runs and code review rather than by instrumentation.

## Legal and third-party notices

- *Izzy's Quest for Olympic Gold*, its characters and the "Izzy" mascot are the property of their respective owners. This project contains **no game assets**: you must own the original game to use it. It's a clean reimplementation of the engine's behaviour for preservation and interoperability. It's not affiliated with or endorsed by the game's owners or the Olympic organisations.
- `src/third_party/indeo3data.h`: the Indeo Video 3 codebook tables from FFmpeg, © 2009–2011 Maxim Poliakovski, under the **GNU LGPL 2.1 or later**. See [`src/third_party/README.md`](src/third_party/README.md). The decoder code in `src/indeo3.c` was written for this project.
- These tools aren't redistributed here; download them as described in [Setting up the tools](#setting-up-the-tools):
  - TinyCC (LGPL);
  - Ghidra (Apache 2.0);
  - Eclipse Temurin (GPL 2.0 with the Classpath Exception).
