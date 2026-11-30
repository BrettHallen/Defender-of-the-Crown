"""Check 8: the other lords' turns, against the headless ST.

Cedric is chosen (seed 12345678), then End Turn is chosen on each of his
turns. At each of his month screens, the game's tables must be, byte for
byte, the ST's own: the territories, the lords, the ladies, the armies, the
garrisons, the turns, the lords' numbers, the hate, the month, the raid's.

The ST's part and the Next's part each take most of a minute, so they run
apart (the ST's tables are kept in /tmp/turns_st.pkl):
    python3 test/turns.py st [N]       the ST's N turns (7)
    python3 test/turns.py nx [build]   the Next's, compared
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/turns_st.pkl")
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "ladies": (-0x1532, 4 * 34),
          "armies": (-0x5C, 8 * 10), "garrisons": (-0x110, 19 * 10), "turns": (-0x108C, 16),
          "lord numbers": (-0x1D06, 14), "hate": (-0x149A, 7 * 14), "month": (-0x107A, 2), "raid": (-0x17C, 6)}


def st_part(n):
    import convert, st_ref
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    snaps = []

    def hook(pc):
        if pc == st_ref.TEXT + 0xE69C:
            snaps.append(bytes(st.mem.r_block(st.A4 - st.B, st.B)))
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    for k in range(n):
        st.set_mouse(40, 0xBE, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6); st.set_mouse(buttons=0)
        had = len(snaps)
        while len(snaps) == had and st.frame < 200000:
            st.run_frames(50)
        st.run_frames(250)                  # (the ST takes no click until its screen is up)
    pickle.dump((snaps, st.B, st.A4), open(KEEP, "wb"))
    print("the ST: %d turns" % len(snaps))


def nx_part(build):
    import run_nex as R
    snaps, B, A4st = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); M = R.load_map(build / "ov_month.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    A4 = 0x4000 + B
    hits = [0]

    def br(pc):
        if pc == M["month_screen"] and nx.m.memory[L["ovl_cur"]] == 3:
            hits[0] += 1
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br; nx.m.set_breakpoint(M["month_screen"])
    ok = True
    for k, ref in enumerate(snaps):
        ptr(40, 0xBE); sec(0.2); press()
        had = hits[0]
        nx.run(until=lambda: hits[0] > had, seconds=nx.t / R.CPU_HZ + 120)
        mem, ref = bytearray(nx.m.memory[A4 - B:A4]), bytearray(ref)
        bad = []
        for name, (o, n) in TABLES.items():
            for i in range(B + o, B + o + n - 3, 2):     # the ST's pointers, as A4's offsets
                v = struct.unpack_from(">I", ref, i)[0]
                if 0x20000 <= v < 0x40000 and (v - A4st) & 0xFFFFFFFF == struct.unpack_from(">I", mem, i)[0]:
                    struct.pack_into(">I", ref, i, struct.unpack_from(">I", mem, i)[0])
            if mem[B + o:B + o + n] != ref[B + o:B + o + n]:
                bad.append(name)
        print("turn %d: %s" % (k + 1, "the ST's" if not bad else "NOT the ST's: " + ", ".join(bad)))
        if bad:
            ok = False; break
        sec(2.5)
    print("PASS" if ok else "FAIL")
    return ok


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part(int(sys.argv[2]) if len(sys.argv) > 2 else 7)
    else:
        sys.exit(0 if nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build") else 1)
