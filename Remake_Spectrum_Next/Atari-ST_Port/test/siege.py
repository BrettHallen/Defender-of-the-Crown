"""Check 13: the player's own siege, against the headless ST.

Cedric is chosen (seed 12345678); his army is given 40 soldiers, 5 knights and
2 catapults, camped in Lincoln (12, made his), beside Norfolk's castle (13,
the Norman lord's, its garrison 20 soldiers): poked the same on both machines.
Seek Conquest, Move Army, and Norfolk on the map: the castle and his catapult,
the page naming its lord, then each day the panel: stones, fire, disease (the
arm pulled back a given number of steps, then the button), and at last the
battle. Every screen the ST holds for 3 of its frames or more, from the order
to the next month's screen, must be one the Next shows; and at the next
month's screen, the game's tables must be the ST's, byte for byte.

    python3 test/siege.py st            the ST's run (kept in /tmp/siege_st.pkl)
    python3 test/siege.py nx [build]    the Next's, compared
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/siege_st.pkl")
DEBUG = 0
P, HOME, CAMP, CASTLE, AT = 3, 8, 12, 13, (212, 117)
# each day: the panel's line (1 stones, 2 fire, 3 disease, 4 the battle) and the arm's steps
PLAN = [(1, 18), (1, 19), (1, 17), (2, 16), (3, 15), (4, 0)]
LINES = {1: (0x60, 0x65), 2: (0x60, 0x70), 3: (0x60, 0x7A), 4: (0x90, 0x86)}
POKES = [(-0x52 + P * 10, CAMP), (-0x52 + P * 10 + 2, HOME), (-0x52 + P * 10 + 4, 40), (-0x52 + P * 10 + 6, 5),
         (-0x52 + P * 10 + 8, 2), (-0x1972 + P * 40 + 8, CAMP), (-0x1CD8 + CAMP * 46, P), (-0x110 + CASTLE * 10 + 4, 20)]
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "armies": (-0x5C, 8 * 10),
          "garrisons": (-0x110, 19 * 10), "hate": (-0x149A, 7 * 14), "month": (-0x107A, 2),
          "siege": (-0x198, 16)}


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    ev = []
    figs = [0]
    hooks = {0x2F62: "camp", 0x4E26: "map", 0x116FA: "menu", 0x10D2E: "gauge", 0x10F50: "step", 0xE69C: "month"}

    def hook(pc):
        n = hooks.get(pc - T)
        if n:
            ev.append(n)
        elif pc - T == 0x15CC:                          # the battle's menu: the pointer on its first
            st.set_mouse(0x4C, 0x20)                    # line, on both (the Next with no mouse puts it there)
            if DEBUG:
                w = st.rw
                print("ST menu", st.frame, "randoms", getattr(st, "randoms", 0), "army", w(-0x52 + P * 10 + 4), "garr", w(-0x110 + CASTLE * 10 + 4), "figs", figs[0], sorted(set((x, figs[1:].count(x)) for x in figs[1:]))); del figs[1:]; figs[0] = 0
        elif DEBUG and pc - T == 0x1192:
            import machine68k as m68
            figs[0] += 1; figs.append(hex(st.mem.r32(st.cpu.r_reg(m68.Register.A7)) - T))
            print("ST fig", st.cpu.cycles if hasattr(st.cpu, "cycles") else 0, st.frame, st.rw(-0x52 + P * 10 + 4), st.rw(-0x52 + P * 10 + 6), st.rw(-0x110 + CASTLE * 10 + 4), st.rw(-0x110 + CASTLE * 10 + 6))
        elif DEBUG and pc - T == 0x16EE:
            print("ST battle", st.frame, "randoms", getattr(st, "randoms", 0))
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    for o, v in POKES:
        st.mem.w16(st.A4 + o, v)
    f0 = st.frame

    def click(x, y):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
    click(40, 0x97)                                     # Seek Conquest
    plan, seen, steps, want, month = list(PLAN), 0, 0, 0, 0
    while st.frame - f0 < 40000 and not month:
        st.run_frames(1)
        for n in ev[seen:]:
            if n == "camp":
                st.run_frames(100); click(0x40, 0x0B)       # Move Army
            elif n == "map":
                st.run_frames(100); click(*AT)
            elif n == "menu":
                line, want = plan.pop(0)
                st.run_frames(60); click(*LINES[line])
            elif n == "gauge":
                st.run_frames(100); click(160, 100); steps = 0
            elif n == "step":
                steps += 1
                if steps == want:                       # (the button read as a key: $61CE)
                    st.key(0x74); st.set_mouse(buttons=1); st.run_frames(6); st.set_mouse(buttons=0)
            elif n == "month":
                month = st.frame
        seen = len(ev)
    assert month, "no month screen after the siege"
    mem = bytes(st.mem.r_block(st.A4 - st.B, st.B))
    out, prev = [], None
    for f, scr, pal in st.frames:
        if f0 <= f <= month:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    held = [out[j + 1][0] - f for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("the ST's screens:", len(out), "held 3 frames or more:", len(keep), "plan left:", plan)
    pickle.dump((keep, mem, st.B, st.A4, held), open(KEEP, "wb"))


def nx_part(build):
    import run_nex as R
    keep, ref, B, A4st, held = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); C = R.load_map(build / "ov_conq.map")
    S = R.load_map(build / "ov_siege.map"); M = R.load_map(build / "ov_month.map")
    BT = R.load_map(build / "ov_battle.map"); rnd = [0, 0]
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

    def press(s=0.12):
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(s * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y

    def move(x, y):                                     # the PS/2 mouse there, over 10 blanks
        px = nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8
        dx, dy = x - px, y - nx.m.memory[L["ptr_y"]]
        mx, my = nx.mouse[0], nx.mouse[1]
        for k in range(1, 11):
            nx.mouse[0] = mx + dx * k // 10
            nx.mouse[1] = my - dy * k // 10
            sec(0.02); shot()
        hold(0.1)
    shots, ev = set(), []

    def hold(s):                                        # s seconds, a screen every 0.02
        for _ in range(int(s / 0.02)):
            sec(0.02); shot()

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if o == 1 and pc == C["poll"]:
            ev.append("camp")
        elif pc == L["pick_on_map"]:
            ev.append("map")
        elif o == 100 and pc == S["menu"]:
            ev.append("menu")
        elif o == 100 and pc == S["gauge"]:
            ev.append("gauge")
        elif o == 100 and pc == S["ga_pulled"]:
            ev.append("step")
        elif o == 3 and pc == M["month_screen"]:
            ev.append("month")
        elif o == 7 and pc == BT["menu"]:                # the battle's menu: the pointer on its first line,
            nx.m.memory[L["ptr_x"]:L["ptr_x"] + 2] = bytes((0x4C, 0))   # as the ST's (above), and as
            nx.m.memory[L["ptr_y"]] = 0x20                              # the Next's own, keys alone
            if DEBUG:
                w = lambda off: struct.unpack_from(">h", bytes(nx.m.memory[A4 + off:A4 + off + 2]))[0]
                print("NX menu", round(nx.t / R.CPU_HZ, 2), "randoms", rnd[0], "army", w(-0x52 + P * 10 + 4), "garr", w(-0x110 + CASTLE * 10 + 4), "figs", rnd[1]); rnd[1] = 0
        elif DEBUG and pc == L["st_random"]:
            rnd[0] += 1
        elif DEBUG and o == 7 and pc in (BT["menu"], BT["o_battle"]):
            w = lambda off: struct.unpack_from(">h", bytes(nx.m.memory[A4 + off:A4 + off + 2]))[0]
            print("NX", "menu" if pc == BT["menu"] else "battle", round(nx.t / R.CPU_HZ, 2), "randoms", rnd[0], "army", w(-0x52 + P * 10 + 4), "garr", w(-0x110 + CASTLE * 10 + 4), "figs", rnd[1]); rnd[1] = 0
        elif DEBUG and o == 7 and pc == BT["figures"]:
            rnd[1] += 1
        elif DEBUG and o == 100 and pc in (S["kill"], S["fire"], S["disease"], S["mul16"]):
            print("   at", {S["kill"]: "kill", S["fire"]: "fire", S["disease"]: "disease", S["mul16"]: "mul16"}[pc], "HL", nx.m.hl, "DE", nx.m.de, "h", nx.m.memory[S["sq_h"]])
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (C["poll"], L["pick_on_map"], S["menu"], S["gauge"], S["ga_pulled"], M["month_screen"], BT["menu"]) + ((L["st_random"], BT["o_battle"], BT["figures"]) if DEBUG else ()):
        nx.m.set_breakpoint(a)
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    ev.clear()
    A4 = 0x4000 + B
    for o, v in POKES:
        nx.m.memory[A4 + o:A4 + o + 2] = bytes((v >> 8 & 255, v & 255))
    move(40, 0x97); sec(0.2); shot(); press()
    t0 = nx.t / R.CPU_HZ
    plan, seen, steps, want, month = list(PLAN), 0, 0, 0, 0
    while nx.t / R.CPU_HZ < t0 + 400 and not month:
        sec(0.02); shot()
        for n in ev[seen:]:
            w = lambda o: struct.unpack_from(">h", bytes(nx.m.memory[A4 + o:A4 + o + 2]))[0]
            if DEBUG and n != "step":
                print(round(nx.t / R.CPU_HZ - t0, 2), n, "days", w(-0x18C), "wall", w(-0x194), "aim", w(-0x196), "ammo", w(-0x18E), w(-0x190), w(-0x192), "garr", w(-0x110 + CASTLE * 10 + 4), "steps", steps)
            if n == "camp":
                hold(1); move(0x40, 0x0B); hold(0.2); press()
            elif n == "map":
                hold(1); move(*AT); hold(0.2); press()
            elif n == "menu":
                line, want = plan.pop(0)
                hold(1); move(*LINES[line]); hold(0.2); press()
            elif n == "gauge":
                hold(1.5); ptr(160, 100); press(); steps = 0     # (the pointer hidden: as the ST's click there)
            elif n == "step":
                steps += 1
                if steps == want:
                    press(0.1)
            elif n == "month":
                month = 1
        seen = len(ev)
    sec(3); shot()
    # (a colour-cycle phase on a briefly shown picture: the ST's blanks at 50 Hz here, the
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
    # (the battle's board drawn in stages on the ST, which reloads its pictures after the siege:
    # its labels, then the numbers, then the men and the menu; and each round's menu up for 3-4
    # frames before its first line is lit. A screen missing here counts if it differs from the
    # next screen the Next does show only in the men's rows (57h-B7h), the numbers' box (x 90h
    # on, y to 55h) and the menu's (x to 8Eh, y 0Dh-51h))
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
    print("plan left", plan, "the ST's held screens:", len(keep), "not on the Next:", [(j, held[j]) for j in miss],
          "of them the battle's board drawn in stages:", stages)
    miss = [j for j in miss if j not in stages]
    mem = bytearray(nx.m.memory[A4 - B:A4]); ref = bytearray(ref); bad = 0
    for n, (o, l) in TABLES.items():
        for i in range(B + o, B + o + l - 3, 2):                 # (the ST's pointers: as the Next's)
            v = struct.unpack_from(">I", ref, i)[0]
            if 0x20000 <= v < 0x40000:
                w = struct.unpack_from(">I", mem, i)[0]
                if (v - A4st) & 0xFFFFFFFF == w:
                    struct.pack_into(">I", ref, i, w)
        a, r = mem[B + o:B + o + l], ref[B + o:B + o + l]
        if a != r:
            bad = 1
            print("  DIFF", n, [(hex(o + i), a[i], r[i]) for i in range(l) if a[i] != r[i]][:12])
    pickle.dump(shots, open("/tmp/siege_nx.pkl", "wb"))
    return not miss and not bad


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
