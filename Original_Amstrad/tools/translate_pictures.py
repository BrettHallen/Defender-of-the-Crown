#!/usr/bin/env python3
"""Replace the French words drawn into the game's pictures with English.

    python3 tools/translate_pictures.py [--preview DIR]

Run from the Original_Amstrad folder, then tools/build.sh to make the disks. Reads the French pictures from
CPC_Improved_FR/DEF and writes the English ones to CPC_Improved_EN/DEF, so it
can be re-run at any time. --preview also writes enlarged PNGs to look at.

The English is drawn with the small font the artist used in the pictures
(FONT below, copied from the pictures themselves; S and k were missing and
were drawn to match, and m and w are 5 pixels wide here so that they don't
read as n and H). Each edit first wipes the old text by turning the text
colour back into the background colour inside a box, then draws the new text.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import defpic

# Rows 0-5 are capital height, lower case uses rows 1-5, row 6 is for
# descenders. Each glyph is followed by a 1-pixel gap.
FONT = {
    ':': ['.', '.', '#', '.', '.', '#', '.'],
    ' ': ['..', '..', '..', '..', '..', '..', '..'],
    'A': ['.#.', '#.#', '#.#', '#.#', '###', '#.#', '...'],
    'B': ['##.', '#.#', '##.', '#.#', '#.#', '##.', '...'],
    'C': ['.#.', '#.#', '#..', '#..', '#.#', '.#.', '...'],
    'E': ['.##', '#..', '##.', '#..', '#..', '.##', '...'],
    'F': ['.##', '#..', '##.', '#..', '#..', '#..', '...'],
    'G': ['.#.', '#.#', '#..', '#.#', '#.#', '.##', '...'],
    'I': ['###', '.#.', '.#.', '.#.', '.#.', '###', '...'],
    'J': ['###', '..#', '..#', '..#', '#.#', '.#.', '...'],
    'L': ['#..', '#..', '#..', '#..', '#..', '###', '...'],
    'M': ['#.#', '###', '#.#', '#.#', '#.#', '#.#', '...'],
    'P': ['##.', '#.#', '#.#', '##.', '#..', '#..', '...'],
    'R': ['##.', '#.#', '#.#', '##.', '#.#', '#.#', '...'],
    'S': ['.##', '#..', '#..', '.#.', '..#', '##.', '...'],
    'T': ['###', '.#.', '.#.', '.#.', '.#.', '.#.', '...'],
    'W': ['#.#', '#.#', '#.#', '#.#', '###', '#.#', '...'],
    'a': ['...', '##.', '..#', '.##', '#.#', '###', '...'],
    'b': ['#..', '##.', '#.#', '#.#', '#.#', '.#.', '...'],
    'c': ['...', '.##', '#..', '#..', '#..', '.##', '...'],
    'd': ['..#', '.##', '#.#', '#.#', '#.#', '.#.', '...'],
    'e': ['...', '.#.', '#.#', '###', '#..', '.##', '...'],
    'f': ['..#', '.#.', '###', '.#.', '.#.', '.#.', '...'],
    'g': ['...', '.#.', '#.#', '#.#', '.##', '..#', '##.'],
    'h': ['#..', '#..', '##.', '#.#', '#.#', '#.#', '...'],
    'i': ['.', '#', '.', '#', '#', '#', '.'],
    'k': ['#..', '#..', '#.#', '##.', '#.#', '#.#', '...'],
    'l': ['#.', '#.', '#.', '#.', '#.', '.#', '..'],
    'm': ['.....', '##.#.', '#.#.#', '#.#.#', '#.#.#', '#.#.#', '.....'],
    'n': ['...', '##.', '#.#', '#.#', '#.#', '#.#', '...'],
    'o': ['...', '.#.', '#.#', '#.#', '#.#', '.#.', '...'],
    'p': ['...', '.#.', '#.#', '#.#', '#.#', '##.', '#..'],
    'r': ['...', '.##', '#..', '#..', '#..', '#..', '...'],
    's': ['...', '.##', '#..', '.#.', '..#', '##.', '...'],
    't': ['.#.', '###', '.#.', '.#.', '.#.', '..#', '...'],
    'u': ['...', '#.#', '#.#', '#.#', '#.#', '.#.', '...'],
    'v': ['...', '#.#', '#.#', '#.#', '.#.', '.#.', '...'],
    'w': ['.....', '#...#', '#...#', '#.#.#', '#.#.#', '.#.#.', '.....'],
    'y': ['...', '#.#', '#.#', '.##', '..#', '..#', '##.'],
}

def width(text):
    """Width in pixels; a colon is followed by an extra pixel, as in the art."""
    w = sum(len(FONT[c][0]) + 1 for c in text) - 1
    return w + text[:-1].count(':')

class Picture:
    def __init__(self, path):
        self.pal, mem, _ = defpic.decomp(open(path, 'rb').read())
        self.mem = bytearray(mem)
        self.px = defpic.get_pixels(self.mem)

    def recolour(self, x0, y0, x1, y1, old, new):
        """Inside the box (inclusive), change colour old to new."""
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                if self.px[y * 160 + x] == old:
                    self.px[y * 160 + x] = new

    def text(self, x, y, text, ink):
        """Draw text with the top of its capitals at row y, left edge at x."""
        for i, c in enumerate(text):
            g = FONT[c]
            for r, row in enumerate(g):
                for k, b in enumerate(row):
                    if b == '#':
                        self.px[(y + r) * 160 + x + k] = ink
            x += len(g[0]) + 1 + (c == ':' and i < len(text) - 1)

    def swap(self, xa, xb, w, y0, y1):
        """Swap two blocks of columns, w wide, rows y0-y1."""
        for y in range(y0, y1 + 1):
            for k in range(w):
                a, b = y * 160 + xa + k, y * 160 + xb + k
                self.px[a], self.px[b] = self.px[b], self.px[a]

    def save(self, path):
        defpic.put_pixels(self.mem, self.px)
        open(path, 'wb').write(defpic.comp(self.pal, self.mem))

def stat_lines(p, colon_x, x0, x1, y0s, lines, ink, paper):
    """Colon-aligned 'Label:Value' lines like the character sheet's."""
    for y0, (label, value) in zip(y0s, lines):
        p.recolour(x0, y0 - 2, x1, y0 + 7, ink, paper)
        lw = width(label)
        p.text(colon_x - lw - 1, y0, label + ':', ink)
        p.text(colon_x + 3, y0, value, ink)

