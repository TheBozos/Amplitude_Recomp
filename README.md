<div align="center">

<img src="docs/branding/amp_banner.png" alt="Amplitude, native PC port by The Bozos" width="100%">

# Amplitude_Recomp

**A native PC port of *Amplitude* (NTSC-U, `SCUS-97258`), made by statically recompiling the game's PlayStation 2 code to C++. For Windows and Linux.**<br>
Built on [BozoEngine](https://github.com/TheBozos/BozoEngine), The Bozos' own toolchain: the game's EE code recompiled to C++, every library and kernel call it makes answered by native code. No PS2 hardware model at any level: no GS, VU, VIF/GIF, DMA, IOP or SPU2.

![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux-1b8cff)
![Compiler](https://img.shields.io/badge/compiler-GCC%20%7C%20Clang-1b8cff)
![Based on](https://img.shields.io/badge/based%20on-BozoEngine-17a35b)
![Status](https://img.shields.io/badge/status-playable-17a35b)

</div>

> [!IMPORTANT]
> No game files are included: no ELF, IRX modules, archives, audio streams, or code generated from them.
> You need **your own copy** of the North American release, PS2 ID **`SCUS-97258`** (disc version 1.00). The port is
> built against that disc's executable:
>
> | File | SHA-1 |
> |---|---|
> | `SCUS_972.58` | `3a2e05f454ae36abc85da31225bc6968d8fb5548` |

## For players (Windows and Linux)

Download **`Amplitude_Recomp-<version>-bozo.zip`** from [Releases](https://github.com/TheBozos/Amplitude_Recomp/releases/latest),
check its `.sha256`, and extract it to a writable folder such as `D:\Games\Amplitude_Recomp_Bozo` (not Program Files).
Open **Amplitude Launcher.exe**, select your own USA disc image (`.iso` or `.bin`/`.cue`), click **Prepare the game**,
then **Play**. Preparation runs locally with the bundled offline tools (a compiler, CMake, Python); no developer
software is needed, and it can be cancelled and resumed. The launcher (English and French) follows the other Bozos
ports' layout.

You need Windows 10 version 1903 or newer (or Windows 11), an AVX2/FMA CPU, OpenGL 3.3 and about **10 GB free**.
Only the unmodified `SCUS-97258` disc is supported (its executable is verified). The unsigned launcher may trigger
Windows SmartScreen. Game files and generated game code are never distributed.

With a controller, the game's own **Options** menu and every pause menu have a **PC SETTINGS** entry: pages drawn by
the game in its own font and steered with the pad, for **Video** (display mode, resolution, render scale, frame rate,
anti-aliasing, texture smoothing and upscaling, widescreen, sharper effects), **Sound** (the audio offset), **Cheats**
(autopilot, infinite energy, unlock all), **Save states** (ten slots) and **Quit game**. In the game, **F2** opens the
settings window (the same options, plus rebinding the controls). Saves, controls, video settings and cheats are stored
in `%APPDATA%\Amplitude_Recomp` and survive launcher updates. See [CHANGELOG.md](CHANGELOG.md) for what each release
changes.

**RecompLauncher.** Releases carry a [`recomplauncher.json`](recomplauncher.json), so
[RecompLauncher](https://recomplauncher.com) can install Amplitude_Recomp, check your disc, prepare the game with the
same build (its setup step), show the video settings and widescreen on the game's page and back up the memory cards.
A game set up there keeps its saves, settings and logs in its own `recompdata` folder, not in
`%APPDATA%\Amplitude_Recomp`: copy `mc0` across to bring saves from Amplitude Launcher.

**Linux.** Download `Amplitude_Recomp-<version>-linux.tar.gz` and check it (`sha256sum`). It holds the same launcher
(`amplitude-launcher`), our code and the SDL3 and Dear ImGui sources, but no compiler: the game is built with your
system's. Install GCC, CMake, Ninja, pkg-config, Python 3 and the FFmpeg (`libavcodec`, `libavutil`), X11 or Wayland,
OpenGL and audio development files; on Debian or Ubuntu:

```bash
sudo apt install build-essential cmake ninja-build pkg-config python3 libavcodec-dev libavutil-dev libx11-dev \
  libxext-dev libxrandr-dev libxcursor-dev libxi-dev libxss-dev libxtst-dev libxfixes-dev libxkbcommon-dev \
  libwayland-dev libdecor-0-dev libegl-dev libgl-dev libpipewire-0.3-dev libpulse-dev libasound2-dev libudev-dev
```

On Fedora, Arch or openSUSE, **Prepare the game** names the packages when one is missing. Then `tar xzf` it anywhere
with about 10 GB free, run `Amplitude_Recomp_Bozo/amplitude-launcher`, select your disc image, **Prepare the game**,
then **Play**. The disc picker is your desktop's file dialog (xdg-desktop-portal) or zenity. Saves and settings are in
`~/.local/share/amplitude-recomp`; Update installs the next Linux release. RecompLauncher installs the Linux download
too.

**Steam Deck, or Linux without installing packages.** Download `Amplitude_Recomp-<version>-x86_64.AppImage` instead: the
same Linux version with the compiler and every library the build needs inside. Put it in a folder with about 10 GB free
(on a Steam Deck, in Desktop Mode), make it executable (`chmod +x`, or its Properties) and open it: it unpacks
`Amplitude_Recomp_Bozo/` beside itself, once, and starts the launcher. For Gaming Mode, add the AppImage to Steam as a
non-Steam game with `--play` as its launch options. It has not been tried on a real Steam Deck yet.

## Status

**A song plays from start to end.** The game boots through the logos and the intro movie to the title screen, the
menus, the FreQmaker, the arena and song selection, and plays a whole song ("Boom", P.O.D. vs. The Crystal Method, in
Neotropolis) with its music streamed from the disc: the gems are hit, the tracks turn on, the score climbs and the
results screen follows. It runs at full speed (60 frames a second, the VU1 programs compiled to C++), the intro movie
with its sound, the track's surface and the HUD's monitor drawn by render-to-texture.

| Milestone | |
|---|:---:|
| Disc layout, executable sections and IOP modules mapped | ✅ |
| Whole program recompiled by bozo-recomp: 13,686 functions, no untranslated instruction | ✅ |
| Library symbol map for the stripped executable (493 names, 178 of the engine's natively answered calls) | ✅ |
| Port build (`amp-headless`, `amplitude`) linked against BozoEngine | ✅ |
| Boot, memory-card check, logos | ✅ |
| Intro movie (native libmpeg) | ✅ |
| Title screen: the 3D city fly-over | ✅ |
| Main menu and Solo menu, with the animated IPU monitors | ✅ |
| Harmonix's sound modules (SYNTH_S, SOFTFX_S) compiled and running on the native mixer | ✅ |
| FreQmaker, arena and song selection, the training with its narration | ✅ |
| A complete song: streamed music, gems, scoring, energy, results screen | ✅ |
| Render-to-texture (the track's surface, the FreQ's monitor, HUD messages) | ✅ |
| Intro movie sound, the song select's preview loops | ✅ |
| FreQs drawn whole and smooth (the game's VU0 microprograms, run beside the EE as on the console) | ✅ |
| Full speed: the VU1 programs compiled to C++ (60 frames a second with room to spare) | ✅ |
| The title's and menus' glows and highlighted labels (were white blotches) | ✅ |
| Sound timing: the song's clock held back to the music as the PC plays it (an audio offset, adjustable) | ✅ |
| Save states (in the window: save and load slots) | ✅ |
| Memory-card saves (the FreQs and the progress, in `%APPDATA%\Amplitude_Recomp`, or a `user` folder next to the executable) | ✅ |
| Every arena's songs, two players (Multiplayer, Game) | ✅ |
| Four players (multitap), Duel, Remix, Practice, Freestyle; Options, Credits | ✅ |
| Native 3D: the VU1 programs' meshes, lines, multi-meshes and particles drawn with their own matrices (no VU1 microcode run) | ✅ |
| Native 2D: the text, HUD and menus are the engine's own meshes (glyph quads, panels) and drawn natively with them | ✅ |
| Linux build: the launcher prepares the game from the disc and plays it (Ubuntu 24.04, X11, Mesa) | 🧪 |

✅ works · 🧪 works, tested less · 🔧 in progress · ⏳ not reached yet

Online play (the network GUI and stack on the disc) is out of scope: its servers are long gone.

[docs/RECOMP_NOTES.md](docs/RECOMP_NOTES.md) records the disc, the executable and every step of the bring-up.

## Screenshots

Captured from the current build at 960x720.

| | | |
|---|---|---|
| ![The memory-card check](docs/screenshots/memory-card-check.jpg) | ![Sony Computer Entertainment America presents](docs/screenshots/scea-presents.jpg) | ![The Harmonix logo](docs/screenshots/harmonix-logo.jpg) |
| ![The intro movie](docs/screenshots/intro-movie.jpg) | ![The title screen's fly-over](docs/screenshots/title-flyover.jpg) | ![The title screen](docs/screenshots/title.jpg) |
| ![The main menu](docs/screenshots/main-menu.jpg) | ![Solo: select your FreQ](docs/screenshots/select-freq.jpg) | ![The FreQmaker](docs/screenshots/freqmaker.jpg) |
| ![Select an arena](docs/screenshots/select-arena.jpg) | | |
| ![Select a song](docs/screenshots/select-song.jpg) | ![The warp into the song](docs/screenshots/song-intro.jpg) | ![Boom, in Neotropolis](docs/screenshots/gameplay.jpg) |
| ![Tracks turned on, the score climbing](docs/screenshots/gameplay-score.jpg) | ![Player stats after the song](docs/screenshots/player-stats.jpg) | ![Elektro Kore: Cool Baby](docs/screenshots/gameplay-elektro-kore.jpg) |
| ![Two players](docs/screenshots/gameplay-2p.jpg) | ![Four players (multitap)](docs/screenshots/gameplay-4p.jpg) | ![Remix mode](docs/screenshots/remix.jpg) |
| ![Duel](docs/screenshots/duel.jpg) | ![Basic training, the blasters' glows](docs/screenshots/gameplay-training.jpg) | ![PC SETTINGS' pages in the Options menu](docs/screenshots/options-pc-settings.jpg) |
| ![PC SETTINGS in the pause menu](docs/screenshots/pause-pc-settings.jpg) | ![PC SETTINGS' VIDEO page, drawn by the game](docs/screenshots/pc-settings-video.jpg) | ![Widescreen: the HUD out at the screen's edges](docs/screenshots/gameplay-widescreen.jpg) |
| ![PC SETTINGS in the training's pause menu](docs/screenshots/training-pause-pc-settings.jpg) | ![The arena's smoke after PLAYER STATS](docs/screenshots/arena-smoke.jpg) | |

## Goal

A fully playable *Amplitude* as a native PC program: every song, mode and remix, drawing and playing sound directly
from the game's data, with tight audio/input timing first. Widescreen, higher resolutions and other presentation
options follow.

## How it works

```
disc files (game/) ──► scripts/symbols.sh ──► recomp/amp_symbols.txt (library names for the stripped ELF)
                                   │
          BozoEngine's bozo-recomp ──► native C++ in build/ (never committed)
                                   │
            CMakeLists.txt ──► BozoEngine + generated code + Amplitude's own adapters ──► amplitude.exe
```

- `SCUS_972.58` is a stripped GCC build using Sony SDK 2.6 libraries. BozoEngine discovers the functions from the code
  itself; `bozo_symbolmap.py` names the SDK functions by matching them against executables that keep their symbols.
- Game data lives in `GEN/MAIN.ARK`, a Harmonix ARK archive; each song is a multitrack stream in `AUDIO/*.STR`.
- Drawing: Harmonix's renderer sends its packets through a DMA ring (MFIFO) to VIF1 and the VU1. The port answers
  every DMA register access of the renderer natively and runs the VIF1 codes. Where a VU1 program would start, the
  native renderer (`runtime/amp_native.cpp`) reads the batch the VIF unpacked and draws it with BozoEngine's 3D path:
  the meshes' triangles lit as the game's microcode lights them, with the camera's matrix, its lines, multi-meshes
  and particles. The text, the HUD and the menus are meshes too (the engine's glyph quads and panels under an
  orthographic camera) and drawn the same way. What still goes to the GS as packets, a few clears of buffers and
  render-to-texture images a frame, is drawn by the GS translator; the movies' pictures, written into the frame by
  image transfers, are shown as the frame's backdrop. `AMP_NATIVE=0` runs the VU1 programs instead (compiled to C++ from the executable at
  build time by `tools/amp_vu1_recomp.py`) and draws what they kick through the translator: the reference the native
  renderer is compared with (the GS translator and the VU1 compiler come from Shinobido_WOTN_Recomp).
- The intro movie is decoded by BozoEngine's native libmpeg (FFmpeg); the menus' animated textures (`ipum` streams the
  game plays on the IPU) by FFmpeg's IPU decoder.
- Sound: Sony's LIBSD, SDRDRV, SCRTCHPD and Harmonix's SYNTH_S and SOFTFX_S are compiled offline from the disc to C++
  and run on BozoEngine's native IRX host and mixer.
- Game-specific addresses, formats and hooks stay in this repository; engine changes go to BozoEngine and stay generic.

## Requirements

- Windows 10/11 with [MSYS2](https://www.msys2.org/) (UCRT64), or a 64-bit Linux with X11 or Wayland (GCC 13 or
  newer, and the development files listed above for players)
- CMake 3.21+, Ninja, GCC with C++20 support
- FFmpeg development libraries (`libavcodec` with the MPEG-2 and IPU decoders, `libavutil`) through `pkg-config`
- `bsdtar` (libarchive) to extract the disc, Python 3
- Your own copy of `SCUS-97258` (check the hash above)

```bash
pacman -S --needed mingw-w64-ucrt-x86_64-{gcc,cmake,ninja,pkgconf,ffmpeg,libarchive,python} git
```

## Build and run

A song plays from start to end. This is the developer workflow as it stands.

BozoEngine is not a submodule: `cmake/bozo_engine.json` pins one of its
[releases](https://github.com/TheBozos/BozoEngine/releases) by version and SHA-256, and configuring fetches it into
`BozoEngine/` (`cmake/bozo_engine_fetch.cmake`; `cmake -P cmake/bozo_engine_fetch.cmake` does it alone, and the shared
bench lock's scripts need it there). To build on a local BozoEngine checkout instead, pass
`-DBOZO_ENGINE_DIR=<checkout>` (`tools/amp_build.py --engine <checkout>`, `-DLAUNCHER_BOZO_DIR=<checkout>` for the
launcher). An engine bump changes the version and SHA-256 in `cmake/bozo_engine.json` to a newer release.

```bash
git clone https://github.com/TheBozos/Amplitude_Recomp.git
cd Amplitude_Recomp
cmake -P cmake/bozo_engine_fetch.cmake
scripts/extract_iso.sh "/path/to/Amplitude (USA).iso"
scripts/symbols.sh <reference ELFs with symbols>...   # only when the symbol map changes
scripts/bench_run.sh --alone 30 "build" scripts/build_runtime.sh
PS2X_PAD_NO_HOST=1 scripts/bench_run.sh 10 "boot" scripts/run.sh --frames 600
```

`scripts/run.sh` runs `amp-headless`; `AMP_WINDOW_RUN=1` runs the `amplitude` window instead (`--hidden`, `--mute`
for unattended runs; `AMP_CAPTURE_FRAMES=first:last:step` with `PS2X_CAPTURE_WINDOW_DIR` saves pictures). The intro
lasts about 2,470 frames (a movie picture is one frame of two fields); `--pad-script` takes `frame:BUTTON/frames`
entries (e.g. `2700:START/8` at the title). The
runner prints where the game stops and what is not native yet. Play-test switches (`AMP_UNLOCK_ALL`,
`AMP_INFINITE_ENERGY`, `AMP_AUTOPILOT`, `--pad-script2`..`4` for players 2-4) and a pad script that reaches a song are in
[docs/RECOMP_NOTES.md](docs/RECOMP_NOTES.md#gameplay).

The game's own Options menu and pause menus (a song's, Remix's, multiplayer's and the training's) have a **PC SETTINGS** entry, and behind it pages the game itself draws in
its menus, with its font and cursor:

- **VIDEO**: display (windowed, fullscreen, borderless) and resolution, applied by the APPLY DISPLAY row under them;
  render scale, frame rate, antialiasing, texture smoothing, texture upscaling and its filter, widescreen, sharper
  effects and background pause, each applied as you change it. All are kept (`video.ini`, `amplitude.ini`).
- **SOUND**: the audio offset.
- **CHEATS**: autopilot, infinite energy, unlock all.
- **SAVE STATES**: the slot, save, load.
- **QUIT GAME**: press X twice.

Up / Down choose (hold to repeat; a long page scrolls, `^` and `v` at its ends saying there is more), Cross acts, Left / Right change a value, Triangle or Circle go back. The port
builds the entry at startup from your disc (the menus' files edited in memory; `AMP_NO_PC_MENU=1` keeps the game's
own). The controls are rebound in F2.

In the window, F2 (or a gamepad's middle button) opens the settings: Controls, Video (window mode, resolution, render
scale), Save states, and an Amplitude tab with widescreen (16:9: the 3D through a wider camera, the HUD and menus kept
4:3 in the middle), sharper effects (the render-to-texture pictures at twice their size), an audio offset (the gems
and the hits held back to the music as the PC plays it, 50 ms by default), the cheats (the game's own
autopilot, infinite energy, every arena and song unlocked), save states (a slot, Save, Load) and quitting the game.
The graphics options are kept in
`amplitude.ini` in the user folder; `AMP_WIDESCREEN=1`, `AMP_AUDIO_OFFSET=<ms>`, `AMP_AUTOPILOT=1`, `AMP_INFINITE_ENERGY=1` and
`AMP_UNLOCK_ALL=1` set them from the environment.

The player's files (save states, memory cards, settings) go to `%APPDATA%\Amplitude_Recomp`, or to a folder named
`user` next to `amplitude.exe` when there is one (portable), or to `PS2X_USER_DIR`.

Builds and timed runs take the shared benchmark lock alone (`scripts/bench_run.sh --alone`); game runs take one slot.

## Disc facts

- `SYSTEM.CNF`: `BOOT2 = cdrom0:\SCUS_972.58;1`, `VER = 1.00`, `VMODE = NTSC`.
- `SCUS_972.58`: one program header `0x100000`..`0x449898`, entry `0x100010`, stripped (no `.symtab`, no DWARF),
  GCC with C++ exceptions, Sony SDK 2.6 libraries. A few routines live inside `.rodata`.
- `GEN/MAIN.ARK` (564 MB, ARK version 2, 4,526 entries), 26 song streams in `AUDIO/`, IOP modules in `IOP/`
  (including Harmonix's `SYNTH_S.IRX` and `SOFTFX_S.IRX`), the online setup GUI in `NETGUI/`.

## Repository layout

| Path | What |
|---|---|
| `BozoEngine/` | The engine (MIT): recompiler, runtime, native libraries, tools; the release `cmake/bozo_engine.json` pins, fetched, not committed |
| `cmake/` | The BozoEngine pin (`bozo_engine.json`) and its fetch (`bozo_engine_fetch.cmake`) |
| `recomp/` | The symbol map, the names read by hand, the library functions kept as the game's own code |
| `runtime/` | The runner (`amp_main.cpp`), the port's overrides (`amp_port.cpp`), the renderer's DMA and flip (`amp_render.cpp`), the GS translator and VU interpreters (`amp_gs*.cpp`, `amp_vu1.cpp`), the IPU pictures (`amp_ipu.cpp`), the sound modules (`amp_audio.cpp`) |
| `tools/` | `amp_prepare.py` (the ELF as bozo-recomp reads it), `amp_bozo_audio.py` (the sound modules), `amp_vu1_recomp.py` (the VU1 programs), `amp_ark.py` (MAIN.ARK), the naming aids (`amp_disasm.py`, `amp_callers.py`, `amp_rpc_names.py`) |
| `runtime/app/` | The window build's icon, manifest and Windows resources |
| `scripts/` | Disc extraction, symbol map, build, run, shared bench lock |
| `docs/` | [RECOMP_NOTES.md](docs/RECOMP_NOTES.md), the branding (`docs/branding/make_logo.py`) |

## Credits

- **The Bozos**: boubou666 and Arzaroth, who make this port and BozoEngine
  ([RecompWatcher](https://thebozos.github.io/RecompWatcher/) shows our projects).
- [BozoEngine](https://github.com/TheBozos/BozoEngine), The Bozos' MIT recompiler and native runtime.
- The team's other recompilations (*Dark Cloud*, *Twisted Metal: Black*, *Onimusha: Warlords*, *Shinobido*, *The Lord
  of the Rings: The Third Age*, *Valkyrie Profile 2: Silmeria*, *Jade Cocoon 2*), which share native development work.
- *Amplitude* © Sony Computer Entertainment America, developed by Harmonix Music Systems. This is an unofficial fan
  project, not affiliated with or endorsed by them.

## Licence

MIT, see [LICENSE](LICENSE). Game data is never part of this repository: the port builds from the player's own disc.
