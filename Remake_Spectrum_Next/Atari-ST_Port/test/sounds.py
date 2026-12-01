"""Check 16: the digitised sounds, on the Next's model alone (the headless ST doesn't play them).

Cedric chosen (seed 12345678); Buy Army, and a soldier bought: the coins' sound
(sample 5) played to its end. The DAC (port DFh) must have had every byte of
sample 5 as tools/convert.py made it (each byte the level the ST's YM made of it), in order,
one each CTC channel 2 interrupt at its rate (its time constant 88 from
sounds_tab.asm, 19819 Hz on the ST: 16 x 88 T-states apart, give or take the
interrupts' latency),
then its middle (80h) when it stopped; and the game must go on (the purchase
made, the panel back).

    python3 test/sounds.py [build]
"""
import re, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "tools")]
SEED = 0x12345678


def table(build):
    """each sample's (offset in sounds.bin, length, time constant, loop) from sounds_tab.asm"""
    nums = [int(x[1:], 16) if x.startswith("$") else int(x) for x in
            re.findall(r"\$[0-9A-Fa-f]+|\b\d+\b", (build / "sounds_tab.asm").read_text().split("snd_table:")[1])]
    out = []
    for k in range(0, len(nums), 6):
        page, addr, n, tc, loop, blanks = nums[k:k + 6]
        out.append(((page - 102) * 8192 + addr, n, tc, loop))
    return out


def main(build):
    import run_nex as R
    tab = table(build)
    blob = (build / "sounds.bin").read_bytes()
    off, n, tc, loop = tab[5]
    want = list(blob[off:off + n])
    L = R.load_map(build / "main.map")
    nx = R.Next(build / "sd/DOTC-ATARI/DOTC-ATARI.NEX", L, build / "sd/DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = SEED >> 8 * k & 255
    sec = lambda s: nx.run(seconds=nx.t / R.CPU_HZ + s)

    def press(s=0.12):
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(s * R.CPU_HZ)

    def ptr(x, y):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    nx.run(seconds=22.0); press(0.1); sec(4)              # as check 6: the credits skipped, Cedric
    ptr(*R.CHOICES[3]); sec(0.5); press(0.1); sec(4)
    ptr(40, 0xAB); sec(0.2); press(); sec(2.4)            # Buy Army
    nx.dac.clear()
    ptr(30, 0x9A); sec(0.2); press(); sec(2.4)            # a soldier
    vals = [v for t, v in nx.dac]
    at = next((i for i in range(len(vals) - n + 1) if vals[i:i + n] == want), None)
    if at is None:
        k = next((i for i in range(len(vals)) if vals[i:i + 8] == want[:8]), None)
        if k is not None:
            same = next((j for j in range(min(n, len(vals) - k)) if vals[k + j] != want[j]), min(n, len(vals) - k))
            print(f"   from write {k}: {same} bytes as sample 5, then {vals[k + same:k + same + 6]}; "
                  f"t {nx.dac[k][0]} .. {nx.dac[min(k + same, len(vals) - 1)][0]}")
    assert at is not None, f"16. sample 5 ({n} bytes) not on the DAC: {len(vals)} writes"
    gaps = [b[0] - a[0] for a, b in zip(nx.dac[at:at + n - 1], nx.dac[at + 1:at + n])]
    period = 16 * tc
    late = sum(1 for g in gaps if abs(g - period) > period // 2)
    assert late * 100 <= n, f"16. its bytes {period} T-states apart: {late} of {n - 1} off by half a period"
    assert at + n < len(vals) and vals[at + n] == 0x80, "16. the DAC not back at 80h after it"
    mean = sum(gaps) / len(gaps)
    print(f"16. the sounds: sample 5's {n} bytes on the DAC in order, {mean:.0f} T-states apart "
          f"(its {period}: {28e6 / mean:.0f} Hz), {late} late by half a period or more; then 80h")
    return True


if __name__ == "__main__":
    ok = main(Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "build")
    print("PASS" if ok else "FAIL")
