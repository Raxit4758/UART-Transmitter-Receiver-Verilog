`timescale 1ns/1ps

module uart_top (
    input wire clk,
    input wire reset,
    input wire tx_start,
    input wire [7:0] tx_data,

    output wire tx,
    output wire [7:0] rx_data,
    output wire tx_busy,
    output wire tx_done,
    output wire rx_busy,
    output wire rx_done,
    output wire rx_error
);

    wire baud_tick;

    // Baud Generator
    baud_generator BAUD_GEN (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick)
    );

    // UART Transmitter
    uart_tx TX (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    // UART Receiver
    uart_rx RX (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .rx(tx),
        .rx_data(rx_data),
        .rx_done(rx_done),
        .rx_busy(rx_busy),
        .rx_error(rx_error)
    );

endmodule
