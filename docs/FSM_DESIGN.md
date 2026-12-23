# UART Transmitter and Receiver – FSM Design

## 1. UART Transmitter FSM

The UART Transmitter uses a Finite State Machine (FSM) with four states.

### States

| State | Description |
|---|---|
| IDLE | Waits for transmission request |
| START | Sends the start bit (Logic 0) |
| DATA | Sends 8 data bits, LSB first |
| STOP | Sends the stop bit (Logic 1) |

### State Transition

```text
       +------+
       | IDLE |
       +------+
           |
      tx_start
           |
           v
       +-------+
       | START |
       +-------+
           |
       baud_tick
           |
           v
       +------+
       | DATA |
       +------+
           |
      8 bits sent
           |
           v
       +------+
       | STOP |
       +------+
           |
       baud_tick
           |
           v
       +------+
       | IDLE |
       +------+
```

## 2. UART Receiver FSM

The UART Receiver uses four states to receive serial data.

### States

| State | Description |
|---|---|
| IDLE | Waits for start bit |
| START | Confirms start bit at its middle |
| DATA | Samples 8 data bits |
| STOP | Checks stop bit and generates output |

### State Transition

```text
       +------+
       | IDLE |
       +------+
           |
      RX = 0
           |
           v
       +-------+
       | START |
       +-------+
           |
    Start bit valid
           |
           v
       +------+
       | DATA |
       +------+
           |
      8 bits received
           |
           v
       +------+
       | STOP |
       +------+
           |
       Stop bit check
           |
           v
       +------+
       | IDLE |
       +------+
```

## 3. Conclusion

Both UART Transmitter and Receiver use FSM-based control logic.

The transmitter converts parallel data into serial data, while the receiver converts serial data into parallel data.
