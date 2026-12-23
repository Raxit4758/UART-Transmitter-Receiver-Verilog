`timescale 1ns/1ps

module tb_baud_generator;

    reg clk;
    reg reset;
    wire baud_tick;

    integer tick_count;

    baud_generator #(
        .CLOCK_FREQ(50000000),
        .BAUD_RATE(9600)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick)
    );

    always #10 clk = ~clk;

    initial begin

        $dumpfile("../results/baud_generator.vcd");
        $dumpvars(0, tb_baud_generator);

        clk = 0;
        reset = 1;
        tick_count = 0;

        #40;
        reset = 0;

        repeat (10500) begin
            @(posedge clk);

            if (baud_tick)
                tick_count = tick_count + 1;
        end

        $display("Total Baud Ticks = %0d", tick_count);

        if (tick_count == 2)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;

    end

endmodule
