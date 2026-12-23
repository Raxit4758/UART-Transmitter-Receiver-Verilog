# UART Transmitter and Receiver Design Using Verilog HDL

## 1. Introduction

UART (Universal Asynchronous Receiver Transmitter) is a serial communication protocol used to exchange data between electronic devices.

This project implements a UART Transmitter and Receiver using Verilog HDL. The design uses Finite State Machines (FSMs), a baud rate generator, and a two-stage synchronizer in the receiver.

The design is verified using Icarus Verilog simulation, loopback testing, and waveform analysis.

## 2. Project Objectives

- Design a UART Transmitter using Verilog HDL.
- Design a UART Receiver with mid-bit sampling.
- Generate baud timing for serial communication.
- Implement TX and RX using FSM architecture.
- Verify data transmission through loopback testing.
- Test invalid stop-bit detection.
- Verify false start-bit rejection.
- Test reset recovery.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | RTL Design |
| Icarus Verilog | RTL Compilation and Simulation |
| GTKWave | Waveform Analysis |
| Ubuntu / WSL | Development Environment |
| Git | Version Control |
| GitHub | Source Code Management |

## 4. Design Specifications

| Parameter | Value |
|---|---|
| Clock Frequency | 50 MHz |
| Configured Baud Rate | 9600 bps |
| Clock Cycles per Bit | 5208 |
| Actual Baud Rate | Approximately 9600.61 bps |
| Data Length | 8 Bits |
| Data Format | LSB First |
| Start Bit | 1 Bit |
| Stop Bit | 1 Bit |
| Parity | Not Implemented |

The baud generator uses integer division to calculate the clock cycles per bit.

## 5. Project Architecture

The design consists of four main modules.

### 5.1 Baud Generator

Generates periodic baud tick pulses based on the input clock frequency and selected baud rate.

### 5.2 UART Transmitter

Converts parallel input data into serial data.

The transmitter uses a four-state FSM:

- IDLE
- START
- DATA
- STOP

The transmitter sends 8-bit data in LSB-first order.

### 5.3 UART Receiver

Receives serial data and converts it into parallel data.

The receiver uses:

- Two-stage RX input synchronization.
- Start-bit detection.
- Start-bit validation at its middle.
- Mid-bit data sampling.
- 8-bit data reception.
- Stop-bit verification.
- Invalid stop-bit error indication.

### 5.4 UART Top Module

Connects the baud generator, transmitter, and receiver.

The TX output is connected directly to the RX input for loopback testing.

## 6. Verification and Testing

The design was verified using Icarus Verilog simulation.

### 6.1 Loopback Testing

Ten different data patterns were transmitted and received.

| No. | Transmitted | Received | Result |
|---|---|---|---|
| 1 | A5 | A5 | PASS |
| 2 | 3C | 3C | PASS |
| 3 | 55 | 55 | PASS |
| 4 | AA | AA | PASS |
| 5 | 00 | 00 | PASS |
| 6 | FF | FF | PASS |
| 7 | F0 | F0 | PASS |
| 8 | 0F | 0F | PASS |
| 9 | 81 | 81 | PASS |
| 10 | 7E | 7E | PASS |

Total Pass: 10

Total Fail: 0

### 6.2 Invalid Stop Bit Testing

An invalid LOW stop bit was applied to the receiver.

Result: PASS

The receiver detected the invalid stop bit and generated an error indication.

### 6.3 Reset Recovery Testing

Reset was applied during active transmission.

Result: PASS

The transmitter and receiver returned to their idle conditions after reset.

### 6.4 False Start Bit Detection

A short LOW pulse was applied to the RX input instead of a valid start bit.

Result: PASS

The receiver rejected the incomplete start bit without generating a valid received-data indication or stop-bit error.

## 7. Waveform Analysis

GTKWave was used to analyze simulation waveforms.

The following signals were observed:

- Clock
- Reset
- TX Start
- TX Output
- TX Busy
- TX Done
- RX Busy
- RX Done
- RX Error

Waveform screenshots are available in the screenshots directory.

## 8. Project Limitations

- Parity generation and checking are not implemented.
- Only 8-bit data transmission is supported.
- Hardware implementation on an FPGA board has not been performed.
- Verification has been performed through RTL simulation.
- Independent transmitter and receiver clock mismatch testing has not been performed.

## 9. Future Improvements

- Add parity-bit support.
- Support configurable baud rates at the top-module level.
- Add oversampling for improved receiver robustness.
- Verify operation with different transmitter and receiver clock conditions.
- Implement the design on an FPGA board.

## 10. Conclusion

A UART Transmitter and Receiver were designed using Verilog HDL.

The design was simulated using Icarus Verilog and analyzed using GTKWave.

Ten different data patterns passed loopback testing. Invalid stop-bit detection, false start-bit rejection, and reset recovery were also successfully verified.

This project demonstrates RTL design, FSM implementation, serial communication, functional verification, simulation, and waveform analysis.

## Author

Raxit Rangani

Electronics and Communication Engineering
