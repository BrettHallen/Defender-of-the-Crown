"""Check 18: the pointer put on each menu's first line (ptr_menu, ptr_terr; not the ST's: with
no mouse it saves moving the pointer there with the keys). On the Next's model alone, ptr_auto
set again (the model clears it for the other checks, to stay as the ST).

Cedric chosen (seed 12345678); only Enter pressed, the pointer never moved by the check, except
to choose Seek Conquest:
  - the orders: the pointer on Hold Joust, the first line, lit;
  - Seek Conquest: on its menu's first line, Move Army, lit;
  - Move Army: on the map, the pointer on his army's territory (here his home: his army's there);
  - and a lady held at Norfolk's castle at his turn's start (as check 17): the question's
    first line, rescue her, lit.
Transfer Men chosen with the pointer on its line: its panel on Soldiers (not the arrow's
line, nor Knights), and still there after two transfers.
Buy Army chosen with the pointer on its line (inside the menu that comes up): the pointer on
Soldiers, and still there after two purchases.
Then with a mouse: moved a little once Cedric is chosen (mouse_on set), the orders' menu must
leave the pointer where it was, as the ST's.

    python3 test/pointer.py [build]
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678


def run(build, lady, mouse=False, buy=False, transfer=False):
    import run_nex as R
    L = R.load_map(build / "main.map")
    M, C, RD = (R.load_map(build / f"ov_{n}.map") for n in ("month", "conq", "raid"))
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    nx.m.memory[L["ptr_auto"]] = 1
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    B = L["A4"] - 0x4000 if "A4" in L else None
    ev = []

    def st16(a, v):
        o = 0x4000 + 9522 + a
        nx.m.memory[o], nx.m.memory[o + 1] = (v >> 8) & 255, v & 255

    def br(pc):
        o = nx.m.memory[L["ovl_cur"]]
        if o == 3 and pc == M["menu_poll"]:
            ev.append("menu")
        elif o == 101 and pc == RD["o_offer"] and "turn" not in ev:
            st16(-0x52 + 3 * 10 + 4, 20)                 # (his army 20 soldiers, as check 11)
            if lady:
                st16(-0x1530 + 34 * 2, 13); st16(-0x178, 2)
            ev.append("turn")
        elif o == 101 and pc == RD["oq_poll"]:
            ev.append("ask")
        elif o == 1 and pc == C["pl_loop"]:
            ev.append("conq")
        elif o == 3 and pc == M["pm_terr"]:
            ev.append("map")
        nx.m.step_over_breakpoint(); return True
    nx.on_break = br
    for a in (M["menu_poll"], RD["o_offer"], RD["oq_poll"], C["pl_loop"], M["pm_terr"]):
        nx.m.set_breakpoint(a)
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

    def press():
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * R.CPU_HZ)

    def wait(name, s=60):
        t0 = nx.t / R.CPU_HZ
        while name not in ev and nx.t / R.CPU_HZ < t0 + s:
            sec(0.05)
        assert name in ev, f"18. no {name}"
        ev.remove(name)
        sec(0.5)
    ptr = lambda: (nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8, nx.m.memory[L["ptr_y"]])
    sec(22); press(); sec(4)
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = 240, 0, 50
    sec(0.5); press()
    out = []
    if mouse:                                            # (the mouse moved: 8 counts right, 6 up)
        sec(0.5)
        x0, y0 = ptr()
        nx.mouse[0] += 8; nx.mouse[1] += 6
        wait("menu")
        x, y = ptr()
        assert (x, y) == (x0 + 8, y0 - 6), f"18. with a mouse, the orders: the pointer at {x, y}, the mouse's {x0 + 8, y0 - 6}"
        assert not (0x0C <= x <= 0x4F and 0x8E <= y <= 0xC0), "18. with a mouse: the pointer on the menu anyway"
        out.append(f"with a mouse, the orders: the pointer left at ({x:X}h, {y:X}h)")
        return out
    if lady:
        wait("ask")
        x, y = ptr()
        assert 0x5F <= x <= 0xD9 and 0x5B <= y < 0x5B + 0x0C, f"18. the lady's question: the pointer at {x, y}"
        assert nx.m.memory[RD["oq_lit"]], "18. the lady's question: its first line not lit"
        out.append(f"the lady's question: the pointer at ({x:X}h, {y:X}h), rescue her lit")
        return out
    wait("menu")
    x, y = ptr()
    if buy:                                              # Buy Army (its line under the pointer):
        nx.m.memory[L["ptr_y"]] = 0xAB                   # its menu on Soldiers (not where the order
        sec(0.3); press()                                # was), and there after each purchase
        for n in range(3):
            wait("menu")
            x, y = ptr()
            assert 6 <= x <= 0x55 and 0x98 <= y < 0xA1, f"18. Buy Army ({n}): the pointer at {x, y}"
            if n < 2:
                press()
        out.append(f"Buy Army: the pointer on Soldiers ({x:X}h, {y:X}h), and there after two purchases")
        return out
    assert 0x0C <= x <= 0x4F and 0x8E <= y < 0x97, f"18. the orders: the pointer at {x, y}"
    assert nx.m.memory[M["or_lit"]], "18. the orders: Hold Joust not lit"
    out.append(f"the orders: the pointer at ({x:X}h, {y:X}h), Hold Joust lit")
    nx.m.memory[L["ptr_y"]] = 0x9A                       # Seek Conquest (the check's own move)
    sec(0.3); press()
    wait("conq")
    x, y = ptr()
    assert 0x18 <= x <= 0x7E and 0x08 <= y < 0x10, f"18. Seek Conquest's menu: the pointer at {x, y}"
    assert nx.m.memory[C["pl_lit"]], "18. Seek Conquest's menu: Move Army not lit"
    out.append(f"Seek Conquest: the pointer at ({x:X}h, {y:X}h), Move Army lit")
    if transfer:                                         # Transfer Men: its panel on Soldiers (the
        nx.m.memory[L["ptr_y"]] = 0x13                   # arrow's line above), there after each
        sec(0.3); press()                                # transfer
        for n in range(3):
            wait("conq")
            x, y = ptr()
            assert 0x1D <= x <= 0x7E and 0x10 <= y < 0x18, f"18. Transfer Men ({n}): the pointer at {x, y}"
            if n < 2:
                press()
        out[-1:] = [out[-1], f"Transfer Men: the pointer on Soldiers ({x:X}h, {y:X}h), and there after two transfers"]
        return out
    press()
    wait("map")
    x, y = ptr()
    h = 8                                                # Cedric's home and army: territory 8
    o = 0x4000 + 9522 - 0x1CD8 + 46 * h
    tx = nx.m.memory[o + 0x14] << 8 | nx.m.memory[o + 0x15]
    ty = nx.m.memory[o + 0x16] << 8 | nx.m.memory[o + 0x17]
    assert (x, y) == (tx + 2, ty + 2), f"18. Move Army's map: the pointer at {x, y}, his territory's spot {tx + 2, ty + 2}"
    out.append(f"Move Army: the pointer on his army's territory ({x:X}h, {y:X}h)")
    return out


def main(build):
    out = run(build, False) + run(build, True) + run(build, False, True) + run(build, False, buy=True) + run(build, False, transfer=True)
    print("18. the pointer on menus' first lines:", "; ".join(out))
    return True


if __name__ == "__main__":
    print("PASS" if main(Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "build") else "FAIL")
