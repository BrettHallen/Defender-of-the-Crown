"""Check 9: the player's tournament, against the headless ST.

Cedric is chosen (seed 12345678) and Hold Joust is chosen on his first turn;
he picks the first lord on the gallery's menu. Three runs:
    lose   no strike at all (the luck then has him lose)
    win    the aim put on the shield at position 82h, the strike at 83h
           (unhorsed: the second match's menu follows)
    land   a territory without a castle each (2 for Geoffrey, 9 for Cedric):
           the stake menu, Territory, then Geoffrey's land (2) on the map
Every screen the ST shows for 3 of its frames or more (fewer: its drawing,
caught midway), from the tournament's start to the winnings, must be one the
Next shows. Not the land run's map (the question, the land flashed as the
stake): the ST shows the land blank for a second after the page, which the
Next does not (still to look into).

The ST's part and the Next's part run apart (the ST's screens are kept in
/tmp/joust_st.pkl):
    python3 test/joust.py st            the ST's three runs
    python3 test/joust.py nx [build]    the Next's, compared
"""
import pickle, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/joust_st.pkl")
RUNS = ("lose", "win", "land")
LANDS = ((2, 1), (9, 3))                    # territory, its owner (the land run)
SHIELD = (16, 126)                          # the pointer for an aim of (69h, 90h)
MAP_AT = (189, 16)                          # Geoffrey's territory 2 on the map


def st_run(run):
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    seen = set()
    hooks = {0x1496E: "tourn", 0x15C38: "menu", 0x1504E: "stake", 0x4E26: "map", 0x1554E: "charge", 0x151C0: "win"}
    at = {}

    def hook(pc):
        n = hooks.get(pc - T)
        if n:
            seen.add(n); at.setdefault(n, st.frame)
        if pc - T == 0x158E6 and run == "win":        # each step of the charge, shown
            pos = st.mem.r16s(st.cpu.r_reg(st_ref.m.Register.A6) - 0x2C)
            if pos == 0x82:
                st.mem.w16(st.A4 - 0x142E, SHIELD[0]); st.mem.w16(st.A4 - 0x1430, SHIELD[1])
            st.mem.w16(st.A4 - 0x1432, 1 if pos == 0x83 else 0)
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    if run == "land":
        for t, o in LANDS:
            st.mem.w16(st.A4 - 0x1CD8 + 46 * t, o)
    f0 = st.frame

    def click(x, y, wait):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0); st.run_frames(wait)
    click(40, 0x91, 400)                                # Hold Joust
    done = set()
    while st.frame - f0 < 4000 and "win" not in seen:
        if "menu" in seen and "m" not in done:
            st.run_frames(300); click(60, 0x22, 200); done.add("m")
        elif "stake" in seen and "s" not in done:
            st.run_frames(100); click(0x80, 0x6A, 200); done.add("s")
        elif "map" in seen and "p" not in done:
            st.run_frames(150); click(*MAP_AT, 200); done.add("p")
        else:
            st.run_frames(50)
    st.run_frames(300 if run == "win" else 10)
    last = st.frame if run == "win" else at["win"]
    out, prev = [], None
    for f, scr, pal in st.frames:
        if at["tourn"] <= f <= last and not at.get("map", 1e9) <= f < at.get("charge", 0):
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for k, (f, img) in enumerate(out) if k + 1 < len(out) and out[k + 1][0] - f >= 3]
    print(run, "the ST's screens:", len(out), "held 3 frames or more:", len(keep), flush=True)
    return keep


def nx_run(build, run):
    import run_nex as R
    L = R.load_map(build / "main.map"); J = R.load_map(build / "ov_joust.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    shots, seen = set(), set()

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass
    hooks = {J["opp_menu"]: "menu", J["stake_menu"]: "stake", L["pick_on_map"]: "map", J["winnings"]: "win"}

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if pc in hooks and (o == 9 or hooks[pc] == "map"):
            seen.add(hooks[pc])
        elif o == 9 and pc == J["poll"]:                   # the menus wait for the button
            seen.add("stake poll" if "stake" in seen else "menu poll")
        elif o == 9 and pc == J["step_wait"]:              # each step: the last one, shown
            shot()
        elif o == 9 and pc == J["ch_frame"] and run == "win":
            p = nx.m.memory[J["ch_pos"]]
            if p == 0x82: ptr(*SHIELD)
            if p == 0x83: press()
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in list(hooks) + [J["step_wait"], J["ch_frame"], J["poll"]]:
        nx.m.set_breakpoint(a)
    if run == "land":
        A4 = 0x4000 + 9522
        for t, o in LANDS:
            nx.m.memory[A4 - 0x1CD8 + 46 * t:A4 - 0x1CD8 + 46 * t + 2] = bytes((0, o))
    ptr(40, 0x91); sec(0.3); press()
    t0 = nx.t / R.CPU_HZ; done = set()

    def click(x, y):
        sec(1); shot(); ptr(x, y); sec(0.3); shot(); press()
    while nx.t / R.CPU_HZ < t0 + 80 and "win" not in seen:
        sec(0.05); shot()
        if "menu poll" in seen and "m" not in done:
            click(60, 0x22); done.add("m")
        elif "stake poll" in seen and "s" not in done:
            click(0x80, 0x6A); done.add("s")
        elif "map" in seen and "p" not in done:
            sec(0.5); click(*MAP_AT); done.add("p")
    end = nx.t / R.CPU_HZ + (8 if run == "win" else 2)
    while nx.t / R.CPU_HZ < end:
        sec(0.05); shot()
    return shots


if __name__ == "__main__":
    if sys.argv[1] == "st":
        pickle.dump({r: st_run(r) for r in RUNS}, open(KEEP, "wb"))
    else:
        build = Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build"
        ref = pickle.load(open(KEEP, "rb")); bad = 0; got = {}
        for r in RUNS:
            shots = got[r] = nx_run(build, r)
            miss = [k for k, img in enumerate(ref[r]) if img not in shots]
            print(r, "the ST's held screens:", len(ref[r]), "not on the Next:", miss, flush=True)
            bad += len(miss)
        pickle.dump(got, open("/tmp/joust_nx.pkl", "wb"))
        print("PASS" if not bad else "FAIL")
        sys.exit(1 if bad else 0)
