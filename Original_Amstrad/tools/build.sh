#!/bin/sh
# Build Defender of the Crown (Amstrad CPC) from source into four disk images.
#
#   tools/build.sh [GAME_FOLDER]      (run from the Original_Amstrad folder)
#
# GAME_FOLDER defaults to CPC_Improved_EN. The disk images are written to
# GAME_FOLDER/DSK as DOTC_EN_SIDE0.dsk .. SIDE3.dsk (DOTC_FR_FACE0.dsk ..
# FACE3.dsk for the French version); the work files
# go in GAME_FOLDER/build (deleted and recreated on every run).
#
# Needs python3 and the rasm assembler (https://github.com/EdouardBERGE/rasm).
# Set RASM=/path/to/rasm if rasm is not on your PATH.
set -e
cd "$(dirname "$0")/.."
GAME=${1:-CPC_Improved_EN}
GAME=${GAME%/}
RASM=${RASM:-rasm}
LANG_TAG=$(echo "$GAME" | sed 's/.*_//')
if [ "$LANG_TAG" = "FR" ]; then SIDE_WORD=FACE; else SIDE_WORD=SIDE; fi

if ! command -v "$RASM" >/dev/null 2>&1; then
    echo "rasm not found. Install it (see README.md, Building) or set RASM=/path/to/rasm"
    exit 1
fi

BUILD="$GAME/build"
rm -rf "$BUILD"
mkdir -p "$BUILD/src"

echo "Converting $GAME/ASM for rasm..."
python3 tools/winape2rasm.py "$GAME/ASM" "$BUILD/src"

echo "Assembling..."
( cd "$BUILD/src"
  while read -r name addr wrapper out; do
      [ -n "$name" ] || continue
      if ! "$RASM" -m -amper -fq "$wrapper" > "$wrapper.log" 2>&1; then
          echo "  $name: FAILED, see $BUILD/src/$wrapper.log"
          cat "$wrapper.log"
          exit 1
      fi
      echo "  $name"
  done < modules.txt )

echo "Writing disk images..."
python3 tools/make_dsk.py "$GAME" "$BUILD/src/bin" "$BUILD/src/modules.txt" \
    "$GAME/DSK" "DOTC_${LANG_TAG}_${SIDE_WORD}"
echo "Done. Insert $GAME/DSK/DOTC_${LANG_TAG}_${SIDE_WORD}0.dsk and type: RUN\"-DEFEND (the closing quote is optional on the CPC)"
