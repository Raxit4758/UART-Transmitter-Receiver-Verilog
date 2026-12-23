`timescale 1ns/1ps

module tb_uart_rx_error;

    reg clk;
    reg reset;
    reg baud_tick;
    reg rx;

    wire [7:0] rx_data;
    wire rx_done;
    wire rx_busy;
    wire rx_error;

    integer pass_count;
    integer fail_count;

    reg error_detected;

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

    // Monitor one-cycle error pulse
    always @(posedge clk) begin
        if (rx_error)
            error_detected = 1'b1;
    end

    task bit_delay;
        begin
            repeat (5208) @(posedge clk);
        end
    endtask

    task send_invalid_frame;
        input [7:0] data;
        integer i;
        begin
            @(negedge clk);
            rx = 0;
            bit_delay();

            for (i = 0; i < 8; i = i + 1) begin
                rx = data[i];
                bit_delay();
            end

            rx = 0; // Invalid stop bit
            bit_delay();

            rx = 1;
            repeat (10) @(posedge clk);
        end
    endtask

    initial begin
        $dumpfile("../results/uart_rx_error.vcd");
        $dumpvars(0, tb_uart_rx_error);

        clk = 0;
        reset = 1;
        baud_tick = 0;
        rx = 1;

        pass_count = 0;
        fail_count = 0;
        error_detected = 0;

        #100;
        reset = 0;

        send_invalid_frame(8'hA5);

        #50;

        if (error_detected) begin
            $display("PASS: Invalid Stop Bit Detected");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Invalid Stop Bit Not Detected");
            fail_count = fail_count + 1;
        end

        $display("------------------------------");
        $display("ERROR TEST PASS = %0d", pass_count);
        $display("ERROR TEST FAIL = %0d", fail_count);
        $display("------------------------------");

        #100;
        $finish;
    end

    initial begin
        #1200000;
        $display("ERROR: Testbench Timeout");
        $finish;
    end

endmodule
