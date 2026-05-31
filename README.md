# RTL-to-GDSII Digital Design Flow

A VLSI physical design project implementing an RTL-to-GDSII flow for a digital circuit, including logic synthesis, placement, routing, and post-layout analysis.

## Overview

This project starts from a Verilog RTL design and performs digital circuit synthesis and physical implementation using a 180nm TSMC technology library. The flow was evaluated under two design constraints: minimum area and target operating frequency.

## Tools

- Synopsys Design Compiler
- Cadence Encounter SoC
- Verilog HDL
- TSMC 180nm standard-cell library

## Flow

1. RTL design selection
2. Logic synthesis
3. Area, timing, and power analysis
4. Floorplanning
5. Placement and clock routing
6. Signal routing
7. Design rule and connectivity verification
8. Final layout generation

## Results

The project compares area, timing, and power results after synthesis and after physical design for both optimization goals.
