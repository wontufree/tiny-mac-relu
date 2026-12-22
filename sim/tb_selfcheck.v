`default_nettype none
`timescale 1ns / 1ps

// Self-checking testbench for local Icarus Verilog regression.
// Reads test/stim.mem and test/exp.mem generated from scripts/golden_model.py.
module tb_selfcheck;

  localparam integer MAX_VECS = 4096;
  reg [10:0] stim [0:MAX_VECS-1];
  reg [8:0]  exp  [0:MAX_VECS-1];
  `include "vector_count.vh"

  reg        clk;
  reg        rst_n;
  reg        ena;
  reg [7:0]  ui_in;
  reg [7:0]  uio_in;
  wire [7:0] uo_out;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;

  integer i;
  integer errors;

  tt_um_wontufree_mac_relu dut (
      .ui_in  (ui_in),
      .uo_out (uo_out),
      .uio_in (uio_in),
      .uio_out(uio_out),
      .uio_oe (uio_oe),
      .ena    (ena),
      .clk    (clk),
      .rst_n  (rst_n)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("build/wave.vcd");
    $dumpvars(0, tb_selfcheck);
    $readmemh("test/stim.mem", stim, 0, VEC_COUNT - 1);
    $readmemh("test/exp.mem", exp, 0, VEC_COUNT - 1);

    ena = 1'b1;
    rst_n = 1'b0;
    ui_in = 8'h00;
    uio_in = 8'h00;
    errors = 0;

    for (i = 0; i < VEC_COUNT; i = i + 1) begin
      @(negedge clk);
      rst_n  = stim[i][10];
      uio_in = {6'b000000, stim[i][9], stim[i][8]}; // bit1=clr, bit0=acc_en
      ui_in  = stim[i][7:0];
      @(posedge clk);
      #1;
      if ((uo_out !== exp[i][7:0]) || (uio_out[0] !== exp[i][8]) ||
          (uio_oe !== 8'b0000_0001) || (uio_out[7:1] !== 7'b0000000)) begin
        errors = errors + 1;
        if (errors <= 20)
          $display("MISMATCH vec=%0d stim=%03h exp=%03h got_y=%02h got_uio_out=%02h",
                   i, stim[i], exp[i], uo_out, uio_out);
      end
    end

    if (errors == 0)
      $display("PASS: %0d vectors, 0 mismatches", VEC_COUNT);
    else
      $display("FAIL: %0d mismatches out of %0d vectors", errors, VEC_COUNT);
    $finish;
  end

endmodule
