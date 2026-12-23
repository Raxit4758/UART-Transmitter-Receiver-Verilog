
`timescale 1ns/1ps

module tb_uart_rx_false_start;

    reg clk;
    reg reset;
    reg rx;

    wire [7:0] rx_data;
    wire rx_done;
    wire rx_busy;
    wire rx_error;

    integer pass_count;
    integer fail_count;

    reg unexpected_done;
    reg unexpected_error;

    localparam CLKS_PER_BIT = 5208;

    uart_rx DUT (
        .clk(clk),
        .reset(reset),
        .baud_tick(1'b0),
        .rx(rx),
        .rx_data(rx_data),
        .rx_done(rx_done),
        .rx_busy(rx_busy),
        .rx_error(rx_error)
    );

    always #10 clk = ~clk;

    // Monitor unexpected pulses
    always @(posedge clk) begin
        if (rx_done)
            unexpected_done = 1'b1;

        if (rx_error)
            unexpected_error = 1'b1;
    end

    initial begin

        clk = 0;
        reset = 1;
        rx = 1;

        pass_count = 0;
        fail_count = 0;

        unexpected_done = 0;
        unexpected_error = 0;

        #100;
        reset = 0;

        // Wait for receiver to become ready
        repeat(10) @(posedge clk);

        // Apply short LOW pulse (false start bit)
        @(negedge clk);
        rx = 0;

        repeat(CLKS_PER_BIT/4) @(negedge clk);

        // Return RX line to HIGH before half-bit sampling
        rx = 1;

        // Wait for receiver to reject false start
        repeat(CLKS_PER_BIT) @(negedge clk);

        #1;

        if (!unexpected_done &&
            !unexpected_error &&
            !rx_busy) begin

            $display("PASS: False Start Bit Rejected");
            pass_count = pass_count + 1;

        end
        else begin

            $display("FAIL: False Start Detection");
            fail_count = fail_count + 1;

        end

        $display("--------------------------------");
        $display("FALSE START TEST PASS = %0d", pass_count);
        $display("FALSE START TEST FAIL = %0d", fail_count);

        if (fail_count == 0)
            $display("FALSE START TEST PASSED");
        else
            $display("FALSE START TEST FAILED");

        #100;
        $finish;

    end

endmodule
