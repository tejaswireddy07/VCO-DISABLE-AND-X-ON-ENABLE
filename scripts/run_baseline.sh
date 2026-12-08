#!/bin/bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RUN_DIR="$ROOT_DIR/logs/baseline"

mkdir -p "$RUN_DIR"

iverilog -o "$RUN_DIR/baseline.out" -DPRE_SYNTH_SIM \
    "$ROOT_DIR/testbench/baseline_testbench.v" \
    -I "$ROOT_DIR/src/include" \
    -I "$ROOT_DIR/src/module" \
    -I "$ROOT_DIR/generated"

cd "$RUN_DIR"
vvp baseline.out | tee simulation.log

echo "Baseline simulation completed."
