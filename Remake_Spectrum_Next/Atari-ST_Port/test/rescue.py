"""Check 17: the rescue of a lady, against the headless ST.

Cedric is chosen (seed 12345678). At the start of his first turn ($AD58), on
both machines, lady 2 (of lord 1) is made held at Norfolk's castle (13), as a
Norman lord's raid leaves her ($D4E4). Then the plan:
    no      the question's second line: not; her ransom, she home
    out     the first line, the raid, driven out of the courtyard: her ransom
    in      the first line, through the courtyard, caught inside: the ransom, hers
    own     she's his own wife (as $56F6 would make her): the first line, through
            both fights, she's back
    other   he has lady 3 for a wife: the third line (Robin), through both fights,
            she's back to lord 1, and lord 1's thanks
    wed     the first line, through both fights, the love scene, she his
Every screen the ST holds for 3 of its frames or more, from the turn's start to
the next month's screen, must be one the Next shows; and at that screen the
game's tables (the ladies and A4 - 178h too) must be the ST's, byte for byte.

    python3 test/rescue.py st [x] PLAN      the ST's run (kept in /tmp/rescue_st_PLAN.pkl)
    python3 test/rescue.py nx [build] PLAN  the Next's, compared
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/rescue_st.pkl")
DEBUG = 0
LINES = {"no": 2, "out": 1, "in": 1, "own": 1, "other": 3, "wed": 1}
LINE_AT = lambda n: (0xA0, 0x5B + 0x0C * (n - 1) + 6)
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "armies": (-0x5C, 8 * 10),
          "garrisons": (-0x110, 19 * 10), "hate": (-0x149A, 7 * 14), "month": (-0x107A, 2),
          "raid": (-0x188, 14), "held": (-0x17A, 4), "Robin": (-0x1CA, 4), "ladies": (-0x1536, 4 * 34)}


def setup(w16):
    """lady 2 held at Norfolk's castle (13), and the plan's own changes (w16(A4 offset, word))"""
    w16(-0x1530 + 34 * 2, 13)
    w16(-0x178, 2)
    if PLAN == "own":                                    # $56F6(2, 3, 2) from lord 1
        w16(-0x1972 + 40 * 1 + 4, -1); w16(-0x1972 + 40 * 3 + 4, 2)
        w16(-0x1532 + 34 * 2, 3); w16(-0x152E + 34 * 2, 2)
    elif PLAN == "other":                                # $56F6(3, 3, 2) from lord 2
        w16(-0x1972 + 40 * 2 + 4, -1); w16(-0x1972 + 40 * 3 + 4, 3)
        w16(-0x1532 + 34 * 3, 3); w16(-0x1530 + 34 * 3, 8); w16(-0x152E + 34 * 3, 2)
    if PLAN in ("own", "other", "wed"):                  # (a better swordsman: his blows the harder)
        w16(-0x1972 + 3 * 40 + 0x10, 12)


PLAN = "out"


def plan(k):
    """the pointer's x and the buttons for pass k of the fights"""
    if PLAN == "in":
        return 300, 1 if k % 3 == 0 else 0
    if PLAN in ("own", "other", "wed"):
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
    T = st_ref.TEXT
    ev, k, log = [], [0], []

    def hook(pc):
        o = pc - T
        if o == 0xAD58 and not ev:
            setup(lambda a, v: st.mem.w16(st.A4 + a, v & 0xFFFF)); ev.append("turn")
        elif o == 0xAC8C:
            ev.append("ask")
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

    def click(x, y):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
    st_ref.click(st, 240, 50)
    while not ev and st.frame < 9000:
        st.run_frames(1)
    f0 = st.frame
    seen, month = 0, 0
    anim = set()                                        # the frames with A4 - 140Ch set (the catapult's
    while st.frame - f0 < 30000 and not month:          # animation drawn, $39D2)
        st.run_frames(1)
        if st.rw(-0x140C):
            anim.add(st.frame)
        for n in ev[seen:]:
            if n == "ask":
                st.run_frames(100); click(*LINE_AT(LINES[PLAN]))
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
    boxed = [f in anim for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("the ST's screens:", len(out), "held 3 frames or more:", len(keep), "the fight's passes:", k[0] + 1)
    pickle.dump((keep, mem, st.B, st.A4, held, boxed), open(KEEP, "wb"))
    if DEBUG:
        pickle.dump(log, open("/tmp/rescue_st_log.pkl", "wb"))


def nx_part(build):
    import run_nex as R
    keep, ref, B, A4st, held, boxed = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); M = R.load_map(build / "ov_month.map")
    st16 = lambda a, v: nx.m.memory.__setitem__(slice(0x4000 + B + a, 0x4000 + B + a + 2), bytes(((v >> 8) & 255, v & 255)))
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
        if o == 101 and pc == RD["o_offer"] and not ev:
            setup(st16); ev.append("turn")
        elif o == 101 and pc == RD["offer_q"]:
            ev.append("ask")
        elif o == 101 and pc in (RD["f1_show"], RD["g2_show"]):     # a pass's input, as the ST's
            if DEBUG:
                w = lambda a: struct.unpack_from("<h", bytes(nx.m.memory[a:a + 2]))[0]
                v = RD["f_vars"]
                log.append((k[0] + 1, w(v), nx.m.memory[v + 8], nx.m.memory[v + 16], w(v + 24), struct.unpack_from(">h", bytes(nx.m.memory[0x4000 + B - 0x188:0x4000 + B - 0x186]))[0], w(RD["f_gstr"])))
            k[0] += 1; x, b = plan(k[0]); ptr(min(x, 304), 100)
            if b:
                press(0.04, "ENTER" if b == 1 else "SPACE")
            shot()
        elif pc in TRACE:
            TRACE[pc].append((round(nx.t / R.CPU_HZ, 2), nx.m.memory[0x4000 + B - 0x140C + 1], nx.m.memory[L["page_up"]]))
        elif o == 3 and pc == M["month_screen"]:
            ev.append("month")
        elif DEBUG and o == 101 and pc == RD["f1_steps"] and k[0] < 4:
            print("  steps: pass", k[0], "f_b", nx.m.memory[RD["f_b"]], "body", nx.m.memory[RD["f_vars"] + 8], "keys", nx.keys, "t", nx.t, "release", nx.release_at)
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    import os
    TRACE = {L[n]: [] for n in os.environ.get("RESCUE_TRACE", "").split(",") if n}
    for a in TRACE:
        nx.m.set_breakpoint(a)
    for a in (RD["o_offer"], RD["offer_q"], RD["f1_show"], RD["g2_show"], M["month_screen"]) + ((RD["f1_steps"],) if DEBUG else ()):
        nx.m.set_breakpoint(a)
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press()
    while not ev:
        sec(0.02)
    t0 = nx.t / R.CPU_HZ
    seen, month = 0, 0
    while nx.t / R.CPU_HZ < t0 + 400 and not month:
        sec(0.02); shot()
        for n in ev[seen:]:
            if n == "ask":
                hold(1.7); move(*LINE_AT(LINES[PLAN])); hold(0.2); press()
            elif n == "month":
                month = 1
        seen = len(ev)
    hold(3)
    # (colour cycling: the torches', a castle's: a phase falling differently, the ST's blanks at
    # 50 Hz here, the Next's at 60. Two of the ST's screens one after the other differing in 64
    # pixels or fewer, or in up to 4000 whose colours are the same few (8 at most, one more on
    # one side allowed: two of the cycle's colours can be the same) on both sides, name those
    # colours cycled; a screen differing from one of the Next's in up to 4000
    # pixels, all of them cycled colours on both, counts as shown)
    import numpy as np
    to24 = lambda img: np.frombuffer(img, np.uint8).reshape(-1, 3).astype(np.uint32) @ np.array([65536, 256, 1], np.uint32)

    def perm(x, y):
        src, dst = set(x.tolist()), set(y.tolist())
        return len(src ^ dst) <= 1 and len(src | dst) <= 8

    cyc = set()
    for a, b in zip(keep, keep[1:]):
        x, y = to24(a), to24(b)
        d = x != y
        if 0 < d.sum() <= 64 or (0 < d.sum() <= 4000 and perm(x[d], y[d])):
            cyc |= set(x[d].tolist()) | set(y[d].tolist())
    nx24 = np.stack([to24(sh) for sh in shots]) if shots else None

    def near(img):
        a = to24(img)
        d = nx24 != a
        n = d.sum(axis=1)
        for k in np.nonzero(n <= 4000)[0]:
            m = d[k]
            if set(a[m].tolist()) <= cyc and set(nx24[k][m].tolist()) <= cyc:
                return True
        return False
    # (the catapult's animation ($39D2, A4 - 140Ch set: after a castle's scene, until the next
    # month's events) draws from the slot that held CATPULT2; the ST frees its slots after the
    # rescue, and another picture read into that slot is drawn from: a block of it in the corner.
    # The Next draws CATPULT2's frames there still: a screen with it set may differ from one of
    # the Next's inside the animation's place, (0, 3Ah) 43h x 2Ch)
    box = np.ones((200, 320), bool)
    box[0x3A:0x66, 0:0x43] = False
    box = box.reshape(-1)

    def in_box(img):
        a = to24(img)
        return bool(((nx24 != a) & box).sum(axis=1).min() == 0)
    miss = [j for j, img in enumerate(keep) if img not in shots and not near(img) and not (boxed[j] and in_box(img))]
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
    pickle.dump(shots, open("/tmp/rescue_nx.pkl", "wb"))
    for a, t in TRACE.items():
        print("  trace", [n for n in L if L[n] == a][:1], len(t), t if len(t) < 40 else (t[:6], t[-6:]))
    if DEBUG:
        pickle.dump(log, open("/tmp/rescue_nx_log.pkl", "wb"))
    return not miss and not bad


if __name__ == "__main__":
    if len(sys.argv) > 3:
        PLAN = sys.argv[3]
        KEEP = Path("/tmp/rescue_st_%s.pkl" % PLAN)
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
