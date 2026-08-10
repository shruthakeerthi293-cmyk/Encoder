# 4-to-2 Encoder using Verilog

## Overview

This project implements a 4-to-2 Encoder using Verilog HDL.

An encoder is a combinational logic circuit that converts one active
input out of multiple input lines into a binary code.

For a 4-to-2 encoder:
- Number of inputs = 4
- Number of outputs = 2

Only one input should be HIGH (1) at a time.

## Truth Table

| D3 | D2 | D1 | D0 | Y1 | Y0 |
|----|----|----|----|----|----|
| 0  | 0  | 0  | 1  | 0  | 0  |
| 0  | 0  | 1  | 0  | 0  | 1  |
| 0  | 1  | 0  | 0  | 1  | 0  |
| 1  | 0  | 0  | 0  | 1  | 1  |

## Inputs

- D[3:0] - 4-bit input

## Outputs

- Y[1:0] - 2-bit encoded output
- Valid - Indicates whether an input is active

## Files

- `encoder_4to2.v` - Encoder design
- `encoder_4to2_tb.v` - Testbench
- `output.txt` - Simulation output
- `README.md` - Project documentation

## Software Used

- Verilog HDL
- Icarus Verilog
- Xilinx Vivado
- ModelSim

## How to Run

### Compile

```bash
iverilog -o encoder encoder_4to2.v encoder_4to2_tb.v