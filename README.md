# 32-bit Low Power ALU – RTL to GDSII

## Project Overview

This project focuses on the design and implementation of a 32-bit Low Power Arithmetic Logic Unit (ALU) using Verilog HDL and open-source VLSI tools.

The project aims to explore the RTL-to-GDSII implementation flow using the SkyWater 130nm (Sky130HD) standard cell library.

## Design Modules

The ALU design is organized into the following Verilog modules:

- `alu_top.v` – Top-level ALU module
- `alu_arithmetic.v` – Arithmetic operations
- `alu_logic.v` – Logical operations
- `alu_comparator.v` – Comparison operations
- `alu_shifter.v` – Shift operations

## Tools and Technologies

- Verilog HDL
- Yosys – RTL synthesis
- OpenROAD – Physical design
- OpenROAD-flow-scripts
- Sky130HD PDK
- Ubuntu Linux (WSL2)

## Design Configuration

- Design Name: 32-bit Low Power ALU
- Hardware Description Language: Verilog
- Target Platform: Sky130HD
- Implementation Flow: RTL to GDSII

## Project Directory Structure

```text
low_power_alu/
├── alu_top.v
├── alu_arithmetic.v
├── alu_logic.v
├── alu_comparator.v
├── alu_shifter.v
├── config.mk
└── constraint.sdc
```

## Implementation Flow

1. RTL Design
2. RTL Synthesis
3. Floorplanning
4. Power Planning
5. Placement
6. Clock Tree Synthesis
7. Routing
8. GDSII Generation

## Project Objective

To gain practical experience in digital VLSI design, low-power design concepts, RTL synthesis, and physical design implementation using open-source EDA tools.

## Author

Dilip Reddy

B.Tech – VLSI Design and Technology
