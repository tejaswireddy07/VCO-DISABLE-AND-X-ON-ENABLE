#!/bin/bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RUN_DIR="$ROOT_DIR/logs/x_condition"

mkdir -p "$RUN_DIR"

iverilog -o "$RUN_DIR/x_condition.out" -DPRE_SYNTH_SIM \
    "$ROOT_DIR/testbench/task11_x_testbench.v" \
    -I "$ROOT_DIR/src/include" \
    -I "$ROOT_DIR/src/module" \
    -I "$ROOT_DIR/generated"

cd "$RUN_DIR"
vvp x_condition.out | tee simulation.log

echo "X-condition simulation completed."
