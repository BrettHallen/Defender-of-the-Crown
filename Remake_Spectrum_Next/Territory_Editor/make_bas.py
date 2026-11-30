#!/usr/bin/env python3
"""A BASIC program as text into a +3DOS .BAS file NextBASIC loads and runs.

    make_bas.py program.txt OUT.BAS

Each line: its number, then the statements, keywords as they are typed in
(GO TO, GO SUB and the rest in capitals). Only the 48K keywords are known,
which NextBASIC runs as they are. It runs from its start when loaded (as
txt2bas makes it, whose output this matches byte for byte). Text in quotes and after REM is kept as it
is; each number outside them is followed by its 5-byte value (integers only)."""
import sys

KEYWORDS = {                       # 48K BASIC's tokens, A5h-FFh
    "RND": 0xA5, "INKEY$": 0xA6, "PI": 0xA7, "FN": 0xA8, "POINT": 0xA9, "SCREEN$": 0xAA, "ATTR": 0xAB,
    "AT": 0xAC, "TAB": 0xAD, "VAL$": 0xAE, "CODE": 0xAF, "VAL": 0xB0, "LEN": 0xB1, "SIN": 0xB2, "COS": 0xB3,
    "TAN": 0xB4, "ASN": 0xB5, "ACS": 0xB6, "ATN": 0xB7, "LN": 0xB8, "EXP": 0xB9, "INT": 0xBA, "SQR": 0xBB,
    "SGN": 0xBC, "ABS": 0xBD, "PEEK": 0xBE, "IN": 0xBF, "USR": 0xC0, "STR$": 0xC1, "CHR$": 0xC2, "NOT": 0xC3,
    "BIN": 0xC4, "OR": 0xC5, "AND": 0xC6, "<=": 0xC7, ">=": 0xC8, "<>": 0xC9, "LINE": 0xCA, "THEN": 0xCB,
    "TO": 0xCC, "STEP": 0xCD, "DEF FN": 0xCE, "CAT": 0xCF, "FORMAT": 0xD0, "MOVE": 0xD1, "ERASE": 0xD2,
    "OPEN #": 0xD3, "CLOSE #": 0xD4, "MERGE": 0xD5, "VERIFY": 0xD6, "BEEP": 0xD7, "CIRCLE": 0xD8, "INK": 0xD9,
    "PAPER": 0xDA, "FLASH": 0xDB, "BRIGHT": 0xDC, "INVERSE": 0xDD, "OVER": 0xDE, "OUT": 0xDF, "LPRINT": 0xE0,
    "LLIST": 0xE1, "STOP": 0xE2, "READ": 0xE3, "DATA": 0xE4, "RESTORE": 0xE5, "NEW": 0xE6, "BORDER": 0xE7,
    "CONTINUE": 0xE8, "DIM": 0xE9, "REM": 0xEA, "FOR": 0xEB, "GO TO": 0xEC, "GO SUB": 0xED, "INPUT": 0xEE,
    "LOAD": 0xEF, "LIST": 0xF0, "LET": 0xF1, "PAUSE": 0xF2, "NEXT": 0xF3, "POKE": 0xF4, "PRINT": 0xF5,
    "PLOT": 0xF6, "RUN": 0xF7, "SAVE": 0xF8, "RANDOMIZE": 0xF9, "IF": 0xFA, "CLS": 0xFB, "DRAW": 0xFC,
    "CLEAR": 0xFD, "RETURN": 0xFE, "COPY": 0xFF,
}
BY_LENGTH = sorted(KEYWORDS, key=len, reverse=True)


def number(n):
    """an integer's 5-byte form"""
    assert n == int(n) and -65535 <= n <= 65535, n
    n = int(n)
    return bytes([0, 0xFF if n < 0 else 0]) + (n & 0xFFFF).to_bytes(2, "little") + b"\x00"


def line_body(text):
    out = bytearray()
    i = 0
    prev = ""                              # the last character copied (a letter: a name goes on)
    while i < len(text):
        c = text[i]
        if c == '"':                       # a string, as it is
            j = text.index('"', i + 1)
            while j + 1 < len(text) and text[j + 1] == '"':   # "" inside a string
                j = text.index('"', j + 2)
            out += text[i:j + 1].encode("ascii")
            i, prev = j + 1, '"'
            continue
        if c == " ":
            i += 1
            prev = " "
            continue
        if not (prev.isalnum() or prev == "$"):
            kw = next((k for k in BY_LENGTH if text.startswith(k, i)
                       and not (k[-1].isalpha() and i + len(k) < len(text) and text[i + len(k)].isalpha())), None)
            if kw:
                out.append(KEYWORDS[kw])
                i += len(kw)
                prev = " "
                if kw == "REM":            # the rest of the line, as it is
                    out += text[i:].lstrip(" ").encode("ascii")
                    break
                continue
            if c.isdigit() or c == "." and i + 1 < len(text) and text[i + 1].isdigit():
                j = i
                while j < len(text) and (text[j].isdigit() or text[j] == "."):
                    j += 1
                out += text[i:j].encode("ascii") + b"\x0e" + number(float(text[i:j]))
                i, prev = j, "0"
                continue
        out += c.encode("ascii")
        prev = c
        i += 1
    return bytes(out) + b"\x0d"


def tokenize(src):
    prog = bytearray()
    for raw in src.splitlines():
        raw = raw.strip()
        if not raw:
            continue
        num, _, rest = raw.partition(" ")
        body = line_body(rest)
        prog += int(num).to_bytes(2, "big") + len(body).to_bytes(2, "little") + body
    return bytes(prog)


def plus3dos(prog, autostart=0):
    h = bytearray(128)
    h[0:8] = b"PLUS3DOS"
    h[8], h[9], h[10] = 0x1A, 1, 0
    h[11:15] = (len(prog) + 128).to_bytes(4, "little")
    h[15] = 0                                          # a program
    h[16:18] = len(prog).to_bytes(2, "little")
    h[18:20] = autostart.to_bytes(2, "little")
    h[20:22] = len(prog).to_bytes(2, "little")         # (no variables)
    h[127] = sum(h[:127]) & 0xFF
    return bytes(h) + prog


if __name__ == "__main__":
    src = open(sys.argv[1]).read()
    data = plus3dos(tokenize(src))
    open(sys.argv[2], "wb").write(data)
    print(f"{sys.argv[2]}: {len(data) - 128} bytes of BASIC")
