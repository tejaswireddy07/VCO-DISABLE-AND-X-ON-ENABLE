# VCO Disable and X on Enable

**VCO Disable and X on Enable: Pre-synthesis Simulation, Clock Behaviour Analysis and Verification**

## 1. Introduction

A Voltage-Controlled Oscillator (VCO) is an important component of a Phase-Locked Loop (PLL) that generates a clock signal.

This experiment studies the behaviour of the VCO when its enable signal (`ENb_VCO`) is disabled and when it receives an unknown (`X`) value.

The simulation observes the clock (`CLK`), processor state, processor output (`RV_TO_DAC`) and DAC output (`OUT`) during these conditions.

Pre-synthesis simulation is performed using Icarus Verilog and GTKWave to analyse the clock behaviour.

The results are compared with theoretical predictions to understand clock stoppage, state retention, clock restart and unknown clock conditions.

## 2. Objectives

1. To understand the working principle of the VCO in the VSDBabySoC design.
2. To analyse clock behaviour when `ENb_VCO` is LOW.
3. To study the effect of an unknown (`X`) value on `ENb_VCO`.
4. To observe changes in `CLK`, processor state, `RV_TO_DAC` and DAC output.
5. To verify the expected behaviour using pre-synthesis simulation.
6. To compare theoretical predictions with actual simulation results.
7. To verify clock recovery after the X-condition interval.
8. To investigate the effect of changing `ENb_VCO` while a half-period delay is pending.

## 3. Tools and Technologies Used

| Tool / Technology | Purpose |
|---|---|
| Ubuntu (WSL) | Linux simulation environment |
| Icarus Verilog | Verilog compilation and simulation |
| VVP | Running compiled simulations |
| GTKWave | Viewing and analysing waveforms |
| Verilog HDL | RTL design and testbench development |
| TL-Verilog | RISC-V processor design |
| VSDBabySoC | System-on-Chip simulation environment |
| GitHub | Source code management and documentation |

## 4. Hand-Drawn Block Diagram and Predictions

### 4.1 Block Diagram

The hand-drawn block diagram illustrates the PLL, VCO, RISC-V processor and DAC connections, along with the important signals involved in the experiment.

The original hand-drawn diagram is available in the `handwritten/` folder.

### 4.2 Predicted Waveforms

The hand-drawn timing diagrams represent the expected behaviour of the clock and related signals during VCO disable and unknown enable conditions.

The predicted waveforms are available in the `handwritten/` folder.

### 4.3 Handwritten Predictions and Calculations

The handwritten calculations and theoretical analysis are included in the `handwritten/` folder.

### 4.4 Step 4 Analysis

The handwritten answers for the additional clock and VCO behaviour questions are included in the `handwritten/` folder.

## 5. Source Code

The complete RTL, TL-Verilog, generated Verilog, header files, testbenches and simulation scripts are included in this repository.

### 5.1 RTL and TL-Verilog Source Files

| Source File | Purpose |
|---|---|
| `src/module/avsdpll.v` | PLL and VCO behavioural model |
| `src/module/avsddac.v` | DAC module |
| `src/module/vsdbabysoc.v` | Top-level VSDBabySoC module |
| `src/module/clk_gate.v` | Clock-gating module |
| `src/module/rvmyth.tlv` | TL-Verilog source code of the RISC-V processor |

### 5.2 Header Files

| Source File | Purpose |
|---|---|
| `src/include/sandpiper.vh` | SandPiper support definitions |
| `src/include/sp_verilog.vh` | Verilog support definitions |
| `src/include/sp_default.vh` | Default configuration definitions |
| `src/include/sandpiper_gen.vh` | Generated SandPiper support definitions |

### 5.3 Generated Verilog Files

| Source File | Purpose |
|---|---|
| `generated/rvmyth.v` | Generated Verilog implementation of the RISC-V processor |
| `generated/rvmyth_gen.v` | Generated Verilog support code |

### 5.4 Testbench Files

| Testbench | Purpose |
|---|---|
| `testbench/baseline_testbench.v` | Baseline pre-synthesis simulation |
| `testbench/task11_testbench.v` | Combined VCO disable, restart and X-condition experiment |
| `testbench/task11_disable_testbench.v` | VCO disable and restart experiment |
| `testbench/task11_x_testbench.v` | X-condition and recovery experiment |
| `testbench/task11_delay_testbench.v` | Delay-interruption experiment |

