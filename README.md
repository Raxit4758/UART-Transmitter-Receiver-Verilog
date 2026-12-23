# UART Transmitter and Receiver Design Using Verilog HDL

## Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) using Verilog HDL.

The design includes a baud rate generator, UART transmitter, UART receiver, and top-level module. Functional verification is performed using Icarus Verilog simulation and GTKWave waveform analysis.

The project also includes loopback testing, invalid stop-bit detection, false start-bit detection, and reset recovery verification.

## Design Specifications

| Parameter | Configuration |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 9600 bps |
| Data Bits | 8 |
| Start Bit | 1 |
| Stop Bit | 1 |
| Parity | None |
| Data Transmission | LSB First |
| UART Mode | Full Duplex Architecture |

## Project Architecture

The design consists of the following modules:

1. **Baud Generator:** Generates baud tick pulses for UART transmission.
2. **UART Transmitter:** Transmits 8-bit data serially using a four-state FSM.
3. **UART Receiver:** Receives serial data using a two-stage synchronizer and internal sampling counter.
4. **Top Module:** Integrates the transmitter, receiver, and baud generator.

The TX output is directly connected to the RX input for loopback verification.

## Key Features

- Parameterized baud generator and receiver.
- FSM-based UART transmitter and receiver.
- 8-bit serial data transmission.
- LSB-first data transmission.
- Two-stage RX input synchronizer.
- Start-bit validation.
- Stop-bit error detection.
- Reset recovery support.
- UART loopback verification.

## Verification Results

The design has been verified using multiple simulation testbenches.

| Test | Result |
|---|---|
| Baud Generator Test | PASS |
| UART Transmitter Test | PASS |
| UART Receiver Test | PASS |
| UART Loopback – 10 Data Patterns | 10/10 PASS |
| Invalid Stop Bit Detection | PASS |
| Reset Recovery Test | PASS |
| False Start Bit Detection | PASS |

### Supported Test Patterns

`A5`, `3C`, `55`, `AA`, `00`, `FF`, `F0`, `0F`, `81`, `7E`

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Ubuntu / WSL
- Git and GitHub

## Project Structure

```text
uart_tx_rx/
├── src/
│   ├── baud_generator.v
│   ├── uart_tx.v
│   ├── uart_rx.v
│   ├── uart_rx_backup.v
│   └── uart_top.v
├── tb/
│   ├── tb_baud_generator.v
│   ├── tb_uart_tx.v
│   ├── tb_uart_rx.v
│   ├── tb_uart_top.v
│   ├── tb_uart_rx_error.v
│   ├── tb_uart_reset.v
│   └── tb_uart_rx_false_start.v
├── screenshots/
├── docs/
├── results/
├── .gitignore
└── README.md
```

## Simulation Instructions

### 1. Clone Repository

```bash
git clone https://github.com/Raxit4758/UART-Transmitter-Receiver-Verilog.git
cd UART-Transmitter-Receiver-Verilog
```

### 2. Compile UART Loopback Testbench

```bash
mkdir -p results

iverilog -Wall -o results/tb_uart_top \
src/baud_generator.v src/uart_tx.v \
src/uart_rx.v src/uart_top.v tb/tb_uart_top.v
```

### 3. Run Simulation

```bash
vvp results/tb_uart_top
```

### 4. View Waveform

```bash
gtkwave results/uart_loopback.vcd
```

## Project Status

- RTL design completed.
- Functional simulation completed.
- Multiple verification testbenches completed.
- Waveform analysis performed.
- GitHub repository maintained.

**Note:** FPGA hardware implementation and physical hardware testing have not yet been performed.

## Future Improvements

- Configurable baud rate at top-module level.
- Parity generation and checking.
- Oversampling-based UART receiver.
- Independent clock-domain testing.
- FPGA implementation and hardware validation.

## Author

**Raxit Rangani**

GitHub: [Raxit4758](https://github.com/Raxit4758)
