#!/bin/sh
# TERREDIT.BAS, the territory editor, from its text (TERREDIT.txt). Each Next
# version's build.sh runs this, then copies TERREDIT.BAS beside its .NEX.
set -e
cd "$(dirname "$0")"
python3 make_bas.py TERREDIT.txt TERREDIT.BAS
