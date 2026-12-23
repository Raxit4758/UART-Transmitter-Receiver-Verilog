# UART Transmitter and Receiver Design Using Verilog HDL

## 1. Introduction

UART (Universal Asynchronous Receiver Transmitter) is a serial communication protocol used to exchange data between electronic devices.

This project implements a UART Transmitter and Receiver using Verilog HDL. The design uses Finite State Machines (FSMs) and a baud rate generator.

The design is verified using simulation and loopback testing.

## 2. Project Objectives

- Design a UART Transmitter using Verilog HDL.
- Design a UART Receiver with mid-bit sampling.
- Generate baud timing for serial communication.
- Implement TX and RX using FSM architecture.
- Verify data transmission through loopback testing.
- Test receiver error detection and reset recovery.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | RTL Design |
| Icarus Verilog | RTL Compilation and Simulation |
| GTKWave | Waveform Analysis |
| Ubuntu / WSL | Development Environment |
| Git | Version Control |

## 4. Design Specifications

| Parameter | Value |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 9600 |
| Data Length | 8 Bits |
| Data Format | LSB First |
| Start Bit | 1 Bit |
| Stop Bit | 1 Bit |
| Parity | Not Implemented |

## 5. Project Architecture

The design consists of four main modules:

### 5.1 Baud Generator

Generates a periodic baud tick based on the input clock frequency and selected baud rate.

### 5.2 UART Transmitter

Converts parallel input data into serial data.

The transmitter uses the following FSM states:

- IDLE
- START
- DATA
- STOP

### 5.3 UART Receiver

Receives serial data and converts it into parallel data.

The receiver uses:

- Asynchronous RX input synchronization
- Start bit detection
- Mid-bit sampling
- 8-bit data reception
- Stop bit verification
- Error indication

### 5.4 UART Top Module

Connects the baud generator, transmitter, and receiver.

The TX output is connected to the RX input for loopback testing.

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

An invalid stop bit was applied to the receiver.

Result: PASS

The receiver successfully detected the invalid stop bit and generated an error indication.

### 6.3 Reset Testing

Reset was applied during an active transmission.

Result: PASS

The transmitter and receiver returned to their idle conditions after reset.

## 7. Waveform Analysis

GTKWave was used to analyze the simulation waveforms.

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

## 9. Future Improvements

- Add parity bit support.
- Support configurable baud rates.
- Add oversampling for improved receiver robustness.
- Verify operation with different transmitter and receiver clock conditions.
- Implement the design on an FPGA board.

## 10. Conclusion

A UART Transmitter and Receiver were designed using Verilog HDL.

The design was simulated using Icarus Verilog and analyzed using GTKWave.

Ten different data patterns passed loopback testing. Invalid stop bit detection and reset recovery were also successfully verified.

This project demonstrates RTL design, FSM implementation, serial communication, simulation, and waveform analysis.

## Author

Raxit Rangani

Electronics and Communication Engineering