### 5.5 Simulation Scripts

| Script | Purpose |
|---|---|
| `scripts/run_baseline.sh` | Runs baseline simulation |
| `scripts/run_disable.sh` | Runs VCO disable simulation |
| `scripts/run_x_condition.sh` | Runs X-condition simulation |
| `scripts/run_delay_test.sh` | Runs delay-interruption simulation |

All simulations use Icarus Verilog for compilation and VVP for execution. GTKWave is used to inspect the generated VCD waveforms.

## 6. Simulation Inputs and Methodology

### 6.1 Baseline Simulation

The original VSDBabySoC pre-synthesis simulation is executed using:

```bash
cd ~/VSDBabySoC
make pre_synth_sim
```

The simulation generates the baseline VCD waveform.

### 6.2 VCO Disable Experiment

The testbench initially sets `ENb_VCO` LOW and then enables the VCO.

The main stimulus is:

```verilog
REF = 0;
VCO_IN = 0;
ENb_VCO = 0;

fork
    forever #100 REF = ~REF;
    forever #(83.33/2) VCO_IN = ~VCO_IN;

    begin
        #1 ENb_VCO = 1;
        #2000 ENb_VCO = 0;
        #2000 ENb_VCO = 1;
        #1000 $finish;
    end
join
```

**Expected operation:**

- `ENb_VCO = 1`: Normal clock generation.
- `ENb_VCO = 0`: VCO is disabled for 2 µs.
- `ENb_VCO = 1`: Clock generation resumes.

Run the simulation:

```bash
cd ~/TASK-11-VCO-DISABLE-X
./scripts/run_disable.sh
```

### 6.3 X-Condition and Recovery Experiment

The X-condition testbench drives `ENb_VCO` to an unknown value for 1 µs and then restores it to logic HIGH.

The stimulus is:

```verilog
REF = 0;
VCO_IN = 0;
ENb_VCO = 0;

fork
    forever #100 REF = ~REF;
    forever #(83.33/2) VCO_IN = ~VCO_IN;

    begin
        #1 ENb_VCO = 1;
        #2000 ENb_VCO = 0;
        #2000 ENb_VCO = 1;
        #2000 ENb_VCO = 1'bx;
        #1000 ENb_VCO = 1;
        #1000 $finish;
    end
join
```

**Expected operation:**

- `ENb_VCO = 1`: Normal clock generation.
- `ENb_VCO = 0`: Clock stops.
- `ENb_VCO = 1`: Clock restarts.
- `ENb_VCO = X`: Clock becomes unknown.
- `ENb_VCO = 1` again: Recovery is tested.

Run the simulation:

```bash
cd ~/TASK-11-VCO-DISABLE-X
./scripts/run_x_condition.sh
```

### 6.4 Register x17 Monitoring

To observe processor state during the X-condition interval, a temporary simulation debug signal is added to monitor register x17.

```verilog
wire [31:0] debug_x17;
assign debug_x17 = CPU_Xreg_value_a5[17];
```

This signal is used only for simulation observation. It does not change the functional processor logic.
The debug wire is added to `generated/rvmyth.v` for simulation observation only. It does not modify the processor's functional logic.
The waveform is used to check whether the monitored register retains its observed value during the X-condition interval and how it behaves after clock recovery.

### 6.5 Delay-Interruption Experiment

The PLL behavioural model contains the following clock-generation statement:

```verilog
#(period / 2.0);
```

This delay occurs inside the `always @(CLK or ENb_VCO)` block.

If `ENb_VCO` changes while this delay is pending, the already executing procedural process is not automatically cancelled.

The delay-interruption testbench changes `ENb_VCO` to LOW during the pending half-period delay.

The experiment investigates whether a pending clock assignment occurs before the clock settles LOW.

Run the experiment using:

```bash
cd ~/TASK-11-VCO-DISABLE-X
./scripts/run_delay_test.sh
```

The generated VCD waveform is inspected in GTKWave to analyse the exact transition sequence.

## 7. Reference Clock and Reset Timing

### 7.1 Baseline Reference Clock

