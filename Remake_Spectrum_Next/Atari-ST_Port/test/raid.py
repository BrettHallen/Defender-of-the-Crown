"""Check 15: Go Raiding, against the headless ST.

Cedric is chosen (seed 12345678); on his first turn Go Raiding, and Norfolk's
castle (13, the Norman lord's home) on the map: the approach, the page, then
the fight in the courtyard, with the same input on both machines, pass by pass
of the fight's loop (the pointer at the right, the left button every fifth
pass, the right now and then; after 300 passes the pointer at the left: driven
out). Every screen the ST holds for 3 of its frames or more, from the order to
the next month's screen, must be one the Next shows; and at that screen the
game's tables must be the ST's, byte for byte.

    python3 test/raid.py st            the ST's run (kept in /tmp/raid_st.pkl)
    python3 test/raid.py nx [build]    the Next's, compared
    python3 test/raid.py st|nx build in    the same, through both fights (the left button every
                                           third pass): the castle's gold taken
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/raid_st.pkl")
DEBUG = 0
RAID, AT = (40, 0xA3), (212, 117)
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "armies": (-0x5C, 8 * 10),
          "garrisons": (-0x110, 19 * 10), "hate": (-0x149A, 7 * 14), "month": (-0x107A, 2),
          "raid": (-0x188, 14), "Robin": (-0x1CA, 4)}


PLAN = "out"                            # "out": driven out; "in": through, caught in the second fight;
                                        # "win": through both, the castle's gold taken


def plan(k):
    """the pointer's x and the buttons for pass k of the fights"""
    if PLAN == "in":
        return 300, 1 if k % 3 == 0 else 0
    if PLAN == "win":
        return 300, 1 if k % 2 == 0 else 0
    if k >= 300:
        return 0, 0
    if k % 13 == 7:
        return 300, 2
    return 300, 1 if k % 5 in (0, 1) else 0


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    ev, k, log = [], [0], []

    def hook(pc):
        o = pc - T
        if o == 0x4E26:
            ev.append("map")
        elif o == 0xB5E0:                               # the fight: pass 0's input
            k[0] = 0; x, b = plan(0); st.set_mouse(x, 100, b)
        elif o in (0xBD02, 0xCCEA):                     # a pass's input read: the next's
            if DEBUG:
                import machine68k as m68
                a6 = st.cpu.r_reg(m68.Register.A6); g = lambda n: st.mem.r16s(a6 - n)
                log.append((k[0], g(0x3c), g(0x24), g(0x4e), g(0x66), st.rw(-0x188), g(0x72)))
            k[0] += 1; x, b = plan(k[0]); st.set_mouse(x, 100, b)
        elif o == 0xE69C:
            ev.append("month")
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    if PLAN == "win":                                   # (a better swordsman: his blows the harder)
        st.mem.w16(st.A4 - 0x1972 + 3 * 40 + 0x10, 12)
    f0 = st.frame

    def click(x, y):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
    click(*RAID)
    seen, month = 0, 0
    while st.frame - f0 < 30000 and not month:
        st.run_frames(1)
        for n in ev[seen:]:
            if n == "map":
                st.run_frames(100); click(*AT)
            elif n == "month":
                month = st.frame
        seen = len(ev)
    assert month, "no month screen after the raid"
    mem = bytes(st.mem.r_block(st.A4 - st.B, st.B))
    out, prev = [], None
    for f, scr, pal in st.frames:
        if f0 <= f <= month:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    held = [out[j + 1][0] - f for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("the ST's screens:", len(out), "held 3 frames or more:", len(keep), "the fight's passes:", k[0] + 1)
    pickle.dump((keep, mem, st.B, st.A4, held), open(KEEP, "wb"))
    if DEBUG:
        pickle.dump(log, open("/tmp/raid_st_log.pkl", "wb"))


def nx_part(build):
    import run_nex as R
    keep, ref, B, A4st, held = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); M = R.load_map(build / "ov_month.map")
    RD = R.load_map(build / "ov_raid.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)
    shots, ev, k, log = set(), [], [-1], []

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def hold(s):
        for _ in range(int(s / 0.02)):
            sec(0.02); shot()

    def press(s=0.12, key="ENTER"):
        nx.keys, nx.release_at = {key}, nx.t + int(s * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x & 255, x >> 8, y

    def move(x, y):
        px = nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8
        dx, dy = x - px, y - nx.m.memory[L["ptr_y"]]
        mx, my = nx.mouse[0], nx.mouse[1]
        for j in range(1, 11):
            nx.mouse[0] = mx + dx * j // 10
            nx.mouse[1] = my - dy * j // 10
            sec(0.02); shot()
        hold(0.1)

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if pc == L["pick_on_map"]:
            ev.append("map")
        elif o == 101 and pc in (RD["f1_show"], RD["g2_show"]):     # a pass's input, as the ST's
            if DEBUG:
                w = lambda a: struct.unpack_from("<h", bytes(nx.m.memory[a:a + 2]))[0]
                v = RD["f_vars"]
                log.append((k[0] + 1, w(v), nx.m.memory[v + 8], nx.m.memory[v + 16], w(v + 24), struct.unpack_from(">h", bytes(nx.m.memory[0x4000 + B - 0x188:0x4000 + B - 0x186]))[0], w(RD["f_gstr"])))
            k[0] += 1; x, b = plan(k[0]); ptr(min(x, 304), 100)
            if b:
                press(0.04, "ENTER" if b == 1 else "SPACE")
            shot()
        elif o == 3 and pc == M["month_screen"]:
            ev.append("month")
        elif pc == L["ai_turn"] and k[0] > 0 and not tune:  # the first lord's turn after it: tune 2
            tune.append(nx.m.memory[L["ym_playing"]])        # stopped (not the ST's: it plays on)
        elif DEBUG and o == 101 and pc == RD["f1_steps"] and k[0] < 4:
            print("  steps: pass", k[0], "f_b", nx.m.memory[RD["f_b"]], "body", nx.m.memory[RD["f_vars"] + 8], "keys", nx.keys, "t", nx.t, "release", nx.release_at)
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    tune = []
    for a in (L["pick_on_map"], RD["f1_show"], RD["g2_show"], M["month_screen"], L["ai_turn"]) + ((RD["f1_steps"],) if DEBUG else ()):
        nx.m.set_breakpoint(a)
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    ev.clear()
    if PLAN == "win":
        nx.m.memory[0x4000 + B - 0x1972 + 3 * 40 + 0x10:0x4000 + B - 0x1972 + 3 * 40 + 0x12] = bytes((0, 12))
    move(*RAID); hold(0.2); press()
    t0 = nx.t / R.CPU_HZ
    seen, month = 0, 0
    while nx.t / R.CPU_HZ < t0 + 400 and not month:
        sec(0.02); shot()
        for n in ev[seen:]:
            if n == "map":
                hold(1); move(*AT); hold(0.2); press()
            elif n == "month":
                month = 1
        seen = len(ev)
    hold(3)
    # (the torch's flame cycling: a phase falling differently, the ST's blanks at 50 Hz here, the
    # Next's at 60: a screen differing from one of the Next's only in cycled colours counts)
    cyc = set()
    for a, b in zip(keep, keep[1:]):
        d = [i for i in range(0, len(a), 3) if a[i:i + 3] != b[i:i + 3]]
        if 0 < len(d) <= 64:
            cyc |= {a[i:i + 3] for i in d} | {b[i:i + 3] for i in d}

    import numpy as np
    to24 = lambda img: np.frombuffer(img, np.uint8).reshape(-1, 3).astype(np.uint32) @ np.array([65536, 256, 1], np.uint32)
    cyc24 = np.array(sorted(c[0] << 16 | c[1] << 8 | c[2] for c in cyc), np.uint32)
    nx24 = np.stack([to24(sh) for sh in shots]) if shots else None

    def near(img):
        a = to24(img)
        d = nx24 != a
        n = d.sum(axis=1)
        for k in np.nonzero(n <= 64)[0]:
            m = d[k]
            if np.isin(a[m], cyc24).all() and np.isin(nx24[k][m], cyc24).all():
                return True
        return False
    miss = [j for j, img in enumerate(keep) if img not in shots and not near(img)]
    print("the fight's passes:", k[0] + 1, "the ST's held screens:", len(keep), "not on the Next:", [(j, held[j]) for j in miss][:40])
    A4 = 0x4000 + B
    mem = bytearray(nx.m.memory[A4 - B:A4]); ref = bytearray(ref); bad = 0
    for n, (o, l) in TABLES.items():
        for i in range(B + o, B + o + l - 3, 2):
            v = struct.unpack_from(">I", ref, i)[0]
            if 0x20000 <= v < 0x40000:
                w = struct.unpack_from(">I", mem, i)[0]
                if (v - A4st) & 0xFFFFFFFF == w:
                    struct.pack_into(">I", ref, i, w)
        a, r = mem[B + o:B + o + l], ref[B + o:B + o + l]
        if a != r:
            bad = 1
            print("  DIFF", n, [(hex(o + i), a[i], r[i]) for i in range(l) if a[i] != r[i]][:12])
    pickle.dump(shots, open("/tmp/raid_nx.pkl", "wb"))
    if DEBUG:
        pickle.dump(log, open("/tmp/raid_nx_log.pkl", "wb"))
    print("the raid's tune stopped after it" if tune == [0] else "THE RAID'S TUNE STILL PLAYING %s" % tune)
    return not miss and not bad and tune == [0]


if __name__ == "__main__":
    if len(sys.argv) > 3:
        PLAN = sys.argv[3]
        KEEP = Path("/tmp/raid_st_%s.pkl" % PLAN)
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
