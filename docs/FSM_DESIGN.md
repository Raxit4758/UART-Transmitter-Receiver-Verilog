# UART Transmitter and Receiver – FSM Design

## 1. Introduction

The UART Transmitter and Receiver use Finite State Machines (FSMs) to control serial data transmission and reception.

Both modules contain four states:

- IDLE
- START
- DATA
- STOP

## 2. UART Transmitter FSM

The UART Transmitter converts 8-bit parallel data into serial data.

### 2.1 FSM States

| State | Description |
|---|---|
| IDLE | Waits for transmission request |
| START | Sends start bit (Logic 0) |
| DATA | Sends 8 data bits, LSB first |
| STOP | Sends stop bit (Logic 1) |

### 2.2 State Transitions

| Current State | Condition | Next State |
|---|---|---|
| IDLE | tx_start AND baud_tick | START |
| START | baud_tick | DATA |
| DATA | baud_tick and bit_index < 7 | DATA |
| DATA | baud_tick and bit_index = 7 | STOP |
| STOP | baud_tick | IDLE |

### 2.3 Transmitter Operation

1. Initially, the transmitter remains in IDLE state.
2. When `tx_start` and `baud_tick` are HIGH together, input data is stored in `data_reg`.
3. The transmitter sends the start bit LOW.
4. Eight data bits are transmitted one by one, starting from the LSB.
5. After transmitting the eighth data bit, the transmitter sends the stop bit HIGH.
6. After the stop-bit interval, `tx_done` becomes HIGH for one clock cycle.
7. The transmitter returns to IDLE state.

### 2.4 Transmitter Output Signals

| Signal | Function |
|---|---|
| tx | Serial data output |
| tx_busy | Indicates active transmission |
| tx_done | Indicates completed transmission |

## 3. UART Receiver FSM

The UART Receiver converts incoming serial data into 8-bit parallel data.

### 3.1 FSM States

| State | Description |
|---|---|
| IDLE | Waits for incoming start bit |
| START | Validates the start bit near its middle |
| DATA | Receives 8 data bits |
| STOP | Checks the stop bit |

### 3.2 State Transitions

| Current State | Condition | Next State |
|---|---|---|
| IDLE | Synchronized RX = 0 | START |
| START | Counter = 0 and RX = 0 | DATA |
| START | Counter = 0 and RX = 1 | IDLE |
| DATA | Counter = 0 and bit_index < 7 | DATA |
| DATA | Counter = 0 and bit_index = 7 | STOP |
| STOP | Counter = 0 | IDLE |

### 3.3 Receiver Operation

1. The receiver waits for the start bit.
2. The asynchronous RX signal passes through a two-stage synchronizer.
3. When RX becomes LOW, the receiver enters START state.
4. The receiver waits approximately half a bit period and validates the start bit.
5. If valid, the receiver samples eight data bits at one-bit intervals.
6. Data bits are stored in `data_reg`, starting from bit 0.
7. After receiving all eight bits, the receiver enters STOP state.
8. The stop bit is checked:
   - HIGH: Received data is transferred to `rx_data` and `rx_done` pulses HIGH.
   - LOW: `rx_error` pulses HIGH.
9. The receiver returns to IDLE state.

### 3.4 Receiver Output Signals

| Signal | Function |
|---|---|
| rx_data | Received 8-bit parallel data |
| rx_busy | Indicates active reception |
| rx_done | Indicates successful reception |
| rx_error | Indicates invalid stop bit |

## 4. FSM Reset Behaviour

Both transmitter and receiver use asynchronous active-HIGH reset.

When reset is asserted:

- TX returns to IDLE.
- RX returns to IDLE.
- TX output becomes HIGH.
- Busy and completion indicators are cleared.
- Receiver error indication is cleared.

## 5. Conclusion

The UART Transmitter and Receiver use separate four-state FSMs to control serial communication.

The transmitter converts parallel data into serial data, while the receiver converts serial data into parallel data.

FSM-based control provides an organized approach to data transmission, reception, and error detection.