The baseline testbench toggles the reference clock approximately every 141.665 ns.

Therefore:

- REF half-period = 141.665 ns.
- REF period = 283.33 ns.
- REF frequency ≈ 3.53 MHz.

The PLL calculates the clock period using:

```verilog
period = refpd / 8.0;
```

Therefore:

```text
CLK period = 283.33 / 8
           ≈ 35.416 ns
```

### 7.2 Custom Experiment Reference Clock

The custom experiment testbenches use:

```verilog
forever #100 REF = ~REF;
```

Therefore:

- REF half-period = 100 ns.
- REF period = 200 ns.
- REF frequency = 5 MHz.

The expected clock period after the reference period is established is:

```text
CLK period = 200 / 8
           = 25 ns
```

Therefore:

```text
CLK frequency = 40 MHz
```

The difference between the baseline and custom clock periods occurs because their reference clock periods are different.

### 7.3 Reset Sequence

The testbench applies reset using:

```verilog
reset = 0;

#20 reset = 1;
#100 reset = 0;
```

Reset sequence:

| Time | Reset |
|---|---|
| 0–20 ns | LOW |
| 20–120 ns | HIGH |
| After 120 ns | LOW |

Reset is active HIGH for 100 ns.

## 8. Simulation Outputs and Observations

### 8.1 Baseline Simulation

The baseline pre-synthesis simulation shows normal VSDBabySoC operation.

**Observations:**

- `ENb_VCO` remains HIGH.
- `CLK` continuously toggles.
- `REF` continuously toggles.
- The processor executes instructions.
- `RV_TO_DAC[9:0]` changes during processor execution.
- `OUT` changes according to the DAC input.

The baseline waveform is available in `screenshots/`.

The original VCD and simulation log are available in `logs/baseline/`.

### 8.2 VCO Disable Experiment

In this experiment, `ENb_VCO` is driven LOW for 2 µs.

**Waveform observations:**

| Approximate Time Interval | ENb_VCO | CLK | Observation |
|---|---|---|---|
| 0–2 µs | 1 | Toggles | Normal operation |
| 2–4 µs | 0 | LOW | Clock stops |
| 4–5 µs | 1 | Toggles | Clock restarts |

Additional observations:

- REF continues toggling during the clock stop.
- `RV_TO_DAC[9:0]` retains its observed value during the clock-stop interval.
- DAC output remains unchanged while its input remains unchanged.

The full waveform and combined disable/restart waveform are available in `screenshots/`.

The VCD and simulation log are available in `logs/disable/`.

### 8.3 X-Condition Experiment

In this experiment, `ENb_VCO` is driven to `1'bx` for 1 µs.

**Waveform observations:**

| Approximate Time Interval | ENb_VCO | CLK | Observation |
|---|---|---|---|
| 0–2 µs | 1 | Toggles | Normal operation |
| 2–4 µs | 0 | LOW | Clock stops |
| 4–6 µs | 1 | Toggles | Clock restarts |
| 6–7 µs | X | X | Unknown clock condition |
| 7–8 µs | 1 | Toggles | Clock recovery |

Additional observations:

- REF continues toggling.
- CLK becomes X when `ENb_VCO` becomes X.
- The monitored processor output retains its last visible value in the observed waveform.
- Processor behaviour cannot be considered reliable while the clock is unknown.
- When `ENb_VCO` returns HIGH, the waveform shows clock recovery.

The combined X-condition waveform and recovery waveform are available in `screenshots/`.

The VCD and simulation log are available in `logs/x_condition/`.

### 8.4 Register x17 Waveform

The temporary `debug_x17` signal is used to monitor register x17.

The waveform shows the observed register value during the X-condition interval and its behaviour after clock recovery.

This is evidence for the monitored register only; it does not establish that every processor register retains its value.

The register monitoring waveform is available in `screenshots/`.

### 8.5 Delay-Interruption Experiment

The delay-interruption experiment investigates what happens when `ENb_VCO` changes to LOW while the PLL is waiting inside the half-period delay.

**Waveform observations:**

- Initially, CLK is HIGH and `ENb_VCO` is HIGH.
- `ENb_VCO` changes to LOW at approximately 170 ns.
- CLK remains HIGH briefly after the enable signal becomes LOW.
- At approximately 176 ns, CLK makes one final transition to LOW.
- CLK remains LOW afterward.

