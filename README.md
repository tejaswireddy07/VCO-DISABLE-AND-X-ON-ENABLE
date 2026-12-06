# VCO-DISABLE-AND-X-ON-ENABLE
VCO Disable and X on Enable: Pre-synthesis simulation, clock behaviour analysis and verification.
## Introduction

A Voltage-Controlled Oscillator (VCO) is an important component of a Phase-Locked Loop (PLL) that generates a clock signal.  
This experiment studies the behaviour of the VCO when the enable signal (ENb_VCO) is disabled and when it receives an unknown (`X`) value.  
The simulation observes the clock (CLK), processor state, and DAC output during these conditions.  
Pre-synthesis simulation is performed using Icarus Verilog and GTKWave to analyse the clock behaviour.  
The results are compared with the expected behaviour to understand clock stoppage, state retention, and restart conditions.
## Objectives

1. To understand the working principle of the VCO in the VSDBabySoC design.
2. To analyse the clock behaviour when the ENb_VCO signal is set to logic LOW.
3. To study the effect of an unknown (`X`) value on the ENb_VCO signal.
4. To observe the changes in CLK, processor state, RV_TO_DAC and DAC output.
5. To verify the expected behaviour through pre-synthesis simulation using Icarus Verilog and GTKWave.
6. To compare theoretical predictions with actual simulation results.
## Tools and Technologies Used

The following tools and technologies are used to perform the experiment:

| Tool / Technology | Purpose |
|---|---|
| Ubuntu (WSL) | Linux environment for simulation |
| Icarus Verilog | Verilog compilation and simulation |
| VVP | Running compiled Verilog simulations |
| GTKWave | Viewing and analysing simulation waveforms |
| Verilog HDL | RTL design and testbench development |
| TL-Verilog | RISC-V processor design |
| VSDBabySoC | System-on-Chip simulation environment |
| GitHub | Source code management and project documentation |
## Hand-Drawn Block Diagram and Predicted Waveforms

### 1. Block Diagram

The following hand-drawn block diagram illustrates the PLL, VCO, RISC-V processor and DAC connections, along with the important signals involved in the experiment.



<img width="1315" height="813" alt="image" src="https://github.com/user-attachments/assets/b3abd9ff-627a-48f4-ad1d-944d3347a276" />

### 2. Predicted Waveforms

The following hand-drawn timing waveforms represent the expected behaviour of the clock and related signals during VCO disable and unknown (X) enable conditions.
<img width="887" height="1280" alt="WhatsApp Image 2026-12-06 at 12 04 46 PM" src="https://github.com/user-attachments/assets/a5a7b137-2130-41c2-8df9-21c9be9ba885" />
##  Handwritten Predictions and Calculations
<img width="967" height="1318" alt="image" src="https://github.com/user-attachments/assets/de1301ae-30a8-4352-931f-9712b6a8a085" />
<img width="1032" height="1356" alt="image" src="https://github.com/user-attachments/assets/6ae18c8e-cee1-46db-a31c-0459d03554f5" />
## Answers for step4
<img width="1600" height="1565" alt="WhatsApp Image 2026-12-06 at 12 38 23 PM" src="https://github.com/user-attachments/assets/4a869fde-4a2f-4c55-985e-f2de01cc1361" />
<img width="1599" height="611" alt="WhatsApp Image 2026-12-06 at 12 38 42 PM" src="https://github.com/user-attachments/assets/504f4645-84cd-46af-851e-1eced9d74471" />

##  3. All Source Code

The complete Verilog RTL, TL-Verilog, generated Verilog, testbench, header and simulation script files used in this experiment are included in this repository.

### 3.1 RTL and TL-Verilog Source Files

| Source File | Purpose |
|---|---|
| `src/module/avsdpll.v` | PLL and VCO behavioural model; generates the clock based on ENb_VCO. |
| `src/module/avsddac.v` | DAC module that converts the digital input into analog output. |
| `src/module/vsdbabysoc.v` | Top-level VSDBabySoC module connecting PLL, RISC-V core and DAC. |
| `src/module/clk_gate.v` | Clock-gating module used in the SoC design. |
| `src/module/rvmyth.tlv` | TL-Verilog source code of the RISC-V processor. |

### 3.2 Header Files

| Source File | Purpose |
|---|---|
| `src/include/sandpiper.vh` | SandPiper Verilog support definitions. |
| `src/include/sp_verilog.vh` | Verilog support definitions. |
| `src/include/sp_default.vh` | Default configuration definitions. |
| `src/include/sandpiper_gen.vh` | Generated SandPiper support definitions. |

### 3.3 Generated Verilog Files