def names(p):
    """Character selection screen."""
    INK, PAPER = 10, 13
    # The artist spelt Ivanhoe "Ivanohe": swap the o and the h.
    p.swap(60, 64, 3, 42, 50)
    top = [67, 76, 85]
    bottom = [163, 172, 181]
    left, right = (11, 76), (79, 143)
    # Wilfred, Cedric, Geoffrey, Wolfric
    stats = {
        ('L', 'T'): [('Leadership', 'Good'), ('Jousting', 'Good'), ('Swordplay', 'Fair')],
        ('R', 'T'): [('Leadership', 'Strong'), ('Jousting', 'Good'), ('Swordplay', 'Weak')],
        ('L', 'B'): [('Leadership', 'Fair'), ('Jousting', 'Fair'), ('Swordplay', 'Strong')],
        ('R', 'B'): [('Leadership', 'Fair'), ('Jousting', 'Strong'), ('Swordplay', 'Fair')],
    }
    for (side, half), lines in stats.items():
        x0, x1 = left if side == 'L' else right
        colon = x0 + width('Leadership') + 1
        stat_lines(p, colon, x0, x1, top if half == 'T' else bottom, lines, INK, PAPER)
    # the banner across the middle: dark red text on the orange band
    p.recolour(31, 95, 124, 102, 12, 14)
    t = 'Choose a character'
    p.text(78 - width(t) // 2, 96, t, 12)

def tactmap(p):
    """Map screen: the lord's details down the left."""
    INK, PAPER = 12, 13
    # "<lord> est a <region>": the game prints the preposition over the "a"
    p.recolour(5, 15, 46, 24, INK, PAPER)
    p.text(25 - width('is'), 17, 'is', INK)
    for y0, label in [(34, 'Leadership:'), (50, 'Jousting:'), (66, 'Swordplay:'),
                      (82, 'Income:'), (98, 'Treasury:'), (113, 'Army:')]:
        p.recolour(4, y0 - 1, 46, y0 + 7, INK, PAPER)   # not the rules above
        p.text(26 - (width(label) + 1) // 2, y0, label, INK)

EDITS = {'NAMES': names, 'TACTMAP': tactmap}

def main():
    preview = sys.argv[sys.argv.index('--preview') + 1] if '--preview' in sys.argv else None
    for name, edit in EDITS.items():
        src = os.path.join('CPC_Improved_FR', 'DEF', name + '.DEF')
        dst = os.path.join('CPC_Improved_EN', 'DEF', name + '.DEF')
        p = Picture(src)
        edit(p)
        p.save(dst)
        print('%-8s -> %s (%d bytes)' % (name, dst, os.path.getsize(dst)))
        if preview:
            os.makedirs(preview, exist_ok=True)
            defpic.topng(dst, os.path.join(preview, name + '.png'), 3)

if __name__ == '__main__':
    main()
