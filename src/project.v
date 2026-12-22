/*
 * 4-bit signed MAC + ReLU inference unit (Tiny Tapeout project)
 *
 * Computes y = clamp(ReLU(acc), 0, 255) where
 *   acc <- sat12(acc + signed4(x) * signed4(w))  when acc_en = 1
 *   acc <- 0                                     when clr = 1 or !rst_n
 *
 * Interface:
 *   ui_in[3:0]  : signed 4-bit activation x (two's complement, -8..7)
 *   ui_in[7:4]  : signed 4-bit weight w (two's complement, -8..7)
 *   uio_in[0]   : acc_en (accumulate enable)
 *   uio_in[1]   : clr    (synchronous clear, priority over acc_en)
 *   uo_out[7:0] : y = clamp(ReLU(acc), 0, 255)
 *   uio_out[0]  : sat = 1 when acc > 255 and y is clipped to 255
 *   uio_oe      : 8'b0000_0001 (only uio_out[0] is driven)
 *
 * SPDX-License-Identifier: Apache-2.0
 */

`timescale 1ns / 1ps
`default_nettype none

module tt_um_wontufree_mac_relu (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

  // ---------------------------------------------------------------------------
  // Input decoding and signed 4x4 multiply
  // ---------------------------------------------------------------------------
  wire signed [3:0] x = ui_in[3:0];
  wire signed [3:0] w = ui_in[7:4];

  // Sign-extend to 8 bits. The product of two 4-bit signed numbers is in
  // [-64, 64], so an 8-bit signed result is exact.
  wire signed [7:0] x_ext = {{4{x[3]}}, x};
  wire signed [7:0] w_ext = {{4{w[3]}}, w};
  wire signed [7:0] prod  = x_ext * w_ext;

  // ---------------------------------------------------------------------------
  // 12-bit saturating accumulator
  // ---------------------------------------------------------------------------
  reg  signed [11:0] acc_q;

  wire signed [12:0] acc_ext  = {{1{acc_q[11]}}, acc_q};
  wire signed [12:0] prod_ext = {{5{prod[7]}}, prod};
  wire signed [12:0] sum      = acc_ext + prod_ext;

  localparam signed [12:0] ACC_MAX = 13'sd2047;
  localparam signed [12:0] ACC_MIN = -13'sd2048;

  wire signed [11:0] next_acc = (sum > ACC_MAX) ? 12'sd2047 :
                                (sum < ACC_MIN) ? 12'sh800 : sum[11:0];

  wire acc_en = uio_in[0];
  wire clr    = uio_in[1];

  always @(posedge clk) begin
    if (!rst_n)
      acc_q <= 12'sd0;
    else if (clr)
      acc_q <= 12'sd0;
    else if (acc_en)
      acc_q <= next_acc;
  end

  // ---------------------------------------------------------------------------
  // ReLU and output saturation (clamp to 0..255)
  // ---------------------------------------------------------------------------
  wire signed [11:0] acc_signed = acc_q;
  wire acc_positive = (acc_signed > 12'sd0);
  wire acc_over_255 = (acc_signed > 12'sd255);

  assign uo_out  = !acc_positive ? 8'd0 :
                   acc_over_255  ? 8'd255 : acc_q[7:0];
  assign uio_out = {7'd0, acc_over_255};
  assign uio_oe  = 8'b0000_0001;

  // Keep unused pins referenced (ena is a global chip-select in Tiny Tapeout).
  wire _unused = &{ena, uio_in[7:2], 1'b0};

endmodule
