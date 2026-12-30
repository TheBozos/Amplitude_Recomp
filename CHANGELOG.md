# Changelog

All notable changes for players. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.4.0] - 2026-12-30

An AppImage for the Steam Deck, and updates that rebuild the game.

### Added
- **An AppImage for the Steam Deck** and other Linux systems, `Amplitude_Recomp-<version>-x86_64.AppImage`: the Linux version with the compiler and everything else the build needs inside, so nothing has to be installed. It unpacks beside itself once, then opens the launcher; with `--play` it starts the game, for Steam's Gaming Mode. Made with BozoEngine's AppImage tool, as TMB's is, after an AppImage of VP2S by SylphiaWindy. RecompLauncher can set the game up from it too. Not tried on a real Steam Deck yet.

### Changed
- On a Steam Deck, the plain Linux archive now says to use the AppImage, instead of naming packages SteamOS cannot install.

### Fixed
- On Linux, preparing the game no longer starts more compilers than the free memory holds: a PC with many CPU threads and little memory could slow to a crawl.
- After an update, the game could still be the previous version's: Amplitude Launcher's Play started the game built before the
  update until you pressed Rebuild now, and RecompLauncher did not build it again at all, so the update's fixes
  were missing. Play now builds the game again first (only what changed), and RecompLauncher rebuilds it after each
  update.

## [0.3.0] - 2026-12-03

Amplitude on Linux, and BozoEngine 0.7.16.

### Added
- **A Linux download**, `Amplitude_Recomp-<version>-linux.tar.gz`: the same launcher for Linux (`amplitude-launcher`), the code and the SDL3 and Dear ImGui sources. It builds the game with your system's compiler, Python and FFmpeg; **Prepare the game** names the packages to install for your distribution when one is missing, and the Update button installs the next Linux release. Saves and settings are in `~/.local/share/amplitude-recomp`.
- RecompLauncher can install and run the Linux download too (`recomplauncher.json`: `kit/python3`, the system's, for the setup step; `game/amplitude` to play).

### Changed
- BozoEngine 0.7.16 (was 0.5.0). On the reference song route the game runs exactly as before. What players may notice: the game's threads ask for a high priority, so other busy programs no longer make it miss frames; frames follow the monitor's refreshes more steadily; and a render scale above 1 now gives smooth edges (each window pixel the average of the pixels drawn under it), where scale 3 used to look like scale 1.

## [0.2.0] - 2026-12-01

RecompLauncher support, a log and crash reports, and BozoEngine from its releases.

### Added
- RecompLauncher support: releases carry a `recomplauncher.json`. [RecompLauncher](https://recomplauncher.com) checks the disc against the USA dump, prepares the game with the release's own build, starts it, shows the video settings (display mode, widescreen, frame rate, render scale, anti-aliasing, texture smoothing) on the game's page and backs up the memory cards. A game set up there keeps its saves, settings and logs in its `recompdata` folder.
- Preparing again without a disc image uses the one the earlier preparation kept in the game folder, so an update can be built after the original image was deleted.
- A log and crash reports, as TMB has them. The game writes what it prints to `logs\Amplitude_Recomp.log` in its user folder (`%APPDATA%\Amplitude_Recomp`, keeping the last three runs), and a crash or a fatal error writes `crashes\crash-<time>.txt` there (the error, the stack, the last log lines) and names it in a message. Until now the game, which has no console window, left no record of either.

### Changed
- BozoEngine comes from its releases instead of a git submodule. `cmake/bozo_engine.json` pins a release by version and SHA-256 (0.5.0, the same code as the commit pinned before), and configuring fetches it into `BozoEngine/` (`cmake/bozo_engine_fetch.cmake`, the scheme TMB_Recomp and SoulCaliburIII_Recomp use). A player's release still ships the engine's source in `source\BozoEngine` and builds offline; `release.ini` now stamps `engine_version`. To work on the engine and Amplitude together, point `BOZO_ENGINE_DIR` (or `amp_build.py --engine`) at a BozoEngine checkout.

## [0.1.1] - 2026-11-30

A fix for players who unzip the release by hand.

### Fixed
- Preparing the game no longer fails with "manifest 'build.ninja' still dirty after 100 tries" when the zip was unzipped by hand (the same bug as [DC_Recomp#60](https://github.com/TheBozos/DC_Recomp/issues/60)). The zip dates its files at the release's commit time, which an unzip west of UTC can place hours in the future; preparation now dates those files now. It also dates now every file that changed since the last preparation, so a release unzipped over an earlier one is always compiled in full, even when its files are dated before the old build. The first preparation after this update builds everything again, once.

## [0.1.0] - 2026-11-28

The first release: Amplitude (USA, SCUS-97258) as a native PC game, built on your PC from your own disc.

### Added
- The whole game, natively at 60 frames a second: the intro movie, the title's city fly-over, the menus, the FreQmaker, every arena and its songs streamed from your disc, the scoring, the energy, the bonus songs, the results and PLAYER STATS screens, the arenas' outros and Freestyle mode.
- Every mode: Solo, the Basic and Advanced Training with their narration, Multiplayer (two players, four with a multitap), Duel, Remix and Practice; Options and Credits.
- The game's own saves (your FreQs and your progress) on memory cards kept in `%APPDATA%\Amplitude_Recomp`.
- **PC SETTINGS** inside the game, in the Options menu and in every pause menu (a song's, Remix's, multiplayer's and the training's), drawn by the game in its own font and steered with the pad: **Video** (display mode, resolution, render scale, frame rate, anti-aliasing, texture smoothing and upscaling, widescreen, sharper effects, pause in background), **Sound** (the audio offset, to line the gems up with the music as your PC plays it), **Cheats** (autopilot, infinite energy, unlock every arena and song), **Save states** (ten slots) and **Quit game**.
- Widescreen (16:9): the arenas and tracks are drawn wider, culling and all; in a song the HUD goes out to the screen's edges (the meters to the left, the score and your FreQ's portrait to the right). The menus and movies stay 4:3.
- The settings window (F2): the same options, rebindable controls and gamepads, save states (F5 / F7), screenshots (F12), fast forward (`).

### Known limits
- The songs were checked by scripted runs and by hand with a controller, not yet in a full playthrough of every arena.
- Online play is out of scope: its servers are long gone.
- Windows only; Linux is not qualified yet.
