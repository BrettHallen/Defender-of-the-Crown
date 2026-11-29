#!/usr/bin/env python3
"""Pack Defender of the Crown (Amstrad CPC) onto four disk images.

    python3 make_dsk.py GAME_DIR BIN_DIR MODULES_TXT OUT_DIR PREFIX
                        [--pics PIC_DIR] [--sides 3]

GAME_DIR     folder with the DEF/, SPR/ and MUS/ data files
BIN_DIR      folder with the assembled binaries (from build.sh)
MODULES_TXT  list of modules written by winape2rasm.py
OUT_DIR      where to write PREFIX0.dsk .. PREFIX3.dsk
--pics       folder of pictures to use instead of GAME_DIR/DEF
             (the ZX0-compressed ones from build.sh)
--sides 3    use the three-side layout (LAYOUT3) instead of four sides;
             the game must be assembled with THREE_SIDES to match

Each side is a standard DATA-format disk (40 tracks, 9 sectors of 512
bytes). Every file gets an AMSDOS header, as on Megachur's 2012 disks.
The game starts with RUN"-DEFEND from side 0.
"""
import os, struct, sys

# Which files go on which side (the same layout as Megachur's disks).
LAYOUT = [
    ['-DEFEND.', 'CROWNING.DEF', 'DEFAITE.BIN', 'END.SPR', 'FINAL.MUS', 'FIRE.SPR',
     'INTRO.BIN', 'MAIN.BIN', 'NAMES.DEF', 'NORMLONG.DEF', 'ROBIN.MUS', 'SAXLONG.DEF',
     'SCASTLE.DEF', 'THEME.MUS', 'TITLE.DEF', 'VICTOIRE.BIN'],
    ['BEDROOM.DEF', 'BISOU1.SPR', 'BISOU2.SPR', 'BISOU3.SPR', 'BLONDE.SPR', 'BRUNE.SPR',
     'COUPLE1.SPR', 'COUPLE2.SPR', 'COUPLE3.SPR', 'COUPLE4.SPR', 'COUPLE5.SPR',
     'COURT.DEF', 'DEFENDER.SON', 'FIGHTERS.SPR', 'INTERIOR.DEF', 'NORMLONG.DEF',
     'PRINCESS.MUS', 'RAID.BIN', 'RAID.MUS', 'ROOMWALL.DEF', 'SAXLONG.DEF'],
    ['BATBACK.DEF', 'BATSPR.SPR', 'CATANIM.SPR', 'CATSPR.SPR', 'DEFENDER.SON',
     'EVENT.BIN', 'FACES.SPR', 'MCATSPR.SPR', 'NCASTLE.DEF', 'NORMLONG.DEF',
     'PLOTTERS.DEF', 'ROBIN.BIN', 'ROBIN.MUS', 'SAXLONG.DEF', 'SCASTLE.DEF',
     'SIEGE.BIN', 'SIEGE.MUS', 'SPRSIEGE.SPR', 'TACTMAP.DEF', 'TACTSPR.SPR'],
    ['CHARGE.SPR', 'DEFENDER.SON', 'GALLERY.DEF', 'GKNIGHT.SPR', 'JOUST.MUS',
     'JOUSTOP.DEF', 'JOUTE.BIN', 'JTOPSPR.SPR', 'SIDE.DEF', 'SIDEDEAD.SPR',
     'SIDELOST.SPR', 'SIDEWON.SPR', 'TENTS.DEF', 'TRUMP.DEF'],
]

# Three sides, for the ZX0 build (the game assembled with THREE_SIDES; the
# side numbers are in constant.asm). Side 0 has the start, the map and
# everything that runs from the map (events, Robin Hood, sieges, battles,
# the endings), so most of the game needs no swapping. Side 1 has the raids
# and princesses, side 2 the jousts.
LAYOUT3 = [
    ['-DEFEND.', 'MAIN.BIN', 'INTRO.BIN', 'TITLE.DEF', 'THEME.MUS', 'SAXLONG.DEF',
     'NORMLONG.DEF', 'NAMES.DEF', 'ROBIN.MUS',
     'TACTMAP.DEF', 'TACTSPR.SPR', 'FACES.SPR', 'DEFENDER.SON', 'SCASTLE.DEF',
     'CATANIM.SPR', 'CATSPR.SPR',
     'EVENT.BIN', 'BATBACK.DEF', 'BATSPR.SPR', 'PLOTTERS.DEF',
     'ROBIN.BIN', 'SIEGE.BIN', 'SIEGE.MUS', 'SPRSIEGE.SPR', 'NCASTLE.DEF', 'MCATSPR.SPR',
     'VICTOIRE.BIN', 'CROWNING.DEF', 'FINAL.MUS', 'END.SPR', 'DEFAITE.BIN', 'FIRE.SPR'],
    LAYOUT[1],
    LAYOUT[3],
]

# Memory limits from constant.asm: the main program runs from START (&4000)
# up to the overlay area BUFOVL (&8A00); overlays run from BUFOVL up to
# MUSBUF (&A200); the sound effects run from MUSBUF up to DIRBUF (&AD00).
ADDR = {'START': 0x4000, 'BUFOVL': 0x8A00, 'MUSBUF': 0xA200}
LIMIT = {'START': 0x8A00 - 0x4000, 'BUFOVL': 0xA200 - 0x8A00, 'MUSBUF': 0xAD00 - 0xA200}

def parse_addr(s):
    s = s.strip()
    if s.upper() in ADDR:
        return ADDR[s.upper()]
    for pre in ('&', '#', '$'):
        if s.startswith(pre):
            return int(s[1:], 16)
    if s.lower().startswith('0x'):
        return int(s, 16)
    return int(s)

