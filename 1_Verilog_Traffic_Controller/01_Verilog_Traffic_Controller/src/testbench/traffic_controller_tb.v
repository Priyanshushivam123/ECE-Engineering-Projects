
`timescale 1ns/1ps

module traffic_controller_tb;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    traffic_controller #(
        .TICKS_PER_STATE(3)
    ) uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #150;

        $display("Simulation completed.");
        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t RED=%b YELLOW=%b GREEN=%b",
            $time, red, yellow, green
        );
    end

endmodule
