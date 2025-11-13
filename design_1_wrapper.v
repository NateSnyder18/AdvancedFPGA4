//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Wed Nov 12 21:32:49 2025
//Host        : JARVIS running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (A,
    A2,
    B,
    B2,
    S0,
    clk);
  input [7:0]A;
  input [7:0]A2;
  input [7:0]B;
  input [7:0]B2;
  output [15:0]S0;
  input clk;

  wire [7:0]A;
  wire [7:0]A2;
  wire [7:0]B;
  wire [7:0]B2;
  wire [15:0]S0;
  wire clk;

  design_1 design_1_i
       (.A(A),
        .A2(A2),
        .B(B),
        .B2(B2),
        .S0(S0),
        .clk(clk));
endmodule
