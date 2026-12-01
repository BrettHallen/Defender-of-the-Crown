"""Check 19: a computer lord's tournament, against the headless ST.

Cedric chosen (seed 12345678); at each of his turns the other lords are given 50 crowns
each (on both machines), then End Turn, until a lord holds a tournament ($1496E from
his turn, $F72C: more than 10 crowns, not a joust last, Random % 10 < 3). With this seed
it's lord 5, on the fifth turn: its scene, its page, Cedric's match (his charge with no
input: he loses on the luck, as check 9's first run), the pages, the winnings. Every
screen the ST holds for 3 of its frames or more, from the tournament to the next month's
screen, must be one the Next shows (colour cycling allowed, as in check 17), and at that
screen the game's tables must be the ST's, byte for byte. (A lord attacks Cedric's army
later that turn: the battle's board drawn in stages on the ST is allowed, as in check 13.)

    python3 test/ai_joust.py st            the ST's run (kept in /tmp/ai_joust_st.pkl)
    python3 test/ai_joust.py nx [build]    the Next's, compared
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/ai_joust_st.pkl")
END_TURN = (40, 0xBE)
GOLD = (1, 2, 4, 5, 6)
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "ladies": (-0x1532, 4 * 34),
          "armies": (-0x5C, 8 * 10), "garrisons": (-0x110, 19 * 10), "turns": (-0x108C, 16),
          "hate": (-0x149A, 7 * 14), "month": (-0x107A, 2), "joust": (-0x1D06, 14)}


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    ev = []

    def hook(pc):
        if pc == T + 0x1496E and "tourn" not in ev:
            ev.append("tourn"); at.append(st.frame)
        elif pc == T + 0xE69C:
            ev.append("month")
    at = []
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    for k in range(8):
        for l in GOLD:
            st.mem.w16(st.A4 - 0x1972 + 40 * l + 0x14, 50)
        st.set_mouse(*END_TURN, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
        ev.clear() if "tourn" not in ev else None
        while "month" not in ev and st.frame < 80000:
            st.run_frames(20)
        if "tourn" in ev:
            break
        st.run_frames(250)
    assert at, "no tournament"
    month = st.frame
    mem = bytes(st.mem.r_block(st.A4 - st.B, st.B))
    out, prev = [], None
    for f, scr, pal in st.frames:
        if at[0] <= f <= month:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    held = [out[j + 1][0] - f for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("the ST: a tournament after %d turns; its screens: %d, held 3 frames or more: %d" % (k + 1, len(out), len(keep)))
    pickle.dump((keep, mem, st.B, st.A4, held, k + 1), open(KEEP, "wb"))


def nx_part(build):
    import run_nex as R
    import numpy as np
    keep, ref, B, A4st, held, turns = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); M = R.load_map(build / "ov_month.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)
    A4 = 0x4000 + B
    shots, ev = set(), []

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y

    def br(pc):
        if pc == L["tournament"] and "tourn" not in ev:
            ev.append("tourn")
        elif pc == M["month_screen"] and nx.m.memory[L["ovl_cur"]] == 3:
            ev.append("month")
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (L["tournament"], M["month_screen"]):
        nx.m.set_breakpoint(a)
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    for k in range(turns):
        for l in GOLD:
            nx.m.memory[A4 - 0x1972 + 40 * l + 0x14:A4 - 0x1972 + 40 * l + 0x16] = bytes((0, 50))
        ptr(*END_TURN); sec(0.2); press()
        if "tourn" not in ev:
            ev.clear()
        t0 = nx.t / R.CPU_HZ
        while "month" not in ev and nx.t / R.CPU_HZ < t0 + 150:
            sec(0.02)
            if "tourn" in ev:
                shot()
        assert "month" in ev, f"19. no month screen after turn {k + 1}"
        sec(2.5)
    assert "tourn" in ev, "19. no tournament on the Next"
    to24 = lambda img: np.frombuffer(img, np.uint8).reshape(-1, 3).astype(np.uint32) @ np.array([65536, 256, 1], np.uint32)
    cyc = set()
    for a, b in zip(keep, keep[1:]):
        x, y = to24(a), to24(b)
        d = x != y
        sx, sy = set(x[d].tolist()), set(y[d].tolist())
        if 0 < d.sum() <= 64 or (0 < d.sum() <= 4000 and len(sx ^ sy) <= 1 and len(sx | sy) <= 8):
            cyc |= sx | sy
    nx24 = np.stack([to24(s) for s in shots])

    def near(img):
        a = to24(img)
        d = nx24 != a
        n = d.sum(axis=1)
        for j in np.nonzero(n <= 4000)[0]:
            m = d[j]
            if set(a[m].tolist()) <= cyc and set(nx24[j][m].tolist()) <= cyc:
                return True
        return False
    miss = [j for j, img in enumerate(keep) if img not in shots and not near(img)]
    # (a battle's board drawn in stages on the ST, as check 13 allows: a screen missing here counts
    # if it differs from the next screen the Next does show only in the men's rows (57h-B7h),
    # the numbers' box (x 90h on, y to 55h) and the menu's (x to 8Eh, y 0Dh-51h))
    def staged(j):
        nxt = next((k for k in range(j + 1, min(j + 5, len(keep))) if k not in miss), None)
        if nxt is None:
            return False
        a, b = keep[j], keep[nxt]
        def board(i):
            x, y = i % 960 // 3, i // 960
            return 0x57 <= y <= 0xB7 or (x >= 0x90 and y <= 0x55) or (x <= 0x8E and 0x0D <= y <= 0x51)
        return all(board(i) for i in range(0, len(a), 3) if a[i:i + 3] != b[i:i + 3])
    stages = [j for j in miss if staged(j)]
    miss = [j for j in miss if j not in stages]
    pickle.dump(shots, open("/tmp/ai_joust_nx.pkl", "wb"))
    print("the ST's held screens:", len(keep), "not on the Next:", [(j, held[j]) for j in miss][:30],
          "the battle's board drawn in stages:", len(stages))
    mem, ref = bytearray(nx.m.memory[A4 - B:A4]), bytearray(ref)
    bad = []
    for name, (o, n) in TABLES.items():
        for i in range(B + o, B + o + n - 3, 2):
            v = struct.unpack_from(">I", ref, i)[0]
            if 0x20000 <= v < 0x40000 and (v - A4st) & 0xFFFFFFFF == struct.unpack_from(">I", mem, i)[0]:
                struct.pack_into(">I", ref, i, struct.unpack_from(">I", mem, i)[0])
        if mem[B + o:B + o + n] != ref[B + o:B + o + n]:
            bad.append((name, [(hex(o + i), mem[B + o + i], ref[B + o + i]) for i in range(n) if mem[B + o + i] != ref[B + o + i]][:8]))
    print("the tables at the next month's screen:", "the ST's" if not bad else bad)
    if not miss and not bad:
        print("19. a computer's tournament, after %d turns: every screen the ST holds (%d) shown, "
              "the tables the ST's" % (turns, len(keep)))
    return not miss and not bad


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
