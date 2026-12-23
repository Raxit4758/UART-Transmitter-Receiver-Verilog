`timescale 1ns/1ps

module tb_uart_tx;

    reg clk, reset, baud_tick, tx_start;
    reg [7:0] tx_data;

    wire tx, tx_busy, tx_done;

    integer i;
    reg [7:0] received_data;

    uart_tx DUT (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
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

        $dumpfile("../results/uart_tx.vcd");
        $dumpvars(0, tb_uart_tx);

        clk = 0;
        reset = 1;
        baud_tick = 0;
        tx_start = 0;
        tx_data = 8'hA5;
        received_data = 0;

        #50;
        reset = 0;

        // Start transmission
        @(negedge clk);
        tx_start = 1;

        generate_tick();

        @(negedge clk);
        tx_start = 0;

        // Start bit duration
        generate_tick();

        // Receive 8 data bits
        for (i = 0; i < 8; i = i + 1) begin
            received_data[i] = tx;
            generate_tick();
        end

        // Stop bit
        if (tx == 1)
            $display("STOP BIT: PASS");
        else
            $display("STOP BIT: FAIL");

        // Complete STOP state
        generate_tick();

        if (received_data == tx_data)
            $display("DATA CHECK: PASS");
        else
            $display("DATA CHECK: FAIL");

        if (tx_done == 1)
            $display("TX DONE: PASS");

        if (tx_busy == 0)
            $display("TX BUSY: PASS");

        $display("UART TX TEST COMPLETED");

        #40;
        $finish;

    end

endmodule
