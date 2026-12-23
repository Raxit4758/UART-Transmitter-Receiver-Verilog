# UART Transmitter and Receiver – RTL Synthesis Report

## 1. Introduction

This document presents the RTL synthesis results of the UART Transmitter and Receiver design implemented using Verilog HDL.

The synthesis process was performed using Yosys version 0.52.

The top-level module used for synthesis was `uart_top`.

## 2. Synthesis Tools

| Tool | Version / Purpose |
|---|---|
| Yosys | 0.52 |
| Verilog HDL | RTL Description |
| Ubuntu / WSL | Development Environment |

## 3. Synthesis Flow

The following synthesis operations were performed:

1. Read Verilog RTL source files.
2. Check module hierarchy.
3. Synthesize the top-level UART design.
4. Flatten the module hierarchy.
5. Perform structural checks.
6. Generate hardware resource statistics.

## 4. Synthesis Configuration

Top Module: `uart_top`

Source Modules:
- baud_generator.v
- uart_tx.v
- uart_rx.v
- uart_top.v

## 5. Flattened Synthesis Results

| Parameter | Result |
|---|---:|
| Total Wires | 603 |
| Total Wire Bits | 748 |
| Public Wires | 41 |
| Public Wire Bits | 155 |
| Number of Ports | 11 |
| Number of Port Bits | 25 |
| Memory Bits | 0 |
| Total Cells | 707 |

## 6. Sequential Logic Resources

| Cell Type | Count |
|---|---:|
| $_DFFE_PP0P_ | 64 |
| $_DFFE_PP1P_ | 1 |
| $_DFF_PP0_ | 42 |
| $_DFF_PP1_ | 4 |
| Total Flip-Flops | 111 |

## 7. Combinational Logic Resources

| Cell Type | Count |
|---|---:|
| $_ANDNOT_ | 243 |
| $_AND_ | 17 |
| $_NAND_ | 38 |
| $_NOR_ | 37 |
| $_NOT_ | 11 |
| $_ORNOT_ | 28 |
| $_OR_ | 141 |
| $_XNOR_ | 19 |
| $_XOR_ | 48 |
| $_MUX_ | 11 |

The synthesized design contains 593 combinational logic cells, 111 sequential cells, and 3 scope information cells.

## 8. Structural Verification

Yosys performed structural checks on the synthesized design.

Result:

`Found and reported 0 problems.`

No structural problems were reported by the Yosys check pass.

## 9. Important Observations

- The complete UART design was successfully synthesized.
- The flattened design contains 707 total cells.
- A total of 111 flip-flops were inferred.
- The design contains 11 multiplexer cells.
- No memory blocks were inferred.
- Structural verification reported zero problems.

## 10. Limitations

- Generic synthesis statistics do not represent actual FPGA resource utilization.
- No target FPGA or ASIC technology library was specified.
- Physical implementation and placement were not performed.
- Static timing analysis and timing closure have not been performed.
- No power estimation was performed.

## 11. Conclusion

The UART Transmitter and Receiver RTL design was successfully synthesized using Yosys 0.52.

The flattened synthesis produced 707 generic cells, including 111 flip-flops and 11 multiplexers.

Yosys structural verification reported zero problems.

This synthesis exercise demonstrates RTL synthesis, hardware resource analysis, and structural verification.

## Author

Raxit Rangani

Electronics and Communication Engineering