| Source File | Purpose |
|---|---|
| `generated/rvmyth.v` | Generated Verilog implementation of the RISC-V processor. |
| `generated/rvmyth_gen.v` | Generated Verilog support code. |

### 3.4 Testbench Files

| Source File | Purpose |
|---|---|
| `testbench/baseline_testbench.v` | Baseline pre-synthesis simulation of VSDBabySoC. |
| `testbench/task11_testbench.v` | Combined VCO disable, restart and X-condition experiment. |
| `testbench/task11_disable_testbench.v` | Tests VCO disable and clock restart behaviour. |
| `testbench/task11_x_testbench.v` | Tests the effect of an unknown X value on ENb_VCO. |

### 3.5 Simulation Scripts

| Script | Purpose |
|---|---|
| `scripts/run_baseline.sh` | Compiles and runs the baseline simulation. |
| `scripts/run_disable.sh` | Compiles and runs the VCO disable and restart simulation. |
| `scripts/run_x_condition.sh` | Compiles and runs the X-condition simulation. |

All simulations use Icarus Verilog for compilation and VVP for execution. GTKWave is used to inspect the generated VCD waveforms.
# 4. Simulation Inputs

## 4.1 Tools Used

- Ubuntu / WSL
- Icarus Verilog (`iverilog`)
- VVP Simulator
- GTKWave
- VSDBabySoC Verilog source files
- TL-Verilog

## 4.2 Baseline Simulation

The original VSDBabySoC pre-synthesis simulation is executed using:

```bash
cd ~/VSDBabySoC
make pre_synth_sim
```

The simulation generates the baseline VCD waveform.


## 4.3 VCO Disable Experiment – Testbench Stimulus

The testbench initially sets ENb_VCO to 0 and then enables the VCO.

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

**Expected Operation:**

- ENb_VCO = 1: Normal clock operation.
- ENb_VCO = 0: VCO disabled for 2 µs.
- ENb_VCO = 1: Clock generation resumes.

### Compilation and Simulation

```bash
cd ~/TASK-11-VCO-DISABLE-X

./scripts/run_disable.sh
```

### Testbench and Execution Evidence

<img width="1920" height="1080" alt="vco disable simulation" src="https://github.com/user-attachments/assets/4fa2ca76-a8f3-4061-8a18-5b9ba8e6cd1d" />


## 4.4 X Condition Experiment – Testbench Stimulus

The X-condition testbench uses the following stimulus:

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
        #1000 $finish;
    end
join
```

**Expected Operation:**

- ENb_VCO = 1: Normal clock operation.
- ENb_VCO = 0: VCO disabled.
- ENb_VCO = 1: Clock restarts.
- ENb_VCO = X: Unknown clock condition for 1 µs.

### Compilation and Simulation

```bash
cd ~/TASK-11-VCO-DISABLE-X

./scripts/run_x_condition.sh
```

### Testbench and Execution Evidence

<img width="1920" height="1080" alt="x condition zoom" src="https://github.com/user-attachments/assets/8dfac2fa-d794-42a7-8736-6296f2d05618" />


## 4.5 Waveform Signals Observed

The following signals are monitored in GTKWave:

| Signal | Description |
|---|---|
| REF | Reference clock |
| ENb_VCO | VCO enable control |
| CLK | PLL output clock |
| reset | Processor reset |
| RV_TO_DAC[9:0] | Processor output to DAC |
| OUT | DAC output |

The generated VCD files are opened using GTKWave for waveform analysis.
# 5. Simulation Outputs

## 5.1 Baseline Simulation

The baseline pre-synthesis simulation shows the normal operation of VSDBabySoC.

**Observations:**

- ENb_VCO remains HIGH (1).
- CLK continuously toggles.
- REF continuously toggles.
- The processor executes instructions.
- RV_TO_DAC[9:0] changes during processor execution.
- OUT changes according to the DAC input.

**Baseline Waveform:**
<img width="1920" height="1080" alt="baseline waveform" src="https://github.com/user-attachments/assets/14feba2e-4b1e-4e96-b450-6d531cbd0826" />



## 5.2 VCO Disable Experiment

In this experiment, ENb_VCO is driven LOW for 2 µs.

**Waveform Observations:**

| Time Interval | ENb_VCO | CLK | Observation |
|---|---|---|---|
| 0–2 µs | 1 | Toggles | Normal operation |
| 2–4 µs | 0 | LOW | Clock stops |
| 4–5 µs | 1 | Toggles | Clock restarts |

Additional observations:

- REF continues toggling during the clock stop.
- RV_TO_DAC[9:0] retains its previous value during the clock stop.
- OUT remains unchanged while its input remains unchanged.

**Full VCO Disable Waveform:**
<img width="1920" height="1080" alt="vco diasable full waveform" src="https://github.com/user-attachments/assets/3bd50967-8796-4c39-85fa-15235452aef1" />

**Combined Disable and Restart Waveform:**

<img width="1920" height="1080" alt="combined disable restart" src="https://github.com/user-attachments/assets/8ba92818-e4bf-45e8-b5cd-97aefba57fe7" />

## 5.3 X Condition Experiment

In this experiment, ENb_VCO is driven to `1'bx` for 1 µs.

