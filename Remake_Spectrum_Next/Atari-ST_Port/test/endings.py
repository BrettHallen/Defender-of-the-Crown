"""Check 20: the endings, against the headless ST.

Cedric chosen (seed 12345678); at the start of his first turn ($AD58), on both machines:
    won     the three Norman castles (11, 13, 15) his
    lost    his home (8) Norman lord 4's
then End Turn; or
    fall    nothing changed: End Turn until a lord takes his home castle (the eighth turn
            with this seed: his lands the winner's, $2AF6), and the game ends. At the end of his turn the game is over ($52F2): won ($13DE0: NCASTLE,
tune 7, four pages, CROWNING and its crown, until the button), or lost ($13C94: SCASTLE
with its pieces, tune 6, two pages, then the choice of character again). Every screen the
ST holds for 3 of its frames or more, from the ending to the choice of character (lost) or
70 seconds on (won: its last screen stays), must be one the Next shows (colour cycling
allowed, as in check 17; in the lost ending, SCASTLE's lightning's frames meeting the pages at
other moments, as its place in check 17).

    python3 test/endings.py st PLAN          the ST's (kept in /tmp/endings_st_PLAN.pkl)
    python3 test/endings.py nx [build] PLAN  the Next's, compared
"""
import pickle, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
END_TURN = (40, 0xBE)
WON_FRAMES = 3500                           # (50 Hz: 70 s)


def setup(plan, w16):
    if plan == "fall":
        return
    if plan == "won":
        for t in (11, 13, 15):
            w16(-0x1CD8 + 46 * t, 3)
    else:
        w16(-0x1CD8 + 46 * 8, 4)


def st_part(plan):
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    T = st_ref.TEXT
    at = {}

    def hook(pc):
        o = pc - T
        if o == 0xAD58 and "turn" not in at:
            setup(plan, lambda a, v: st.mem.w16(st.A4 + a, v)); at["turn"] = st.frame
        elif o in (0x13DE0, 0x13C94) and "end" not in at:
            at["end"] = st.frame
        elif o == 0x1004C and "end" in at and "choose" not in at:
            at["choose"] = st.frame
        elif o == 0xE69C:
            menus.append(st.frame)
    menus = []
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    st_ref.click(st, 240, 50)
    while "turn" not in at and st.frame < 9000:
        st.run_frames(5)
    st.run_frames(1400)
    turns = 0
    while "end" not in at and turns < 10:
        st.set_mouse(*END_TURN, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0); turns += 1
        n = len(menus)
        while "end" not in at and len(menus) == n and st.frame < 200000:
            st.run_frames(20)
        st.run_frames(250)
    assert "end" in at, "no ending on the ST"
    stop = at["end"] + WON_FRAMES
    while st.frame < stop and "choose" not in at:
        st.run_frames(20)
    last = at.get("choose", stop)
    out, prev = [], None
    for f, scr, pal in st.frames:
        if at["end"] <= f <= last:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    held = [out[j + 1][0] - f for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    if out and "choose" not in at:                       # (won: its last screen, up to the end)
        keep.append(out[-1][1]); held.append(last - out[-1][0])
    print(plan, "after %d turns," % turns, "the ST's ending: its screens:", len(out), "held 3 frames or more:", len(keep),
          "the choice again" if "choose" in at else "")
    pickle.dump((keep, held, turns), open("/tmp/endings_st_%s.pkl" % plan, "wb"))


def nx_part(build, plan):
    import run_nex as R
    import numpy as np
    keep, held, turns = pickle.load(open("/tmp/endings_st_%s.pkl" % plan, "rb"))
    L = R.load_map(build / "main.map"); M = R.load_map(build / "ov_month.map")
    RD = R.load_map(build / "ov_raid.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)
    A4 = 0x4000 + 9522
    shots, ev = set(), []

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def w16(a, v):
        nx.m.memory[A4 + a], nx.m.memory[A4 + a + 1] = (v >> 8) & 255, v & 255

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if o == 101 and pc == RD["o_offer"] and "turn" not in ev:
            setup(plan, w16); ev.append("turn")
        elif o == 3 and pc == M["menu_poll"] and "turn" in ev:
            ev.append("menu")
        elif o == 3 and pc == M["month_screen"]:
            ev.append("month")
        elif pc in (L["ending_won"], L["ending_lost"]) and "end" not in ev:
            ev.append("end")
        elif pc == L["choose_character"] and "end" in ev:
            ev.append("choose")
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (RD["o_offer"], M["menu_poll"], M["month_screen"], L["ending_won"], L["ending_lost"], L["choose_character"]):
        nx.m.set_breakpoint(a)

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press()
    while "menu" not in ev and nx.t / R.CPU_HZ < 60:
        sec(0.05)
    for k in range(turns):
        sec(0.5); ptr(*END_TURN); sec(0.2); press()
        ev[:] = [e for e in ev if e != "month"]
        t0 = nx.t / R.CPU_HZ
        while "end" not in ev and "month" not in ev and nx.t / R.CPU_HZ < t0 + 60:
            sec(0.05)
        if "end" in ev:
            break
        sec(2.5)
    assert "end" in ev and k + 1 == turns, "20. no ending on the Next after %d turns (the ST's: %d)" % (k + 1, turns)
    t1 = nx.t / R.CPU_HZ
    while "choose" not in ev and nx.t / R.CPU_HZ < t1 + WON_FRAMES / 50:
        sec(0.02); shot()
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
    # (the lost ending: SCASTLE's lightning (the catapult's animation, $39D2, A4 - 140Ch set)
    # drawn every 11th blank, 50 Hz here, 60 on the Next: its frames fall with the pages at
    # other moments. A screen differing from one of the Next's only in its place, (0, 3Ah)
    # 43h x 2Ch, counts)
    if plan in ("lost", "fall"):
        box = np.ones((200, 320), bool)
        box[0x3A:0x66, 0:0x43] = False
        box = box.reshape(-1)
        boxed = [j for j in miss if ((nx24 != to24(keep[j])) & box).sum(axis=1).min() == 0]
        miss = [j for j in miss if j not in boxed]
        print("the lightning's frames at other moments:", len(boxed))
    pickle.dump(shots, open("/tmp/endings_nx.pkl", "wb"))
    print("the ST's held screens:", len(keep), "not on the Next:", [(j, held[j]) for j in miss][:30],
          "the choice again" if "choose" in ev else "")
    if not miss:
        print("20. the ending (%s, after %d turns): every screen the ST holds (%d) shown" % (plan, turns, len(keep)))
    return not miss


if __name__ == "__main__":
    plan = sys.argv[3] if len(sys.argv) > 3 else "won"
    if sys.argv[1] == "st":
        st_part(plan)
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build", plan)
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
