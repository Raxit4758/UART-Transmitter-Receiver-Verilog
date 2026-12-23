`timescale 1ns/1ps

module uart_tx (
    input wire clk,
    input wire reset,
    input wire baud_tick,

    input wire tx_start,
    input wire [7:0] tx_data,

    output reg tx,
    output reg tx_busy,
    output reg tx_done
);

    // FSM States
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;

    reg [7:0] data_reg;
    reg [2:0] bit_index;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state     <= IDLE;
            data_reg  <= 8'b0;
            bit_index <= 0;

            tx        <= 1'b1;
            tx_busy   <= 1'b0;
            tx_done   <= 1'b0;
        end

        else begin

            tx_done <= 1'b0;

            case (state)

                IDLE: begin

                    tx      <= 1'b1;
                    tx_busy <= 1'b0;

                    if (tx_start && baud_tick) begin

                        data_reg  <= tx_data;
                        bit_index <= 0;

                        tx        <= 1'b0;
                        tx_busy   <= 1'b1;

                        state <= START;

                    end
                end

                START: begin

                    if (baud_tick) begin

                        tx <= data_reg[0];
                        state <= DATA;

                    end
                end

                DATA: begin

                    if (baud_tick) begin

                        if (bit_index < 7) begin

                            bit_index <= bit_index + 1;

                            tx <= data_reg[bit_index + 1];

                        end

                        else begin

                            tx <= 1'b1;
                            state <= STOP;

                        end
                    end
                end

                STOP: begin

                    if (baud_tick) begin

                        state   <= IDLE;
                        tx_busy <= 1'b0;
                        tx_done <= 1'b1;

                    end
                end

                default: begin
                    state <= IDLE;
                    tx <= 1'b1;
                    tx_busy <= 1'b0;
                end

            endcase
        end
    end

endmodule
