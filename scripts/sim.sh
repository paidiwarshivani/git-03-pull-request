#!/usr/bin/env bash
# Run the register-file testbench with Icarus Verilog.
# Works in Git Bash when iverilog and vvp are on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
iverilog -g2012 -Wall -o build/sim.vvp rtl/regfile.v tb/tb_regfile.v
vvp build/sim.vvp
