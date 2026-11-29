#!/bin/sh
# Build Defender of the Crown (Amstrad CPC) from source into disk images.
#
#   tools/build.sh [GAME_FOLDER] [zx0]      (run from the Original_Amstrad folder)
#
# GAME_FOLDER defaults to CPC_Improved_EN. The disk images are written to
# GAME_FOLDER/DSK as DOTC_EN_SIDE0.dsk .. SIDE3.dsk (DOTC_FR_FACE0.dsk ..
# FACE3.dsk for the French version); the work files go in GAME_FOLDER/build
# (emptied on every run).
#
# With zx0, the pictures are recompressed with ZX0 and the game is assembled
# with PICTURES_ZX0 defined, so it uses the ZX0 decoder in SCR.ASM. The
# smaller pictures let the game fit on three sides instead of four, so
# THREE_SIDES is defined too (side numbers in constant.asm, layout in
# make_dsk.py). The disk images are called DOTC_EN_ZX0_SIDE0.dsk .. SIDE2.dsk.
#
# Needs python3 and the rasm assembler (https://github.com/EdouardBERGE/rasm).
# Set RASM=/path/to/rasm if rasm is not on your PATH.
set -e
cd "$(dirname "$0")/.."
GAME=${1:-CPC_Improved_EN}
GAME=${GAME%/}
MODE=${2:-}
RASM=${RASM:-rasm}
LANG_TAG=$(echo "$GAME" | sed 's/.*_//')
if [ "$LANG_TAG" = "FR" ]; then SIDE_WORD=FACE; else SIDE_WORD=SIDE; fi
case "$MODE" in
    "")  DEFINES=""; PREFIX="DOTC_${LANG_TAG}_${SIDE_WORD}" ;;
    zx0) DEFINES="-DPICTURES_ZX0=1 -DTHREE_SIDES=1"; PREFIX="DOTC_${LANG_TAG}_ZX0_${SIDE_WORD}" ;;
    *)   echo "Unknown option '$MODE' (the only option is zx0)"; exit 1 ;;
esac

if ! command -v "$RASM" >/dev/null 2>&1; then
    echo "rasm not found. Install it (see README.md, Building) or set RASM=/path/to/rasm"
    exit 1
fi

BUILD="$GAME/build"
# Clear out the last build. The build folder itself is kept, because Finder
# may write a .DS_Store into it while it is open, which makes deleting the
# whole folder fail.
rm -rf "$BUILD/src" "$BUILD/pics"
mkdir -p "$BUILD/src"

echo "Converting $GAME/ASM for rasm..."
python3 tools/winape2rasm.py "$GAME/ASM" "$BUILD/src"

echo "Assembling..."
( cd "$BUILD/src"
  while read -r name addr wrapper out; do
      [ -n "$name" ] || continue
      if ! "$RASM" -m -amper -fq $DEFINES "$wrapper" > "$wrapper.log" 2>&1; then
          echo "  $name: FAILED, see $BUILD/src/$wrapper.log"
          cat "$wrapper.log"
          exit 1
      fi
      echo "  $name"
  done < modules.txt )

DSK_OPTS=""
if [ "$MODE" = "zx0" ]; then
    echo "Compressing the pictures with ZX0..."
    PICS="$BUILD/pics"
    DSK_OPTS="--pics $PICS --sides 3"
    mkdir -p "$PICS"
    for def in "$GAME"/DEF/*; do
        case "$def" in *.DEF|*.def) ;; *) continue ;; esac
        name=$(basename "$def" | tr a-z A-Z)
        base=${name%.DEF}
        python3 tools/defpic.py split "$def" "$PICS/$base.pal" "$PICS/$base.scr"
        printf ' org 0\n incbin "%s.pal"\n inczx0 "%s.scr"\n save "%s",0,$\n' \
            "$base" "$base" "$name" > "$PICS/$base.asm"
        if ! ( cd "$PICS" && "$RASM" -fq "$base.asm" > "$base.log" 2>&1 ); then
            echo "  $name: FAILED, see $PICS/$base.log"
            cat "$PICS/$base.log"
            exit 1
        fi
        printf '  %-13s %5d -> %5d bytes\n' "$name" \
            $(wc -c < "$def") $(wc -c < "$PICS/$name")
    done
fi

echo "Writing disk images..."
rm -f "$GAME/DSK/$PREFIX"[0-9].dsk      # old images, in case there are fewer sides now
python3 tools/make_dsk.py "$GAME" "$BUILD/src/bin" "$BUILD/src/modules.txt" \
    "$GAME/DSK" "$PREFIX" $DSK_OPTS
echo "Done. Insert $GAME/DSK/${PREFIX}0.dsk and type: RUN\"-DEFEND (the closing quote is optional on the CPC)"
