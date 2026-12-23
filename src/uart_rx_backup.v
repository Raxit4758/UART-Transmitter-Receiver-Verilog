`timescale 1ns/1ps

module uart_rx (
    input wire clk,
    input wire reset,
    input wire baud_tick,
    input wire rx,

    output reg [7:0] rx_data,
    output reg rx_done,
    output reg rx_busy,
    output reg rx_error
);

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [2:0] bit_index;
    reg [7:0] data_reg;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state     <= IDLE;
            bit_index <= 0;
            data_reg  <= 0;
            rx_data   <= 0;
            rx_done   <= 0;
            rx_busy   <= 0;
            rx_error  <= 0;
        end

        else begin

            rx_done <= 0;

            case (state)

                IDLE: begin
                    rx_busy <= 0;
                    rx_error <= 0;

                    if (rx == 0) begin
                        state <= START;
                        rx_busy <= 1;
                    end
                end

                START: begin
                    if (baud_tick) begin
                        if (rx == 0) begin
                            bit_index <= 0;
                            state <= DATA;
                        end
                        else begin
                            state <= IDLE;
                            rx_busy <= 0;
                        end
                    end
                end

                DATA: begin
                    if (baud_tick) begin
                        data_reg[bit_index] <= rx;

                        if (bit_index == 7)
                            state <= STOP;
                        else
                            bit_index <= bit_index + 1;
                    end
                end

                STOP: begin
                    if (baud_tick) begin
                        if (rx == 1) begin
                            rx_data <= data_reg;
                            rx_done <= 1;
                        end
                        else begin
                            rx_error <= 1;
                        end

                        rx_busy <= 0;
                        state <= IDLE;
                    end
                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule
