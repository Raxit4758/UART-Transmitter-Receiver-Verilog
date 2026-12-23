# UART Architecture

## 1. System Block Diagram

The UART system consists of three main functional blocks:

1. Baud Rate Generator
2. UART Transmitter
3. UART Receiver

The TX output is connected to the RX input for loopback verification.

## 2. Baud Generator

- Input: 50 MHz Clock
- Output: baud_tick
- Configured baud rate: 9600 bps

## 3. UART Transmitter

The transmitter accepts 8-bit parallel data and sends it serially through the TX output.

FSM States:
- IDLE
- START
- DATA
- STOP

## 4. UART Receiver

The receiver detects the start bit, samples incoming data, checks the stop bit, and produces 8-bit parallel output.

FSM States:
- IDLE
- START
- DATA
- STOP

## 5. Loopback Connection

The TX output is directly connected to the RX input inside the top-level module.

This connection allows verification of transmitted and received data without external hardware.
