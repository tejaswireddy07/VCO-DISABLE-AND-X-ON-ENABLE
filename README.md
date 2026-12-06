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
## 3. Handwritten Predictions and Calculations
<img width="967" height="1318" alt="image" src="https://github.com/user-attachments/assets/de1301ae-30a8-4352-931f-9712b6a8a085" />
<img width="1032" height="1356" alt="image" src="https://github.com/user-attachments/assets/6ae18c8e-cee1-46db-a31c-0459d03554f5" />
# Answers for step4