**Waveform Observations:**

| Time Interval | ENb_VCO | CLK | Observation |
|---|---|---|---|
| 0–2 µs | 1 | Toggles | Normal operation |
| 2–4 µs | 0 | LOW | Clock stops |
| 4–6 µs | 1 | Toggles | Clock restarts |
| 6–7 µs | X | X | Unknown clock condition |

Additional observations:

- REF continues toggling.
- CLK becomes X when ENb_VCO becomes X.
- RV_TO_DAC[9:0] holds its last visible value in the observed X-condition waveform.
- Processor behaviour is not reliable with an unknown clock.

**Combined X Condition Waveform:**

<img width="1920" height="1080" alt="combined x condition" src="https://github.com/user-attachments/assets/c4d5af7b-d78f-4543-9ad7-98ac0cefb82d" />

## 5.4 Simulation Logs

### Baseline Simulation

The baseline simulation completes successfully.

```text
VCD info: dumpfile pre_synth_sim.vcd opened for output.
$finish called at 84999000 (1ps)
```

### VCO Disable Simulation

The simulation completes successfully.

```text
VCD info: dumpfile vco_disable.vcd opened for output.
src/module/task11_disable_testbench.v:68:
$finish called at 5001000 (1ps)
```
<img width="1920" height="1080" alt="Screenshot 2026-12-05 180252" src="https://github.com/user-attachments/assets/b1798740-48f7-4277-8d94-aecf196a84cc" />

### X Condition Simulation

The simulation completes successfully.

```text
VCD info: dumpfile vco_disable.vcd opened for output.
src/module/task11_x_testbench.v:69:
$finish called at 7001000 (1ps)
```
<img width="817" height="380" alt="Screenshot 2026-12-06 105718" src="https://github.com/user-attachments/assets/b78e2b90-c4a4-4ca8-9b61-7a09d284eb52" />

The X-condition testbench uses a separate output directory, so its VCD filename does not conflict with the VCO-disable waveform.

## 5.5 Prediction vs Simulation

| Condition | Hand Prediction | Simulation Observation |
|---|---|---|
| Normal operation | Clock toggles | Confirmed |
| VCO disabled | Clock remains LOW | Confirmed |
| Clock restart | Clock resumes toggling | Confirmed |
| ENb_VCO = X | Clock becomes unknown | Confirmed |
| Core state during clock stop | Previous state retained | RV_TO_DAC holds its value |

The simulation results are compared with the expected behaviour documented in the handwritten predictions.
## 6. Prediction vs Simulation Results

| Condition | Predicted Behaviour | Actual Simulation Result | Reason for Difference |
|---|---|---|---|
| Normal operation | CLK toggles continuously and the processor executes instructions. | CLK toggles and RV_TO_DAC changes. | No significant difference. |
| VCO disabled (ENb_VCO = 0) | CLK stops and the processor retains its previous state. | CLK becomes LOW and RV_TO_DAC holds its previous value. | Matches the prediction because no active clock edges occur. |
| VCO re-enabled (ENb_VCO = 1) | CLK resumes and the processor continues execution. | CLK starts toggling and RV_TO_DAC changes again. | Matches the prediction as clock generation resumes. |
| Unknown enable (ENb_VCO = X) | CLK becomes unknown and processor operation becomes unpredictable. | CLK becomes X, while RV_TO_DAC holds its last visible value in the observed waveform. | The behavioural PLL model explicitly assigns X to CLK. The processor does not receive reliable clock edges. |

## 7. Conclusion

The simulation results mostly match the predicted behaviour of the VCO enable control.  
When ENb_VCO is LOW, the clock stops and the processor output retains its previous value.  
When ENb_VCO returns HIGH, clock generation resumes and processor execution continues.  
When ENb_VCO becomes X, the PLL model produces an unknown clock, making processor operation unreliable.  
Any difference between prediction and simulation comes from the behavioural Verilog model, event scheduling and pending `#delay` operations, rather than ideal clock behaviour.