**Explanation:**

The `#(period / 2.0)` delay is not automatically cancelled when `ENb_VCO` changes. The already-running procedural execution can complete its pending delayed assignment. The LOW branch also assigns CLK to LOW.

Therefore, the waveform shows one final transition before CLK settles LOW.

The delay-interruption waveform is available in `screenshots/`, and its VCD and simulation log are available in `logs/delay/`.

## 9. Simulation Logs

The repository contains the simulation logs for the following experiments:

| Experiment | VCD File | Log File |
|---|---|---|
| Baseline | `logs/baseline/pre_synth_sim.vcd` | `logs/baseline/simulation.log` |
| VCO Disable | `logs/disable/vco_disable.vcd` | `logs/disable/simulation.log` |
| X Condition and Recovery | `logs/x_condition/vco_x.vcd` | `logs/x_condition/simulation.log` |
| Delay Interruption | `logs/delay/vco_delay.vcd` | `logs/delay/simulation.log` |

The compiled simulation executables are not required to reproduce the results because the shell scripts compile the testbenches before running them.

## 10. Prediction vs Simulation Results

| Condition | Predicted Behaviour | Actual Simulation Result |
|---|---|---|
| Normal operation | CLK toggles continuously and the processor executes instructions. | CLK toggles and processor output changes. |
| VCO disabled (`ENb_VCO = 0`) | CLK stops and processor state holds without active clock edges. | CLK becomes LOW and the monitored processor output retains its observed value. |
| VCO re-enabled (`ENb_VCO = 1`) | CLK resumes and processor execution continues. | CLK starts toggling again. |
| Unknown enable (`ENb_VCO = X`) | CLK becomes unknown and processor operation becomes unreliable. | CLK becomes X and the monitored processor output holds its last visible value in the observed waveform. |
| X-condition recovery | Clock generation should recover when the enable returns HIGH. | The waveform shows CLK toggling again after `ENb_VCO` returns HIGH. |
| Delay interruption | A pending half-period delay may complete after ENb_VCO changes to LOW. | CLK remains HIGH briefly and then makes one final transition to LOW before stopping. | The pending procedural delay is not automatically cancelled. |
## 11. Conclusion

The simulations demonstrate how the VCO enable signal affects clock generation in the VSDBabySoC design.

When `ENb_VCO` is LOW, the clock stops and the monitored processor output retains its observed value.

When `ENb_VCO` returns HIGH, clock generation resumes.

When `ENb_VCO` becomes X, the PLL behavioural model produces an unknown clock, making processor operation unreliable.

The additional X-recovery experiment confirms that clock generation resumes when the enable signal returns HIGH.

The register x17 waveform provides additional evidence about the behaviour of a monitored processor register during the X-condition interval.

During the delay-interruption experiment, CLK makes one final transition to LOW after ENb_VCO becomes LOW because the pending procedural delay is not automatically cancelled.

## 12. Repository Structure

```text
VCO-DISABLE-AND-X-ON-ENABLE/
│
├── src/
│   ├── module/
│   └── include/
│
├── testbench/
│   ├── baseline_testbench.v
│   ├── task11_testbench.v
│   ├── task11_disable_testbench.v
│   ├── task11_x_testbench.v
│   └── task11_delay_testbench.v
│
├── scripts/
│   ├── run_baseline.sh
│   ├── run_disable.sh
│   ├── run_x_condition.sh
│   └── run_delay_test.sh
│
├── generated/
│   ├── rvmyth.v
│   └── rvmyth_gen.v
│
├── logs/
│   ├── baseline/
│   ├── disable/
│   ├── x_condition/
│   └── delay/
│
├── screenshots/
│
├── handwritten/
│
└── README.md
```

## 13. Project Files

- `src/` – RTL, TL-Verilog and header files.
- `testbench/` – Testbenches for baseline and VCO experiments.
- `scripts/` – Shell scripts for compiling and running simulations.
- `generated/` – Generated Verilog files.
- `logs/` – VCD waveforms and simulation logs.
- `screenshots/` – GTKWave and terminal screenshots.
- `handwritten/` – Hand-drawn block diagrams, predicted waveforms and handwritten calculations.
