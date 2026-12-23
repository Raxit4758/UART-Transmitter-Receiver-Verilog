# UART Transmitter and Receiver Design Using Verilog HDL

## Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) using Verilog HDL.

The design includes:
- Baud Rate Generator
- UART Transmitter (TX)
- UART Receiver (RX)
- Top Module
- Loopback Testing

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Ubuntu / WSL
- Git and GitHub

## Project Architecture

The design consists of a baud generator, transmitter, receiver, and top-level module.

The TX output is connected directly to the RX input for loopback verification.

## Verification Results

| Test | Result |
|---|---|
| UART Loopback – 10 Data Patterns | 10/10 PASS |
| Invalid Stop Bit Detection | PASS |
| Reset During Transmission | PASS |
| Waveform Analysis | Completed |

## Supported Test Patterns

A5, 3C, 55, AA, 00, FF, F0, 0F, 81, 7E.

## Project Structure

```text
uart_tx_rx/
├── src/
├── tb/
├── results/
├── screenshots/
├── docs/
└── README.md
```

## Simulation Commands

Compile:

```bash
iverilog -Wall -o results/tb_uart_top \
src/baud_generator.v src/uart_tx.v \
src/uart_rx.v src/uart_top.v tb/tb_uart_top.v
```

Run:

```bash
vvp results/tb_uart_top
```

## Project Status

RTL design and functional simulation completed.

FPGA hardware implementation has not been performed.

## Author

Raxit Rangani
