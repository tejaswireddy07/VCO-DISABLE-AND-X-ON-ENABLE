#!/bin/bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RUN_DIR="$ROOT_DIR/logs/delay"

mkdir -p "$RUN_DIR"

iverilog -o "$RUN_DIR/delay.out" -DPRE_SYNTH_SIM \
    "$ROOT_DIR/testbench/task11_delay_testbench.v" \
    -I "$ROOT_DIR/src/include" \
    -I "$ROOT_DIR/src/module" \
    -I "$ROOT_DIR/generated"

cd "$RUN_DIR"
vvp delay.out | tee simulation.log

echo "Delay-interruption simulation completed."
