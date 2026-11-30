#!/bin/sh
# Defender of the Crown - Spectrum Next remake: builds build/sd/ from your own
# GAME.DAT (default: ../../Original_IBM/ega/GAME.DAT): the game's folder DOTC-IBM, with
# DOTC-IBM.NEX and the pictures in DOTC_GFX beside it, to copy to the SD card as it is.
#
#   ./build.sh [path/to/GAME.DAT]
#
# Needs Python 3 and Boriel's zxbasm assembler:  pip3 install zxbasic
set -e
cd "$(dirname "$0")"
GAME_DAT="${1:-../../Original_IBM/ega/GAME.DAT}"
if [ ! -f "$GAME_DAT" ]; then
    echo "No GAME.DAT at $GAME_DAT: give its path, e.g. ./build.sh /path/to/GAME.DAT" >&2
    exit 1
fi
if ! command -v zxbasm >/dev/null 2>&1; then
    echo "zxbasm not found: install it with  pip3 install zxbasic" >&2
    exit 1
fi
mkdir -p build
python3 tools/convert.py "$GAME_DAT" build
sh ../Territory_Editor/build.sh                                  # the territory editor, beside the game
cp ../Territory_Editor/TERREDIT.BAS build/sd/DOTC-IBM/
# the game (DOTC-IBM.NEX), then the test build (DOTC-IBM-TEST.NEX: W, L or H held at the orders sets up an ending)
nex() {
    main=$1; out=$2
    zxbasm --zxnext src/$main.asm -o build/main.bin -M build/main.map
    python3 tools/syms.py build/main.map build/main_syms.asm      # the program's labels, for the overlays
    OVERLAYS=""
    for ov in setup:2 war:3 conq:4 siege:19 tourn:23 raid:1; do                                         # each overlay and its page (src/defs.asm OV_...)
        name=${ov%%:*}; page=${ov##*:}
        zxbasm --zxnext src/ov_$name.asm -o build/ov_$name.ovl -M build/ov_$name.map
        OVERLAYS="$OVERLAYS $page:build/ov_$name.ovl"
    done
    python3 tools/make_nex.py build/main.bin build/sd/DOTC-IBM/$out \
        12:build/ds.bin 16:build/bg.bin 20:build/spr_font.bin 22:build/spr_chars.bin \
        24:build/spr_portraits.bin 6:build/spr_sword.bin 15:build/spr_end.bin $OVERLAYS
}
nex main_test DOTC-IBM-TEST.NEX
nex main DOTC-IBM.NEX
