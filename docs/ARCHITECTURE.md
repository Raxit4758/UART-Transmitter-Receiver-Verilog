# UART Transmitter and Receiver Architecture

## 1. System Overview

The UART system is designed using Verilog HDL and consists of three main functional blocks:

1. Baud Rate Generator
2. UART Transmitter
3. UART Receiver

A top-level module integrates all three blocks.

The transmitter output is directly connected to the receiver input to perform loopback verification.

## 2. System Block Diagram

```text
                 50 MHz Clock
                       |
                       |
              +------------------+
              |  Baud Generator  |
              +------------------+
                       |
                   baud_tick
                       |
              +------------------+
              |  UART Transmitter|
              +------------------+
                       |
                      TX
                       |
                       +-------------------+
                                           |
                                  +------------------+
                                  |   UART Receiver  |
                                  +------------------+
                                           |
                                        RX Data
                                           |
                                    8-bit Output
```

## 3. Baud Rate Generator

The baud generator produces periodic baud tick pulses using the system clock.

### Inputs
- Clock: 50 MHz
- Reset

### Output
- baud_tick

### Configuration

| Parameter | Value |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 9600 bps |
| Clock Cycles per Bit | 5208 |

The baud tick is used by the transmitter to control serial data timing.

## 4. UART Transmitter

The transmitter converts 8-bit parallel input data into serial data.

### Inputs
- clk
- reset
- baud_tick
- tx_start
- tx_data[7:0]

### Outputs
- tx
- tx_busy
- tx_done

### Transmitter FSM States

| State | Description |
|---|---|
| IDLE | Waits for transmission request |
| START | Sends start bit (LOW) |
| DATA | Sends 8 data bits, LSB first |
| STOP | Sends stop bit (HIGH) |

The transmitter starts when `tx_start` and `baud_tick` are HIGH together.

## 5. UART Receiver

The receiver converts incoming serial data into 8-bit parallel data.

### Inputs
- clk
- reset
- rx

### Outputs
- rx_data[7:0]
- rx_done
- rx_busy
- rx_error

### Receiver Operations

1. Synchronizes the asynchronous RX input using a two-stage synchronizer.
2. Detects the falling edge of the start bit.
3. Validates the start bit near its middle.
4. Samples eight data bits at bit intervals.
5. Checks the stop bit.
6. Generates `rx_done` for a valid frame.
7. Generates `rx_error` for an invalid stop bit.

The receiver uses an internal clock counter for sampling and does not use the external `baud_tick` input.

## 6. Top-Level Module

The `uart_top` module connects:

- Baud Rate Generator
- UART Transmitter
- UART Receiver

The common clock and reset signals are connected to all three modules.

The baud tick output is connected to the transmitter and receiver interfaces. The receiver retains the baud tick input for compatibility, but uses its internal counter for sampling.

## 7. Loopback Connection

The TX output is directly connected to the RX input inside the top-level module.

```verilog
.rx(tx)
```

This allows the transmitted serial data to be received by the receiver without external hardware.

Loopback verification checks whether transmitted data matches received data.

## 8. Communication Configuration

| Parameter | Configuration |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 9600 bps |
| Data Bits | 8 |
| Start Bit | 1 |
| Stop Bit | 1 |
| Parity | None |
| Transmission Order | LSB First |

## 9. Verification

The architecture has been verified using RTL simulation.

The following tests were performed:

- Baud generator test
- UART transmitter test
- UART receiver test
- Loopback test with 10 data patterns
- Invalid stop-bit detection
- Reset recovery
- False start-bit detection

## 10. Implementation Status

The complete RTL architecture has been simulated using Icarus Verilog.

GTKWave was used for waveform analysis.

FPGA hardware implementation has not yet been performed.
```

## Step 2: Save કરો

`Ctrl + O` → `Enter` → `Ctrl + X`

## Step 3: GitHub Update કરો

```bash
git add docs/ARCHITECTURE.md
git commit -m "Improve UART architecture documentation"
git push origin main
```

આ પછી આપણે છેલ્લી documentation file `FSM_DESIGN.md` review કરીશું.

**એક મહત્વપૂર્ણ technical point:** તમારા RX module માં `baud_tick` input છે, પરંતુ actual receiver sampling internal counter દ્વારા થાય છે. Documentation માં આ બાબત સાચી રીતે દર્શાવી છે.
