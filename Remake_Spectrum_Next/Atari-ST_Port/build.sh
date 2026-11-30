#!/bin/sh
# Defender of the Crown - Spectrum Next remake, from the Atari ST version: builds
# build/sd/ from your own Atari ST disk image (default:
# ../../Original_Atari/Defender_of_the_Crown.st): the game's folder DOTC-ATARI,
# with DOTC-ATARI.NEX and the pictures in DOTC_GFX beside it, to copy to the SD
# card as it is.
#
#   ./build.sh [path/to/image.st]
#
# Needs Python 3 and Boriel's zxbasm assembler:  pip3 install zxbasic
set -e
cd "$(dirname "$0")"
IMAGE="${1:-../../Original_Atari/Defender_of_the_Crown.st}"
if [ ! -f "$IMAGE" ]; then
    echo "No Atari ST disk image at $IMAGE: give its path, e.g. ./build.sh /path/to/image.st" >&2
    exit 1
fi
if ! command -v zxbasm >/dev/null 2>&1; then
    echo "zxbasm not found: install it with  pip3 install zxbasic" >&2
    exit 1
fi
mkdir -p build
rm -f build/sd/DOTC-ATARI/DOTC-ATARI.NEX         # (a failed build leaves none behind)
python3 tools/convert.py "$IMAGE" build
zxbasm --zxnext src/main.asm -o build/main.bin -M build/main.map
python3 tools/make_nex.py build/main.bin build/sd/DOTC-ATARI/DOTC-ATARI.NEX
