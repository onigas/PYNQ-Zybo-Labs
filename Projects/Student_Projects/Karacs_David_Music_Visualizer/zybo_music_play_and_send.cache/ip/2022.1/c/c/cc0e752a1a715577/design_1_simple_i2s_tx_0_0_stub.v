// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.1 (win64) Build 3526262 Mon Apr 18 15:48:16 MDT 2022
// Date        : Wed Dec  2 23:08:29 2026
// Host        : DESKTOP-L4444N9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_simple_i2s_tx_0_0_stub.v
// Design      : design_1_simple_i2s_tx_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "simple_i2s_tx,Vivado 2022.1" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(aclk, aresetn, mclk, s_axis_tdata, s_axis_tvalid, 
  s_axis_tready, s_axis_tlast, bclk, lrclk, sdata)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,mclk,s_axis_tdata[31:0],s_axis_tvalid,s_axis_tready,s_axis_tlast,bclk,lrclk,sdata" */;
  input aclk;
  input aresetn;
  input mclk;
  input [31:0]s_axis_tdata;
  input s_axis_tvalid;
  output s_axis_tready;
  input s_axis_tlast;
  output bclk;
  output lrclk;
  output sdata;
endmodule
