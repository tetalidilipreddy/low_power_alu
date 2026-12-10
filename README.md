32-bit Low Power ALU – RTL to GDSII

Project Overview

This project focuses on the design and implementation of a 32-bit Low Power Arithmetic Logic Unit (ALU) using Verilog HDL and open-source VLSI tools.

The project explores RTL design, functional verification, synthesis, and the RTL-to-GDSII physical design flow using the SkyWater 130nm (Sky130HD) standard cell library.

Design Architecture

The ALU is divided into the following functional modules:

- "alu_top.v" – Top-level ALU module
- "alu_arithmetic.v" – Arithmetic operations
- "alu_logic.v" – Logical operations
- "alu_comparator.v" – Comparison operations
- "alu_shifter.v" – Shift operations
- "alu_top_baseline.v" – Baseline ALU implementation for comparison

Tools and Technologies

- Verilog HDL
- Icarus Verilog – Functional simulation
- GTKWave – Waveform analysis
- Yosys – RTL synthesis
- OpenROAD – Physical design
- OpenROAD-flow-scripts
- Sky130HD PDK
- Ubuntu 24.04 LTS (WSL2)

Project Features

- 32-bit ALU architecture
- Arithmetic and logical operations
- Comparison and shift operations
- Modular RTL design
- Functional testbenches
- VCD waveform generation
- Baseline and optimized design comparison
- Synthesis report analysis
- Low-power design exploration

RTL-to-GDSII Flow

The project targets the following implementation flow:

1. RTL Design
2. Functional Verification
3. RTL Synthesis
4. Floorplanning
5. Power Planning
6. Placement
7. Clock Tree Synthesis
8. Routing
9. GDSII Generation

Repository Structure

low_power_alu/
│
├── rtl/
│   ├── alu_top.v
│   ├── alu_arithmetic.v
│   ├── alu_logic.v
│   ├── alu_comparator.v
│   ├── alu_shifter.v
│   └── alu_top_baseline.v
│
├── tb/
│   └── Verilog testbenches
│
├── sim/
│   └── VCD waveform files
│
├── reports/
│   └── Synthesis and analysis reports
│
├── config.mk
├── constraint.sdc
└── README.md

Project Objective

To gain practical experience in digital VLSI design, low-power design concepts, functional verification, RTL synthesis, and physical design implementation using open-source EDA tools.

Author

Dilip Reddy

B.Tech – VLSI Design and Technology
