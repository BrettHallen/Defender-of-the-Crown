"""Check 11: Seek Conquest, against the headless ST.

Cedric is chosen (seed 12345678), his army given 20 soldiers on both
machines (Transfer Men isn't in yet), and Seek Conquest is chosen on his
first turn. On the campaign's menu: See Robin (his help), Read Map (then Continue on
the map's menu), then Move Army and Gwynedd (open, next to his home) on the
map: the vassals fought, the land taken, and the turn over. Every screen the
ST holds for 3 of its frames or more, from the order to the next month's
screen, must be one the Next shows; and at the next month's screen (after the
other lords' turns), the game's tables must be the ST's, byte for byte.

    python3 test/conquest.py st            the ST's run (kept in /tmp/conquest_st.pkl)
    python3 test/conquest.py nx [build]    the Next's, compared
"""
import pickle, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/conquest_st.pkl")
STEPS = [("menu", (0x40, 0x23)),        # See Robin
         ("menu", (0x40, 0x1B)),        # Read Map
         ("menu", (0x40, 0x28)),        # (the map's menu) Continue
         ("menu", (0x40, 0x0B)),        # Move Army
         ("map", (140, 66))]            # Gwynedd
ARMY = -0x52 + 3 * 10 + 4                # Cedric's army's soldiers: 20 (poked)
TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "armies": (-0x5C, 8 * 10),
          "garrisons": (-0x110, 19 * 10), "hate": (-0x149A, 7 * 14), "Robin": (-0x1CA, 4), "month": (-0x107A, 2)}


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    waits, screens = [], []
    hooks = {0x2F62: "menu", 0xF2AC: "menu", 0x4E26: "map"}

    def hook(pc):
        n = hooks.get(pc - T)
        if n:
            waits.append(n)
        elif pc - T == 0xE69C:
            screens.append(st.frame)
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    f0 = st.frame
    st.mem.w16(st.A4 + ARMY, 20)

    def click(x, y):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
    click(40, 0x97)                                     # Seek Conquest
    k = 0
    while st.frame - f0 < 20000 and not screens:
        if k < len(STEPS) and len(waits) > k:
            assert waits[k] == STEPS[k][0], (k, waits)
            st.run_frames(150); click(*STEPS[k][1]); k += 1
        st.run_frames(20)
    mem = bytes(st.mem.r_block(st.A4 - st.B, st.B))
    out, prev = [], None
    for f, scr, pal in st.frames:
        if f0 <= f <= screens[0]:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    print("steps", k, "the ST's screens:", len(out), "held 3 frames or more:", len(keep))
    pickle.dump((keep, mem, st.B, st.A4), open(KEEP, "wb"))


def nx_part(build):
    import run_nex as R
    keep, ref, B, A4st = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); C = R.load_map(build / "ov_conq.map")
    MP = R.load_map(build / "ov_map.map"); M = R.load_map(build / "ov_month.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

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
        sec(0.1)
    shots, waits, screens, robin = set(), [], [0], []

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if (o == 1 and pc == C["poll"]) or (o == 4 and pc == MP["poll"]):
            waits.append("menu")
            if len(waits) == 2:                         # the campaign's menu again, after Robin:
                robin.append(nx.m.memory[L["ym_playing"]])   # his tune stopped (not the ST's)
        elif pc == L["pick_on_map"]:
            waits.append("map")
        elif o == 3 and pc == M["month_screen"]:
            screens[0] += 1
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (C["poll"], MP["poll"], L["pick_on_map"], M["month_screen"]):
        nx.m.set_breakpoint(a)
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    first = screens[0]
    nx.m.memory[0x4000 + B + ARMY:0x4000 + B + ARMY + 2] = bytes((0, 20))
    move(40, 0x97); sec(0.2); shot(); press()
    t0 = nx.t / R.CPU_HZ; k = 0
    while nx.t / R.CPU_HZ < t0 + 240 and screens[0] == first:
        sec(0.05); shot()
        if k < len(STEPS) and len(waits) > k:
            assert waits[k] == STEPS[k][0], (k, waits)
            sec(1); shot(); move(*STEPS[k][1]); sec(0.2); shot(); press(); k += 1
    sec(3); shot()
    miss = [j for j, img in enumerate(keep) if img not in shots]
    print("steps", k, "the ST's held screens:", len(keep), "not on the Next:", miss,
          "Robin's tune stopped after his page" if robin == [0] else "ROBIN'S TUNE STILL PLAYING")
    if robin != [0]:
        miss.append("Robin's tune")
    A4 = 0x4000 + B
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
    pickle.dump(shots, open("/tmp/conquest_nx.pkl", "wb"))
    return not miss and not bad


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
