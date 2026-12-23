`timescale 1ns/1ps

module tb_uart_reset;

    reg clk;
    reg reset;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire [7:0] rx_data;
    wire tx_busy, tx_done;
    wire rx_busy, rx_done, rx_error;

    integer pass_count;
    integer fail_count;

    uart_top DUT (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .rx_data(rx_data),
        .tx_busy(tx_busy),
        .tx_done(tx_done),
        .rx_busy(rx_busy),
        .rx_done(rx_done),
        .rx_error(rx_error)
    );

    always #10 clk = ~clk;

    initial begin
        $dumpfile("../results/uart_reset.vcd");
        $dumpvars(0, tb_uart_reset);

        clk = 0;
        reset = 1;
        tx_start = 0;
        tx_data = 8'hA5;

        pass_count = 0;
        fail_count = 0;

        // Initial reset
        #100;
        reset = 0;

        // Start transmission
        @(negedge clk);
        tx_start = 1;

        wait(tx_busy == 1);

        @(negedge clk);
        tx_start = 0;

        // Allow transmission to begin
        #50000;

        // Apply reset during transmission
        reset = 1;
        #100;

        reset = 0;
        #100;

        // Check reset recovery
        if (tx_busy == 0 && rx_busy == 0 && tx == 1) begin
            $display("PASS: UART Reset Recovery");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: UART Reset Recovery");
            fail_count = fail_count + 1;
        end

        $display("------------------------------");
        $display("RESET TEST PASS = %0d", pass_count);
        $display("RESET TEST FAIL = %0d", fail_count);
        $display("------------------------------");

        #100;
        $finish;
    end

    initial begin
        #2000000;
        $display("ERROR: Simulation Timeout");
        $finish;
    end

endmodule
