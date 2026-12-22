# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

from __future__ import annotations

import sys
from pathlib import Path

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, RisingEdge, Timer

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

from golden_model import MacReluModel, build_sequence  # noqa: E402


@cocotb.test()
async def test_mac_relu_vectors(dut):
    """Run the full directed + constrained-random vector sequence from the golden model."""
    dut._log.info("Start tt_um_wontufree_mac_relu test")

    clock = Clock(dut.clk, 100, unit="ns")  # 10 MHz target clock
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.rst_n.value = 0
    dut.ui_in.value = 0
    dut.uio_in.value = 0

    # Give the gate-level netlist two clean reset edges before starting the
    # vector sequence (avoids a time-0 clock/input race that can leave FFs X).
    await ClockCycles(dut.clk, 2)

    model = MacReluModel()
    seq = build_sequence()
    dut._log.info(f"Running {len(seq)} cycles from golden sequence")

    for idx, (rst_n, clr, acc_en, ui_in) in enumerate(seq):
        dut.rst_n.value = rst_n
        dut.uio_in.value = ((clr & 1) << 1) | (acc_en & 1)
        dut.ui_in.value = ui_in

        await RisingEdge(dut.clk)
        await Timer(40, unit="ns")  # allow gate-level unit delays to settle

        exp_y, exp_sat = model.step(rst_n, clr, acc_en, ui_in)
        got_y = int(dut.uo_out.value)
        got_uio_out = int(dut.uio_out.value)
        got_sat = got_uio_out & 1
        got_oe = int(dut.uio_oe.value)

        assert got_oe == 1, f"vec {idx}: uio_oe={got_oe:#04x}, expected 0x01"
        assert (got_uio_out & 0xFE) == 0, f"vec {idx}: uio_out[7:1] not zero: {got_uio_out:#04x}"
        assert got_y == exp_y, (
            f"vec {idx}: y mismatch: got {got_y}, expected {exp_y} "
            f"(rst_n={rst_n}, clr={clr}, acc_en={acc_en}, ui_in={ui_in:#04x})"
        )
        assert got_sat == exp_sat, (
            f"vec {idx}: sat mismatch: got {got_sat}, expected {exp_sat} "
            f"(rst_n={rst_n}, clr={clr}, acc_en={acc_en}, ui_in={ui_in:#04x})"
        )

    dut._log.info(f"PASS: {len(seq)} vectors matched the golden model")
