#!/bin/bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RUN_DIR="$ROOT_DIR/logs/disable"

mkdir -p "$RUN_DIR"

iverilog -o "$RUN_DIR/disable.out" -DPRE_SYNTH_SIM \
    "$ROOT_DIR/testbench/task11_disable_testbench.v" \
    -I "$ROOT_DIR/src/include" \
    -I "$ROOT_DIR/src/module" \
    -I "$ROOT_DIR/generated"

cd "$RUN_DIR"
vvp disable.out | tee simulation.log

echo "VCO-disable simulation completed."
