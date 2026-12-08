// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.1 (win64) Build 3526262 Mon Apr 18 15:48:16 MDT 2022
// Date        : Wed Dec  2 23:08:29 2026
// Host        : DESKTOP-L4444N9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_simple_i2s_tx_0_0_sim_netlist.v
// Design      : design_1_simple_i2s_tx_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_simple_i2s_tx_0_0,simple_i2s_tx,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "simple_i2s_tx,Vivado 2022.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (aclk,
    aresetn,
    mclk,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tlast,
    bclk,
    lrclk,
    sdata);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input mclk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [31:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input s_axis_tlast;
  output bclk;
  output lrclk;
  output sdata;

  wire aclk;
  wire aresetn;
  wire bclk;
  wire lrclk;
  wire mclk;
  wire [31:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire sdata;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .bclk(bclk),
        .lrclk(lrclk),
        .mclk(mclk),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid),
        .sdata(sdata));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx
   (bclk,
    s_axis_tready,
    sdata,
    lrclk,
    s_axis_tvalid,
    mclk,
    aclk,
    s_axis_tdata,
    aresetn);
  output bclk;
  output s_axis_tready;
  output sdata;
  output lrclk;
  input s_axis_tvalid;
  input mclk;
  input aclk;
  input [31:0]s_axis_tdata;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire bclk;
  wire \bit_cnt[6]_i_2_n_0 ;
  wire \bit_cnt[7]_i_2_n_0 ;
  wire \bit_cnt[7]_i_3_n_0 ;
  wire \bit_cnt_reg_n_0_[0] ;
  wire \bit_cnt_reg_n_0_[2] ;
  wire \bit_cnt_reg_n_0_[3] ;
  wire \bit_cnt_reg_n_0_[4] ;
  wire \bit_cnt_reg_n_0_[5] ;
  wire \bit_cnt_reg_n_0_[6] ;
  wire \bit_cnt_reg_n_0_[7] ;
  wire buf_valid_aclk;
  wire buf_valid_aclk_i_1_n_0;
  wire [31:0]latched_sample;
  wire lrclk;
  wire lrclk_i_1_n_0;
  wire mclk;
  wire p_0_in;
  wire [7:0]p_0_in__0;
  wire p_1_in;
  wire [2:0]req_sync_aclk;
  wire \req_sync_aclk[2]_i_1_n_0 ;
  wire [31:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire [31:0]sample_buf_aclk;
  wire \sample_buf_aclk[31]_i_1_n_0 ;
  wire sample_req_mclk;
  wire sample_req_mclk_i_1_n_0;
  wire sample_req_mclk_i_3_n_0;
  wire sdata;
  wire sdata_i_10_n_0;
  wire sdata_i_11_n_0;
  wire sdata_i_12_n_0;
  wire sdata_i_13_n_0;
  wire sdata_i_14_n_0;
  wire sdata_i_15_n_0;
  wire sdata_i_16_n_0;
  wire sdata_i_17_n_0;
  wire sdata_i_1_n_0;
  wire sdata_i_2_n_0;
  wire sdata_i_3_n_0;
  wire sdata_i_4_n_0;
  wire sdata_i_7_n_0;
  wire sdata_reg_i_5_n_0;
  wire sdata_reg_i_6_n_0;
  wire sdata_reg_i_8_n_0;
  wire sdata_reg_i_9_n_0;

  FDRE bclk_reg
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in),
        .Q(bclk),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \bit_cnt[0]_i_1 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \bit_cnt[1]_i_1 
       (.I0(p_0_in),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \bit_cnt[2]_i_1 
       (.I0(\bit_cnt_reg_n_0_[2] ),
        .I1(p_0_in),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \bit_cnt[3]_i_1 
       (.I0(\bit_cnt_reg_n_0_[3] ),
        .I1(p_0_in),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(\bit_cnt_reg_n_0_[2] ),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \bit_cnt[4]_i_1 
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(p_0_in),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \bit_cnt[5]_i_1 
       (.I0(\bit_cnt_reg_n_0_[5] ),
        .I1(\bit_cnt_reg_n_0_[3] ),
        .I2(p_0_in),
        .I3(\bit_cnt_reg_n_0_[0] ),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(\bit_cnt_reg_n_0_[4] ),
        .O(p_0_in__0[5]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \bit_cnt[6]_i_1 
       (.I0(\bit_cnt_reg_n_0_[6] ),
        .I1(\bit_cnt_reg_n_0_[4] ),
        .I2(\bit_cnt_reg_n_0_[2] ),
        .I3(\bit_cnt[6]_i_2_n_0 ),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(\bit_cnt_reg_n_0_[5] ),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \bit_cnt[6]_i_2 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(p_0_in),
        .O(\bit_cnt[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB8CC)) 
    \bit_cnt[7]_i_1 
       (.I0(\bit_cnt[7]_i_2_n_0 ),
        .I1(\bit_cnt_reg_n_0_[7] ),
        .I2(\bit_cnt[7]_i_3_n_0 ),
        .I3(\bit_cnt_reg_n_0_[6] ),
        .O(p_0_in__0[7]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \bit_cnt[7]_i_2 
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(p_0_in),
        .I3(\bit_cnt_reg_n_0_[0] ),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(\bit_cnt_reg_n_0_[5] ),
        .O(\bit_cnt[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \bit_cnt[7]_i_3 
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(p_0_in),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(\bit_cnt_reg_n_0_[5] ),
        .O(\bit_cnt[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[0] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[0]),
        .Q(\bit_cnt_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[1] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[1]),
        .Q(p_0_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[2] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[2]),
        .Q(\bit_cnt_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[3] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[3]),
        .Q(\bit_cnt_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[4] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[4]),
        .Q(\bit_cnt_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[5] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[5]),
        .Q(\bit_cnt_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[6] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[6]),
        .Q(\bit_cnt_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[7] 
       (.C(mclk),
        .CE(1'b1),
        .D(p_0_in__0[7]),
        .Q(\bit_cnt_reg_n_0_[7] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hE44E)) 
    buf_valid_aclk_i_1
       (.I0(buf_valid_aclk),
        .I1(s_axis_tvalid),
        .I2(req_sync_aclk[2]),
        .I3(req_sync_aclk[1]),
        .O(buf_valid_aclk_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    buf_valid_aclk_reg
       (.C(aclk),
        .CE(1'b1),
        .D(buf_valid_aclk_i_1_n_0),
        .Q(buf_valid_aclk),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[0] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[0]),
        .Q(latched_sample[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[10] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[10]),
        .Q(latched_sample[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[11] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[11]),
        .Q(latched_sample[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[12] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[12]),
        .Q(latched_sample[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[13] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[13]),
        .Q(latched_sample[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[14] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[14]),
        .Q(latched_sample[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[15] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[15]),
        .Q(latched_sample[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[16] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[16]),
        .Q(latched_sample[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[17] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[17]),
        .Q(latched_sample[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[18] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[18]),
        .Q(latched_sample[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[19] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[19]),
        .Q(latched_sample[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[1] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[1]),
        .Q(latched_sample[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[20] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[20]),
        .Q(latched_sample[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[21] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[21]),
        .Q(latched_sample[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[22] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[22]),
        .Q(latched_sample[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[23] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[23]),
        .Q(latched_sample[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[24] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[24]),
        .Q(latched_sample[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[25] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[25]),
        .Q(latched_sample[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[26] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[26]),
        .Q(latched_sample[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[27] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[27]),
        .Q(latched_sample[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[28] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[28]),
        .Q(latched_sample[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[29] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[29]),
        .Q(latched_sample[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[2] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[2]),
        .Q(latched_sample[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[30] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[30]),
        .Q(latched_sample[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[31] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[31]),
        .Q(latched_sample[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[3] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[3]),
        .Q(latched_sample[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[4] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[4]),
        .Q(latched_sample[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[5] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[5]),
        .Q(latched_sample[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[6] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[6]),
        .Q(latched_sample[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[7] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[7]),
        .Q(latched_sample[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[8] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[8]),
        .Q(latched_sample[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \latched_sample_reg[9] 
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(sample_buf_aclk[9]),
        .Q(latched_sample[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    lrclk_i_1
       (.I0(\bit_cnt_reg_n_0_[7] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(p_0_in),
        .I3(lrclk),
        .O(lrclk_i_1_n_0));
  FDRE lrclk_reg
       (.C(mclk),
        .CE(1'b1),
        .D(lrclk_i_1_n_0),
        .Q(lrclk),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \req_sync_aclk[2]_i_1 
       (.I0(aresetn),
        .O(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \req_sync_aclk_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(sample_req_mclk),
        .Q(req_sync_aclk[0]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \req_sync_aclk_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(req_sync_aclk[0]),
        .Q(req_sync_aclk[1]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \req_sync_aclk_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(req_sync_aclk[1]),
        .Q(req_sync_aclk[2]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s_axis_tready_INST_0
       (.I0(buf_valid_aclk),
        .O(s_axis_tready));
  LUT2 #(
    .INIT(4'h2)) 
    \sample_buf_aclk[31]_i_1 
       (.I0(s_axis_tvalid),
        .I1(buf_valid_aclk),
        .O(\sample_buf_aclk[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[0] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[0]),
        .Q(sample_buf_aclk[0]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[10] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[10]),
        .Q(sample_buf_aclk[10]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[11] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[11]),
        .Q(sample_buf_aclk[11]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[12] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[12]),
        .Q(sample_buf_aclk[12]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[13] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[13]),
        .Q(sample_buf_aclk[13]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[14] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[14]),
        .Q(sample_buf_aclk[14]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[15] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[15]),
        .Q(sample_buf_aclk[15]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[16] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[16]),
        .Q(sample_buf_aclk[16]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[17] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[17]),
        .Q(sample_buf_aclk[17]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[18] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[18]),
        .Q(sample_buf_aclk[18]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[19] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[19]),
        .Q(sample_buf_aclk[19]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[1] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[1]),
        .Q(sample_buf_aclk[1]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[20] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[20]),
        .Q(sample_buf_aclk[20]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[21] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[21]),
        .Q(sample_buf_aclk[21]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[22] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[22]),
        .Q(sample_buf_aclk[22]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[23] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[23]),
        .Q(sample_buf_aclk[23]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[24] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[24]),
        .Q(sample_buf_aclk[24]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[25] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[25]),
        .Q(sample_buf_aclk[25]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[26] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[26]),
        .Q(sample_buf_aclk[26]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[27] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[27]),
        .Q(sample_buf_aclk[27]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[28] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[28]),
        .Q(sample_buf_aclk[28]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[29] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[29]),
        .Q(sample_buf_aclk[29]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[2] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[2]),
        .Q(sample_buf_aclk[2]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[30] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[30]),
        .Q(sample_buf_aclk[30]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[31] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[31]),
        .Q(sample_buf_aclk[31]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[3] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[3]),
        .Q(sample_buf_aclk[3]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[4] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[4]),
        .Q(sample_buf_aclk[4]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[5] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[5]),
        .Q(sample_buf_aclk[5]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[6] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[6]),
        .Q(sample_buf_aclk[6]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[7] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[7]),
        .Q(sample_buf_aclk[7]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[8] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[8]),
        .Q(sample_buf_aclk[8]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sample_buf_aclk_reg[9] 
       (.C(aclk),
        .CE(\sample_buf_aclk[31]_i_1_n_0 ),
        .D(s_axis_tdata[9]),
        .Q(sample_buf_aclk[9]),
        .R(\req_sync_aclk[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    sample_req_mclk_i_1
       (.I0(\bit_cnt_reg_n_0_[6] ),
        .I1(sample_req_mclk_i_3_n_0),
        .I2(\bit_cnt_reg_n_0_[7] ),
        .O(sample_req_mclk_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    sample_req_mclk_i_2
       (.I0(sample_req_mclk),
        .O(p_1_in));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    sample_req_mclk_i_3
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(p_0_in),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(\bit_cnt_reg_n_0_[5] ),
        .O(sample_req_mclk_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    sample_req_mclk_reg
       (.C(mclk),
        .CE(sample_req_mclk_i_1_n_0),
        .D(p_1_in),
        .Q(sample_req_mclk),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    sdata_i_1
       (.I0(sdata_i_2_n_0),
        .I1(\bit_cnt_reg_n_0_[7] ),
        .I2(sdata_i_3_n_0),
        .I3(\bit_cnt_reg_n_0_[0] ),
        .I4(p_0_in),
        .I5(sdata),
        .O(sdata_i_1_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_10
       (.I0(latched_sample[21]),
        .I1(latched_sample[22]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[23]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[24]),
        .O(sdata_i_10_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_11
       (.I0(latched_sample[17]),
        .I1(latched_sample[18]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[19]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[20]),
        .O(sdata_i_11_n_0));
  LUT5 #(
    .INIT(32'hAFA0C0C0)) 
    sdata_i_12
       (.I0(latched_sample[29]),
        .I1(latched_sample[30]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[31]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .O(sdata_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_13
       (.I0(latched_sample[25]),
        .I1(latched_sample[26]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[27]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[28]),
        .O(sdata_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_14
       (.I0(latched_sample[5]),
        .I1(latched_sample[6]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[7]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[8]),
        .O(sdata_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_15
       (.I0(latched_sample[1]),
        .I1(latched_sample[2]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[3]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[4]),
        .O(sdata_i_15_n_0));
  LUT5 #(
    .INIT(32'hAFA0C0C0)) 
    sdata_i_16
       (.I0(latched_sample[13]),
        .I1(latched_sample[14]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[15]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .O(sdata_i_16_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    sdata_i_17
       (.I0(latched_sample[9]),
        .I1(latched_sample[10]),
        .I2(\bit_cnt_reg_n_0_[3] ),
        .I3(latched_sample[11]),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(latched_sample[12]),
        .O(sdata_i_17_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    sdata_i_2
       (.I0(sdata_i_4_n_0),
        .I1(\bit_cnt_reg_n_0_[6] ),
        .I2(sdata_reg_i_5_n_0),
        .I3(\bit_cnt_reg_n_0_[5] ),
        .I4(sdata_reg_i_6_n_0),
        .O(sdata_i_2_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    sdata_i_3
       (.I0(sdata_i_7_n_0),
        .I1(\bit_cnt_reg_n_0_[6] ),
        .I2(sdata_reg_i_8_n_0),
        .I3(\bit_cnt_reg_n_0_[5] ),
        .I4(sdata_reg_i_9_n_0),
        .O(sdata_i_3_n_0));
  LUT5 #(
    .INIT(32'h00000010)) 
    sdata_i_4
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(latched_sample[16]),
        .I3(\bit_cnt_reg_n_0_[3] ),
        .I4(\bit_cnt_reg_n_0_[5] ),
        .O(sdata_i_4_n_0));
  LUT5 #(
    .INIT(32'h00000010)) 
    sdata_i_7
       (.I0(\bit_cnt_reg_n_0_[4] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(latched_sample[0]),
        .I3(\bit_cnt_reg_n_0_[3] ),
        .I4(\bit_cnt_reg_n_0_[5] ),
        .O(sdata_i_7_n_0));
  FDRE sdata_reg
       (.C(mclk),
        .CE(1'b1),
        .D(sdata_i_1_n_0),
        .Q(sdata),
        .R(1'b0));
  MUXF7 sdata_reg_i_5
       (.I0(sdata_i_10_n_0),
        .I1(sdata_i_11_n_0),
        .O(sdata_reg_i_5_n_0),
        .S(\bit_cnt_reg_n_0_[4] ));
  MUXF7 sdata_reg_i_6
       (.I0(sdata_i_12_n_0),
        .I1(sdata_i_13_n_0),
        .O(sdata_reg_i_6_n_0),
        .S(\bit_cnt_reg_n_0_[4] ));
  MUXF7 sdata_reg_i_8
       (.I0(sdata_i_14_n_0),
        .I1(sdata_i_15_n_0),
        .O(sdata_reg_i_8_n_0),
        .S(\bit_cnt_reg_n_0_[4] ));
  MUXF7 sdata_reg_i_9
       (.I0(sdata_i_16_n_0),
        .I1(sdata_i_17_n_0),
        .O(sdata_reg_i_9_n_0),
        .S(\bit_cnt_reg_n_0_[4] ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
