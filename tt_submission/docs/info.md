<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This is a tiny 4-bit signed **multiply-accumulate (MAC) + ReLU** unit for neural-network inference building blocks.

- `ui_in[3:0]` is a signed 4-bit activation `x` (two's complement, -8..7)
- `ui_in[7:4]` is a signed 4-bit weight `w` (two's complement, -8..7)
- `uio_in[0]` = `acc_en`: accumulate `x * w` on the rising edge of `clk`
- `uio_in[1]` = `clr`: synchronous clear of the accumulator (priority over `acc_en`)
- `uo_out[7:0]` = `y = clamp(ReLU(acc), 0, 255)`
- `uio_out[0]` = `sat`: 1 when `acc > 255` and `y` is clipped to 255

The internal accumulator is 12-bit signed and saturates at -2048/+2047 to avoid wrap-around errors. To compute a dot product, pulse `clr` high for one cycle, then present each `(x_i, w_i)` pair with `acc_en=1` for one cycle. The result appears on `uo_out` and updates after each clock edge.

Example: clear, then feed `x=4, w=2` (ui_in = `8'h24`) and `x=2, w=3` (ui_in = `8'h32`) with `acc_en=1`; the accumulator becomes 8 then 14, so `uo_out=14` and `sat=0`. Feeding `x=-8, w=-8` four times gives 256, which is clipped to `uo_out=255` with `sat=1`.

## How to test

The repository includes a Python golden model (`scripts/golden_model.py`), deterministic vector generator (`scripts/gen_vectors.py`), a self-checking Icarus Verilog testbench (`sim/tb_selfcheck.v`), and a cocotb test (`test/test.py`). Run `./scripts/run_local.sh` for the local regression: it checks all 256 signed 4x4 products, multi-cycle dot products, ReLU edges, accumulator saturation (+2047/-2048), output clipping at 255/256, clear priority, reset, and 1,500 constrained-random cycles against the golden model. The same sequence is run by the cocotb test in GitHub Actions.

## External hardware

None required. A clock and reset source (from the Tiny Tapeout demo board / carrier) are needed to operate the design.
