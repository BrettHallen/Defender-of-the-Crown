"""Check 14: Restart Game, against the headless ST.

Cedric is chosen (seed 12345678); on his first turn Restart Game, and the
question's second line (the orders again); then Restart Game again and its
first line: the game over, a new one from the choice of character. Every
screen the ST holds for 3 of its frames or more, from the order to the choice
of character, must be one the Next shows; and the game's state (A4 - 132Ah,
- 132Ch) must be the ST's after each answer.

    python3 test/restart.py st            the ST's run (kept in /tmp/restart_st.pkl)
    python3 test/restart.py nx [build]    the Next's, compared
"""
import pickle, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/restart_st.pkl")
RESTART, NO, YES = (40, 0xB5), (0x90, 0x76), (0x90, 0x6B)
STEPS = [RESTART, NO, RESTART, YES]


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    f0, state = st.frame, []
    for k, (x, y) in enumerate(STEPS):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0); st.run_frames(250)
        if k % 2:
            state.append((st.rw(-0x132A), st.rw(-0x132C)))
    st.run_frames(800)
    out, prev = [], None
    for f, scr, pal in st.frames:
        if f >= f0:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("the ST's screens:", len(out), "held 3 frames or more:", len(keep), "its state after each answer:", state)
    pickle.dump((keep, state, st.B), open(KEEP, "wb"))


def nx_part(build):
    import run_nex as R
    keep, state_st, B = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)
    shots = set()

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def hold(s):
        for _ in range(int(s / 0.02)):
            sec(0.02); shot()

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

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
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    A4 = 0x4000 + B
    word = lambda o: (nx.m.memory[A4 + o] << 8 | nx.m.memory[A4 + o + 1]) - (65536 if nx.m.memory[A4 + o] & 128 else 0)
    state = []
    for k, (x, y) in enumerate(STEPS):
        move(x, y); hold(0.2); press(); hold(4)
        if k % 2:
            state.append((word(-0x132A), word(-0x132C)))
    hold(12)
    miss = [j for j, img in enumerate(keep) if img not in shots]
    print("the ST's held screens:", len(keep), "not on the Next:", miss, "the state:", state, "the ST's:", state_st)
    return not miss and state == state_st


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
