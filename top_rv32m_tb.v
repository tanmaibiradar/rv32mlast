`timescale 1ns/1ps

module top_rv32m_tb;

  reg clk;
  reg rst;
  reg en;
  wire [31:0] dbg_pc;
wire [31:0] dbg_inst;
wire [31:0] dbg_rs1;
wire [31:0] dbg_rs2;
wire [31:0] dbg_alu_out;

top_rv32m uut (
  .clk(clk),
  .rst(rst),
  .en(en),
  .dbg_pc(dbg_pc),
  .dbg_inst(dbg_inst),
  .dbg_rs1(dbg_rs1),
  .dbg_rs2(dbg_rs2),
  .dbg_alu_out(dbg_alu_out)
);


  // Clock generation: 10 ns period
  always #5 clk = ~clk;

  // Initialization
  initial begin
    clk = 0;
    rst = 1;
    en  = 0;

    #20;        // hold reset
    rst = 0;
    en  = 1;    // start CPU

    #500;       // run simulation
    $finish;
  end

  // Dump waveform
  

endmodule
