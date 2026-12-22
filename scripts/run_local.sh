#!/bin/zsh
# Local regression for tt_um_wontufree_mac_relu:
#   1) generate deterministic vectors from the Python golden model
#   2) RTL simulation with Icarus Verilog (self-checking testbench)
#   3) Yosys synthesis + cell statistics
#   4) gate-level simulation of the synthesized netlist with Yosys simcells
# Tool paths can be overridden with IVERILOG_DIR / YOSYS_BIN.

set -euo pipefail
cd "$(dirname "$0")/.."

TOOLS_DIR="${TOOLS_DIR:-$HOME/Development/tools}"
IVERILOG="${IVERILOG:-$TOOLS_DIR/iverilog/bin/iverilog}"
VVP="${VVP:-$TOOLS_DIR/iverilog/bin/vvp}"
YOSYS="${YOSYS:-$TOOLS_DIR/eda-venv/bin/yowasp-yosys}"
SIMCELLS="${SIMCELLS:-$TOOLS_DIR/eda-venv/lib/python3.12/site-packages/yowasp_yosys/share/simcells.v}"

mkdir -p build

echo "[1/4] Generate golden vectors"
python3.12 scripts/gen_vectors.py

echo "[2/4] RTL simulation (Icarus Verilog)"
"$IVERILOG" -g2012 -Wall -I test -o build/sim_rtl src/project.v sim/tb_selfcheck.v
"$VVP" build/sim_rtl | tee build/rtl_sim.log | tail -3
grep -q "^PASS:" build/rtl_sim.log

echo "[3/4] Synthesis (Yosys)"
"$YOSYS" -p "read_verilog src/project.v; hierarchy -check -top tt_um_wontufree_mac_relu; proc; opt; check; synth -top tt_um_wontufree_mac_relu; tee -o build/synth_stat.txt stat; write_verilog -noattr build/synth_netlist.v" > build/synth.log 2>&1
tail -22 build/synth_stat.txt

echo "[4/4] Gate-level simulation (Yosys netlist + simcells.v)"
"$IVERILOG" -g2012 -I test -o build/sim_gl build/synth_netlist.v "$SIMCELLS" sim/tb_selfcheck.v
"$VVP" build/sim_gl | tee build/gl_sim.log | tail -3
grep -q "^PASS:" build/gl_sim.log

echo "ALL LOCAL CHECKS PASSED"
