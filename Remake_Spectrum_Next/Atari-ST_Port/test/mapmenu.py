"""Check 10: the map's own menu ($F1C8), against the headless ST.

Cedric is chosen (seed 12345678) and Hold Joust is chosen on his first turn.
On the gallery's menu he takes READ MAP, and on the map's menu: a territory's
page (Northumbria picked: no lord), a lord's page (Geoffrey's land picked),
a spy (the same; three pages, 5 pieces of gold), a territory clicked on the
map itself (his own home), then Continue, and back on the gallery's menu the
first lord, as in check 9's first run. Every screen the ST holds for 3 of its
frames or more, from the tournament's start to the winnings, must be one the
Next shows, and the player's treasure after it must be the ST's. (The ST
keeps and puts back the menu's place leaving out colour 0, so where the map
has colour 0, at its top edge, a few pixels of its scratch slot stay: up to
16 such pixels, at x 136-143, y 8-16, are let pass.)

    python3 test/mapmenu.py st            the ST's run (kept in /tmp/mapmenu_st.pkl)
    python3 test/mapmenu.py nx [build]    the Next's, compared
"""
import pickle, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678
DISK = HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st"
KEEP = Path("/tmp/mapmenu_st.pkl")
# at each wait for the button (a menu: "menu"; a territory on the map: "map"), the click
STEPS = [("menu", (60, 0x4B)),          # READ MAP
         ("menu", (0x40, 0x10)),        # a territory's page
         ("map", (189, 16)),            # territory 2, no lord
         ("menu", (0x40, 0x20)),        # a lord's page
         ("map", (158, 15)),            # territory 1, Geoffrey's
         ("menu", (0x40, 0x18)),        # a spy
         ("map", (158, 15)),
         ("menu", (164, 82)),           # territory 8 clicked on the map itself
         ("menu", (0x40, 0x28)),        # Continue
         ("menu", (60, 0x22))]          # the first lord
TREASURE = -0x1972 + 40 * 3 + 0x14      # Cedric's (lord 3)


def st_part():
    import convert, st_ref, run_nex as R
    st = st_ref.HeadlessST(convert.game_files(str(DISK)), SEED)
    st.run_frames(1100); st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, 240, 50); st.run_frames(1500)
    T = st_ref.TEXT
    waits, at = [], {}         # (the menus' own entries: $5F62 runs once a loop)
    hooks = {0x15C38: "menu", 0xF2AC: "menu", 0x4E26: "map", 0x1496E: "tourn", 0x151C0: "win"}

    def hook(pc):
        n = hooks.get(pc - T)
        if n in ("menu", "map"):
            waits.append(n)
        elif n:
            at.setdefault(n, st.frame)
    st._keep.append(hook); st.cpu.set_pc_changed_callback(hook)
    f0 = st.frame

    def click(x, y):
        st.set_mouse(x, y, 0); st.run_frames(10); st.set_mouse(buttons=1); st.run_frames(6)
        st.set_mouse(buttons=0)
    click(40, 0x91)                                     # Hold Joust
    k = 0
    while st.frame - f0 < 9000 and "win" not in at:
        if k < len(STEPS) and len(waits) > k:
            assert waits[k] == STEPS[k][0], (k, waits)
            st.run_frames(300 if k in (0, 9) else 150); click(*STEPS[k][1]); k += 1
        st.run_frames(20)
    out, prev = [], None
    for f, scr, pal in st.frames:
        if at["tourn"] <= f <= at["win"]:
            img = R.rgb(convert.st_pixels(scr), pal)
            if img != prev:
                out.append([f, img]); prev = img
    keep = [img for j, (f, img) in enumerate(out) if j + 1 < len(out) and out[j + 1][0] - f >= 3]
    gold = st.mem.r16s(st.A4 + TREASURE)
    print("the ST's screens:", len(out), "held 3 frames or more:", len(keep), "treasure", gold, "steps", k)
    pickle.dump((keep, gold), open(KEEP, "wb"))


def nx_part(build):
    import run_nex as R
    keep, gold = pickle.load(open(KEEP, "rb"))
    L = R.load_map(build / "main.map"); J = R.load_map(build / "ov_joust.map"); MP = R.load_map(build / "ov_map.map")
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
    sec(10); press(); sec(4); ptr(240, 50); sec(0.5); press(); sec(3)
    shots, waits, seen = set(), [], set()

    def shot():
        try:
            shots.add(nx.screen())
        except AssertionError:
            pass

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if (o == 9 and pc == J["poll"]) or (o == 4 and pc == MP["poll"]):
            waits.append("menu")
        elif pc == L["pick_on_map"]:
            waits.append("map")
        elif o == 9 and pc == J["winnings"]:
            seen.add("win")
        elif (o == 9 and pc == J["step_wait"]) or (o == 4 and pc == L["text_centred"]):
            shot()                                      # (each step; a face before its name)
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (J["poll"], MP["poll"], L["pick_on_map"], J["winnings"], J["step_wait"], L["text_centred"]):
        nx.m.set_breakpoint(a)
    ptr(40, 0x91); sec(0.3); press()
    t0 = nx.t / R.CPU_HZ; k = 0
    while nx.t / R.CPU_HZ < t0 + 200 and "win" not in seen:
        sec(0.05); shot()
        if k < len(STEPS) and len(waits) > k:
            assert waits[k] == STEPS[k][0], (k, waits)
            sec(1); shot(); move(*STEPS[k][1]); sec(0.2); shot(); press(); k += 1
    sec(1)
    got = nx.m.memory[0x4000 + 9522 + TREASURE] << 8 | nx.m.memory[0x4000 + 9522 + TREASURE + 1]
    def leak_only(a):                                   # differs only by the ST's scratch pixels
        for b in shots:
            d = [i // 3 for i in range(0, len(a), 3) if a[i:i + 3] != b[i:i + 3]]
            if len(d) <= 16 and all(136 <= p % 320 <= 143 and 8 <= p // 320 <= 16 for p in d):
                return True
        return False
    miss = [j for j, img in enumerate(keep) if img not in shots and not leak_only(img)]
    print("steps", k, "the ST's held screens:", len(keep), "not on the Next:", miss)
    print("treasure", got, "the ST's", gold)
    pickle.dump(shots, open("/tmp/mapmenu_nx.pkl", "wb"))
    return not miss and got == gold


if __name__ == "__main__":
    if sys.argv[1] == "st":
        st_part()
    else:
        ok = nx_part(Path(sys.argv[2]) if len(sys.argv) > 2 else HERE.parent / "build")
        print("PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)
