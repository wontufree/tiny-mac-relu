#!/usr/bin/env python3
"""Golden reference model and test-sequence generator for tt_um_wontufree_mac_relu.

This is the single source of truth for the arithmetic behavior. Both the local
Icarus Verilog testbench (via gen_vectors.py) and the cocotb test (test/test.py)
compare the RTL against this model.
"""

from __future__ import annotations

import random
from dataclasses import dataclass

ACC_MIN = -2048
ACC_MAX = 2047
Y_MAX = 255
DEFAULT_SEED = 20261222


def sext4(value: int) -> int:
    """Interpret a 4-bit two's-complement value as signed (-8..7)."""
    value &= 0xF
    return value - 16 if value & 0x8 else value


def clamp_acc(value: int) -> int:
    return max(ACC_MIN, min(ACC_MAX, value))


def relu_output(acc: int) -> tuple[int, int]:
    """Return (y, sat) for an accumulator value."""
    if acc <= 0:
        return 0, 0
    if acc > Y_MAX:
        return Y_MAX, 1
    return acc, 0


@dataclass
class MacReluModel:
    acc: int = 0

    def step(self, rst_n: int, clr: int, acc_en: int, ui_in: int) -> tuple[int, int]:
        """Advance one rising clock edge and return (y, sat)."""
        x = sext4(ui_in)
        w = sext4((ui_in >> 4) & 0xF)
        if not rst_n:
            self.acc = 0
        elif clr:
            self.acc = 0
        elif acc_en:
            self.acc = clamp_acc(self.acc + x * w)
        return relu_output(self.acc)


def pack_ui(x: int, w: int) -> int:
    """Pack signed 4-bit x and w into ui_in[7:0] = {w, x}."""
    return ((w & 0xF) << 4) | (x & 0xF)


def build_sequence(seed: int = DEFAULT_SEED, random_cycles: int = 1500) -> list[tuple[int, int, int, int]]:
    """Build directed + constrained-random cycle vectors.

    Each vector is (rst_n, clr, acc_en, ui_in).
    """
    seq: list[tuple[int, int, int, int]] = []

    def cycle(rst_n=1, clr=0, acc_en=0, x=0, w=0):
        seq.append((rst_n, clr, acc_en, pack_ui(x, w)))

    # --- 1. Reset -----------------------------------------------------------
    cycle(rst_n=0, acc_en=1, x=7, w=7)
    cycle(rst_n=0, acc_en=1, x=-8, w=-8)
    cycle(rst_n=1)

    # --- 2. Basic single MAC and hold --------------------------------------
    cycle(clr=1)
    cycle(acc_en=1, x=4, w=2)       # 8
    cycle(acc_en=0, x=7, w=7)       # hold -> 8
    cycle(acc_en=1, x=2, w=3)       # 14
    cycle(acc_en=0)                 # hold -> 14

    # --- 3. Clear has priority over accumulate -----------------------------
    cycle(clr=1, acc_en=1, x=5, w=5)  # stays 0
    cycle(acc_en=1, x=3, w=3)         # 9
    cycle(clr=1, acc_en=0)            # 0

    # --- 4. Exhaustive 4-bit signed products (16 x 16) ---------------------
    for w in range(-8, 8):
        for x in range(-8, 8):
            cycle(clr=1)
            cycle(acc_en=1, x=x, w=w)

    # --- 5. Multi-MAC neuron examples --------------------------------------
    cycle(clr=1)
    cycle(acc_en=1, x=4, w=2)    # 8
    cycle(acc_en=1, x=2, w=3)    # 14
    cycle(acc_en=1, x=-8, w=-8)  # 14 + 64 = 78

    cycle(clr=1)
    cycle(acc_en=1, x=-8, w=7)   # -56
    cycle(acc_en=1, x=1, w=1)    # -55 -> ReLU 0
    cycle(acc_en=0)

    # --- 6. ReLU boundary: 0, 1, 255, 256 ----------------------------------
    cycle(clr=1)
    cycle(acc_en=1, x=1, w=1)    # 1
    cycle(clr=1)
    cycle(acc_en=1, x=-8, w=-8)  # 64
    cycle(acc_en=1, x=-8, w=-8)  # 128
    cycle(acc_en=1, x=-8, w=-8)  # 192
    cycle(acc_en=1, x=-8, w=-8)  # 256 -> 255, sat=1
    cycle(acc_en=0)

    # --- 7. Accumulator positive saturation at +2047 -----------------------
    cycle(clr=1)
    for _ in range(32):
        cycle(acc_en=1, x=-8, w=-8)  # 32 * 64 = 2048 -> 2047
    cycle(acc_en=1, x=-8, w=-8)      # stays 2047
    cycle(acc_en=0)

    # --- 8. Accumulator negative saturation at -2048 -----------------------
    cycle(clr=1)
    for _ in range(37):
        cycle(acc_en=1, x=-8, w=7)   # 37 * -56 = -2072 -> -2048
    cycle(acc_en=1, x=-8, w=7)       # stays -2048
    cycle(acc_en=0)

    # --- 9. Reset clears a saturated accumulator ---------------------------
    cycle(acc_en=1, x=-8, w=-8)
    cycle(rst_n=0, clr=0, acc_en=1, x=1, w=1)
    cycle(rst_n=1)
    cycle(acc_en=1, x=2, w=2)        # 4

    # --- 10. Constrained-random regression ---------------------------------
    rng = random.Random(seed)
    for _ in range(random_cycles):
        # Keep reset rare, clear occasional, accumulate roughly 60% of cycles.
        r = rng.random()
        rst_n = 0 if r < 0.02 else 1
        clr = 1 if 0.02 <= r < 0.12 else 0
        acc_en = 1 if rng.random() < 0.6 else 0
        # Bias toward extreme operands so saturation paths are exercised too.
        if rng.random() < 0.25:
            x = rng.choice([-8, -7, -1, 0, 1, 7])
            w = rng.choice([-8, -7, -1, 0, 1, 7])
        else:
            x = rng.randint(-8, 7)
            w = rng.randint(-8, 7)
        cycle(rst_n=rst_n, clr=clr, acc_en=acc_en, x=x, w=w)

    return seq


def run_sequence(seq: list[tuple[int, int, int, int]]) -> tuple[list[int], list[int]]:
    """Simulate the golden model. Returns (stim_words, exp_words).

    stim: 11-bit word = {rst_n, clr, acc_en, ui_in[7:0]}
    exp :  9-bit word = {sat, y[7:0]}
    """
    model = MacReluModel()
    stim: list[int] = []
    exp: list[int] = []
    for rst_n, clr, acc_en, ui_in in seq:
        y, sat = model.step(rst_n, clr, acc_en, ui_in)
        stim.append(((rst_n & 1) << 10) | ((clr & 1) << 9) | ((acc_en & 1) << 8) | (ui_in & 0xFF))
        exp.append(((sat & 1) << 8) | (y & 0xFF))
    return stim, exp


if __name__ == "__main__":
    seq = build_sequence()
    stim, exp = run_sequence(seq)
    print(f"vectors={len(seq)} seed={DEFAULT_SEED} final_acc={MacReluModel().acc}")
    print(f"stim[0]={stim[0]:03x} exp[0]={exp[0]:03x} last_exp={exp[-1]:03x}")
