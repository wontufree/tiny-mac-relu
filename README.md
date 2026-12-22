# Tiny MAC-ReLU — 4-bit signed MAC + ReLU inference unit

A tiny AI inference building block designed with open-source EDA and hardened to GDS through Tiny Tapeout + LibreLane on SKY130A.

- **Top module**: `tt_um_wontufree_mac_relu`
- **Function**: `y = clamp(ReLU(acc), 0, 255)`, `acc <- sat12(acc + signed4(x) * signed4(w))`
- **Interface**: `ui_in = {w[3:0], x[3:0]}` (signed), `uio_in[0]=acc_en`, `uio_in[1]=clr`, `uo_out[7:0]=y`, `uio_out[0]=sat`, `uio_oe=8'h01`
- **Target**: 1x1 Tiny Tapeout tile, **final clock 50 MHz** (`CLOCK_PERIOD=20 ns`)
- **Docs**: [`docs/design-spec.md`](docs/design-spec.md) (Chinese: interface rationale, examples, verification results, optimization record) · [`docs/info.md`](docs/info.md) (Tiny Tapeout datasheet)

## Why this interface?

The full reasoning is in [`docs/design-spec.md`](docs/design-spec.md). In short:

- Signed 4-bit x/w fits int4 inference and packs both operands into 8 input bits; signed arithmetic makes ReLU non-trivial.
- 12-bit saturating accumulator prevents wrap-around on multi-term dot products (max product 64; 8-bit would overflow after 2 terms).
- 8-bit output uses the full `uo_out` bus; the 1-bit `sat` flag on `uio_out[0]` distinguishes a true 255 from a clipped value.

## Repository layout

```
src/project.v              RTL
info.yaml                  Tiny Tapeout project metadata / pinout (clock_hz = 50 MHz)
src/config.json            LibreLane flow config (CLOCK_PERIOD=20 ns final)
scripts/golden_model.py    Python golden model + directed/random sequence
scripts/gen_vectors.py     generate test/stim.mem, test/exp.mem, vector_count.vh
scripts/run_local.sh       local: vectors -> RTL sim -> Yosys synth -> gate-level sim
sim/tb_selfcheck.v         self-checking Icarus Verilog testbench
test/test.py               cocotb test (used by GitHub Actions test.yaml and gl_test)
test/tb.v                  cocotb wrapper testbench
docs/design-spec.md        full Chinese design rationale / verification / optimization record
docs/info.md               Tiny Tapeout datasheet
docs/results/              final metrics, precheck report, gate-level results, GDS render
.github/workflows/         Tiny Tapeout GDS / test / docs / FPGA workflows
```

## Verification

### Local (v0.2 final RTL)

Local tools are installed under `~/Development/tools` (Icarus Verilog 12 built from source, Yosys 0.72 via `yowasp-yosys`, cocotb 2.1):

```bash
./scripts/run_local.sh
```

- 2,118-cycle sequence (exhaustive 256 signed products, directed edge cases, 1,500 constrained-random cycles): **PASS, 0 mismatches** (RTL)
- Gate-level netlist simulation (Yosys netlist + `simcells.v`): **PASS, 0 mismatches**
- cocotb `test/test.py`: **PASS, 2,118 vectors**
- Yosys synthesis: **276 generic cells, 12 flip-flops, no latches**

### GitHub Actions / cloud (Tiny Tapeout SKY130A)

Repository: <https://github.com/wontufree/tiny-mac-relu>
Final GDS workflow run (50 MHz): <https://github.com/wontufree/tiny-mac-relu/actions/runs/51032506303>
Artifacts branch: `artifacts` (auto-updated after each `gds` run by the `publish` job; contains GDS/OAS, gate-level netlist, LEF/SPEF, GDS logs, precheck reports, gate-level test results, render PNG).

Final 50 MHz results:

| Check | Result |
|---|---|
| Precheck (19 checks: Magic DRC, KLayout FEOL/BEOL/offgrid, pin/boundary/layer, Verilog syntax, ...) | 19/19 pass |
| Gate-level cocotb test (2,118 vectors, SKY130 netlist) | PASS, 0 failures |
| Magic DRC / LVS / illegal overlap | 0 errors |
| Setup / hold violations | 0 / 0 |
| Setup worst slack @ 50 MHz | **+3.964 ns** |
| Hold worst slack | +0.182 ns |
| Standard cells / area | **503 cells / 2984.11 um^2** |
| Core / die area | 16493.3 / 17954.7 um^2 (161.0 x 111.52 um, 1x1 tile) |
| Utilization / routed wirelength | 18.09% / 5231 um |
| Power (flow estimate, nominal 1.8 V, 50 MHz) | 0.2254 mW |

Optimization record (only clock constraint changed, full regression each time):

| Metric | 10 MHz (100 ns) | 25 MHz (40 ns) | 50 MHz (20 ns, final) |
|---|---:|---:|---:|
| Setup worst slack | +67.964 ns | +19.964 ns | +3.964 ns |
| Hold worst slack | +0.182 ns | +0.182 ns | +0.182 ns |
| Standard cells / area | 503 / 2984.11 um^2 | 503 / 2984.11 um^2 | 503 / 2984.11 um^2 |
| Routed wirelength | 5231 um | 5231 um | 5231 um |
| Power estimate | 0.0451 mW | 0.1127 mW | 0.2254 mW |
| Precheck / gate-level test | pass (run #4) | pass | pass (run #6) |

Known limitation: 33 slow-corner max-slew warnings remain (0 in fast/typical corners); all signoff checks, timing and DRC/LVS pass.

## Fetching artifacts

```bash
git fetch origin artifacts:refs/remotes/origin/artifacts
git archive origin/artifacts | tar -x -C /tmp/tt_artifacts
```
