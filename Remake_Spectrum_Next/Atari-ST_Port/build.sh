#!/bin/sh
# Defender of the Crown - Spectrum Next remake, from the Atari ST version: builds
# build/sd/ from your own Atari ST disk image (default:
# ../../Original_Atari/Disk_Images/Defender_of_the_Crown.st): the game's folder DOTC-ATARI,
# with DOTC-ATARI.NEX and the pictures in DOTC_GFX beside it, to copy to the SD
# card as it is.
#
#   ./build.sh [path/to/image.st]
#
# Needs Python 3 and Boriel's zxbasm assembler:  pip3 install zxbasic
set -e
cd "$(dirname "$0")"
IMAGE="${1:-../../Original_Atari/Disk_Images/Defender_of_the_Crown.st}"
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
# the territory editor, shared with the IBM PC port (../Territory_Editor), beside the game; convert.py
# writes this version's own TERR.DAT and TERRDEF.DAT there (the ST's vassals aren't the IBM PC's)
if [ -f ../Territory_Editor/TERREDIT.BAS ]; then
    cp ../Territory_Editor/TERREDIT.BAS build/sd/DOTC-ATARI/
fi
zxbasm --zxnext src/main.asm -o build/main.bin -M build/main.map
python3 tools/syms.py build/main.map build/main_syms.asm      # the program's labels, for the overlays
OVERLAYS=""
for ov in gfx:2 month:3 ai:6 battle:7 event:8 joust:9 map:4 conq:1 siege:100 raid:101 love:108; do                                     # each overlay and its page (src/defs.asm OV_...)
    name=${ov%%:*}; page=${ov##*:}
    zxbasm --zxnext src/ov_$name.asm -o build/ov_$name.ovl -M build/ov_$name.map
    OVERLAYS="$OVERLAYS $page:build/ov_$name.ovl"
done
python3 tools/make_nex.py build/main.bin build/sd/DOTC-ATARI/DOTC-ATARI.NEX \
    12:build/st_mem.bin 102:build/sounds.bin 64:build/parch0.bin 72:build/parch1.bin 92:build/parch2.bin $OVERLAYS
