`timescale 1ns/1ps

module tb_uart_rx;

    reg clk;
    reg reset;
    reg baud_tick;
    reg rx;

    wire [7:0] rx_data;
    wire rx_done;
    wire rx_busy;
    wire rx_error;

    integer i;
    reg [7:0] test_data;

    uart_rx DUT (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .rx(rx),
        .rx_data(rx_data),
        .rx_done(rx_done),
        .rx_busy(rx_busy),
        .rx_error(rx_error)
    );

    always #10 clk = ~clk;

    task generate_tick;
    begin
        @(negedge clk);
        baud_tick = 1;

        @(negedge clk);
        baud_tick = 0;
    end
    endtask

    initial begin

        $dumpfile("../results/uart_rx.vcd");
        $dumpvars(0, tb_uart_rx);

        clk = 0;
        reset = 1;
        baud_tick = 0;
        rx = 1;
        test_data = 8'hA5;

        #50;
        reset = 0;

        // Start bit
        @(negedge clk);
        rx = 0;
        generate_tick();

        // Data bits - LSB first
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            rx = test_data[i];
            generate_tick();
        end

        // Stop bit
        @(negedge clk);
        rx = 1;
        generate_tick();

        #1;

        if (rx_data == test_data)
            $display("DATA CHECK: PASS");
        else
            $display("DATA CHECK: FAIL");

        if (rx_done)
            $display("RX DONE: PASS");
        else
            $display("RX DONE: FAIL");

        if (!rx_error)
            $display("RX ERROR CHECK: PASS");
        else
            $display("RX ERROR CHECK: FAIL");

        $display("Received Data = %h", rx_data);

        #40;
        $finish;

    end

endmodule
