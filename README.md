# Tiny MAC-ReLU — 4-bit signed MAC + ReLU inference unit

A tiny AI inference building block designed with open-source EDA and hardened to GDS through Tiny Tapeout + LibreLane on SKY130A.

- **Top module**: `tt_um_wontufree_mac_relu`
- **Function**: `y = clamp(ReLU(acc), 0, 255)`, `acc <- sat12(acc + signed4(x) * signed4(w))`
- **Interface**: `ui_in = {w[3:0], x[3:0]}` (signed), `uio_in[0]=acc_en`, `uio_in[1]=clr`, `uo_out[7:0]=y`, `uio_out[0]=sat`, `uio_oe=8'h01`
- **Target**: 1x1 Tiny Tapeout tile, baseline clock 10 MHz (`CLOCK_PERIOD=100 ns`)
- **Docs**: [`docs/design-spec.md`](docs/design-spec.md) (Chinese: interface rationale, examples, verification results) · [`docs/info.md`](docs/info.md) (Tiny Tapeout datasheet)

## Why this interface?

The full reasoning is in [`docs/design-spec.md`](docs/design-spec.md). In short:

- Signed 4-bit x/w fits int4 inference and packs both operands into 8 input bits; signed arithmetic makes ReLU non-trivial.
- 12-bit saturating accumulator prevents wrap-around on multi-term dot products (max product 64; 8-bit would overflow after 2 terms).
- 8-bit output uses the full `uo_out` bus; the 1-bit `sat` flag on `uio_out[0]` distinguishes a true 255 from a clipped value.

## Repository layout

```
src/project.v              RTL
info.yaml                  Tiny Tapeout project metadata / pinout
src/config.json            LibreLane flow config (CLOCK_PERIOD=100 ns baseline)
scripts/golden_model.py    Python golden model + directed/random sequence
scripts/gen_vectors.py     generate test/stim.mem, test/exp.mem, vector_count.vh
scripts/run_local.sh       local: vectors -> RTL sim -> Yosys synth -> gate-level sim
sim/tb_selfcheck.v         self-checking Icarus Verilog testbench
test/test.py               cocotb test (used by GitHub Actions test.yaml)
test/tb.v                  cocotb wrapper testbench
docs/design-spec.md        full Chinese design rationale / verification record
docs/info.md               Tiny Tapeout datasheet
.github/workflows/         Tiny Tapeout GDS / test / docs / FPGA workflows
```

## Local verification

Local tools are installed under `~/Development/tools` (Icarus Verilog 12 built from source, Yosys via `yowasp-yosys`):

```bash
./scripts/run_local.sh
```

Baseline v0.1 local results:

- 2,118-cycle sequence (exhaustive 256 signed products, directed edge cases, 1,500 random cycles) -> **PASS, 0 mismatches**
- Gate-level netlist simulation -> **PASS, 0 mismatches**
- Yosys synthesis -> **276 cells, 12 flip-flops, no latches**

## Cloud GDS build (GitHub Actions)

The Tiny Tapeout workflows build the design with LibreLane on SKY130A:

- `gds` workflow: builds GDS + precheck + gate-level test + viewer
- `test` workflow: runs cocotb simulation
- `docs` workflow: builds datasheet

Push this repository to GitHub (public repo) and the workflows run automatically on push. See the Tiny Tapeout template docs for the workflow details.
