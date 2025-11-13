`timescale 1ns / 1ps

module design_1_wrapper_tb;

    // Testbench signals
    reg [7:0] A;
    reg [7:0] A2;
    reg [7:0] B;
    reg [7:0] B2;
    wire [15:0] S0;

    // Instantiate the DUT (Device Under Test)
    design_1_wrapper uut (
        .A(A),
        .A2(A2),
        .B(B),
        .B2(B2),
        .S0(S0)
    );

    // Test stimulus
    initial begin
        $display("------------------------------------------------------");
        $display("Starting simulation for design_1_wrapper (2x2 element)");
        $display("Time | A  A2  B  B2 | S0");
        $display("------------------------------------------------------");

        // Initialize inputs
        A  = 0; A2 = 0;
        B  = 0; B2 = 0;
        #10;

        // Test Case 1
        A  = 8'd3;  B  = 8'd2;
        A2 = 8'd1;  B2 = 8'd4;    // S0 = (3*2) + (1*4) = 10
        #10;
        $display("%4t | %3d %3d %3d %3d | %5d", $time, A, A2, B, B2, S0);

        // Test Case 2
        A  = 8'd5;  B  = 8'd6;
        A2 = 8'd2;  B2 = 8'd3;    // S0 = (5*6) + (2*3) = 36
        #10;
        $display("%4t | %3d %3d %3d %3d | %5d", $time, A, A2, B, B2, S0);

        // Test Case 3
        A  = 8'd10; B  = 8'd10;
        A2 = 8'd5;  B2 = 8'd5;    // S0 = (10*10) + (5*5) = 125
        #10;
        $display("%4t | %3d %3d %3d %3d | %5d", $time, A, A2, B, B2, S0);

        // Test Case 4 (random)
        A  = 8'd7;  B  = 8'd9;
        A2 = 8'd4;  B2 = 8'd2;    // S0 = (7*9) + (4*2) = 63 + 8 = 71
        #10;
        $display("%4t | %3d %3d %3d %3d | %5d", $time, A, A2, B, B2, S0);

        // End simulation
        #10;
        $display("------------------------------------------------------");
        $display("Simulation complete.");
        $stop;
    end

endmodule
