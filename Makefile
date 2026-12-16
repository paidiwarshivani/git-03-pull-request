# Simulate the register file with Icarus Verilog.
# Git Bash on Windows: use  bash scripts/sim.sh  if make is not installed.

IVERILOG ?= iverilog
VVP      ?= vvp
SRC      := rtl/regfile.v tb/tb_regfile.v
OUT      := build/sim.vvp

.PHONY: sim clean

sim: $(OUT)
	$(VVP) $(OUT)

$(OUT): $(SRC)
	mkdir -p build
	$(IVERILOG) -g2012 -Wall -o $(OUT) $(SRC)

clean:
	rm -rf build
