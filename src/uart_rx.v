
`timescale 1ns/1ps

module uart_rx #(
    parameter CLOCK_FREQ = 50000000,
    parameter BAUD_RATE  = 9600
)(
    input clk,
    input reset,
    input baud_tick,  // Kept for compatibility with uart_top
    input rx,

    output reg [7:0] rx_data,
    output reg rx_done,
    output reg rx_busy,
    output reg rx_error
);

    // Number of clock cycles per UART bit
    localparam CLKS_PER_BIT = CLOCK_FREQ / BAUD_RATE;

    // UART receiver states
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [31:0] clock_count;
    reg [2:0] bit_index;
    reg [7:0] data_reg;

    // Synchronize asynchronous RX input
    reg rx_sync_1;
    reg rx_sync_2;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            rx_sync_1 <= 1'b1;
            rx_sync_2 <= 1'b1;
        end
        else begin
            rx_sync_1 <= rx;
            rx_sync_2 <= rx_sync_1;
        end
    end

    // UART Receiver FSM
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state       <= IDLE;
            clock_count <= 0;
            bit_index   <= 0;
            data_reg    <= 0;
            rx_data     <= 0;
            rx_done     <= 0;
            rx_busy     <= 0;
            rx_error    <= 0;
        end
        else begin

            // Default pulse signals
            rx_done  <= 1'b0;
            rx_error <= 1'b0;

            case (state)

                // Wait for Start Bit
                IDLE: begin
                    rx_busy <= 1'b0;

                    if (rx_sync_2 == 1'b0) begin
                        state       <= START;
                        clock_count <= (CLKS_PER_BIT / 2) - 1;
                        rx_busy     <= 1'b1;
                    end
                end

                // Verify Start Bit at its middle
                START: begin
                    if (clock_count == 0) begin
                        if (rx_sync_2 == 1'b0) begin
                            state       <= DATA;
                            clock_count <= CLKS_PER_BIT - 1;
                            bit_index   <= 0;
                        end
                        else begin
                            state   <= IDLE;
                            rx_busy <= 1'b0;
                        end
                    end
                    else begin
                        clock_count <= clock_count - 1;
                    end
                end

                // Receive 8 Data Bits (LSB First)
                DATA: begin
                    if (clock_count == 0) begin
                        data_reg[bit_index] <= rx_sync_2;
                        clock_count <= CLKS_PER_BIT - 1;

                        if (bit_index == 7) begin
                            state <= STOP;
                        end
                        else begin
                            bit_index <= bit_index + 1;
                        end
                    end
                    else begin
                        clock_count <= clock_count - 1;
                    end
                end

                // Check Stop Bit
                STOP: begin
                    if (clock_count == 0) begin
                        if (rx_sync_2 == 1'b1) begin
                            rx_data <= data_reg;
                            rx_done <= 1'b1;
                        end
                        else begin
                            rx_error <= 1'b1;
                        end

                        state   <= IDLE;
                        rx_busy <= 1'b0;
                    end
                    else begin
                        clock_count <= clock_count - 1;
                    end
                end

                default: begin
                    state   <= IDLE;
                    rx_busy <= 1'b0;
                end

            endcase
        end
    end

endmodule
