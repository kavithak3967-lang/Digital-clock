`timescale 1ns/1ps

module digital_clock_tb;

    // Small value for fast simulation
    parameter CLK_FREQ = 10;

    reg clk;
    reg reset;

    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;

    // Instantiate digital clock
    digital_clock #(
        .CLK_FREQ(CLK_FREQ)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Display time
    always @(posedge clk) begin
        if (!reset) begin
            $display(
                "Time = %02d:%02d:%02d",
                hours,
                minutes,
                seconds
            );
        end
    end

    initial begin

        // Generate waveform
        $dumpfile("digital_clock.vcd");
        $dumpvars(0, digital_clock_tb);

        clk   = 0;
        reset = 1;

        // Reset
        #20;
        reset = 0;

        // Run clock
        #700;

        $display("");
        $display("========================");
        $display("DIGITAL CLOCK SIMULATION");
        $display("========================");

        $display(
            "Final Time = %02d:%02d:%02d",
            hours,
            minutes,
            seconds
        );

        #20;
        $finish;

    end

endmodule