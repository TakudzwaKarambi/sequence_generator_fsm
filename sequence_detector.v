module sequence_generator (
    input clk,
    input reset,
    output reg out
);
    // Define states using parameters
    parameter S0 = 3'b000,
              S1 = 3'b001,
              S2 = 3'b010,
              S3 = 3'b011,
              S4 = 3'b100;

    reg [2:0] state;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S0;
            out <= 0;
        end else begin
            case (state)
                S0: begin state <= S1; out <= 1; end // Output 1
                S1: begin state <= S2; out <= 0; end // Output 0
                S2: begin state <= S3; out <= 1; end // Output 1
                S3: begin state <= S4; out <= 1; end // Output 1
                S4: begin state <= S0; out <= 0; end // Loop
                default: begin state <= S0; out <= 0; end
            endcase
        end
    end
endmodule

`timescale 1ns / 1ps
module testbench;

    reg clk, reset;
    wire out;

    sequence_generator uut (
        .clk(clk),
        .reset(reset),
        .out(out)
    );

    initial begin
        // Generate dump file for GTKWave
        $dumpfile("waveform.vcd");
        $dumpvars(0, testbench);

        // Initialize signals
        clk = 0;
        reset = 1;

        // Apply reset for a few cycles
        #10 reset = 0;

        // Run simulation for 100 ns
        #100 $finish;
    end

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

endmodule
