# Release checklist

1. Confirm `VERSION`, `CHANGELOG.md`, launcher version and intended `v` tag agree. Keep the qualified engine pin.
2. Run native regression suites and `python -I tests/test_release_tools.py`. Keep logs outside tracked source.
3. Build through the shared bench lock. Run `tools/make_release.py --version VERSION --kit KIT --out OUT --with-sources`.
   This exports committed source and builds the static launcher with the pinned offline kit.
4. Verify the player ZIP with `--verify-zip`, verify both SHA-256 files, and inspect licences and corresponding sources.
   No executable from the game, overlay, sound module, disc archive, save or generated game source may be shipped.
5. Extract to a separate writable player installation. Run the bundled compiler check and launcher `--self-check`
   with an invalid disc. Check English/French screens and error handling. Exercise cancel/resume with the owner's disc.
6. Prepare from an unmodified SCUS-97258 disc with the bundled tools. Test Play, copied saves (memory cards),
   the intro movie and its sound, a whole song (music, gems, scoring, results), the training's narration, the PC
   SETTINGS pages (Options and pause menus, widescreen) and their Quit Game. Move the installation and recheck Play and preparation.
   Preserve the original saves and checkpoint; use isolated copies for automated runs.
7. Push the scoped branch, open a PR, wait for all checks, review and merge. Tag the merged version on main.
8. Wait for the version-tag release workflow; check the draft's player ZIP, checksum and toolchain source ZIP/checksum.
   Publish after the player checks pass. Download the published artifacts, verify hashes and install outside the checkout.
9. The AppImage on a Linux without a compiler: it unpacks, builds from the disc and plays; `--play` starts the game; a
   newer one updates the folder. On a real Steam Deck: Desktop Mode, then Gaming Mode. Its `-sources.tar` (the GPL and
   LGPL programs in it) goes on the same release. Once it is published, RecompLauncher's store entry must name
   `Amplitude_Recomp-*-x86_64.AppImage` for Linux instead of the `.tar.gz` (changed on the site by the owner).
10. Confirm installed launcher `--version`, `source/release.ini`, game `built_from.ini` and release version agree.
   Record checked routes and remaining acceptance limits; do not claim a full story playthrough from smoke tests.
