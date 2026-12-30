#!/usr/bin/env bash
# make_appimage.sh <the Linux release's .tar.gz> <work folder> <out folder>: <name>-<version>-x86_64.AppImage, that
# release with the compiler and everything else its build needs (for the Steam Deck, which cannot install them), its
# sources tar (its GPL and LGPL programs ask for it) and their .sha256.
#
# BozoEngine's tools/appimage makes it. tools/appimage.json names the BozoEngine release the tool comes from, by version
# and SHA-256: it can be newer than the engine the game is built on (cmake/bozo_engine.json), which it does not touch.
# BOZO_ENGINE_DIR: a BozoEngine checkout to take the tool from instead (work on it that is not released yet; no release).
# Any x86-64 Linux with curl, python3, readelf and mksquashfs 4.4 or newer; no root. The compiler set is kept in
# /var/tmp/bozo-appimage (BOZO_APPIMAGE_TOOLSET: another folder, whose path must name nobody).
set -euo pipefail
[ $# -eq 3 ] || { echo "usage: $0 <Linux release .tar.gz> <work folder> <out folder>" >&2; exit 2; }
port="$(cd "$(dirname "$0")" && pwd)/appimage.json"
release=$(readlink -f "$1")
mkdir -p "$2" "$3"
work=$(cd "$2" && pwd)
out=$(cd "$3" && pwd)
toolset=${BOZO_APPIMAGE_TOOLSET:-/var/tmp/bozo-appimage}
rm -rf "$work/appimage-tool"
mkdir "$work/appimage-tool"

if [ -n "${BOZO_ENGINE_DIR:-}" ]; then
    echo "BozoEngine's AppImage tool: $BOZO_ENGINE_DIR (not the pinned release)"
    mkdir "$work/appimage-tool/tools"
    cp -R "$BOZO_ENGINE_DIR/tools/appimage" "$work/appimage-tool/tools/"
else
    read -r version sha256 < <(python3 -c 'import json, sys; t = json.load(open(sys.argv[1]))["tool"]; print(t["version"], t["sha256"])' "$port")

    archive=$work/BozoEngine-$version.tar.gz
    if ! echo "$sha256  $archive" | sha256sum -c --quiet - 2>/dev/null; then
        curl -fsSL --retry 5 -o "$archive.part" \
            "https://github.com/TheBozos/BozoEngine/releases/download/v$version/BozoEngine-$version.tar.gz"
        echo "$sha256  $archive.part" | sha256sum -c --quiet -
        mv "$archive.part" "$archive"
    fi
    tar xzf "$archive" -C "$work/appimage-tool" --strip-components=1
fi
tool=$work/appimage-tool/tools/appimage

bash "$tool/toolset.sh" "$toolset"
python3 "$tool/appimage.py" --release "$release" --toolset "$toolset" --port "$port" --out "$out" --sources
