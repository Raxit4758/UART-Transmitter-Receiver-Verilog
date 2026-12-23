`timescale 1ns/1ps

module tb_uart_top;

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

    task send_data;
        input [7:0] data;
        begin
            @(negedge clk);
            tx_data = data;
            tx_start = 1;

            wait(tx_busy == 1);

            @(negedge clk);
            tx_start = 0;

            wait(rx_done == 1);
            #1;

            if (rx_data == data && !rx_error) begin
                $display("PASS: Sent=%h Received=%h",
                         data, rx_data);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: Sent=%h Received=%h",
                         data, rx_data);
                fail_count = fail_count + 1;
            end

            wait(tx_done == 1);
            @(negedge clk);
        end
    endtask

    initial begin
        $dumpfile("results/uart_loopback.vcd");
        $dumpvars(0, tb_uart_top);

        clk = 0;
        reset = 1;
        tx_start = 0;
        tx_data = 0;

        pass_count = 0;
        fail_count = 0;

        #100;
        reset = 0;

send_data(8'hA5);
send_data(8'h3C);
send_data(8'h55);
send_data(8'hAA);
send_data(8'h00);
send_data(8'hFF);
send_data(8'hF0);
send_data(8'h0F);
send_data(8'h81);
send_data(8'h7E);

        $display("------------------------------");
        $display("TOTAL PASS = %0d", pass_count);
        $display("TOTAL FAIL = %0d", fail_count);
        $display("------------------------------");

        if (fail_count == 0)
            $display("UART LOOPBACK TEST PASSED");
        else
            $display("UART LOOPBACK TEST FAILED");

        #100;
        $finish;
    end

    initial begin
        #15000000;
        $display("ERROR: Simulation Timeout");
        $finish;
    end

endmodule
