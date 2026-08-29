# Time-Varying System

## Description
A Verilog-based Time-Varying System in which the output changes according to both the input signal and the current time/sample index.

## System Equation

y[n] = x[n] × (n + 1)

where:
- x[n] = input signal
- n = sample/time index
- y[n] = output signal

## Features
- Accepts a digital input signal
- Uses a time/sample-dependent coefficient
- Produces a time-varying output
- Includes Verilog testbench
- Supports waveform simulation using GTKWave

## Software Requirements
- VS Code
- Icarus Verilog
- GTKWave

## Files
- `time_varying_system.v` - Main Verilog design
- `time_varying_system_tb.v` - Testbench
- `expected_output.txt` - Expected simulation output
- `simulation/time_varying_system.vcd` - Simulation waveform

## Simulation

Compile:

iverilog -o time_varying_sim time_varying_system.v time_varying_system_tb.v

Run:

vvp time_varying_sim

View waveform:

gtkwave time_varying_system.vcd

## Expected Result
The output changes with the sample index even when the input changes in the same way, demonstrating the time-varying nature of the system.