def has_header(raw):
    return (len(raw) >= 128 and any(raw[:67]) and
            (sum(raw[:67]) & 0xFFFF) == struct.unpack('<H', raw[67:69])[0])

def header(name, data, load=0, run=0):
    base, _, ext = name.partition('.')
    h = bytearray(128)
    h[1:9] = base.ljust(8)[:8].encode('latin1')
    h[9:12] = ext.ljust(3)[:3].encode('latin1')
    h[18] = 2                                   # binary file
    h[21:23] = struct.pack('<H', load)
    h[24:26] = struct.pack('<H', len(data) & 0xFFFF)
    h[26:28] = struct.pack('<H', run)
    h[64:67] = struct.pack('<I', len(data))[:3]
    h[67:69] = struct.pack('<H', sum(h[:67]) & 0xFFFF)
    return bytes(h)

SECT_IDS = list(range(0xC1, 0xCA))

def write_dsk(path, files):
    secs = [bytes([0xE5]) * 512 for _ in range(360)]
    dirb = bytearray([0xE5]) * 2048
    nblock, de = 2, 0
    for name, raw in files:
        base, _, ext = name.partition('.')
        fn = base.ljust(8)[:8].encode('latin1')
        fe = ext.ljust(3)[:3].encode('latin1')
        nrec = (len(raw) + 127) // 128
        data = raw + b'\x1a' * (nrec * 128 - len(raw))
        extent, pos = 0, 0
        while True:
            chunk = data[pos:pos + 16384]
            blocks = []
            for b in range(0, len(chunk), 1024):
                if nblock >= 180:
                    sys.exit('ERROR: %s does not fit on the disk' % name)
                blk = chunk[b:b + 1024].ljust(1024, b'\x1a')
                secs[nblock * 2], secs[nblock * 2 + 1] = blk[:512], blk[512:]
                blocks.append(nblock)
                nblock += 1
            if de >= 64:
                sys.exit('ERROR: disk directory full')
            dirb[de * 32:de * 32 + 32] = (bytes([0]) + fn + fe +
                bytes([extent, 0, 0, len(chunk) // 128]) +
                bytes(blocks + [0] * (16 - len(blocks))))
            de += 1
            pos += 16384
            extent += 1
            if pos >= len(data):
                break
    for i in range(4):
        secs[i] = bytes(dirb[i * 512:(i + 1) * 512])
    out = bytearray(256)
    out[0:34] = b'EXTENDED CPC DSK File\r\nDisk-Info\r\n'
    out[34:48] = b'DOTC make_dsk '
    out[0x30], out[0x31] = 40, 1
    for t in range(40):
        out[0x34 + t] = (0x100 + 9 * 512) // 256
    for t in range(40):
        ti = bytearray(256)
        ti[0:12] = b'Track-Info\r\n'
        ti[0x10], ti[0x14], ti[0x15], ti[0x16], ti[0x17] = t, 2, 9, 0x4E, 0xE5
        for s, r in enumerate(SECT_IDS):
            ti[0x18 + 8 * s:0x20 + 8 * s] = struct.pack('<BBBBBBH', t, 0, r, 2, 0, 0, 512)
        out += ti
        for s in range(9):
            out += secs[t * 9 + s]
    open(path, 'wb').write(out)
    return nblock - 2

def main(game, bindir, modules_txt, outdir, prefix, picdir=None, layout=LAYOUT):
    built = {}
    ok = True
    for line in open(modules_txt):
        if not line.strip():
            continue
        name, addr, _wrapper, binfile = line.split()
        path = os.path.join(os.path.dirname(modules_txt), binfile)
        data = open(path, 'rb').read()
        org = parse_addr(addr)
        limit = LIMIT.get(addr.upper())
        status = 'ok'
        if limit is not None and len(data) > limit:
            status = 'TOO BIG (limit %d bytes)' % limit
            ok = False
        print('  %-13s %5d bytes at &%04X  %s' % (name, len(data), org, status))
        built[name.upper()] = header(name, data, org, org) + data
    if not ok:
        sys.exit('ERROR: a module is too big for its memory area')
    data_dirs = [os.path.join(game, d) for d in ('DEF', 'SPR', 'MUS')]
    if picdir:
        data_dirs.insert(0, picdir)       # recompressed pictures come first
    def data_file(name):
        for d in data_dirs:
            if os.path.isdir(d):
                for f in os.listdir(d):
                    if f.upper() == name:
                        raw = open(os.path.join(d, f), 'rb').read()
                        if has_header(raw):
                            raw = raw[128:]
                        return header(name, raw) + raw
        sys.exit('ERROR: %s not found in %s' % (name, ', '.join(data_dirs)))
    os.makedirs(outdir, exist_ok=True)
    for side, names in enumerate(layout):
        files = [(n, built[n] if n in built else data_file(n)) for n in names]
        path = os.path.join(outdir, '%s%d.dsk' % (prefix, side))
        used = write_dsk(path, files)
        print('  %s: %d files, %d of 178 KB used' % (os.path.basename(path), len(files), used))

if __name__ == '__main__':
    args = sys.argv[1:]
    picdir, layout = None, LAYOUT
    if '--pics' in args:
        i = args.index('--pics'); picdir = args[i + 1]; del args[i:i + 2]
    if '--sides' in args:
        i = args.index('--sides'); n = args[i + 1]; del args[i:i + 2]
        layout = {'3': LAYOUT3, '4': LAYOUT}.get(n) or sys.exit('--sides must be 3 or 4')
    if len(args) != 5:
        sys.exit(__doc__)
    main(*args, picdir=picdir, layout=layout)
