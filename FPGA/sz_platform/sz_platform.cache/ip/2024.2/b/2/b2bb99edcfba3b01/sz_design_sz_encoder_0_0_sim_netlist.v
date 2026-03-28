// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Mon Mar 23 19:07:52 2026
// Host        : RP-LT05 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ sz_design_sz_encoder_0_0_sim_netlist.v
// Design      : sz_design_sz_encoder_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bit_packer
   (state_r__0,
    byte_valid_reg_0,
    flush_done_reg_0,
    m_axis_outlier_tready_0,
    data_reg,
    data_reg_0,
    data_reg_1,
    E,
    \code_r_reg[7] ,
    \sample_idx_reg[30] ,
    \cnt_r_reg[3]_0 ,
    sel,
    lut_valid_r_reg,
    lut_valid_r_reg_0,
    m_axis_outlier_tvalid,
    m_axis_outlier_tdata,
    m_axis_outlier_tlast,
    \cnt_r_reg[0]_0 ,
    data_reg_2,
    data_reg_3,
    data_reg_4,
    data_reg_5,
    data_reg_6,
    data_reg_7,
    data_reg_8,
    data_reg_9,
    data_reg_10,
    data_reg_11,
    data_reg_12,
    data_reg_13,
    data_reg_14,
    data_reg_15,
    data_reg_16,
    \buf_r_reg[2]_0 ,
    data_reg_17,
    data_reg_18,
    data_reg_19,
    data_reg_20,
    \cnt_r_reg[2]_0 ,
    \buf_r_reg[1]_0 ,
    data_reg_21,
    \pend_r_reg[0]_0 ,
    m_axis_byte_tdata,
    padding_bits,
    clk,
    \byte_out_reg[0]_0 ,
    m_axis_byte_tready,
    flush_d1,
    byte_valid_reg_1,
    byte_valid_reg_2,
    D,
    \byte_out_reg[1]_0 ,
    \byte_out_reg[1]_1 ,
    \buf_r_reg[0]_0 ,
    \buf_r_reg[1]_1 ,
    \buf_r_reg[2]_1 ,
    \buf_r_reg[3]_0 ,
    \cnt_r_reg[2]_1 ,
    m_axis_outlier_tready,
    flush_done_d1,
    outlier_valid,
    outlier_idx0,
    out,
    outlier_valid_reg,
    Q,
    quant_code_valid,
    lut_valid_r_reg_1,
    \m_axis_outlier_tdata[95] ,
    \m_axis_outlier_tdata[63] ,
    \byte_out[7]_i_8_0 ,
    \byte_out_reg[3]_0 ,
    DOUTADOUT,
    \byte_out_reg[2]_0 ,
    \cnt_r_reg[3]_1 ,
    \pend_r_reg[7]_0 );
  output state_r__0;
  output byte_valid_reg_0;
  output flush_done_reg_0;
  output m_axis_outlier_tready_0;
  output data_reg;
  output data_reg_0;
  output data_reg_1;
  output [0:0]E;
  output \code_r_reg[7] ;
  output [31:0]\sample_idx_reg[30] ;
  output [3:0]\cnt_r_reg[3]_0 ;
  output sel;
  output [0:0]lut_valid_r_reg;
  output lut_valid_r_reg_0;
  output m_axis_outlier_tvalid;
  output [95:0]m_axis_outlier_tdata;
  output m_axis_outlier_tlast;
  output \cnt_r_reg[0]_0 ;
  output data_reg_2;
  output data_reg_3;
  output data_reg_4;
  output data_reg_5;
  output data_reg_6;
  output data_reg_7;
  output data_reg_8;
  output data_reg_9;
  output data_reg_10;
  output data_reg_11;
  output data_reg_12;
  output data_reg_13;
  output data_reg_14;
  output data_reg_15;
  output data_reg_16;
  output \buf_r_reg[2]_0 ;
  output data_reg_17;
  output data_reg_18;
  output data_reg_19;
  output data_reg_20;
  output \cnt_r_reg[2]_0 ;
  output [0:0]\buf_r_reg[1]_0 ;
  output data_reg_21;
  output [0:0]\pend_r_reg[0]_0 ;
  output [7:0]m_axis_byte_tdata;
  output [3:0]padding_bits;
  input clk;
  input \byte_out_reg[0]_0 ;
  input m_axis_byte_tready;
  input flush_d1;
  input byte_valid_reg_1;
  input byte_valid_reg_2;
  input [0:0]D;
  input \byte_out_reg[1]_0 ;
  input \byte_out_reg[1]_1 ;
  input \buf_r_reg[0]_0 ;
  input \buf_r_reg[1]_1 ;
  input \buf_r_reg[2]_1 ;
  input \buf_r_reg[3]_0 ;
  input \cnt_r_reg[2]_1 ;
  input m_axis_outlier_tready;
  input flush_done_d1;
  input outlier_valid;
  input [30:0]outlier_idx0;
  input [0:0]out;
  input outlier_valid_reg;
  input [3:0]Q;
  input quant_code_valid;
  input lut_valid_r_reg_1;
  input [31:0]\m_axis_outlier_tdata[95] ;
  input [63:0]\m_axis_outlier_tdata[63] ;
  input \byte_out[7]_i_8_0 ;
  input \byte_out_reg[3]_0 ;
  input [11:0]DOUTADOUT;
  input \byte_out_reg[2]_0 ;
  input [0:0]\cnt_r_reg[3]_1 ;
  input [7:0]\pend_r_reg[7]_0 ;

  wire [0:0]D;
  wire [11:0]DOUTADOUT;
  wire [0:0]E;
  wire FSM_sequential_state_r_i_1_n_0;
  wire [3:0]Q;
  wire buf_r;
  wire \buf_r[5]_i_3_n_0 ;
  wire \buf_r[5]_i_4_n_0 ;
  wire \buf_r[6]_i_10_n_0 ;
  wire \buf_r[6]_i_11_n_0 ;
  wire \buf_r[6]_i_3_n_0 ;
  wire \buf_r[6]_i_4_n_0 ;
  wire \buf_r[6]_i_5_n_0 ;
  wire \buf_r[6]_i_6_n_0 ;
  wire \buf_r[6]_i_8_n_0 ;
  wire \buf_r[6]_i_9_n_0 ;
  wire \buf_r_reg[0]_0 ;
  wire [0:0]\buf_r_reg[1]_0 ;
  wire \buf_r_reg[1]_1 ;
  wire \buf_r_reg[2]_0 ;
  wire \buf_r_reg[2]_1 ;
  wire \buf_r_reg[3]_0 ;
  wire \buf_r_reg_n_0_[0] ;
  wire \buf_r_reg_n_0_[2] ;
  wire \buf_r_reg_n_0_[3] ;
  wire \buf_r_reg_n_0_[4] ;
  wire \buf_r_reg_n_0_[5] ;
  wire \buf_r_reg_n_0_[6] ;
  wire \byte_out[1]_i_2_n_0 ;
  wire \byte_out[1]_i_4_n_0 ;
  wire \byte_out[2]_i_2_n_0 ;
  wire \byte_out[2]_i_3_n_0 ;
  wire \byte_out[2]_i_4_n_0 ;
  wire \byte_out[3]_i_2_n_0 ;
  wire \byte_out[3]_i_3_n_0 ;
  wire \byte_out[3]_i_4_n_0 ;
  wire \byte_out[4]_i_10_n_0 ;
  wire \byte_out[4]_i_2_n_0 ;
  wire \byte_out[4]_i_3_n_0 ;
  wire \byte_out[4]_i_4_n_0 ;
  wire \byte_out[4]_i_5_n_0 ;
  wire \byte_out[4]_i_6_n_0 ;
  wire \byte_out[4]_i_7_n_0 ;
  wire \byte_out[4]_i_8_n_0 ;
  wire \byte_out[5]_i_2_n_0 ;
  wire \byte_out[5]_i_3_n_0 ;
  wire \byte_out[5]_i_4_n_0 ;
  wire \byte_out[5]_i_5_n_0 ;
  wire \byte_out[5]_i_6_n_0 ;
  wire \byte_out[6]_i_2_n_0 ;
  wire \byte_out[6]_i_3_n_0 ;
  wire \byte_out[6]_i_4_n_0 ;
  wire \byte_out[6]_i_5_n_0 ;
  wire \byte_out[6]_i_6_n_0 ;
  wire \byte_out[7]_i_10_n_0 ;
  wire \byte_out[7]_i_11_n_0 ;
  wire \byte_out[7]_i_12_n_0 ;
  wire \byte_out[7]_i_13_n_0 ;
  wire \byte_out[7]_i_14_n_0 ;
  wire \byte_out[7]_i_16_n_0 ;
  wire \byte_out[7]_i_17_n_0 ;
  wire \byte_out[7]_i_19_n_0 ;
  wire \byte_out[7]_i_20_n_0 ;
  wire \byte_out[7]_i_21_n_0 ;
  wire \byte_out[7]_i_22_n_0 ;
  wire \byte_out[7]_i_26_n_0 ;
  wire \byte_out[7]_i_27_n_0 ;
  wire \byte_out[7]_i_31_n_0 ;
  wire \byte_out[7]_i_32_n_0 ;
  wire \byte_out[7]_i_33_n_0 ;
  wire \byte_out[7]_i_34_n_0 ;
  wire \byte_out[7]_i_35_n_0 ;
  wire \byte_out[7]_i_36_n_0 ;
  wire \byte_out[7]_i_37_n_0 ;
  wire \byte_out[7]_i_4_n_0 ;
  wire \byte_out[7]_i_6_n_0 ;
  wire \byte_out[7]_i_8_0 ;
  wire \byte_out[7]_i_8_n_0 ;
  wire \byte_out[7]_i_9_n_0 ;
  wire [7:1]byte_out_c;
  wire \byte_out_reg[0]_0 ;
  wire \byte_out_reg[1]_0 ;
  wire \byte_out_reg[1]_1 ;
  wire \byte_out_reg[2]_0 ;
  wire \byte_out_reg[3]_0 ;
  wire byte_valid_c;
  wire byte_valid_i_3_n_0;
  wire byte_valid_reg_0;
  wire byte_valid_reg_1;
  wire byte_valid_reg_2;
  wire clk;
  wire \cnt_r[0]_i_1_n_0 ;
  wire \cnt_r[1]_i_1_n_0 ;
  wire \cnt_r[2]_i_1_n_0 ;
  wire \cnt_r_reg[0]_0 ;
  wire \cnt_r_reg[2]_0 ;
  wire \cnt_r_reg[2]_1 ;
  wire [3:0]\cnt_r_reg[3]_0 ;
  wire [0:0]\cnt_r_reg[3]_1 ;
  wire \code_r_reg[7] ;
  wire data_reg;
  wire data_reg_0;
  wire data_reg_1;
  wire data_reg_10;
  wire data_reg_11;
  wire data_reg_12;
  wire data_reg_13;
  wire data_reg_14;
  wire data_reg_15;
  wire data_reg_16;
  wire data_reg_17;
  wire data_reg_18;
  wire data_reg_19;
  wire data_reg_2;
  wire data_reg_20;
  wire data_reg_21;
  wire data_reg_3;
  wire data_reg_4;
  wire data_reg_5;
  wire data_reg_6;
  wire data_reg_7;
  wire data_reg_8;
  wire data_reg_9;
  wire flush_d1;
  wire flush_done_c;
  wire flush_done_d1;
  wire flush_done_reg_0;
  wire [0:0]lut_valid_r_reg;
  wire lut_valid_r_reg_0;
  wire lut_valid_r_reg_1;
  wire [7:0]m_axis_byte_tdata;
  wire m_axis_byte_tready;
  wire [95:0]m_axis_outlier_tdata;
  wire [63:0]\m_axis_outlier_tdata[63] ;
  wire [31:0]\m_axis_outlier_tdata[95] ;
  wire m_axis_outlier_tlast;
  wire m_axis_outlier_tready;
  wire m_axis_outlier_tready_0;
  wire m_axis_outlier_tvalid;
  wire [0:0]out;
  wire [30:0]outlier_idx0;
  wire outlier_valid;
  wire outlier_valid_reg;
  wire [6:0]p_0_in;
  wire [3:0]padding_bits;
  wire \padding_bits[3]_i_1_n_0 ;
  wire \padding_bits[3]_i_2_n_0 ;
  wire [7:1]pend_r;
  wire \pend_r[0]_i_8_n_0 ;
  wire \pend_r[0]_i_9_n_0 ;
  wire \pend_r[3]_i_6_n_0 ;
  wire \pend_r[7]_i_13_n_0 ;
  wire \pend_r[7]_i_14_n_0 ;
  wire \pend_r[7]_i_15_n_0 ;
  wire \pend_r[7]_i_1_n_0 ;
  wire [0:0]\pend_r_reg[0]_0 ;
  wire [7:0]\pend_r_reg[7]_0 ;
  wire quant_code_valid;
  wire ready0;
  wire [31:0]\sample_idx_reg[30] ;
  wire sel;
  wire state_r__0;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00F08808)) 
    FSM_sequential_state_r_i_1
       (.I0(m_axis_outlier_tready_0),
        .I1(byte_valid_reg_1),
        .I2(byte_valid_reg_0),
        .I3(m_axis_byte_tready),
        .I4(state_r__0),
        .O(FSM_sequential_state_r_i_1_n_0));
  (* FSM_ENCODED_STATES = "S_RUN:0,S_PEND:1," *) 
  FDCE FSM_sequential_state_r_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\byte_out_reg[0]_0 ),
        .D(FSM_sequential_state_r_i_1_n_0),
        .Q(state_r__0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[0]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\buf_r_reg[0]_0 ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h01FF)) 
    \buf_r[0]_i_3 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\buf_r_reg_n_0_[0] ),
        .O(\cnt_r_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[1]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\buf_r_reg[1]_1 ),
        .O(p_0_in[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAABFFFF)) 
    \buf_r[1]_i_3 
       (.I0(DOUTADOUT[10]),
        .I1(\cnt_r_reg[3]_0 [2]),
        .I2(\cnt_r_reg[3]_0 [0]),
        .I3(\cnt_r_reg[3]_0 [1]),
        .I4(\buf_r_reg_n_0_[0] ),
        .I5(DOUTADOUT[11]),
        .O(data_reg_21));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[2]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\buf_r_reg[2]_1 ),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[3]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\buf_r_reg[3]_0 ),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[4]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(data_reg),
        .O(p_0_in[4]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \buf_r[4]_i_2 
       (.I0(\buf_r[5]_i_3_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(data_reg_20),
        .I3(DOUTADOUT[0]),
        .O(data_reg));
  LUT6 #(
    .INIT(64'hFFFFFFFFF8FBFBFB)) 
    \buf_r[4]_i_3 
       (.I0(\buf_r[6]_i_10_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(DOUTADOUT[10]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(\buf_r_reg_n_0_[3] ),
        .I5(DOUTADOUT[11]),
        .O(data_reg_20));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[5]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(data_reg_0),
        .O(p_0_in[5]));
  LUT4 #(
    .INIT(16'h00B8)) 
    \buf_r[5]_i_2 
       (.I0(\buf_r[5]_i_3_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\buf_r[6]_i_5_n_0 ),
        .I3(DOUTADOUT[1]),
        .O(data_reg_0));
  LUT6 #(
    .INIT(64'hFFFFFCBBFFFFFC88)) 
    \buf_r[5]_i_3 
       (.I0(\buf_r_reg[2]_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\cnt_r_reg[2]_0 ),
        .I3(DOUTADOUT[10]),
        .I4(DOUTADOUT[11]),
        .I5(\buf_r[5]_i_4_n_0 ),
        .O(\buf_r[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h57FF)) 
    \buf_r[5]_i_4 
       (.I0(\buf_r_reg_n_0_[4] ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .O(\buf_r[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_r[6]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(data_reg_1),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h57)) 
    \buf_r[6]_i_10 
       (.I0(\buf_r_reg[1]_0 ),
        .I1(\cnt_r_reg[3]_0 [1]),
        .I2(\cnt_r_reg[3]_0 [2]),
        .O(\buf_r[6]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \buf_r[6]_i_11 
       (.I0(\cnt_r_reg[3]_0 [1]),
        .I1(\cnt_r_reg[3]_0 [2]),
        .I2(\buf_r_reg_n_0_[5] ),
        .O(\buf_r[6]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFB800B8)) 
    \buf_r[6]_i_2 
       (.I0(\buf_r[6]_i_3_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\buf_r[6]_i_4_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\buf_r[6]_i_5_n_0 ),
        .I5(DOUTADOUT[2]),
        .O(data_reg_1));
  LUT6 #(
    .INIT(64'hF7FFF4F7F7FFF7F7)) 
    \buf_r[6]_i_3 
       (.I0(\buf_r_reg_n_0_[0] ),
        .I1(DOUTADOUT[10]),
        .I2(DOUTADOUT[11]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(\buf_r[6]_i_6_n_0 ),
        .I5(\buf_r_reg_n_0_[4] ),
        .O(\buf_r[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFBF8)) 
    \buf_r[6]_i_4 
       (.I0(\buf_r_reg[2]_0 ),
        .I1(DOUTADOUT[10]),
        .I2(DOUTADOUT[11]),
        .I3(\buf_r[6]_i_8_n_0 ),
        .O(\buf_r[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFCBBFFFFFC88)) 
    \buf_r[6]_i_5 
       (.I0(\buf_r[6]_i_9_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\buf_r[6]_i_10_n_0 ),
        .I3(DOUTADOUT[10]),
        .I4(DOUTADOUT[11]),
        .I5(\buf_r[6]_i_11_n_0 ),
        .O(\buf_r[6]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \buf_r[6]_i_6 
       (.I0(\cnt_r_reg[3]_0 [0]),
        .I1(\cnt_r_reg[3]_0 [1]),
        .O(\buf_r[6]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h557F)) 
    \buf_r[6]_i_7 
       (.I0(\buf_r_reg_n_0_[2] ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .O(\buf_r_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \buf_r[6]_i_8 
       (.I0(\cnt_r_reg[3]_0 [1]),
        .I1(\cnt_r_reg[3]_0 [2]),
        .I2(\buf_r_reg_n_0_[6] ),
        .I3(\cnt_r_reg[3]_0 [0]),
        .O(\buf_r[6]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \buf_r[6]_i_9 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\buf_r_reg_n_0_[3] ),
        .O(\buf_r[6]_i_9_n_0 ));
  FDCE \buf_r_reg[0] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[0]),
        .Q(\buf_r_reg_n_0_[0] ));
  FDCE \buf_r_reg[1] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[1]),
        .Q(\buf_r_reg[1]_0 ));
  FDCE \buf_r_reg[2] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[2]),
        .Q(\buf_r_reg_n_0_[2] ));
  FDCE \buf_r_reg[3] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[3]),
        .Q(\buf_r_reg_n_0_[3] ));
  FDCE \buf_r_reg[4] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[4]),
        .Q(\buf_r_reg_n_0_[4] ));
  FDCE \buf_r_reg[5] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[5]),
        .Q(\buf_r_reg_n_0_[5] ));
  FDCE \buf_r_reg[6] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(p_0_in[6]),
        .Q(\buf_r_reg_n_0_[6] ));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[1]_i_1 
       (.I0(\byte_out[1]_i_2_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out_reg[1]_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[2]_i_4_n_0 ),
        .I5(\byte_out[1]_i_4_n_0 ),
        .O(byte_out_c[1]));
  LUT6 #(
    .INIT(64'hFEABAAAAAAAAAAAA)) 
    \byte_out[1]_i_2 
       (.I0(state_r__0),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(byte_valid_i_3_n_0),
        .I5(\byte_out[5]_i_5_n_0 ),
        .O(\byte_out[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[1]_i_4 
       (.I0(state_r__0),
        .I1(pend_r[1]),
        .O(\byte_out[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h888AAA8A88888888)) 
    \byte_out[2]_i_1 
       (.I0(\byte_out[2]_i_2_n_0 ),
        .I1(\byte_out[2]_i_3_n_0 ),
        .I2(\byte_out[2]_i_4_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[3]_i_3_n_0 ),
        .I5(m_axis_outlier_tready_0),
        .O(byte_out_c[2]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \byte_out[2]_i_2 
       (.I0(pend_r[2]),
        .I1(state_r__0),
        .O(\byte_out[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEABAAAAAAAAAAAA)) 
    \byte_out[2]_i_3 
       (.I0(state_r__0),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(byte_valid_i_3_n_0),
        .I5(\byte_out[6]_i_6_n_0 ),
        .O(\byte_out[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \byte_out[2]_i_4 
       (.I0(data_reg_9),
        .I1(\byte_out[4]_i_10_n_0 ),
        .I2(\cnt_r_reg[0]_0 ),
        .I3(\byte_out_reg[2]_0 ),
        .I4(\cnt_r_reg[2]_1 ),
        .I5(data_reg_10),
        .O(\byte_out[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[3]_i_1 
       (.I0(\byte_out[3]_i_2_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out[3]_i_3_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[4]_i_3_n_0 ),
        .I5(\byte_out[3]_i_4_n_0 ),
        .O(byte_out_c[3]));
  LUT6 #(
    .INIT(64'hFEABAAAAAAAAAAAA)) 
    \byte_out[3]_i_2 
       (.I0(state_r__0),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(byte_valid_i_3_n_0),
        .I5(\byte_out[7]_i_11_n_0 ),
        .O(\byte_out[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \byte_out[3]_i_3 
       (.I0(data_reg_2),
        .I1(\byte_out[7]_i_14_n_0 ),
        .I2(\cnt_r_reg[0]_0 ),
        .I3(\byte_out_reg[3]_0 ),
        .I4(\cnt_r_reg[2]_1 ),
        .I5(data_reg_5),
        .O(\byte_out[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[3]_i_4 
       (.I0(state_r__0),
        .I1(pend_r[3]),
        .O(\byte_out[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hB8FF)) 
    \byte_out[3]_i_6 
       (.I0(\byte_out[7]_i_26_n_0 ),
        .I1(byte_valid_reg_2),
        .I2(\byte_out[7]_i_27_n_0 ),
        .I3(\byte_out[7]_i_8_0 ),
        .O(data_reg_5));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[4]_i_1 
       (.I0(\byte_out[4]_i_2_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out[4]_i_3_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[5]_i_3_n_0 ),
        .I5(\byte_out[4]_i_4_n_0 ),
        .O(byte_out_c[4]));
  LUT4 #(
    .INIT(16'hB8FF)) 
    \byte_out[4]_i_10 
       (.I0(data_reg_12),
        .I1(byte_valid_reg_2),
        .I2(data_reg_13),
        .I3(\byte_out[7]_i_8_0 ),
        .O(\byte_out[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFBBBFBFFAAAAAAAA)) 
    \byte_out[4]_i_2 
       (.I0(state_r__0),
        .I1(\byte_out[4]_i_5_n_0 ),
        .I2(\byte_out[4]_i_6_n_0 ),
        .I3(\byte_out[4]_i_7_n_0 ),
        .I4(\byte_out[4]_i_8_n_0 ),
        .I5(byte_valid_i_3_n_0),
        .O(\byte_out[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \byte_out[4]_i_3 
       (.I0(data_reg_10),
        .I1(\byte_out[7]_i_17_n_0 ),
        .I2(\cnt_r_reg[0]_0 ),
        .I3(data_reg_9),
        .I4(\cnt_r_reg[2]_1 ),
        .I5(\byte_out[4]_i_10_n_0 ),
        .O(\byte_out[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[4]_i_4 
       (.I0(state_r__0),
        .I1(pend_r[4]),
        .O(\byte_out[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \byte_out[4]_i_5 
       (.I0(\cnt_r_reg[3]_0 [1]),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [2]),
        .I3(\cnt_r_reg[3]_0 [3]),
        .I4(\buf_r_reg_n_0_[0] ),
        .O(\byte_out[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00B8008800B80000)) 
    \byte_out[4]_i_6 
       (.I0(\buf_r_reg[1]_0 ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\buf_r_reg_n_0_[2] ),
        .I3(\cnt_r_reg[3]_0 [3]),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[4]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \byte_out[4]_i_7 
       (.I0(\cnt_r_reg[3]_0 [0]),
        .I1(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF5FFF3FFF5FFFFFF)) 
    \byte_out[4]_i_8 
       (.I0(\buf_r_reg_n_0_[3] ),
        .I1(\buf_r_reg_n_0_[4] ),
        .I2(\cnt_r_reg[3]_0 [3]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(\cnt_r_reg[3]_0 [0]),
        .I5(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[4]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hE2FF)) 
    \byte_out[4]_i_9 
       (.I0(data_reg_14),
        .I1(byte_valid_reg_2),
        .I2(data_reg),
        .I3(\byte_out[7]_i_8_0 ),
        .O(data_reg_9));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[5]_i_1 
       (.I0(\byte_out[5]_i_2_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out[5]_i_3_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[6]_i_3_n_0 ),
        .I5(\byte_out[5]_i_4_n_0 ),
        .O(byte_out_c[5]));
  LUT5 #(
    .INIT(32'hEFAAAAAA)) 
    \byte_out[5]_i_2 
       (.I0(state_r__0),
        .I1(\byte_out[5]_i_5_n_0 ),
        .I2(\byte_out[7]_i_12_n_0 ),
        .I3(byte_valid_i_3_n_0),
        .I4(\byte_out[5]_i_6_n_0 ),
        .O(\byte_out[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \byte_out[5]_i_3 
       (.I0(\byte_out[7]_i_16_n_0 ),
        .I1(\cnt_r_reg[0]_0 ),
        .I2(data_reg_2),
        .I3(\cnt_r_reg[2]_1 ),
        .I4(\byte_out[7]_i_14_n_0 ),
        .O(\byte_out[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[5]_i_4 
       (.I0(state_r__0),
        .I1(pend_r[5]),
        .O(\byte_out[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3300000000002020)) 
    \byte_out[5]_i_5 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\cnt_r_reg[3]_0 [3]),
        .I2(\buf_r_reg[1]_0 ),
        .I3(\buf_r_reg_n_0_[0] ),
        .I4(\cnt_r_reg[3]_0 [1]),
        .I5(\cnt_r_reg[3]_0 [0]),
        .O(\byte_out[5]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h7E56FFD7)) 
    \byte_out[5]_i_6 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\cnt_r_reg[3]_0 [1]),
        .I2(\cnt_r_reg[3]_0 [0]),
        .I3(\byte_out[7]_i_22_n_0 ),
        .I4(\byte_out[7]_i_20_n_0 ),
        .O(\byte_out[5]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hE2FF)) 
    \byte_out[5]_i_7 
       (.I0(data_reg_15),
        .I1(byte_valid_reg_2),
        .I2(data_reg_0),
        .I3(\byte_out[7]_i_8_0 ),
        .O(data_reg_2));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[6]_i_1 
       (.I0(\byte_out[6]_i_2_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out[6]_i_3_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[7]_i_6_n_0 ),
        .I5(\byte_out[6]_i_4_n_0 ),
        .O(byte_out_c[6]));
  LUT5 #(
    .INIT(32'hBAAABABA)) 
    \byte_out[6]_i_2 
       (.I0(state_r__0),
        .I1(\byte_out[6]_i_5_n_0 ),
        .I2(byte_valid_i_3_n_0),
        .I3(\byte_out[6]_i_6_n_0 ),
        .I4(\byte_out[7]_i_12_n_0 ),
        .O(\byte_out[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \byte_out[6]_i_3 
       (.I0(\byte_out[7]_i_19_n_0 ),
        .I1(\cnt_r_reg[0]_0 ),
        .I2(data_reg_10),
        .I3(\cnt_r_reg[2]_1 ),
        .I4(\byte_out[7]_i_17_n_0 ),
        .O(\byte_out[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[6]_i_4 
       (.I0(state_r__0),
        .I1(pend_r[6]),
        .O(\byte_out[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hE8032803E803E803)) 
    \byte_out[6]_i_5 
       (.I0(\byte_out[4]_i_8_n_0 ),
        .I1(\cnt_r_reg[3]_0 [1]),
        .I2(\cnt_r_reg[3]_0 [0]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(\cnt_r_reg[3]_0 [3]),
        .I5(\buf_r_reg_n_0_[5] ),
        .O(\byte_out[6]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hF40F0400)) 
    \byte_out[6]_i_6 
       (.I0(\cnt_r_reg[3]_0 [3]),
        .I1(\buf_r_reg_n_0_[0] ),
        .I2(\cnt_r_reg[3]_0 [0]),
        .I3(\cnt_r_reg[3]_0 [1]),
        .I4(\byte_out[4]_i_6_n_0 ),
        .O(\byte_out[6]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hE2FF)) 
    \byte_out[6]_i_7 
       (.I0(data_reg_11),
        .I1(byte_valid_reg_2),
        .I2(data_reg_1),
        .I3(\byte_out[7]_i_8_0 ),
        .O(data_reg_10));
  LUT2 #(
    .INIT(4'hB)) 
    \byte_out[7]_i_1 
       (.I0(m_axis_byte_tready),
        .I1(byte_valid_reg_0),
        .O(ready0));
  LUT6 #(
    .INIT(64'hF300AA00AA0000FF)) 
    \byte_out[7]_i_10 
       (.I0(\byte_out[7]_i_20_n_0 ),
        .I1(\buf_r_reg_n_0_[6] ),
        .I2(\cnt_r_reg[3]_0 [3]),
        .I3(\cnt_r_reg[3]_0 [2]),
        .I4(\cnt_r_reg[3]_0 [0]),
        .I5(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[7]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hEB28)) 
    \byte_out[7]_i_11 
       (.I0(\byte_out[7]_i_21_n_0 ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\byte_out[7]_i_22_n_0 ),
        .O(\byte_out[7]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h56)) 
    \byte_out[7]_i_12 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\cnt_r_reg[3]_0 [1]),
        .I2(\cnt_r_reg[3]_0 [0]),
        .O(\byte_out[7]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \byte_out[7]_i_13 
       (.I0(state_r__0),
        .I1(m_axis_byte_tready),
        .I2(byte_valid_reg_0),
        .O(\byte_out[7]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hE2FF)) 
    \byte_out[7]_i_14 
       (.I0(data_reg_16),
        .I1(byte_valid_reg_2),
        .I2(data_reg_19),
        .I3(\byte_out[7]_i_8_0 ),
        .O(\byte_out[7]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \byte_out[7]_i_15 
       (.I0(data_reg_15),
        .I1(\byte_out[7]_i_8_0 ),
        .O(data_reg_3));
  LUT6 #(
    .INIT(64'hAFFFA0FFCFFFCFFF)) 
    \byte_out[7]_i_16 
       (.I0(\byte_out[7]_i_26_n_0 ),
        .I1(\byte_out[7]_i_27_n_0 ),
        .I2(\cnt_r_reg[2]_1 ),
        .I3(\byte_out[7]_i_8_0 ),
        .I4(data_reg_4),
        .I5(byte_valid_reg_2),
        .O(\byte_out[7]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hBBF3)) 
    \byte_out[7]_i_17 
       (.I0(data_reg_17),
        .I1(\byte_out[7]_i_8_0 ),
        .I2(data_reg_18),
        .I3(byte_valid_reg_2),
        .O(\byte_out[7]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \byte_out[7]_i_18 
       (.I0(data_reg_11),
        .I1(\byte_out[7]_i_8_0 ),
        .O(data_reg_8));
  LUT6 #(
    .INIT(64'hAFFFA0FFCFFFCFFF)) 
    \byte_out[7]_i_19 
       (.I0(data_reg_12),
        .I1(data_reg_13),
        .I2(\cnt_r_reg[2]_1 ),
        .I3(\byte_out[7]_i_8_0 ),
        .I4(data_reg_14),
        .I5(byte_valid_reg_2),
        .O(\byte_out[7]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAEEEAE)) 
    \byte_out[7]_i_2 
       (.I0(\byte_out[7]_i_4_n_0 ),
        .I1(m_axis_outlier_tready_0),
        .I2(\byte_out[7]_i_6_n_0 ),
        .I3(\byte_out_reg[1]_1 ),
        .I4(\byte_out[7]_i_8_n_0 ),
        .I5(\byte_out[7]_i_9_n_0 ),
        .O(byte_out_c[7]));
  LUT6 #(
    .INIT(64'hFF47FFFFFF77FFFF)) 
    \byte_out[7]_i_20 
       (.I0(\buf_r_reg_n_0_[4] ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\buf_r_reg_n_0_[5] ),
        .I3(\cnt_r_reg[3]_0 [3]),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[7]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h00B800B800B80088)) 
    \byte_out[7]_i_21 
       (.I0(\buf_r_reg_n_0_[0] ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\buf_r_reg[1]_0 ),
        .I3(\cnt_r_reg[3]_0 [3]),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(\cnt_r_reg[3]_0 [1]),
        .O(\byte_out[7]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'h00000000B8B88800)) 
    \byte_out[7]_i_22 
       (.I0(\buf_r_reg_n_0_[2] ),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\buf_r_reg_n_0_[3] ),
        .I3(\cnt_r_reg[3]_0 [1]),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(\cnt_r_reg[3]_0 [3]),
        .O(\byte_out[7]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \byte_out[7]_i_23 
       (.I0(\byte_out[7]_i_31_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\byte_out[7]_i_32_n_0 ),
        .O(data_reg_16));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \byte_out[7]_i_24 
       (.I0(\buf_r[6]_i_4_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\pend_r[3]_i_6_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\pend_r[0]_i_8_n_0 ),
        .I5(DOUTADOUT[5]),
        .O(data_reg_19));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \byte_out[7]_i_25 
       (.I0(\pend_r[7]_i_14_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\pend_r[7]_i_15_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\byte_out[7]_i_33_n_0 ),
        .O(data_reg_15));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \byte_out[7]_i_26 
       (.I0(\buf_r[6]_i_3_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\buf_r[6]_i_4_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\pend_r[0]_i_9_n_0 ),
        .I5(DOUTADOUT[3]),
        .O(\byte_out[7]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \byte_out[7]_i_27 
       (.I0(\pend_r[7]_i_15_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\byte_out[7]_i_34_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\byte_out[7]_i_35_n_0 ),
        .O(\byte_out[7]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888B8BBB8BB)) 
    \byte_out[7]_i_28 
       (.I0(\byte_out[7]_i_32_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\byte_out[7]_i_36_n_0 ),
        .I3(DOUTADOUT[9]),
        .I4(\byte_out[7]_i_37_n_0 ),
        .I5(DOUTADOUT[10]),
        .O(data_reg_18));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \byte_out[7]_i_29 
       (.I0(\byte_out[7]_i_33_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\pend_r[7]_i_15_n_0 ),
        .I3(DOUTADOUT[9]),
        .I4(\byte_out[7]_i_34_n_0 ),
        .O(data_reg_11));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \byte_out[7]_i_30 
       (.I0(\byte_out[7]_i_35_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\byte_out[7]_i_31_n_0 ),
        .O(data_reg_13));
  LUT6 #(
    .INIT(64'hAFFFA0FFCFFFCFFF)) 
    \byte_out[7]_i_31 
       (.I0(\buf_r_reg[2]_0 ),
        .I1(\buf_r[6]_i_8_n_0 ),
        .I2(DOUTADOUT[9]),
        .I3(DOUTADOUT[11]),
        .I4(\buf_r[5]_i_4_n_0 ),
        .I5(DOUTADOUT[10]),
        .O(\byte_out[7]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF70FFFFFFFFFF)) 
    \byte_out[7]_i_32 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\buf_r_reg_n_0_[3] ),
        .I2(DOUTADOUT[9]),
        .I3(DOUTADOUT[11]),
        .I4(\buf_r[6]_i_11_n_0 ),
        .I5(DOUTADOUT[10]),
        .O(\byte_out[7]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hFCBBFC88FFFFFFFF)) 
    \byte_out[7]_i_33 
       (.I0(\buf_r[6]_i_9_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\buf_r[6]_i_10_n_0 ),
        .I3(DOUTADOUT[10]),
        .I4(\buf_r[6]_i_11_n_0 ),
        .I5(DOUTADOUT[11]),
        .O(\byte_out[7]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'hB8FF)) 
    \byte_out[7]_i_34 
       (.I0(\buf_r_reg[2]_0 ),
        .I1(DOUTADOUT[10]),
        .I2(\buf_r[6]_i_8_n_0 ),
        .I3(DOUTADOUT[11]),
        .O(\byte_out[7]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hAFFFA0FFCFFFCFFF)) 
    \byte_out[7]_i_35 
       (.I0(\buf_r[6]_i_10_n_0 ),
        .I1(\buf_r[6]_i_11_n_0 ),
        .I2(DOUTADOUT[9]),
        .I3(DOUTADOUT[11]),
        .I4(\buf_r[6]_i_9_n_0 ),
        .I5(DOUTADOUT[10]),
        .O(\byte_out[7]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h777FFFFFFFFFFFFF)) 
    \byte_out[7]_i_36 
       (.I0(DOUTADOUT[11]),
        .I1(\buf_r_reg_n_0_[4] ),
        .I2(\cnt_r_reg[3]_0 [0]),
        .I3(\cnt_r_reg[3]_0 [1]),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(DOUTADOUT[10]),
        .O(\byte_out[7]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \byte_out[7]_i_37 
       (.I0(\cnt_r_reg[3]_0 [0]),
        .I1(\buf_r_reg_n_0_[6] ),
        .I2(\cnt_r_reg[3]_0 [2]),
        .I3(\cnt_r_reg[3]_0 [1]),
        .I4(DOUTADOUT[11]),
        .O(\byte_out[7]_i_37_n_0 ));
  LUT5 #(
    .INIT(32'hBAAABABA)) 
    \byte_out[7]_i_4 
       (.I0(state_r__0),
        .I1(\byte_out[7]_i_10_n_0 ),
        .I2(byte_valid_i_3_n_0),
        .I3(\byte_out[7]_i_11_n_0 ),
        .I4(\byte_out[7]_i_12_n_0 ),
        .O(\byte_out[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h000000008AFF0000)) 
    \byte_out[7]_i_5 
       (.I0(m_axis_outlier_tready),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .I3(outlier_valid),
        .I4(lut_valid_r_reg_1),
        .I5(\byte_out[7]_i_13_n_0 ),
        .O(m_axis_outlier_tready_0));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8BB0000)) 
    \byte_out[7]_i_6 
       (.I0(\byte_out[7]_i_14_n_0 ),
        .I1(\cnt_r_reg[2]_1 ),
        .I2(data_reg_3),
        .I3(byte_valid_reg_2),
        .I4(\cnt_r_reg[0]_0 ),
        .I5(\byte_out[7]_i_16_n_0 ),
        .O(\byte_out[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8BB0000)) 
    \byte_out[7]_i_8 
       (.I0(\byte_out[7]_i_17_n_0 ),
        .I1(\cnt_r_reg[2]_1 ),
        .I2(data_reg_8),
        .I3(byte_valid_reg_2),
        .I4(\cnt_r_reg[0]_0 ),
        .I5(\byte_out[7]_i_19_n_0 ),
        .O(\byte_out[7]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \byte_out[7]_i_9 
       (.I0(state_r__0),
        .I1(pend_r[7]),
        .O(\byte_out[7]_i_9_n_0 ));
  FDCE \byte_out_reg[0] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(D),
        .Q(m_axis_byte_tdata[0]));
  FDCE \byte_out_reg[1] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[1]),
        .Q(m_axis_byte_tdata[1]));
  FDCE \byte_out_reg[2] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[2]),
        .Q(m_axis_byte_tdata[2]));
  FDCE \byte_out_reg[3] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[3]),
        .Q(m_axis_byte_tdata[3]));
  FDCE \byte_out_reg[4] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[4]),
        .Q(m_axis_byte_tdata[4]));
  FDCE \byte_out_reg[5] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[5]),
        .Q(m_axis_byte_tdata[5]));
  FDCE \byte_out_reg[6] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[6]),
        .Q(m_axis_byte_tdata[6]));
  FDCE \byte_out_reg[7] 
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_out_c[7]),
        .Q(m_axis_byte_tdata[7]));
  LUT5 #(
    .INIT(32'hFFFCFEFC)) 
    byte_valid_i_1
       (.I0(byte_valid_reg_1),
        .I1(state_r__0),
        .I2(byte_valid_i_3_n_0),
        .I3(m_axis_outlier_tready_0),
        .I4(byte_valid_reg_2),
        .O(byte_valid_c));
  LUT6 #(
    .INIT(64'h4444444444444440)) 
    byte_valid_i_3
       (.I0(m_axis_outlier_tready_0),
        .I1(flush_d1),
        .I2(\cnt_r_reg[3]_0 [2]),
        .I3(\cnt_r_reg[3]_0 [0]),
        .I4(\cnt_r_reg[3]_0 [1]),
        .I5(\cnt_r_reg[3]_0 [3]),
        .O(byte_valid_i_3_n_0));
  FDCE byte_valid_reg
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(byte_valid_c),
        .Q(byte_valid_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \cnt_r[0]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(DOUTADOUT[8]),
        .O(\cnt_r[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h82282828)) 
    \cnt_r[1]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(DOUTADOUT[9]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(DOUTADOUT[8]),
        .I4(\cnt_r_reg[3]_0 [0]),
        .O(\cnt_r[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \cnt_r[2]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(\cnt_r_reg[2]_1 ),
        .O(\cnt_r[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAFBAAAA)) 
    \cnt_r[3]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(byte_valid_reg_0),
        .I2(m_axis_byte_tready),
        .I3(state_r__0),
        .I4(flush_d1),
        .I5(\padding_bits[3]_i_2_n_0 ),
        .O(buf_r));
  FDCE \cnt_r_reg[0] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r[0]_i_1_n_0 ),
        .Q(\cnt_r_reg[3]_0 [0]));
  FDCE \cnt_r_reg[1] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r[1]_i_1_n_0 ),
        .Q(\cnt_r_reg[3]_0 [1]));
  FDCE \cnt_r_reg[2] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r[2]_i_1_n_0 ),
        .Q(\cnt_r_reg[3]_0 [2]));
  FDCE \cnt_r_reg[3] 
       (.C(clk),
        .CE(buf_r),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r_reg[3]_1 ),
        .Q(\cnt_r_reg[3]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \code_r[9]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(lut_valid_r_reg_1),
        .O(lut_valid_r_reg));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \diff_r[63]_i_3 
       (.I0(lut_valid_r_reg_1),
        .I1(m_axis_outlier_tready_0),
        .O(lut_valid_r_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h04)) 
    flush_done_i_1
       (.I0(m_axis_outlier_tready_0),
        .I1(flush_d1),
        .I2(state_r__0),
        .O(flush_done_c));
  FDCE flush_done_reg
       (.C(clk),
        .CE(ready0),
        .CLR(\byte_out_reg[0]_0 ),
        .D(flush_done_c),
        .Q(flush_done_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    lut_valid_r_i_1
       (.I0(quant_code_valid),
        .I1(m_axis_outlier_tready_0),
        .I2(lut_valid_r_reg_1),
        .O(sel));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[0]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [0]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[0]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[10]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [10]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[10]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[11]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [11]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[11]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[12]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [12]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[12]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[13]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [13]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[13]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[14]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [14]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[14]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[15]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [15]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[15]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[16]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [16]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[16]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[17]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [17]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[17]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[18]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [18]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[18]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[19]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [19]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[19]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[1]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [1]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[1]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[20]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [20]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[20]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[21]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [21]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[21]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[22]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [22]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[22]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[23]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [23]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[23]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[24]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [24]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[24]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[25]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [25]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[25]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[26]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [26]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[26]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[27]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [27]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[27]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[28]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [28]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[28]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[29]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [29]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[29]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[2]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [2]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[2]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[30]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [30]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[30]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[31]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [31]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[31]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[32]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [32]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[32]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[33]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [33]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[33]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[34]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [34]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[34]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[35]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [35]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[35]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[36]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [36]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[36]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[37]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [37]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[37]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[38]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [38]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[38]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[39]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [39]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[39]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[3]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [3]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[3]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[40]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [40]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[40]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[41]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [41]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[41]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[42]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [42]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[42]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[43]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [43]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[43]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[44]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [44]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[44]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[45]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [45]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[45]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[46]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [46]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[46]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[47]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [47]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[47]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[48]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [48]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[48]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[49]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [49]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[49]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[4]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [4]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[4]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[50]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [50]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[50]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[51]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [51]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[51]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[52]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [52]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[52]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[53]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [53]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[53]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[54]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [54]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[54]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[55]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [55]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[55]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[56]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [56]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[56]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[57]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [57]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[57]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[58]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [58]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[58]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[59]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [59]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[59]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[5]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [5]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[5]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[60]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [60]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[60]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[61]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [61]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[61]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[62]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [62]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[62]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[63]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [63]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[63]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[64]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [0]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[64]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[65]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [1]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[65]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[66]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [2]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[66]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[67]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [3]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[67]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[68]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [4]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[68]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[69]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [5]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[69]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[6]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [6]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[6]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[70]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [6]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[70]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[71]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [7]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[71]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[72]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [8]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[72]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[73]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [9]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[73]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[74]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [10]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[74]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[75]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [11]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[75]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[76]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [12]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[76]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[77]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [13]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[77]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[78]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [14]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[78]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[79]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [15]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[79]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[7]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [7]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[7]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[80]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [16]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[80]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[81]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [17]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[81]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[82]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [18]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[82]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[83]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [19]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[83]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[84]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [20]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[84]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[85]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [21]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[85]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[86]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [22]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[86]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[87]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [23]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[87]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[88]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [24]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[88]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[89]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [25]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[89]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[8]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [8]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[8]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[90]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [26]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[90]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[91]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [27]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[91]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[92]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [28]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[92]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[93]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [29]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[93]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[94]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [30]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[94]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[95]_INST_0 
       (.I0(\m_axis_outlier_tdata[95] [31]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[95]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \m_axis_outlier_tdata[9]_INST_0 
       (.I0(\m_axis_outlier_tdata[63] [9]),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tdata[9]));
  LUT2 #(
    .INIT(4'h2)) 
    m_axis_outlier_tlast_INST_0
       (.I0(flush_done_d1),
        .I1(flush_done_reg_0),
        .O(m_axis_outlier_tlast));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    m_axis_outlier_tvalid_INST_0
       (.I0(outlier_valid),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .O(m_axis_outlier_tvalid));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \outlier_idx[0]_i_1 
       (.I0(\code_r_reg[7] ),
        .I1(out),
        .O(\sample_idx_reg[30] [0]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[10]_i_1 
       (.I0(outlier_idx0[9]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [10]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[11]_i_1 
       (.I0(outlier_idx0[10]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [11]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[12]_i_1 
       (.I0(outlier_idx0[11]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [12]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[13]_i_1 
       (.I0(outlier_idx0[12]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [13]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[14]_i_1 
       (.I0(outlier_idx0[13]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [14]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[15]_i_1 
       (.I0(outlier_idx0[14]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [15]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[16]_i_1 
       (.I0(outlier_idx0[15]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [16]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[17]_i_1 
       (.I0(outlier_idx0[16]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [17]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[18]_i_1 
       (.I0(outlier_idx0[17]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [18]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[19]_i_1 
       (.I0(outlier_idx0[18]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [19]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[1]_i_1 
       (.I0(outlier_idx0[0]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [1]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[20]_i_1 
       (.I0(outlier_idx0[19]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [20]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[21]_i_1 
       (.I0(outlier_idx0[20]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [21]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[22]_i_1 
       (.I0(outlier_idx0[21]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [22]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[23]_i_1 
       (.I0(outlier_idx0[22]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [23]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[24]_i_1 
       (.I0(outlier_idx0[23]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [24]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[25]_i_1 
       (.I0(outlier_idx0[24]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [25]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[26]_i_1 
       (.I0(outlier_idx0[25]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [26]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[27]_i_1 
       (.I0(outlier_idx0[26]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [27]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[28]_i_1 
       (.I0(outlier_idx0[27]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [28]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[29]_i_1 
       (.I0(outlier_idx0[28]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [29]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[2]_i_1 
       (.I0(outlier_idx0[1]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [2]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[30]_i_1 
       (.I0(outlier_idx0[29]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [30]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[31]_i_1 
       (.I0(outlier_idx0[30]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [31]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[3]_i_1 
       (.I0(outlier_idx0[2]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [3]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[4]_i_1 
       (.I0(outlier_idx0[3]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [4]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[5]_i_1 
       (.I0(outlier_idx0[4]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [5]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[6]_i_1 
       (.I0(outlier_idx0[5]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [6]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[7]_i_1 
       (.I0(outlier_idx0[6]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [7]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[8]_i_1 
       (.I0(outlier_idx0[7]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [8]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_idx[9]_i_1 
       (.I0(outlier_idx0[8]),
        .I1(\code_r_reg[7] ),
        .O(\sample_idx_reg[30] [9]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFF8A00)) 
    outlier_valid_i_1
       (.I0(m_axis_outlier_tready),
        .I1(flush_done_reg_0),
        .I2(flush_done_d1),
        .I3(outlier_valid),
        .I4(\code_r_reg[7] ),
        .O(E));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    outlier_valid_i_2
       (.I0(m_axis_outlier_tready_0),
        .I1(outlier_valid_reg),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(\code_r_reg[7] ));
  LUT6 #(
    .INIT(64'h0004000000040004)) 
    \padding_bits[3]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(flush_d1),
        .I2(\padding_bits[3]_i_2_n_0 ),
        .I3(state_r__0),
        .I4(m_axis_byte_tready),
        .I5(byte_valid_reg_0),
        .O(\padding_bits[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \padding_bits[3]_i_2 
       (.I0(\cnt_r_reg[3]_0 [2]),
        .I1(\cnt_r_reg[3]_0 [0]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(\cnt_r_reg[3]_0 [3]),
        .O(\padding_bits[3]_i_2_n_0 ));
  FDCE \padding_bits_reg[0] 
       (.C(clk),
        .CE(\padding_bits[3]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r_reg[3]_0 [0]),
        .Q(padding_bits[0]));
  FDCE \padding_bits_reg[1] 
       (.C(clk),
        .CE(\padding_bits[3]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r_reg[3]_0 [1]),
        .Q(padding_bits[1]));
  FDCE \padding_bits_reg[2] 
       (.C(clk),
        .CE(\padding_bits[3]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r_reg[3]_0 [2]),
        .Q(padding_bits[2]));
  FDCE \padding_bits_reg[3] 
       (.C(clk),
        .CE(\padding_bits[3]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\cnt_r_reg[3]_0 [3]),
        .Q(padding_bits[3]));
  LUT6 #(
    .INIT(64'h00000000FFB800B8)) 
    \pend_r[0]_i_4 
       (.I0(\pend_r[3]_i_6_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\pend_r[7]_i_14_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\pend_r[0]_i_8_n_0 ),
        .I5(DOUTADOUT[6]),
        .O(data_reg_17));
  LUT6 #(
    .INIT(64'h00000000FFB800B8)) 
    \pend_r[0]_i_6 
       (.I0(\buf_r[6]_i_4_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\pend_r[3]_i_6_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\pend_r[0]_i_9_n_0 ),
        .I5(DOUTADOUT[4]),
        .O(data_reg_12));
  LUT6 #(
    .INIT(64'hFFFFFFCCB8FFB8FF)) 
    \pend_r[0]_i_8 
       (.I0(\buf_r[6]_i_9_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\buf_r[6]_i_11_n_0 ),
        .I3(DOUTADOUT[10]),
        .I4(\buf_r[6]_i_10_n_0 ),
        .I5(DOUTADOUT[11]),
        .O(\pend_r[0]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFAFA0FFFFCFCF)) 
    \pend_r[0]_i_9 
       (.I0(\buf_r[6]_i_10_n_0 ),
        .I1(\buf_r[6]_i_11_n_0 ),
        .I2(DOUTADOUT[9]),
        .I3(\buf_r[6]_i_9_n_0 ),
        .I4(DOUTADOUT[11]),
        .I5(DOUTADOUT[10]),
        .O(\pend_r[0]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \pend_r[3]_i_4 
       (.I0(\pend_r[3]_i_6_n_0 ),
        .I1(DOUTADOUT[9]),
        .I2(\pend_r[7]_i_14_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\pend_r[7]_i_13_n_0 ),
        .I5(DOUTADOUT[7]),
        .O(data_reg_4));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0C44)) 
    \pend_r[3]_i_5 
       (.I0(\byte_out[7]_i_26_n_0 ),
        .I1(byte_valid_reg_1),
        .I2(\byte_out[7]_i_27_n_0 ),
        .I3(byte_valid_reg_2),
        .O(data_reg_7));
  LUT6 #(
    .INIT(64'hCFCFFFCFFF77FFFF)) 
    \pend_r[3]_i_6 
       (.I0(\buf_r_reg_n_0_[4] ),
        .I1(DOUTADOUT[10]),
        .I2(\buf_r_reg_n_0_[0] ),
        .I3(\buf_r[6]_i_6_n_0 ),
        .I4(\cnt_r_reg[3]_0 [2]),
        .I5(DOUTADOUT[11]),
        .O(\pend_r[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pend_r[7]_i_1 
       (.I0(m_axis_outlier_tready_0),
        .I1(byte_valid_reg_1),
        .O(\pend_r[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h30500000305F0000)) 
    \pend_r[7]_i_12 
       (.I0(\byte_out[7]_i_26_n_0 ),
        .I1(\byte_out[7]_i_27_n_0 ),
        .I2(\cnt_r_reg[2]_1 ),
        .I3(byte_valid_reg_2),
        .I4(byte_valid_reg_1),
        .I5(data_reg_4),
        .O(data_reg_6));
  LUT6 #(
    .INIT(64'hFFCFAFFFFFC0AFFF)) 
    \pend_r[7]_i_13 
       (.I0(\buf_r[6]_i_11_n_0 ),
        .I1(\buf_r[6]_i_10_n_0 ),
        .I2(DOUTADOUT[9]),
        .I3(DOUTADOUT[10]),
        .I4(DOUTADOUT[11]),
        .I5(\buf_r[6]_i_9_n_0 ),
        .O(\pend_r[7]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFCBB)) 
    \pend_r[7]_i_14 
       (.I0(\buf_r[6]_i_8_n_0 ),
        .I1(DOUTADOUT[10]),
        .I2(\buf_r_reg[2]_0 ),
        .I3(DOUTADOUT[11]),
        .O(\pend_r[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h7F477F77FFFFFFFF)) 
    \pend_r[7]_i_15 
       (.I0(\buf_r_reg_n_0_[0] ),
        .I1(DOUTADOUT[10]),
        .I2(\cnt_r_reg[3]_0 [2]),
        .I3(\buf_r[6]_i_6_n_0 ),
        .I4(\buf_r_reg_n_0_[4] ),
        .I5(DOUTADOUT[11]),
        .O(\pend_r[7]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \pend_r[7]_i_4 
       (.I0(\cnt_r_reg[3]_0 [0]),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_0 [1]),
        .I3(DOUTADOUT[9]),
        .O(\cnt_r_reg[0]_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \pend_r[7]_i_8 
       (.I0(\pend_r[7]_i_13_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\pend_r[7]_i_14_n_0 ),
        .I3(DOUTADOUT[9]),
        .I4(\pend_r[7]_i_15_n_0 ),
        .O(data_reg_14));
  FDCE \pend_r_reg[0] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [0]),
        .Q(\pend_r_reg[0]_0 ));
  FDCE \pend_r_reg[1] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [1]),
        .Q(pend_r[1]));
  FDCE \pend_r_reg[2] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [2]),
        .Q(pend_r[2]));
  FDCE \pend_r_reg[3] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [3]),
        .Q(pend_r[3]));
  FDCE \pend_r_reg[4] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [4]),
        .Q(pend_r[4]));
  FDCE \pend_r_reg[5] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [5]),
        .Q(pend_r[5]));
  FDCE \pend_r_reg[6] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [6]),
        .Q(pend_r[6]));
  FDCE \pend_r_reg[7] 
       (.C(clk),
        .CE(\pend_r[7]_i_1_n_0 ),
        .CLR(\byte_out_reg[0]_0 ),
        .D(\pend_r_reg[7]_0 [7]),
        .Q(pend_r[7]));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_huffman_encoder
   (byte_valid_reg,
    flush_done_reg,
    outlier_valid01_out,
    lut_valid_r,
    m_axis_outlier_tready_0,
    lut_valid_r_reg_0,
    m_axis_outlier_tvalid,
    m_axis_outlier_tdata,
    m_axis_outlier_tlast,
    m_axis_byte_tdata,
    padding_bits,
    clk,
    \byte_out_reg[0] ,
    D,
    flush,
    m_axis_byte_tready,
    m_axis_outlier_tready,
    flush_done_d1,
    quant_code_valid,
    \outlier_value_reg[63]_0 );
  output byte_valid_reg;
  output flush_done_reg;
  output outlier_valid01_out;
  output lut_valid_r;
  output m_axis_outlier_tready_0;
  output lut_valid_r_reg_0;
  output m_axis_outlier_tvalid;
  output [95:0]m_axis_outlier_tdata;
  output m_axis_outlier_tlast;
  output [7:0]m_axis_byte_tdata;
  output [3:0]padding_bits;
  input clk;
  input \byte_out_reg[0] ;
  input [9:0]D;
  input flush;
  input m_axis_byte_tready;
  input m_axis_outlier_tready;
  input flush_done_d1;
  input quant_code_valid;
  input [63:0]\outlier_value_reg[63]_0 ;

  wire [9:0]D;
  wire bp_inst_n_10;
  wire bp_inst_n_11;
  wire bp_inst_n_12;
  wire bp_inst_n_13;
  wire bp_inst_n_14;
  wire bp_inst_n_146;
  wire bp_inst_n_147;
  wire bp_inst_n_148;
  wire bp_inst_n_149;
  wire bp_inst_n_15;
  wire bp_inst_n_150;
  wire bp_inst_n_151;
  wire bp_inst_n_152;
  wire bp_inst_n_153;
  wire bp_inst_n_154;
  wire bp_inst_n_155;
  wire bp_inst_n_156;
  wire bp_inst_n_157;
  wire bp_inst_n_158;
  wire bp_inst_n_159;
  wire bp_inst_n_16;
  wire bp_inst_n_160;
  wire bp_inst_n_161;
  wire bp_inst_n_162;
  wire bp_inst_n_163;
  wire bp_inst_n_164;
  wire bp_inst_n_165;
  wire bp_inst_n_166;
  wire bp_inst_n_167;
  wire bp_inst_n_168;
  wire bp_inst_n_169;
  wire bp_inst_n_17;
  wire bp_inst_n_18;
  wire bp_inst_n_19;
  wire bp_inst_n_20;
  wire bp_inst_n_21;
  wire bp_inst_n_22;
  wire bp_inst_n_23;
  wire bp_inst_n_24;
  wire bp_inst_n_25;
  wire bp_inst_n_26;
  wire bp_inst_n_27;
  wire bp_inst_n_28;
  wire bp_inst_n_29;
  wire bp_inst_n_30;
  wire bp_inst_n_31;
  wire bp_inst_n_32;
  wire bp_inst_n_33;
  wire bp_inst_n_34;
  wire bp_inst_n_35;
  wire bp_inst_n_36;
  wire bp_inst_n_37;
  wire bp_inst_n_38;
  wire bp_inst_n_39;
  wire bp_inst_n_4;
  wire bp_inst_n_40;
  wire bp_inst_n_42;
  wire bp_inst_n_44;
  wire bp_inst_n_46;
  wire bp_inst_n_5;
  wire bp_inst_n_6;
  wire bp_inst_n_7;
  wire bp_inst_n_9;
  wire [7:0]byte2_shr;
  wire [0:0]byte_out_c;
  wire \byte_out_reg[0] ;
  wire byte_valid_reg;
  wire clk;
  wire [9:0]code_r;
  wire flush;
  wire flush_d1;
  wire flush_done_d1;
  wire flush_done_reg;
  wire [3:0]length;
  wire [11:4]lut_data;
  wire lut_inst_n_13;
  wire lut_inst_n_14;
  wire lut_inst_n_15;
  wire lut_inst_n_16;
  wire lut_inst_n_25;
  wire lut_inst_n_26;
  wire lut_inst_n_27;
  wire lut_inst_n_28;
  wire lut_inst_n_29;
  wire lut_inst_n_30;
  wire lut_inst_n_31;
  wire lut_inst_n_32;
  wire lut_inst_n_33;
  wire lut_valid_r;
  wire lut_valid_r0;
  wire lut_valid_r_reg_0;
  wire [7:0]m_axis_byte_tdata;
  wire m_axis_byte_tready;
  wire [95:0]m_axis_outlier_tdata;
  wire m_axis_outlier_tlast;
  wire m_axis_outlier_tready;
  wire m_axis_outlier_tready_0;
  wire m_axis_outlier_tvalid;
  wire [31:0]outlier_idx;
  wire [31:0]outlier_idx0;
  wire outlier_idx0_carry__0_i_1_n_0;
  wire outlier_idx0_carry__0_i_2_n_0;
  wire outlier_idx0_carry__0_i_3_n_0;
  wire outlier_idx0_carry__0_i_4_n_0;
  wire outlier_idx0_carry__0_i_5_n_0;
  wire outlier_idx0_carry__0_i_6_n_0;
  wire outlier_idx0_carry__0_i_7_n_0;
  wire outlier_idx0_carry__0_i_8_n_0;
  wire outlier_idx0_carry__0_n_0;
  wire outlier_idx0_carry__0_n_1;
  wire outlier_idx0_carry__0_n_2;
  wire outlier_idx0_carry__0_n_3;
  wire outlier_idx0_carry__0_n_4;
  wire outlier_idx0_carry__0_n_5;
  wire outlier_idx0_carry__0_n_6;
  wire outlier_idx0_carry__0_n_7;
  wire outlier_idx0_carry__1_i_1_n_0;
  wire outlier_idx0_carry__1_i_2_n_0;
  wire outlier_idx0_carry__1_i_3_n_0;
  wire outlier_idx0_carry__1_i_4_n_0;
  wire outlier_idx0_carry__1_i_5_n_0;
  wire outlier_idx0_carry__1_i_6_n_0;
  wire outlier_idx0_carry__1_i_7_n_0;
  wire outlier_idx0_carry__1_i_8_n_0;
  wire outlier_idx0_carry__1_n_0;
  wire outlier_idx0_carry__1_n_1;
  wire outlier_idx0_carry__1_n_2;
  wire outlier_idx0_carry__1_n_3;
  wire outlier_idx0_carry__1_n_4;
  wire outlier_idx0_carry__1_n_5;
  wire outlier_idx0_carry__1_n_6;
  wire outlier_idx0_carry__1_n_7;
  wire outlier_idx0_carry__2_i_1_n_0;
  wire outlier_idx0_carry__2_i_2_n_0;
  wire outlier_idx0_carry__2_i_3_n_0;
  wire outlier_idx0_carry__2_i_4_n_0;
  wire outlier_idx0_carry__2_i_5_n_0;
  wire outlier_idx0_carry__2_i_6_n_0;
  wire outlier_idx0_carry__2_i_7_n_0;
  wire outlier_idx0_carry__2_n_2;
  wire outlier_idx0_carry__2_n_3;
  wire outlier_idx0_carry__2_n_4;
  wire outlier_idx0_carry__2_n_5;
  wire outlier_idx0_carry__2_n_6;
  wire outlier_idx0_carry__2_n_7;
  wire outlier_idx0_carry_i_1_n_0;
  wire outlier_idx0_carry_i_2_n_0;
  wire outlier_idx0_carry_i_3_n_0;
  wire outlier_idx0_carry_i_4_n_0;
  wire outlier_idx0_carry_i_5_n_0;
  wire outlier_idx0_carry_i_6_n_0;
  wire outlier_idx0_carry_i_7_n_0;
  wire outlier_idx0_carry_i_8_n_0;
  wire outlier_idx0_carry_n_0;
  wire outlier_idx0_carry_n_1;
  wire outlier_idx0_carry_n_2;
  wire outlier_idx0_carry_n_3;
  wire outlier_idx0_carry_n_4;
  wire outlier_idx0_carry_n_5;
  wire outlier_idx0_carry_n_6;
  wire outlier_idx0_carry_n_7;
  wire outlier_valid;
  wire outlier_valid01_out;
  wire outlier_valid_i_3_n_0;
  wire [63:0]outlier_value;
  wire [63:0]\outlier_value_reg[63]_0 ;
  wire [3:0]padding_bits;
  wire [3:1]padding_c;
  wire [0:0]pend_r;
  wire quant_code_valid;
  wire [31:0]sample_idx_reg;
  wire \sample_idx_reg[0]_i_1_n_0 ;
  wire \sample_idx_reg[0]_i_1_n_1 ;
  wire \sample_idx_reg[0]_i_1_n_10 ;
  wire \sample_idx_reg[0]_i_1_n_11 ;
  wire \sample_idx_reg[0]_i_1_n_12 ;
  wire \sample_idx_reg[0]_i_1_n_13 ;
  wire \sample_idx_reg[0]_i_1_n_14 ;
  wire \sample_idx_reg[0]_i_1_n_15 ;
  wire \sample_idx_reg[0]_i_1_n_2 ;
  wire \sample_idx_reg[0]_i_1_n_3 ;
  wire \sample_idx_reg[0]_i_1_n_4 ;
  wire \sample_idx_reg[0]_i_1_n_5 ;
  wire \sample_idx_reg[0]_i_1_n_6 ;
  wire \sample_idx_reg[0]_i_1_n_7 ;
  wire \sample_idx_reg[0]_i_1_n_8 ;
  wire \sample_idx_reg[0]_i_1_n_9 ;
  wire \sample_idx_reg[16]_i_1_n_0 ;
  wire \sample_idx_reg[16]_i_1_n_1 ;
  wire \sample_idx_reg[16]_i_1_n_10 ;
  wire \sample_idx_reg[16]_i_1_n_11 ;
  wire \sample_idx_reg[16]_i_1_n_12 ;
  wire \sample_idx_reg[16]_i_1_n_13 ;
  wire \sample_idx_reg[16]_i_1_n_14 ;
  wire \sample_idx_reg[16]_i_1_n_15 ;
  wire \sample_idx_reg[16]_i_1_n_2 ;
  wire \sample_idx_reg[16]_i_1_n_3 ;
  wire \sample_idx_reg[16]_i_1_n_4 ;
  wire \sample_idx_reg[16]_i_1_n_5 ;
  wire \sample_idx_reg[16]_i_1_n_6 ;
  wire \sample_idx_reg[16]_i_1_n_7 ;
  wire \sample_idx_reg[16]_i_1_n_8 ;
  wire \sample_idx_reg[16]_i_1_n_9 ;
  wire \sample_idx_reg[24]_i_1_n_1 ;
  wire \sample_idx_reg[24]_i_1_n_10 ;
  wire \sample_idx_reg[24]_i_1_n_11 ;
  wire \sample_idx_reg[24]_i_1_n_12 ;
  wire \sample_idx_reg[24]_i_1_n_13 ;
  wire \sample_idx_reg[24]_i_1_n_14 ;
  wire \sample_idx_reg[24]_i_1_n_15 ;
  wire \sample_idx_reg[24]_i_1_n_2 ;
  wire \sample_idx_reg[24]_i_1_n_3 ;
  wire \sample_idx_reg[24]_i_1_n_4 ;
  wire \sample_idx_reg[24]_i_1_n_5 ;
  wire \sample_idx_reg[24]_i_1_n_6 ;
  wire \sample_idx_reg[24]_i_1_n_7 ;
  wire \sample_idx_reg[24]_i_1_n_8 ;
  wire \sample_idx_reg[24]_i_1_n_9 ;
  wire \sample_idx_reg[8]_i_1_n_0 ;
  wire \sample_idx_reg[8]_i_1_n_1 ;
  wire \sample_idx_reg[8]_i_1_n_10 ;
  wire \sample_idx_reg[8]_i_1_n_11 ;
  wire \sample_idx_reg[8]_i_1_n_12 ;
  wire \sample_idx_reg[8]_i_1_n_13 ;
  wire \sample_idx_reg[8]_i_1_n_14 ;
  wire \sample_idx_reg[8]_i_1_n_15 ;
  wire \sample_idx_reg[8]_i_1_n_2 ;
  wire \sample_idx_reg[8]_i_1_n_3 ;
  wire \sample_idx_reg[8]_i_1_n_4 ;
  wire \sample_idx_reg[8]_i_1_n_5 ;
  wire \sample_idx_reg[8]_i_1_n_6 ;
  wire \sample_idx_reg[8]_i_1_n_7 ;
  wire \sample_idx_reg[8]_i_1_n_8 ;
  wire \sample_idx_reg[8]_i_1_n_9 ;
  wire state_r__0;
  wire [7:6]NLW_outlier_idx0_carry__2_CO_UNCONNECTED;
  wire [7:7]NLW_outlier_idx0_carry__2_O_UNCONNECTED;
  wire [7:7]\NLW_sample_idx_reg[24]_i_1_CO_UNCONNECTED ;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bit_packer bp_inst
       (.D(byte_out_c),
        .DOUTADOUT({length,lut_data}),
        .E(bp_inst_n_7),
        .Q({code_r[9],code_r[7:6],code_r[4]}),
        .\buf_r_reg[0]_0 (lut_inst_n_28),
        .\buf_r_reg[1]_0 (bp_inst_n_168),
        .\buf_r_reg[1]_1 (lut_inst_n_30),
        .\buf_r_reg[2]_0 (bp_inst_n_162),
        .\buf_r_reg[2]_1 (lut_inst_n_31),
        .\buf_r_reg[3]_0 (lut_inst_n_32),
        .\byte_out[7]_i_8_0 (lut_inst_n_29),
        .\byte_out_reg[0]_0 (\byte_out_reg[0] ),
        .\byte_out_reg[1]_0 (lut_inst_n_13),
        .\byte_out_reg[1]_1 (lut_inst_n_14),
        .\byte_out_reg[2]_0 (lut_inst_n_27),
        .\byte_out_reg[3]_0 (lut_inst_n_15),
        .byte_valid_reg_0(byte_valid_reg),
        .byte_valid_reg_1(lut_inst_n_26),
        .byte_valid_reg_2(lut_inst_n_25),
        .clk(clk),
        .\cnt_r_reg[0]_0 (bp_inst_n_146),
        .\cnt_r_reg[2]_0 (bp_inst_n_167),
        .\cnt_r_reg[2]_1 (lut_inst_n_16),
        .\cnt_r_reg[3]_0 ({padding_c[3],bp_inst_n_42,padding_c[1],bp_inst_n_44}),
        .\cnt_r_reg[3]_1 (lut_inst_n_33),
        .\code_r_reg[7] (outlier_valid01_out),
        .data_reg(bp_inst_n_4),
        .data_reg_0(bp_inst_n_5),
        .data_reg_1(bp_inst_n_6),
        .data_reg_10(bp_inst_n_155),
        .data_reg_11(bp_inst_n_156),
        .data_reg_12(bp_inst_n_157),
        .data_reg_13(bp_inst_n_158),
        .data_reg_14(bp_inst_n_159),
        .data_reg_15(bp_inst_n_160),
        .data_reg_16(bp_inst_n_161),
        .data_reg_17(bp_inst_n_163),
        .data_reg_18(bp_inst_n_164),
        .data_reg_19(bp_inst_n_165),
        .data_reg_2(bp_inst_n_147),
        .data_reg_20(bp_inst_n_166),
        .data_reg_21(bp_inst_n_169),
        .data_reg_3(bp_inst_n_148),
        .data_reg_4(bp_inst_n_149),
        .data_reg_5(bp_inst_n_150),
        .data_reg_6(bp_inst_n_151),
        .data_reg_7(bp_inst_n_152),
        .data_reg_8(bp_inst_n_153),
        .data_reg_9(bp_inst_n_154),
        .flush_d1(flush_d1),
        .flush_done_d1(flush_done_d1),
        .flush_done_reg_0(flush_done_reg),
        .lut_valid_r_reg(bp_inst_n_46),
        .lut_valid_r_reg_0(lut_valid_r_reg_0),
        .lut_valid_r_reg_1(lut_valid_r),
        .m_axis_byte_tdata(m_axis_byte_tdata),
        .m_axis_byte_tready(m_axis_byte_tready),
        .m_axis_outlier_tdata(m_axis_outlier_tdata),
        .\m_axis_outlier_tdata[63] (outlier_value),
        .\m_axis_outlier_tdata[95] (outlier_idx),
        .m_axis_outlier_tlast(m_axis_outlier_tlast),
        .m_axis_outlier_tready(m_axis_outlier_tready),
        .m_axis_outlier_tready_0(m_axis_outlier_tready_0),
        .m_axis_outlier_tvalid(m_axis_outlier_tvalid),
        .out(sample_idx_reg[0]),
        .outlier_idx0(outlier_idx0[31:1]),
        .outlier_valid(outlier_valid),
        .outlier_valid_reg(outlier_valid_i_3_n_0),
        .padding_bits(padding_bits),
        .\pend_r_reg[0]_0 (pend_r),
        .\pend_r_reg[7]_0 (byte2_shr),
        .quant_code_valid(quant_code_valid),
        .\sample_idx_reg[30] ({bp_inst_n_9,bp_inst_n_10,bp_inst_n_11,bp_inst_n_12,bp_inst_n_13,bp_inst_n_14,bp_inst_n_15,bp_inst_n_16,bp_inst_n_17,bp_inst_n_18,bp_inst_n_19,bp_inst_n_20,bp_inst_n_21,bp_inst_n_22,bp_inst_n_23,bp_inst_n_24,bp_inst_n_25,bp_inst_n_26,bp_inst_n_27,bp_inst_n_28,bp_inst_n_29,bp_inst_n_30,bp_inst_n_31,bp_inst_n_32,bp_inst_n_33,bp_inst_n_34,bp_inst_n_35,bp_inst_n_36,bp_inst_n_37,bp_inst_n_38,bp_inst_n_39,bp_inst_n_40}),
        .sel(lut_valid_r0),
        .state_r__0(state_r__0));
  FDCE \code_r_reg[0] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[0]),
        .Q(code_r[0]));
  FDCE \code_r_reg[1] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[1]),
        .Q(code_r[1]));
  FDCE \code_r_reg[2] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[2]),
        .Q(code_r[2]));
  FDCE \code_r_reg[3] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[3]),
        .Q(code_r[3]));
  FDCE \code_r_reg[4] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[4]),
        .Q(code_r[4]));
  FDCE \code_r_reg[5] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[5]),
        .Q(code_r[5]));
  FDCE \code_r_reg[6] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[6]),
        .Q(code_r[6]));
  FDCE \code_r_reg[7] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[7]),
        .Q(code_r[7]));
  FDCE \code_r_reg[8] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[8]),
        .Q(code_r[8]));
  FDCE \code_r_reg[9] 
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(D[9]),
        .Q(code_r[9]));
  FDCE flush_d1_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\byte_out_reg[0] ),
        .D(flush),
        .Q(flush_d1));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_huffman_lut lut_inst
       (.D(D),
        .DOUTADOUT({length,lut_data}),
        .\buf_r[2]_i_2_0 (bp_inst_n_168),
        .\buf_r[3]_i_2_0 (bp_inst_n_162),
        .\buf_r_reg[0] (bp_inst_n_167),
        .\buf_r_reg[1] (bp_inst_n_169),
        .\buf_r_reg[3] (bp_inst_n_166),
        .\byte_out[0]_i_2_0 (bp_inst_n_158),
        .\byte_out[1]_i_3_0 (bp_inst_n_165),
        .\byte_out[1]_i_3_1 (bp_inst_n_161),
        .\byte_out[2]_i_4 (bp_inst_n_164),
        .\byte_out_reg[0] (pend_r),
        .\byte_out_reg[0]_0 (bp_inst_n_150),
        .\byte_out_reg[0]_1 (bp_inst_n_147),
        .\byte_out_reg[0]_2 (bp_inst_n_155),
        .\byte_out_reg[0]_3 (bp_inst_n_154),
        .clk(clk),
        .\cnt_r_reg[0] (lut_inst_n_13),
        .\cnt_r_reg[3] (lut_inst_n_26),
        .\cnt_r_reg[3]_0 (lut_inst_n_29),
        .\cnt_r_reg[3]_1 (lut_inst_n_33),
        .\cnt_r_reg[3]_2 (m_axis_outlier_tready_0),
        .\cnt_r_reg[3]_3 ({padding_c[3],bp_inst_n_42,padding_c[1],bp_inst_n_44}),
        .data_reg_0(lut_inst_n_14),
        .data_reg_1(lut_inst_n_15),
        .data_reg_2(lut_inst_n_16),
        .data_reg_3(byte2_shr),
        .data_reg_4(lut_inst_n_25),
        .data_reg_5(lut_inst_n_27),
        .data_reg_6(lut_inst_n_28),
        .data_reg_7(lut_inst_n_30),
        .data_reg_8(lut_inst_n_31),
        .data_reg_9(lut_inst_n_32),
        .\pend_r[1]_i_2_0 (bp_inst_n_5),
        .\pend_r[1]_i_2_1 (bp_inst_n_160),
        .\pend_r[4]_i_2_0 (bp_inst_n_6),
        .\pend_r[4]_i_2_1 (bp_inst_n_156),
        .\pend_r[4]_i_2_2 (bp_inst_n_4),
        .\pend_r_reg[0] (byte_out_c),
        .\pend_r_reg[0]_0 (bp_inst_n_146),
        .\pend_r_reg[0]_1 (bp_inst_n_157),
        .\pend_r_reg[0]_2 (bp_inst_n_163),
        .\pend_r_reg[1] (bp_inst_n_152),
        .\pend_r_reg[3] (bp_inst_n_149),
        .\pend_r_reg[5] (bp_inst_n_151),
        .\pend_r_reg[7] (bp_inst_n_148),
        .\pend_r_reg[7]_0 (bp_inst_n_153),
        .\pend_r_reg[7]_1 (bp_inst_n_159),
        .state_r__0(state_r__0));
  FDCE lut_valid_r_reg
       (.C(clk),
        .CE(bp_inst_n_46),
        .CLR(\byte_out_reg[0] ),
        .D(lut_valid_r0),
        .Q(lut_valid_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 outlier_idx0_carry
       (.CI(sample_idx_reg[0]),
        .CI_TOP(1'b0),
        .CO({outlier_idx0_carry_n_0,outlier_idx0_carry_n_1,outlier_idx0_carry_n_2,outlier_idx0_carry_n_3,outlier_idx0_carry_n_4,outlier_idx0_carry_n_5,outlier_idx0_carry_n_6,outlier_idx0_carry_n_7}),
        .DI(sample_idx_reg[8:1]),
        .O(outlier_idx0[8:1]),
        .S({outlier_idx0_carry_i_1_n_0,outlier_idx0_carry_i_2_n_0,outlier_idx0_carry_i_3_n_0,outlier_idx0_carry_i_4_n_0,outlier_idx0_carry_i_5_n_0,outlier_idx0_carry_i_6_n_0,outlier_idx0_carry_i_7_n_0,outlier_idx0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 outlier_idx0_carry__0
       (.CI(outlier_idx0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({outlier_idx0_carry__0_n_0,outlier_idx0_carry__0_n_1,outlier_idx0_carry__0_n_2,outlier_idx0_carry__0_n_3,outlier_idx0_carry__0_n_4,outlier_idx0_carry__0_n_5,outlier_idx0_carry__0_n_6,outlier_idx0_carry__0_n_7}),
        .DI(sample_idx_reg[16:9]),
        .O(outlier_idx0[16:9]),
        .S({outlier_idx0_carry__0_i_1_n_0,outlier_idx0_carry__0_i_2_n_0,outlier_idx0_carry__0_i_3_n_0,outlier_idx0_carry__0_i_4_n_0,outlier_idx0_carry__0_i_5_n_0,outlier_idx0_carry__0_i_6_n_0,outlier_idx0_carry__0_i_7_n_0,outlier_idx0_carry__0_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_1
       (.I0(sample_idx_reg[16]),
        .O(outlier_idx0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_2
       (.I0(sample_idx_reg[15]),
        .O(outlier_idx0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_3
       (.I0(sample_idx_reg[14]),
        .O(outlier_idx0_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_4
       (.I0(sample_idx_reg[13]),
        .O(outlier_idx0_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_5
       (.I0(sample_idx_reg[12]),
        .O(outlier_idx0_carry__0_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_6
       (.I0(sample_idx_reg[11]),
        .O(outlier_idx0_carry__0_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_7
       (.I0(sample_idx_reg[10]),
        .O(outlier_idx0_carry__0_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__0_i_8
       (.I0(sample_idx_reg[9]),
        .O(outlier_idx0_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 outlier_idx0_carry__1
       (.CI(outlier_idx0_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({outlier_idx0_carry__1_n_0,outlier_idx0_carry__1_n_1,outlier_idx0_carry__1_n_2,outlier_idx0_carry__1_n_3,outlier_idx0_carry__1_n_4,outlier_idx0_carry__1_n_5,outlier_idx0_carry__1_n_6,outlier_idx0_carry__1_n_7}),
        .DI(sample_idx_reg[24:17]),
        .O(outlier_idx0[24:17]),
        .S({outlier_idx0_carry__1_i_1_n_0,outlier_idx0_carry__1_i_2_n_0,outlier_idx0_carry__1_i_3_n_0,outlier_idx0_carry__1_i_4_n_0,outlier_idx0_carry__1_i_5_n_0,outlier_idx0_carry__1_i_6_n_0,outlier_idx0_carry__1_i_7_n_0,outlier_idx0_carry__1_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_1
       (.I0(sample_idx_reg[24]),
        .O(outlier_idx0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_2
       (.I0(sample_idx_reg[23]),
        .O(outlier_idx0_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_3
       (.I0(sample_idx_reg[22]),
        .O(outlier_idx0_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_4
       (.I0(sample_idx_reg[21]),
        .O(outlier_idx0_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_5
       (.I0(sample_idx_reg[20]),
        .O(outlier_idx0_carry__1_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_6
       (.I0(sample_idx_reg[19]),
        .O(outlier_idx0_carry__1_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_7
       (.I0(sample_idx_reg[18]),
        .O(outlier_idx0_carry__1_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__1_i_8
       (.I0(sample_idx_reg[17]),
        .O(outlier_idx0_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 outlier_idx0_carry__2
       (.CI(outlier_idx0_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_outlier_idx0_carry__2_CO_UNCONNECTED[7:6],outlier_idx0_carry__2_n_2,outlier_idx0_carry__2_n_3,outlier_idx0_carry__2_n_4,outlier_idx0_carry__2_n_5,outlier_idx0_carry__2_n_6,outlier_idx0_carry__2_n_7}),
        .DI({1'b0,1'b0,sample_idx_reg[30:25]}),
        .O({NLW_outlier_idx0_carry__2_O_UNCONNECTED[7],outlier_idx0[31:25]}),
        .S({1'b0,outlier_idx0_carry__2_i_1_n_0,outlier_idx0_carry__2_i_2_n_0,outlier_idx0_carry__2_i_3_n_0,outlier_idx0_carry__2_i_4_n_0,outlier_idx0_carry__2_i_5_n_0,outlier_idx0_carry__2_i_6_n_0,outlier_idx0_carry__2_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_1
       (.I0(sample_idx_reg[31]),
        .O(outlier_idx0_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_2
       (.I0(sample_idx_reg[30]),
        .O(outlier_idx0_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_3
       (.I0(sample_idx_reg[29]),
        .O(outlier_idx0_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_4
       (.I0(sample_idx_reg[28]),
        .O(outlier_idx0_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_5
       (.I0(sample_idx_reg[27]),
        .O(outlier_idx0_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_6
       (.I0(sample_idx_reg[26]),
        .O(outlier_idx0_carry__2_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry__2_i_7
       (.I0(sample_idx_reg[25]),
        .O(outlier_idx0_carry__2_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_1
       (.I0(sample_idx_reg[8]),
        .O(outlier_idx0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_2
       (.I0(sample_idx_reg[7]),
        .O(outlier_idx0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_3
       (.I0(sample_idx_reg[6]),
        .O(outlier_idx0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_4
       (.I0(sample_idx_reg[5]),
        .O(outlier_idx0_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_5
       (.I0(sample_idx_reg[4]),
        .O(outlier_idx0_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_6
       (.I0(sample_idx_reg[3]),
        .O(outlier_idx0_carry_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_7
       (.I0(sample_idx_reg[2]),
        .O(outlier_idx0_carry_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    outlier_idx0_carry_i_8
       (.I0(sample_idx_reg[1]),
        .O(outlier_idx0_carry_i_8_n_0));
  FDCE \outlier_idx_reg[0] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_40),
        .Q(outlier_idx[0]));
  FDCE \outlier_idx_reg[10] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_30),
        .Q(outlier_idx[10]));
  FDCE \outlier_idx_reg[11] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_29),
        .Q(outlier_idx[11]));
  FDCE \outlier_idx_reg[12] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_28),
        .Q(outlier_idx[12]));
  FDCE \outlier_idx_reg[13] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_27),
        .Q(outlier_idx[13]));
  FDCE \outlier_idx_reg[14] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_26),
        .Q(outlier_idx[14]));
  FDCE \outlier_idx_reg[15] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_25),
        .Q(outlier_idx[15]));
  FDCE \outlier_idx_reg[16] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_24),
        .Q(outlier_idx[16]));
  FDCE \outlier_idx_reg[17] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_23),
        .Q(outlier_idx[17]));
  FDCE \outlier_idx_reg[18] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_22),
        .Q(outlier_idx[18]));
  FDCE \outlier_idx_reg[19] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_21),
        .Q(outlier_idx[19]));
  FDCE \outlier_idx_reg[1] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_39),
        .Q(outlier_idx[1]));
  FDCE \outlier_idx_reg[20] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_20),
        .Q(outlier_idx[20]));
  FDCE \outlier_idx_reg[21] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_19),
        .Q(outlier_idx[21]));
  FDCE \outlier_idx_reg[22] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_18),
        .Q(outlier_idx[22]));
  FDCE \outlier_idx_reg[23] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_17),
        .Q(outlier_idx[23]));
  FDCE \outlier_idx_reg[24] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_16),
        .Q(outlier_idx[24]));
  FDCE \outlier_idx_reg[25] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_15),
        .Q(outlier_idx[25]));
  FDCE \outlier_idx_reg[26] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_14),
        .Q(outlier_idx[26]));
  FDCE \outlier_idx_reg[27] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_13),
        .Q(outlier_idx[27]));
  FDCE \outlier_idx_reg[28] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_12),
        .Q(outlier_idx[28]));
  FDCE \outlier_idx_reg[29] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_11),
        .Q(outlier_idx[29]));
  FDCE \outlier_idx_reg[2] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_38),
        .Q(outlier_idx[2]));
  FDCE \outlier_idx_reg[30] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_10),
        .Q(outlier_idx[30]));
  FDCE \outlier_idx_reg[31] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_9),
        .Q(outlier_idx[31]));
  FDCE \outlier_idx_reg[3] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_37),
        .Q(outlier_idx[3]));
  FDCE \outlier_idx_reg[4] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_36),
        .Q(outlier_idx[4]));
  FDCE \outlier_idx_reg[5] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_35),
        .Q(outlier_idx[5]));
  FDCE \outlier_idx_reg[6] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_34),
        .Q(outlier_idx[6]));
  FDCE \outlier_idx_reg[7] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_33),
        .Q(outlier_idx[7]));
  FDCE \outlier_idx_reg[8] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_32),
        .Q(outlier_idx[8]));
  FDCE \outlier_idx_reg[9] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(bp_inst_n_31),
        .Q(outlier_idx[9]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    outlier_valid_i_3
       (.I0(code_r[3]),
        .I1(code_r[1]),
        .I2(code_r[5]),
        .I3(code_r[8]),
        .I4(code_r[0]),
        .I5(code_r[2]),
        .O(outlier_valid_i_3_n_0));
  FDCE outlier_valid_reg
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(outlier_valid01_out),
        .Q(outlier_valid));
  FDCE \outlier_value_reg[0] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [0]),
        .Q(outlier_value[0]));
  FDCE \outlier_value_reg[10] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [10]),
        .Q(outlier_value[10]));
  FDCE \outlier_value_reg[11] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [11]),
        .Q(outlier_value[11]));
  FDCE \outlier_value_reg[12] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [12]),
        .Q(outlier_value[12]));
  FDCE \outlier_value_reg[13] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [13]),
        .Q(outlier_value[13]));
  FDCE \outlier_value_reg[14] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [14]),
        .Q(outlier_value[14]));
  FDCE \outlier_value_reg[15] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [15]),
        .Q(outlier_value[15]));
  FDCE \outlier_value_reg[16] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [16]),
        .Q(outlier_value[16]));
  FDCE \outlier_value_reg[17] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [17]),
        .Q(outlier_value[17]));
  FDCE \outlier_value_reg[18] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [18]),
        .Q(outlier_value[18]));
  FDCE \outlier_value_reg[19] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [19]),
        .Q(outlier_value[19]));
  FDCE \outlier_value_reg[1] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [1]),
        .Q(outlier_value[1]));
  FDCE \outlier_value_reg[20] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [20]),
        .Q(outlier_value[20]));
  FDCE \outlier_value_reg[21] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [21]),
        .Q(outlier_value[21]));
  FDCE \outlier_value_reg[22] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [22]),
        .Q(outlier_value[22]));
  FDCE \outlier_value_reg[23] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [23]),
        .Q(outlier_value[23]));
  FDCE \outlier_value_reg[24] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [24]),
        .Q(outlier_value[24]));
  FDCE \outlier_value_reg[25] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [25]),
        .Q(outlier_value[25]));
  FDCE \outlier_value_reg[26] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [26]),
        .Q(outlier_value[26]));
  FDCE \outlier_value_reg[27] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [27]),
        .Q(outlier_value[27]));
  FDCE \outlier_value_reg[28] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [28]),
        .Q(outlier_value[28]));
  FDCE \outlier_value_reg[29] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [29]),
        .Q(outlier_value[29]));
  FDCE \outlier_value_reg[2] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [2]),
        .Q(outlier_value[2]));
  FDCE \outlier_value_reg[30] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [30]),
        .Q(outlier_value[30]));
  FDCE \outlier_value_reg[31] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [31]),
        .Q(outlier_value[31]));
  FDCE \outlier_value_reg[32] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [32]),
        .Q(outlier_value[32]));
  FDCE \outlier_value_reg[33] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [33]),
        .Q(outlier_value[33]));
  FDCE \outlier_value_reg[34] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [34]),
        .Q(outlier_value[34]));
  FDCE \outlier_value_reg[35] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [35]),
        .Q(outlier_value[35]));
  FDCE \outlier_value_reg[36] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [36]),
        .Q(outlier_value[36]));
  FDCE \outlier_value_reg[37] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [37]),
        .Q(outlier_value[37]));
  FDCE \outlier_value_reg[38] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [38]),
        .Q(outlier_value[38]));
  FDCE \outlier_value_reg[39] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [39]),
        .Q(outlier_value[39]));
  FDCE \outlier_value_reg[3] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [3]),
        .Q(outlier_value[3]));
  FDCE \outlier_value_reg[40] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [40]),
        .Q(outlier_value[40]));
  FDCE \outlier_value_reg[41] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [41]),
        .Q(outlier_value[41]));
  FDCE \outlier_value_reg[42] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [42]),
        .Q(outlier_value[42]));
  FDCE \outlier_value_reg[43] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [43]),
        .Q(outlier_value[43]));
  FDCE \outlier_value_reg[44] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [44]),
        .Q(outlier_value[44]));
  FDCE \outlier_value_reg[45] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [45]),
        .Q(outlier_value[45]));
  FDCE \outlier_value_reg[46] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [46]),
        .Q(outlier_value[46]));
  FDCE \outlier_value_reg[47] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [47]),
        .Q(outlier_value[47]));
  FDCE \outlier_value_reg[48] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [48]),
        .Q(outlier_value[48]));
  FDCE \outlier_value_reg[49] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [49]),
        .Q(outlier_value[49]));
  FDCE \outlier_value_reg[4] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [4]),
        .Q(outlier_value[4]));
  FDCE \outlier_value_reg[50] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [50]),
        .Q(outlier_value[50]));
  FDCE \outlier_value_reg[51] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [51]),
        .Q(outlier_value[51]));
  FDCE \outlier_value_reg[52] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [52]),
        .Q(outlier_value[52]));
  FDCE \outlier_value_reg[53] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [53]),
        .Q(outlier_value[53]));
  FDCE \outlier_value_reg[54] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [54]),
        .Q(outlier_value[54]));
  FDCE \outlier_value_reg[55] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [55]),
        .Q(outlier_value[55]));
  FDCE \outlier_value_reg[56] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [56]),
        .Q(outlier_value[56]));
  FDCE \outlier_value_reg[57] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [57]),
        .Q(outlier_value[57]));
  FDCE \outlier_value_reg[58] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [58]),
        .Q(outlier_value[58]));
  FDCE \outlier_value_reg[59] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [59]),
        .Q(outlier_value[59]));
  FDCE \outlier_value_reg[5] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [5]),
        .Q(outlier_value[5]));
  FDCE \outlier_value_reg[60] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [60]),
        .Q(outlier_value[60]));
  FDCE \outlier_value_reg[61] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [61]),
        .Q(outlier_value[61]));
  FDCE \outlier_value_reg[62] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [62]),
        .Q(outlier_value[62]));
  FDCE \outlier_value_reg[63] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [63]),
        .Q(outlier_value[63]));
  FDCE \outlier_value_reg[6] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [6]),
        .Q(outlier_value[6]));
  FDCE \outlier_value_reg[7] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [7]),
        .Q(outlier_value[7]));
  FDCE \outlier_value_reg[8] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [8]),
        .Q(outlier_value[8]));
  FDCE \outlier_value_reg[9] 
       (.C(clk),
        .CE(bp_inst_n_7),
        .CLR(\byte_out_reg[0] ),
        .D(\outlier_value_reg[63]_0 [9]),
        .Q(outlier_value[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \sample_idx[0]_i_2 
       (.I0(sample_idx_reg[0]),
        .O(outlier_idx0[0]));
  FDCE \sample_idx_reg[0] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_15 ),
        .Q(sample_idx_reg[0]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_idx_reg[0]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sample_idx_reg[0]_i_1_n_0 ,\sample_idx_reg[0]_i_1_n_1 ,\sample_idx_reg[0]_i_1_n_2 ,\sample_idx_reg[0]_i_1_n_3 ,\sample_idx_reg[0]_i_1_n_4 ,\sample_idx_reg[0]_i_1_n_5 ,\sample_idx_reg[0]_i_1_n_6 ,\sample_idx_reg[0]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\sample_idx_reg[0]_i_1_n_8 ,\sample_idx_reg[0]_i_1_n_9 ,\sample_idx_reg[0]_i_1_n_10 ,\sample_idx_reg[0]_i_1_n_11 ,\sample_idx_reg[0]_i_1_n_12 ,\sample_idx_reg[0]_i_1_n_13 ,\sample_idx_reg[0]_i_1_n_14 ,\sample_idx_reg[0]_i_1_n_15 }),
        .S({sample_idx_reg[7:1],outlier_idx0[0]}));
  FDCE \sample_idx_reg[10] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_13 ),
        .Q(sample_idx_reg[10]));
  FDCE \sample_idx_reg[11] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_12 ),
        .Q(sample_idx_reg[11]));
  FDCE \sample_idx_reg[12] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_11 ),
        .Q(sample_idx_reg[12]));
  FDCE \sample_idx_reg[13] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_10 ),
        .Q(sample_idx_reg[13]));
  FDCE \sample_idx_reg[14] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_9 ),
        .Q(sample_idx_reg[14]));
  FDCE \sample_idx_reg[15] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_8 ),
        .Q(sample_idx_reg[15]));
  FDCE \sample_idx_reg[16] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_15 ),
        .Q(sample_idx_reg[16]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_idx_reg[16]_i_1 
       (.CI(\sample_idx_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sample_idx_reg[16]_i_1_n_0 ,\sample_idx_reg[16]_i_1_n_1 ,\sample_idx_reg[16]_i_1_n_2 ,\sample_idx_reg[16]_i_1_n_3 ,\sample_idx_reg[16]_i_1_n_4 ,\sample_idx_reg[16]_i_1_n_5 ,\sample_idx_reg[16]_i_1_n_6 ,\sample_idx_reg[16]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\sample_idx_reg[16]_i_1_n_8 ,\sample_idx_reg[16]_i_1_n_9 ,\sample_idx_reg[16]_i_1_n_10 ,\sample_idx_reg[16]_i_1_n_11 ,\sample_idx_reg[16]_i_1_n_12 ,\sample_idx_reg[16]_i_1_n_13 ,\sample_idx_reg[16]_i_1_n_14 ,\sample_idx_reg[16]_i_1_n_15 }),
        .S(sample_idx_reg[23:16]));
  FDCE \sample_idx_reg[17] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_14 ),
        .Q(sample_idx_reg[17]));
  FDCE \sample_idx_reg[18] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_13 ),
        .Q(sample_idx_reg[18]));
  FDCE \sample_idx_reg[19] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_12 ),
        .Q(sample_idx_reg[19]));
  FDCE \sample_idx_reg[1] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_14 ),
        .Q(sample_idx_reg[1]));
  FDCE \sample_idx_reg[20] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_11 ),
        .Q(sample_idx_reg[20]));
  FDCE \sample_idx_reg[21] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_10 ),
        .Q(sample_idx_reg[21]));
  FDCE \sample_idx_reg[22] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_9 ),
        .Q(sample_idx_reg[22]));
  FDCE \sample_idx_reg[23] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[16]_i_1_n_8 ),
        .Q(sample_idx_reg[23]));
  FDCE \sample_idx_reg[24] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_15 ),
        .Q(sample_idx_reg[24]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_idx_reg[24]_i_1 
       (.CI(\sample_idx_reg[16]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sample_idx_reg[24]_i_1_CO_UNCONNECTED [7],\sample_idx_reg[24]_i_1_n_1 ,\sample_idx_reg[24]_i_1_n_2 ,\sample_idx_reg[24]_i_1_n_3 ,\sample_idx_reg[24]_i_1_n_4 ,\sample_idx_reg[24]_i_1_n_5 ,\sample_idx_reg[24]_i_1_n_6 ,\sample_idx_reg[24]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\sample_idx_reg[24]_i_1_n_8 ,\sample_idx_reg[24]_i_1_n_9 ,\sample_idx_reg[24]_i_1_n_10 ,\sample_idx_reg[24]_i_1_n_11 ,\sample_idx_reg[24]_i_1_n_12 ,\sample_idx_reg[24]_i_1_n_13 ,\sample_idx_reg[24]_i_1_n_14 ,\sample_idx_reg[24]_i_1_n_15 }),
        .S(sample_idx_reg[31:24]));
  FDCE \sample_idx_reg[25] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_14 ),
        .Q(sample_idx_reg[25]));
  FDCE \sample_idx_reg[26] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_13 ),
        .Q(sample_idx_reg[26]));
  FDCE \sample_idx_reg[27] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_12 ),
        .Q(sample_idx_reg[27]));
  FDCE \sample_idx_reg[28] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_11 ),
        .Q(sample_idx_reg[28]));
  FDCE \sample_idx_reg[29] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_10 ),
        .Q(sample_idx_reg[29]));
  FDCE \sample_idx_reg[2] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_13 ),
        .Q(sample_idx_reg[2]));
  FDCE \sample_idx_reg[30] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_9 ),
        .Q(sample_idx_reg[30]));
  FDCE \sample_idx_reg[31] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[24]_i_1_n_8 ),
        .Q(sample_idx_reg[31]));
  FDCE \sample_idx_reg[3] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_12 ),
        .Q(sample_idx_reg[3]));
  FDCE \sample_idx_reg[4] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_11 ),
        .Q(sample_idx_reg[4]));
  FDCE \sample_idx_reg[5] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_10 ),
        .Q(sample_idx_reg[5]));
  FDCE \sample_idx_reg[6] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_9 ),
        .Q(sample_idx_reg[6]));
  FDCE \sample_idx_reg[7] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[0]_i_1_n_8 ),
        .Q(sample_idx_reg[7]));
  FDCE \sample_idx_reg[8] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_15 ),
        .Q(sample_idx_reg[8]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_idx_reg[8]_i_1 
       (.CI(\sample_idx_reg[0]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sample_idx_reg[8]_i_1_n_0 ,\sample_idx_reg[8]_i_1_n_1 ,\sample_idx_reg[8]_i_1_n_2 ,\sample_idx_reg[8]_i_1_n_3 ,\sample_idx_reg[8]_i_1_n_4 ,\sample_idx_reg[8]_i_1_n_5 ,\sample_idx_reg[8]_i_1_n_6 ,\sample_idx_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\sample_idx_reg[8]_i_1_n_8 ,\sample_idx_reg[8]_i_1_n_9 ,\sample_idx_reg[8]_i_1_n_10 ,\sample_idx_reg[8]_i_1_n_11 ,\sample_idx_reg[8]_i_1_n_12 ,\sample_idx_reg[8]_i_1_n_13 ,\sample_idx_reg[8]_i_1_n_14 ,\sample_idx_reg[8]_i_1_n_15 }),
        .S(sample_idx_reg[15:8]));
  FDCE \sample_idx_reg[9] 
       (.C(clk),
        .CE(lut_valid_r0),
        .CLR(\byte_out_reg[0] ),
        .D(\sample_idx_reg[8]_i_1_n_14 ),
        .Q(sample_idx_reg[9]));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_huffman_lut
   (DOUTADOUT,
    \pend_r_reg[0] ,
    \cnt_r_reg[0] ,
    data_reg_0,
    data_reg_1,
    data_reg_2,
    data_reg_3,
    data_reg_4,
    \cnt_r_reg[3] ,
    data_reg_5,
    data_reg_6,
    \cnt_r_reg[3]_0 ,
    data_reg_7,
    data_reg_8,
    data_reg_9,
    \cnt_r_reg[3]_1 ,
    clk,
    D,
    \cnt_r_reg[3]_2 ,
    \byte_out_reg[0] ,
    state_r__0,
    \byte_out_reg[0]_0 ,
    \pend_r_reg[0]_0 ,
    \byte_out_reg[0]_1 ,
    \cnt_r_reg[3]_3 ,
    \pend_r_reg[1] ,
    \pend_r_reg[5] ,
    \pend_r_reg[7] ,
    \pend_r_reg[7]_0 ,
    \pend_r[4]_i_2_0 ,
    \pend_r[4]_i_2_1 ,
    \byte_out_reg[0]_2 ,
    \byte_out_reg[0]_3 ,
    \pend_r[4]_i_2_2 ,
    \pend_r_reg[7]_1 ,
    \pend_r[1]_i_2_0 ,
    \pend_r[1]_i_2_1 ,
    \byte_out[0]_i_2_0 ,
    \pend_r_reg[0]_1 ,
    \byte_out[1]_i_3_0 ,
    \byte_out[1]_i_3_1 ,
    \byte_out[2]_i_4 ,
    \pend_r_reg[0]_2 ,
    \pend_r_reg[3] ,
    \buf_r_reg[3] ,
    \buf_r_reg[0] ,
    \buf_r[3]_i_2_0 ,
    \buf_r_reg[1] ,
    \buf_r[2]_i_2_0 );
  output [11:0]DOUTADOUT;
  output [0:0]\pend_r_reg[0] ;
  output \cnt_r_reg[0] ;
  output data_reg_0;
  output data_reg_1;
  output data_reg_2;
  output [7:0]data_reg_3;
  output data_reg_4;
  output \cnt_r_reg[3] ;
  output data_reg_5;
  output data_reg_6;
  output \cnt_r_reg[3]_0 ;
  output data_reg_7;
  output data_reg_8;
  output data_reg_9;
  output [0:0]\cnt_r_reg[3]_1 ;
  input clk;
  input [9:0]D;
  input \cnt_r_reg[3]_2 ;
  input [0:0]\byte_out_reg[0] ;
  input state_r__0;
  input \byte_out_reg[0]_0 ;
  input \pend_r_reg[0]_0 ;
  input \byte_out_reg[0]_1 ;
  input [3:0]\cnt_r_reg[3]_3 ;
  input \pend_r_reg[1] ;
  input \pend_r_reg[5] ;
  input \pend_r_reg[7] ;
  input \pend_r_reg[7]_0 ;
  input \pend_r[4]_i_2_0 ;
  input \pend_r[4]_i_2_1 ;
  input \byte_out_reg[0]_2 ;
  input \byte_out_reg[0]_3 ;
  input \pend_r[4]_i_2_2 ;
  input \pend_r_reg[7]_1 ;
  input \pend_r[1]_i_2_0 ;
  input \pend_r[1]_i_2_1 ;
  input \byte_out[0]_i_2_0 ;
  input \pend_r_reg[0]_1 ;
  input \byte_out[1]_i_3_0 ;
  input \byte_out[1]_i_3_1 ;
  input \byte_out[2]_i_4 ;
  input \pend_r_reg[0]_2 ;
  input \pend_r_reg[3] ;
  input \buf_r_reg[3] ;
  input \buf_r_reg[0] ;
  input \buf_r[3]_i_2_0 ;
  input \buf_r_reg[1] ;
  input [0:0]\buf_r[2]_i_2_0 ;

  wire [9:0]D;
  wire [11:0]DOUTADOUT;
  wire [0:0]\buf_r[2]_i_2_0 ;
  wire \buf_r[2]_i_3_n_0 ;
  wire \buf_r[3]_i_2_0 ;
  wire \buf_r[3]_i_3_n_0 ;
  wire \buf_r_reg[0] ;
  wire \buf_r_reg[1] ;
  wire \buf_r_reg[3] ;
  wire \byte_out[0]_i_2_0 ;
  wire \byte_out[0]_i_2_n_0 ;
  wire \byte_out[0]_i_3_n_0 ;
  wire \byte_out[1]_i_3_0 ;
  wire \byte_out[1]_i_3_1 ;
  wire \byte_out[1]_i_5_n_0 ;
  wire \byte_out[2]_i_4 ;
  wire [0:0]\byte_out_reg[0] ;
  wire \byte_out_reg[0]_0 ;
  wire \byte_out_reg[0]_1 ;
  wire \byte_out_reg[0]_2 ;
  wire \byte_out_reg[0]_3 ;
  wire byte_valid_i_5_n_0;
  wire clk;
  wire \cnt_r_reg[0] ;
  wire \cnt_r_reg[3] ;
  wire \cnt_r_reg[3]_0 ;
  wire [0:0]\cnt_r_reg[3]_1 ;
  wire \cnt_r_reg[3]_2 ;
  wire [3:0]\cnt_r_reg[3]_3 ;
  wire data_reg_0;
  wire data_reg_1;
  wire data_reg_2;
  wire [7:0]data_reg_3;
  wire data_reg_4;
  wire data_reg_5;
  wire data_reg_6;
  wire data_reg_7;
  wire data_reg_8;
  wire data_reg_9;
  wire [3:0]lut_data;
  wire \pend_r[0]_i_2_n_0 ;
  wire \pend_r[0]_i_3_n_0 ;
  wire \pend_r[0]_i_5_n_0 ;
  wire \pend_r[0]_i_7_n_0 ;
  wire \pend_r[1]_i_2_0 ;
  wire \pend_r[1]_i_2_1 ;
  wire \pend_r[1]_i_2_n_0 ;
  wire \pend_r[1]_i_3_n_0 ;
  wire \pend_r[1]_i_4_n_0 ;
  wire \pend_r[2]_i_2_n_0 ;
  wire \pend_r[2]_i_3_n_0 ;
  wire \pend_r[3]_i_2_n_0 ;
  wire \pend_r[3]_i_3_n_0 ;
  wire \pend_r[4]_i_2_0 ;
  wire \pend_r[4]_i_2_1 ;
  wire \pend_r[4]_i_2_2 ;
  wire \pend_r[4]_i_2_n_0 ;
  wire \pend_r[4]_i_3_n_0 ;
  wire \pend_r[5]_i_2_n_0 ;
  wire \pend_r[5]_i_3_n_0 ;
  wire \pend_r[6]_i_2_n_0 ;
  wire \pend_r[6]_i_3_n_0 ;
  wire \pend_r[7]_i_10_n_0 ;
  wire \pend_r[7]_i_11_n_0 ;
  wire \pend_r[7]_i_3_n_0 ;
  wire \pend_r[7]_i_5_n_0 ;
  wire \pend_r[7]_i_6_n_0 ;
  wire \pend_r[7]_i_7_n_0 ;
  wire [0:0]\pend_r_reg[0] ;
  wire \pend_r_reg[0]_0 ;
  wire \pend_r_reg[0]_1 ;
  wire \pend_r_reg[0]_2 ;
  wire \pend_r_reg[1] ;
  wire \pend_r_reg[3] ;
  wire \pend_r_reg[5] ;
  wire \pend_r_reg[7] ;
  wire \pend_r_reg[7]_0 ;
  wire \pend_r_reg[7]_1 ;
  wire state_r__0;
  wire [15:0]NLW_data_reg_CASDOUTA_UNCONNECTED;
  wire [15:0]NLW_data_reg_CASDOUTB_UNCONNECTED;
  wire [1:0]NLW_data_reg_CASDOUTPA_UNCONNECTED;
  wire [1:0]NLW_data_reg_CASDOUTPB_UNCONNECTED;
  wire [15:0]NLW_data_reg_DOUTBDOUT_UNCONNECTED;
  wire [1:0]NLW_data_reg_DOUTPADOUTP_UNCONNECTED;
  wire [1:0]NLW_data_reg_DOUTPBDOUTP_UNCONNECTED;

  LUT6 #(
    .INIT(64'h00000000FFFFFFFE)) 
    \buf_r[0]_i_2 
       (.I0(DOUTADOUT[9]),
        .I1(DOUTADOUT[11]),
        .I2(\buf_r_reg[0] ),
        .I3(DOUTADOUT[10]),
        .I4(DOUTADOUT[8]),
        .I5(lut_data[0]),
        .O(data_reg_6));
  LUT5 #(
    .INIT(32'h0000EFE0)) 
    \buf_r[1]_i_2 
       (.I0(DOUTADOUT[9]),
        .I1(\buf_r_reg[1] ),
        .I2(DOUTADOUT[8]),
        .I3(\buf_r[2]_i_3_n_0 ),
        .I4(lut_data[1]),
        .O(data_reg_7));
  LUT4 #(
    .INIT(16'h00E2)) 
    \buf_r[2]_i_2 
       (.I0(\buf_r[3]_i_3_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\buf_r[2]_i_3_n_0 ),
        .I3(lut_data[2]),
        .O(data_reg_8));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEEFFFFF)) 
    \buf_r[2]_i_3 
       (.I0(DOUTADOUT[9]),
        .I1(DOUTADOUT[11]),
        .I2(\cnt_r_reg[3]_3 [2]),
        .I3(\cnt_r_reg[3]_3 [1]),
        .I4(\buf_r[2]_i_2_0 ),
        .I5(DOUTADOUT[10]),
        .O(\buf_r[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \buf_r[3]_i_2 
       (.I0(\buf_r[3]_i_3_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\buf_r_reg[3] ),
        .I3(lut_data[3]),
        .O(data_reg_9));
  LUT5 #(
    .INIT(32'hFFFFFBF8)) 
    \buf_r[3]_i_3 
       (.I0(\buf_r_reg[0] ),
        .I1(DOUTADOUT[9]),
        .I2(DOUTADOUT[10]),
        .I3(\buf_r[3]_i_2_0 ),
        .I4(DOUTADOUT[11]),
        .O(\buf_r[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF470047004700)) 
    \byte_out[0]_i_1 
       (.I0(\cnt_r_reg[0] ),
        .I1(data_reg_0),
        .I2(\byte_out[0]_i_2_n_0 ),
        .I3(\cnt_r_reg[3]_2 ),
        .I4(\byte_out_reg[0] ),
        .I5(state_r__0),
        .O(\pend_r_reg[0] ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \byte_out[0]_i_2 
       (.I0(data_reg_5),
        .I1(\byte_out_reg[0]_2 ),
        .I2(\pend_r_reg[0]_0 ),
        .I3(\byte_out[0]_i_3_n_0 ),
        .I4(data_reg_2),
        .I5(\byte_out_reg[0]_3 ),
        .O(\byte_out[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8FFB800B8FFB8FF)) 
    \byte_out[0]_i_3 
       (.I0(data_reg_6),
        .I1(\cnt_r_reg[3]_0 ),
        .I2(\byte_out[0]_i_2_0 ),
        .I3(data_reg_4),
        .I4(\pend_r_reg[0]_1 ),
        .I5(\cnt_r_reg[3] ),
        .O(\byte_out[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \byte_out[1]_i_3 
       (.I0(data_reg_1),
        .I1(\byte_out_reg[0]_0 ),
        .I2(\pend_r_reg[0]_0 ),
        .I3(\byte_out[1]_i_5_n_0 ),
        .I4(data_reg_2),
        .I5(\byte_out_reg[0]_1 ),
        .O(\cnt_r_reg[0] ));
  LUT6 #(
    .INIT(64'hB8FFB800B8FFB8FF)) 
    \byte_out[1]_i_5 
       (.I0(data_reg_7),
        .I1(\cnt_r_reg[3]_0 ),
        .I2(\byte_out[1]_i_3_1 ),
        .I3(data_reg_4),
        .I4(\byte_out[1]_i_3_0 ),
        .I5(\cnt_r_reg[3] ),
        .O(\byte_out[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB8FFB800B8FFB8FF)) 
    \byte_out[2]_i_5 
       (.I0(data_reg_8),
        .I1(\cnt_r_reg[3]_0 ),
        .I2(\byte_out[2]_i_4 ),
        .I3(data_reg_4),
        .I4(\pend_r_reg[0]_2 ),
        .I5(\cnt_r_reg[3] ),
        .O(data_reg_5));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT5 #(
    .INIT(32'hBFB0BFBF)) 
    \byte_out[3]_i_5 
       (.I0(data_reg_9),
        .I1(\cnt_r_reg[3]_0 ),
        .I2(data_reg_4),
        .I3(\pend_r_reg[3] ),
        .I4(\cnt_r_reg[3] ),
        .O(data_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \byte_out[7]_i_7 
       (.I0(DOUTADOUT[8]),
        .I1(\cnt_r_reg[3]_3 [0]),
        .O(data_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    byte_valid_i_2
       (.I0(byte_valid_i_5_n_0),
        .I1(\cnt_r_reg[3]_3 [3]),
        .I2(DOUTADOUT[11]),
        .O(\cnt_r_reg[3] ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'h96)) 
    byte_valid_i_4
       (.I0(byte_valid_i_5_n_0),
        .I1(DOUTADOUT[11]),
        .I2(\cnt_r_reg[3]_3 [3]),
        .O(data_reg_4));
  LUT6 #(
    .INIT(64'hFFEAEAAAAA808000)) 
    byte_valid_i_5
       (.I0(DOUTADOUT[10]),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(DOUTADOUT[9]),
        .I4(\cnt_r_reg[3]_3 [1]),
        .I5(\cnt_r_reg[3]_3 [2]),
        .O(byte_valid_i_5_n_0));
  LUT6 #(
    .INIT(64'h556A6AAAAA959555)) 
    \cnt_r[2]_i_2 
       (.I0(DOUTADOUT[10]),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(DOUTADOUT[9]),
        .I4(\cnt_r_reg[3]_3 [1]),
        .I5(\cnt_r_reg[3]_3 [2]),
        .O(data_reg_2));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \cnt_r[3]_i_2 
       (.I0(\cnt_r_reg[3] ),
        .I1(data_reg_4),
        .I2(\cnt_r_reg[3]_2 ),
        .O(\cnt_r_reg[3]_1 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "16384" *) 
  (* RTL_RAM_NAME = "sz_encoder_top/u_huffman/lut_inst/data_reg" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "15" *) 
  RAMB18E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hCC8FCC8ECC8DCC8CCC8BCC8ACC89CC88CC87CC86CC85CC84CC83CC82CC81CC80),
    .INIT_01(256'hCC9FCC9ECC9DCC9CCC9BCC9ACC99CC98CC97CC96CC95CC94CC93CC92CC91CC90),
    .INIT_02(256'hCCAFCCAECCADCCACCCABCCAACCA9CCA8CCA7CCA6CCA5CCA4CCA3CCA2CCA1CCA0),
    .INIT_03(256'hCCBFCCBECCBDCCBCCCBBCCBACCB9CCB8CCB7CCB6CCB5CCB4CCB3CCB2CCB1CCB0),
    .INIT_04(256'hCCCFCCCECCCDCCCCCCCBCCCACCC9CCC8CCC7CCC6CCC5CCC4CCC3CCC2CCC1CCC0),
    .INIT_05(256'hCCDFCCDECCDDCCDCCCDBCCDACCD9CCD8CCD7CCD6CCD5CCD4CCD3CCD2CCD1CCD0),
    .INIT_06(256'hCCEFCCEECCEDCCECCCEBCCEACCE9CCE8CCE7CCE6CCE5CCE4CCE3CCE2CCE1CCE0),
    .INIT_07(256'hCCFFCCFECCFDCCFCCCFBCCFACCF9CCF8CCF7CCF6CCF5CCF4CCF3CCF2CCF1CCF0),
    .INIT_08(256'hCD0FCD0ECD0DCD0CCD0BCD0ACD09CD08CD07CD06CD05CD04CD03CD02CD01CD00),
    .INIT_09(256'hCD1FCD1ECD1DCD1CCD1BCD1ACD19CD18CD17CD16CD15CD14CD13CD12CD11CD10),
    .INIT_0A(256'hCD2FCD2ECD2DCD2CCD2BCD2ACD29CD28CD27CD26CD25CD24CD23CD22CD21CD20),
    .INIT_0B(256'hCD3FCD3ECD3DCD3CCD3BCD3ACD39CD38CD37CD36CD35CD34CD33CD32CD31CD30),
    .INIT_0C(256'hCD4FCD4ECD4DCD4CCD4BCD4ACD49CD48CD47CD46CD45CD44CD43CD42CD41CD40),
    .INIT_0D(256'hCD5FCD5ECD5DCD5CCD5BCD5ACD59CD58CD57CD56CD55CD54CD53CD52CD51CD50),
    .INIT_0E(256'hCD6FCD6ECD6DCD6CCD6BCD6ACD69CD68CD67CD66CD65CD64CD63CD62CD61CD60),
    .INIT_0F(256'hCD7FCD7ECD7DCD7CCD7BCD7ACD79CD78CD77CD76CD75CD74CD73CD72CD71CD70),
    .INIT_10(256'hB4CEB4CDB4CCB4CBB4CAB4C9B4C8B4C7B4C6B4C5B4C4B4C3B4C2B4C1B4C0CD80),
    .INIT_11(256'hB4DEB4DDB4DCB4DBB4DAB4D9B4D8B4D7B4D6B4D5B4D4B4D3B4D2B4D1B4D0B4CF),
    .INIT_12(256'hB4EEB4EDB4ECB4EBB4EAB4E9B4E8B4E7B4E6B4E5B4E4B4E3B4E2B4E1B4E0B4DF),
    .INIT_13(256'hB4FEB4FDB4FCB4FBB4FAB4F9B4F8B4F7B4F6B4F5B4F4B4F3B4F2B4F1B4F0B4EF),
    .INIT_14(256'hB50EB50DB50CB50BB50AB509B508B507B506B505B504B503B502B501B500B4FF),
    .INIT_15(256'hB51EB51DB51CB51BB51AB519B518B517B516B515B514B513B512B511B510B50F),
    .INIT_16(256'hB52EB52DB52CB52BB52AB529B528B527B526B525B524B523B522B521B520B51F),
    .INIT_17(256'hB53EB53DB53CB53BB53AB539B538B537B536B535B534B533B532B531B530B52F),
    .INIT_18(256'hB54EB54DB54CB54BB54AB549B548B547B546B545B544B543B542B541B540B53F),
    .INIT_19(256'hB55EB55DB55CB55BB55AB559B558B557B556B555B554B553B552B551B550B54F),
    .INIT_1A(256'hB56EB56DB56CB56BB56AB569B568B567B566B565B564B563B562B561B560B55F),
    .INIT_1B(256'hB57EB57DB57CB57BB57AB579B578B577B576B575B574B573B572B571B570B56F),
    .INIT_1C(256'h90DE90DD90DC90DB90DA90D990D890D790D690D590D490D390D290D190D0B57F),
    .INIT_1D(256'h90EE90ED90EC90EB90EA90E990E890E790E690E590E490E390E290E190E090DF),
    .INIT_1E(256'h90FE90FD90FC90FB90FA90F990F890F790F690F590F490F390F290F190F090EF),
    .INIT_1F(256'h50025001500070277026702570247023702270217020701F701E701D701C90FF),
    .INIT_20(256'h7033703270317030702F702E702D702C702B702A702970285006500550045003),
    .INIT_21(256'h910F910E910D910C910B910A9109910891079106910591049103910291019100),
    .INIT_22(256'h911F911E911D911C911B911A9119911891179116911591149113911291119110),
    .INIT_23(256'h912F912E912D912C912B912A9129912891279126912591249123912291219120),
    .INIT_24(256'hB58FB58EB58DB58CB58BB58AB589B588B587B586B585B584B583B582B581B580),
    .INIT_25(256'hB59FB59EB59DB59CB59BB59AB599B598B597B596B595B594B593B592B591B590),
    .INIT_26(256'hB5AFB5AEB5ADB5ACB5ABB5AAB5A9B5A8B5A7B5A6B5A5B5A4B5A3B5A2B5A1B5A0),
    .INIT_27(256'hB5BFB5BEB5BDB5BCB5BBB5BAB5B9B5B8B5B7B5B6B5B5B5B4B5B3B5B2B5B1B5B0),
    .INIT_28(256'hB5CFB5CEB5CDB5CCB5CBB5CAB5C9B5C8B5C7B5C6B5C5B5C4B5C3B5C2B5C1B5C0),
    .INIT_29(256'hB5DFB5DEB5DDB5DCB5DBB5DAB5D9B5D8B5D7B5D6B5D5B5D4B5D3B5D2B5D1B5D0),
    .INIT_2A(256'hB5EFB5EEB5EDB5ECB5EBB5EAB5E9B5E8B5E7B5E6B5E5B5E4B5E3B5E2B5E1B5E0),
    .INIT_2B(256'hB5FFB5FEB5FDB5FCB5FBB5FAB5F9B5F8B5F7B5F6B5F5B5F4B5F3B5F2B5F1B5F0),
    .INIT_2C(256'hB60FB60EB60DB60CB60BB60AB609B608B607B606B605B604B603B602B601B600),
    .INIT_2D(256'hB61FB61EB61DB61CB61BB61AB619B618B617B616B615B614B613B612B611B610),
    .INIT_2E(256'hB62FB62EB62DB62CB62BB62AB629B628B627B626B625B624B623B622B621B620),
    .INIT_2F(256'hB63FB63EB63DB63CB63BB63AB639B638B637B636B635B634B633B632B631B630),
    .INIT_30(256'hCD90CD8FCD8ECD8DCD8CCD8BCD8ACD89CD88CD87CD86CD85CD84CD83CD82CD81),
    .INIT_31(256'hCDA0CD9FCD9ECD9DCD9CCD9BCD9ACD99CD98CD97CD96CD95CD94CD93CD92CD91),
    .INIT_32(256'hCDB0CDAFCDAECDADCDACCDABCDAACDA9CDA8CDA7CDA6CDA5CDA4CDA3CDA2CDA1),
    .INIT_33(256'hCDC0CDBFCDBECDBDCDBCCDBBCDBACDB9CDB8CDB7CDB6CDB5CDB4CDB3CDB2CDB1),
    .INIT_34(256'hCDD0CDCFCDCECDCDCDCCCDCBCDCACDC9CDC8CDC7CDC6CDC5CDC4CDC3CDC2CDC1),
    .INIT_35(256'hCDE0CDDFCDDECDDDCDDCCDDBCDDACDD9CDD8CDD7CDD6CDD5CDD4CDD3CDD2CDD1),
    .INIT_36(256'hCDF0CDEFCDEECDEDCDECCDEBCDEACDE9CDE8CDE7CDE6CDE5CDE4CDE3CDE2CDE1),
    .INIT_37(256'hCE00CDFFCDFECDFDCDFCCDFBCDFACDF9CDF8CDF7CDF6CDF5CDF4CDF3CDF2CDF1),
    .INIT_38(256'hCE10CE0FCE0ECE0DCE0CCE0BCE0ACE09CE08CE07CE06CE05CE04CE03CE02CE01),
    .INIT_39(256'hCE20CE1FCE1ECE1DCE1CCE1BCE1ACE19CE18CE17CE16CE15CE14CE13CE12CE11),
    .INIT_3A(256'hCE30CE2FCE2ECE2DCE2CCE2BCE2ACE29CE28CE27CE26CE25CE24CE23CE22CE21),
    .INIT_3B(256'hCE40CE3FCE3ECE3DCE3CCE3BCE3ACE39CE38CE37CE36CE35CE34CE33CE32CE31),
    .INIT_3C(256'hCE50CE4FCE4ECE4DCE4CCE4BCE4ACE49CE48CE47CE46CE45CE44CE43CE42CE41),
    .INIT_3D(256'hCE60CE5FCE5ECE5DCE5CCE5BCE5ACE59CE58CE57CE56CE55CE54CE53CE52CE51),
    .INIT_3E(256'hCE70CE6FCE6ECE6DCE6CCE6BCE6ACE69CE68CE67CE66CE65CE64CE63CE62CE61),
    .INIT_3F(256'hCE80CE7FCE7ECE7DCE7CCE7BCE7ACE79CE78CE77CE76CE75CE74CE73CE72CE71),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    data_reg
       (.ADDRARDADDR({D,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(NLW_data_reg_CASDOUTA_UNCONNECTED[15:0]),
        .CASDOUTB(NLW_data_reg_CASDOUTB_UNCONNECTED[15:0]),
        .CASDOUTPA(NLW_data_reg_CASDOUTPA_UNCONNECTED[1:0]),
        .CASDOUTPB(NLW_data_reg_CASDOUTPB_UNCONNECTED[1:0]),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DINADIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1}),
        .DOUTADOUT({DOUTADOUT,lut_data}),
        .DOUTBDOUT(NLW_data_reg_DOUTBDOUT_UNCONNECTED[15:0]),
        .DOUTPADOUTP(NLW_data_reg_DOUTPADOUTP_UNCONNECTED[1:0]),
        .DOUTPBDOUTP(NLW_data_reg_DOUTPBDOUTP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT6 #(
    .INIT(64'hEB28EBEBEB282828)) 
    \pend_r[0]_i_1 
       (.I0(\pend_r[1]_i_2_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(\pend_r[0]_i_2_n_0 ),
        .I4(\pend_r_reg[0]_0 ),
        .I5(\pend_r[0]_i_3_n_0 ),
        .O(data_reg_3[0]));
  LUT6 #(
    .INIT(64'h440FFFFF440F0000)) 
    \pend_r[0]_i_2 
       (.I0(\pend_r_reg[0]_2 ),
        .I1(\cnt_r_reg[3] ),
        .I2(\pend_r[0]_i_5_n_0 ),
        .I3(data_reg_4),
        .I4(data_reg_2),
        .I5(\pend_r[6]_i_3_n_0 ),
        .O(\pend_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h404FFFFF404F0000)) 
    \pend_r[0]_i_3 
       (.I0(\pend_r_reg[0]_1 ),
        .I1(\cnt_r_reg[3] ),
        .I2(data_reg_4),
        .I3(\pend_r[0]_i_7_n_0 ),
        .I4(data_reg_2),
        .I5(\pend_r[4]_i_3_n_0 ),
        .O(\pend_r[0]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pend_r[0]_i_5 
       (.I0(data_reg_8),
        .I1(\cnt_r_reg[3] ),
        .I2(\byte_out[2]_i_4 ),
        .O(\pend_r[0]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pend_r[0]_i_7 
       (.I0(data_reg_6),
        .I1(\cnt_r_reg[3] ),
        .I2(\byte_out[0]_i_2_0 ),
        .O(\pend_r[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hEB28)) 
    \pend_r[1]_i_1 
       (.I0(\pend_r[2]_i_2_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(\pend_r[1]_i_2_n_0 ),
        .O(data_reg_3[1]));
  LUT6 #(
    .INIT(64'hA0A0AFAFCFC0CFC0)) 
    \pend_r[1]_i_2 
       (.I0(\pend_r[1]_i_3_n_0 ),
        .I1(\pend_r_reg[1] ),
        .I2(\pend_r_reg[0]_0 ),
        .I3(\pend_r[5]_i_3_n_0 ),
        .I4(\pend_r[1]_i_4_n_0 ),
        .I5(data_reg_2),
        .O(\pend_r[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT4 #(
    .INIT(16'h3050)) 
    \pend_r[1]_i_3 
       (.I0(data_reg_9),
        .I1(\pend_r_reg[3] ),
        .I2(\cnt_r_reg[3] ),
        .I3(data_reg_4),
        .O(\pend_r[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT5 #(
    .INIT(32'hB8FFB8CC)) 
    \pend_r[1]_i_4 
       (.I0(\byte_out[1]_i_3_0 ),
        .I1(data_reg_4),
        .I2(data_reg_7),
        .I3(\cnt_r_reg[3] ),
        .I4(\byte_out[1]_i_3_1 ),
        .O(\pend_r[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8B8FF00B8B800)) 
    \pend_r[2]_i_1 
       (.I0(\pend_r[3]_i_2_n_0 ),
        .I1(\pend_r_reg[0]_0 ),
        .I2(\pend_r[3]_i_3_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\cnt_r_reg[3]_3 [0]),
        .I5(\pend_r[2]_i_2_n_0 ),
        .O(data_reg_3[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \pend_r[2]_i_2 
       (.I0(\pend_r[4]_i_3_n_0 ),
        .I1(\pend_r[7]_i_10_n_0 ),
        .I2(\pend_r_reg[0]_0 ),
        .I3(\pend_r[2]_i_3_n_0 ),
        .I4(data_reg_2),
        .I5(\pend_r[6]_i_3_n_0 ),
        .O(\pend_r[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT5 #(
    .INIT(32'h0F005533)) 
    \pend_r[2]_i_3 
       (.I0(data_reg_8),
        .I1(\byte_out[2]_i_4 ),
        .I2(\pend_r_reg[0]_2 ),
        .I3(\cnt_r_reg[3] ),
        .I4(data_reg_4),
        .O(\pend_r[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEB28EBEBEB282828)) 
    \pend_r[3]_i_1 
       (.I0(\pend_r[4]_i_2_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(\pend_r[3]_i_2_n_0 ),
        .I4(\pend_r_reg[0]_0 ),
        .I5(\pend_r[3]_i_3_n_0 ),
        .O(data_reg_3[3]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pend_r[3]_i_2 
       (.I0(\pend_r[5]_i_3_n_0 ),
        .I1(data_reg_2),
        .I2(\pend_r[7]_i_11_n_0 ),
        .O(\pend_r[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h440CFFFF440C0000)) 
    \pend_r[3]_i_3 
       (.I0(\pend_r_reg[3] ),
        .I1(\cnt_r_reg[3] ),
        .I2(data_reg_9),
        .I3(data_reg_4),
        .I4(data_reg_2),
        .I5(\pend_r_reg[1] ),
        .O(\pend_r[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT4 #(
    .INIT(16'hEB28)) 
    \pend_r[4]_i_1 
       (.I0(\pend_r[5]_i_2_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(\pend_r[4]_i_2_n_0 ),
        .O(data_reg_3[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \pend_r[4]_i_2 
       (.I0(\pend_r[6]_i_3_n_0 ),
        .I1(\pend_r[7]_i_7_n_0 ),
        .I2(\pend_r_reg[0]_0 ),
        .I3(\pend_r[4]_i_3_n_0 ),
        .I4(data_reg_2),
        .I5(\pend_r[7]_i_10_n_0 ),
        .O(\pend_r[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[4]_i_3 
       (.I0(\cnt_r_reg[3] ),
        .I1(\pend_r[4]_i_2_2 ),
        .I2(data_reg_4),
        .I3(\pend_r_reg[7]_1 ),
        .O(\pend_r[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8B8FF00B8B800)) 
    \pend_r[5]_i_1 
       (.I0(\pend_r[7]_i_5_n_0 ),
        .I1(\pend_r_reg[0]_0 ),
        .I2(\pend_r[6]_i_2_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\cnt_r_reg[3]_3 [0]),
        .I5(\pend_r[5]_i_2_n_0 ),
        .O(data_reg_3[5]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \pend_r[5]_i_2 
       (.I0(\pend_r_reg[5] ),
        .I1(\pend_r_reg[0]_0 ),
        .I2(\pend_r[5]_i_3_n_0 ),
        .I3(data_reg_2),
        .I4(\pend_r[7]_i_11_n_0 ),
        .O(\pend_r[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[5]_i_3 
       (.I0(\cnt_r_reg[3] ),
        .I1(\pend_r[1]_i_2_0 ),
        .I2(data_reg_4),
        .I3(\pend_r[1]_i_2_1 ),
        .O(\pend_r[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEB28EBEBEB282828)) 
    \pend_r[6]_i_1 
       (.I0(\pend_r[7]_i_6_n_0 ),
        .I1(DOUTADOUT[8]),
        .I2(\cnt_r_reg[3]_3 [0]),
        .I3(\pend_r[7]_i_5_n_0 ),
        .I4(\pend_r_reg[0]_0 ),
        .I5(\pend_r[6]_i_2_n_0 ),
        .O(data_reg_3[6]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pend_r[6]_i_2 
       (.I0(\pend_r[6]_i_3_n_0 ),
        .I1(data_reg_2),
        .I2(\pend_r[7]_i_7_n_0 ),
        .O(\pend_r[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[6]_i_3 
       (.I0(\cnt_r_reg[3] ),
        .I1(\pend_r[4]_i_2_0 ),
        .I2(data_reg_4),
        .I3(\pend_r[4]_i_2_1 ),
        .O(\pend_r[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[7]_i_10 
       (.I0(\cnt_r_reg[3] ),
        .I1(\pend_r_reg[0]_1 ),
        .I2(data_reg_4),
        .I3(\byte_out[0]_i_2_0 ),
        .O(\pend_r[7]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[7]_i_11 
       (.I0(\cnt_r_reg[3] ),
        .I1(\byte_out[1]_i_3_0 ),
        .I2(data_reg_4),
        .I3(\byte_out[1]_i_3_1 ),
        .O(\pend_r[7]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8B8FF00B8B800)) 
    \pend_r[7]_i_2 
       (.I0(\pend_r[7]_i_3_n_0 ),
        .I1(\pend_r_reg[0]_0 ),
        .I2(\pend_r[7]_i_5_n_0 ),
        .I3(DOUTADOUT[8]),
        .I4(\cnt_r_reg[3]_3 [0]),
        .I5(\pend_r[7]_i_6_n_0 ),
        .O(data_reg_3[7]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h888B)) 
    \pend_r[7]_i_3 
       (.I0(\pend_r[7]_i_7_n_0 ),
        .I1(data_reg_2),
        .I2(data_reg_4),
        .I3(\pend_r_reg[7]_0 ),
        .O(\pend_r[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF000F044)) 
    \pend_r[7]_i_5 
       (.I0(\pend_r_reg[7]_1 ),
        .I1(\cnt_r_reg[3]_0 ),
        .I2(\pend_r[7]_i_10_n_0 ),
        .I3(data_reg_2),
        .I4(data_reg_4),
        .O(\pend_r[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h888BFFFF888B0000)) 
    \pend_r[7]_i_6 
       (.I0(\pend_r[7]_i_11_n_0 ),
        .I1(data_reg_2),
        .I2(data_reg_4),
        .I3(\pend_r_reg[7] ),
        .I4(\pend_r_reg[0]_0 ),
        .I5(\pend_r_reg[5] ),
        .O(\pend_r[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \pend_r[7]_i_7 
       (.I0(\cnt_r_reg[3] ),
        .I1(\pend_r_reg[0]_2 ),
        .I2(data_reg_4),
        .I3(\byte_out[2]_i_4 ),
        .O(\pend_r[7]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h7E)) 
    \pend_r[7]_i_9 
       (.I0(byte_valid_i_5_n_0),
        .I1(\cnt_r_reg[3]_3 [3]),
        .I2(DOUTADOUT[11]),
        .O(\cnt_r_reg[3]_0 ));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_lorenzo_1d
   (rst_n_0,
    s_axis_tready,
    E,
    \recon_buf_count_reg[2]_0 ,
    \recon_buf_count_reg[1]_0 ,
    o_valid_r_reg_0,
    Q,
    \pred_r_reg[63]_0 ,
    \data_out_r_reg[63]_0 ,
    s_axis_tdata,
    clk,
    quant_diff_valid,
    s_axis_tvalid,
    diff_valid_r,
    diff_valid_r_reg,
    quant_code_valid,
    rst_n,
    quant_valid_r_reg,
    D);
  output rst_n_0;
  output s_axis_tready;
  output [0:0]E;
  output \recon_buf_count_reg[2]_0 ;
  output \recon_buf_count_reg[1]_0 ;
  output o_valid_r_reg_0;
  output [63:0]Q;
  output [63:0]\pred_r_reg[63]_0 ;
  output [63:0]\data_out_r_reg[63]_0 ;
  input [64:0]s_axis_tdata;
  input clk;
  input quant_diff_valid;
  input s_axis_tvalid;
  input diff_valid_r;
  input diff_valid_r_reg;
  input quant_code_valid;
  input rst_n;
  input [0:0]quant_valid_r_reg;
  input [63:0]D;

  wire [63:0]D;
  wire [0:0]E;
  wire [63:0]Q;
  wire clk;
  wire [2:0]data_buf_count;
  wire \data_buf_count[0]_i_1_n_0 ;
  wire \data_buf_count[1]_i_1_n_0 ;
  wire \data_buf_count[2]_i_1_n_0 ;
  wire \data_buf_count[2]_i_2_n_0 ;
  wire [63:0]\data_buf_reg[0]_4 ;
  wire [63:0]\data_buf_reg[1]_5 ;
  wire [63:0]\data_buf_reg[2]_6 ;
  wire [63:0]\data_buf_reg[3]_7 ;
  wire [63:0]data_head;
  wire [63:0]\data_out_r_reg[63]_0 ;
  wire [1:0]data_rd_ptr;
  wire \data_rd_ptr[0]_i_1_n_0 ;
  wire \data_rd_ptr[1]_i_2_n_0 ;
  wire \data_rd_ptr[1]_i_3_n_0 ;
  wire \data_rd_ptr[1]_i_4_n_0 ;
  wire [1:0]data_wr_ptr;
  wire \data_wr_ptr[0]_i_1_n_0 ;
  wire \data_wr_ptr[1]_i_2_n_0 ;
  wire [63:0]diff_r0;
  wire diff_r0_carry__0_i_10_n_0;
  wire diff_r0_carry__0_i_11_n_0;
  wire diff_r0_carry__0_i_12_n_0;
  wire diff_r0_carry__0_i_13_n_0;
  wire diff_r0_carry__0_i_14_n_0;
  wire diff_r0_carry__0_i_15_n_0;
  wire diff_r0_carry__0_i_16_n_0;
  wire diff_r0_carry__0_i_1_n_0;
  wire diff_r0_carry__0_i_2_n_0;
  wire diff_r0_carry__0_i_3_n_0;
  wire diff_r0_carry__0_i_4_n_0;
  wire diff_r0_carry__0_i_5_n_0;
  wire diff_r0_carry__0_i_6_n_0;
  wire diff_r0_carry__0_i_7_n_0;
  wire diff_r0_carry__0_i_8_n_0;
  wire diff_r0_carry__0_i_9_n_0;
  wire diff_r0_carry__0_n_0;
  wire diff_r0_carry__0_n_1;
  wire diff_r0_carry__0_n_2;
  wire diff_r0_carry__0_n_3;
  wire diff_r0_carry__0_n_4;
  wire diff_r0_carry__0_n_5;
  wire diff_r0_carry__0_n_6;
  wire diff_r0_carry__0_n_7;
  wire diff_r0_carry__1_i_10_n_0;
  wire diff_r0_carry__1_i_11_n_0;
  wire diff_r0_carry__1_i_12_n_0;
  wire diff_r0_carry__1_i_13_n_0;
  wire diff_r0_carry__1_i_14_n_0;
  wire diff_r0_carry__1_i_15_n_0;
  wire diff_r0_carry__1_i_16_n_0;
  wire diff_r0_carry__1_i_1_n_0;
  wire diff_r0_carry__1_i_2_n_0;
  wire diff_r0_carry__1_i_3_n_0;
  wire diff_r0_carry__1_i_4_n_0;
  wire diff_r0_carry__1_i_5_n_0;
  wire diff_r0_carry__1_i_6_n_0;
  wire diff_r0_carry__1_i_7_n_0;
  wire diff_r0_carry__1_i_8_n_0;
  wire diff_r0_carry__1_i_9_n_0;
  wire diff_r0_carry__1_n_0;
  wire diff_r0_carry__1_n_1;
  wire diff_r0_carry__1_n_2;
  wire diff_r0_carry__1_n_3;
  wire diff_r0_carry__1_n_4;
  wire diff_r0_carry__1_n_5;
  wire diff_r0_carry__1_n_6;
  wire diff_r0_carry__1_n_7;
  wire diff_r0_carry__2_i_10_n_0;
  wire diff_r0_carry__2_i_11_n_0;
  wire diff_r0_carry__2_i_12_n_0;
  wire diff_r0_carry__2_i_13_n_0;
  wire diff_r0_carry__2_i_14_n_0;
  wire diff_r0_carry__2_i_15_n_0;
  wire diff_r0_carry__2_i_16_n_0;
  wire diff_r0_carry__2_i_1_n_0;
  wire diff_r0_carry__2_i_2_n_0;
  wire diff_r0_carry__2_i_3_n_0;
  wire diff_r0_carry__2_i_4_n_0;
  wire diff_r0_carry__2_i_5_n_0;
  wire diff_r0_carry__2_i_6_n_0;
  wire diff_r0_carry__2_i_7_n_0;
  wire diff_r0_carry__2_i_8_n_0;
  wire diff_r0_carry__2_i_9_n_0;
  wire diff_r0_carry__2_n_0;
  wire diff_r0_carry__2_n_1;
  wire diff_r0_carry__2_n_2;
  wire diff_r0_carry__2_n_3;
  wire diff_r0_carry__2_n_4;
  wire diff_r0_carry__2_n_5;
  wire diff_r0_carry__2_n_6;
  wire diff_r0_carry__2_n_7;
  wire diff_r0_carry__3_i_10_n_0;
  wire diff_r0_carry__3_i_11_n_0;
  wire diff_r0_carry__3_i_12_n_0;
  wire diff_r0_carry__3_i_13_n_0;
  wire diff_r0_carry__3_i_14_n_0;
  wire diff_r0_carry__3_i_15_n_0;
  wire diff_r0_carry__3_i_16_n_0;
  wire diff_r0_carry__3_i_1_n_0;
  wire diff_r0_carry__3_i_2_n_0;
  wire diff_r0_carry__3_i_3_n_0;
  wire diff_r0_carry__3_i_4_n_0;
  wire diff_r0_carry__3_i_5_n_0;
  wire diff_r0_carry__3_i_6_n_0;
  wire diff_r0_carry__3_i_7_n_0;
  wire diff_r0_carry__3_i_8_n_0;
  wire diff_r0_carry__3_i_9_n_0;
  wire diff_r0_carry__3_n_0;
  wire diff_r0_carry__3_n_1;
  wire diff_r0_carry__3_n_2;
  wire diff_r0_carry__3_n_3;
  wire diff_r0_carry__3_n_4;
  wire diff_r0_carry__3_n_5;
  wire diff_r0_carry__3_n_6;
  wire diff_r0_carry__3_n_7;
  wire diff_r0_carry__4_i_10_n_0;
  wire diff_r0_carry__4_i_11_n_0;
  wire diff_r0_carry__4_i_12_n_0;
  wire diff_r0_carry__4_i_13_n_0;
  wire diff_r0_carry__4_i_14_n_0;
  wire diff_r0_carry__4_i_15_n_0;
  wire diff_r0_carry__4_i_16_n_0;
  wire diff_r0_carry__4_i_1_n_0;
  wire diff_r0_carry__4_i_2_n_0;
  wire diff_r0_carry__4_i_3_n_0;
  wire diff_r0_carry__4_i_4_n_0;
  wire diff_r0_carry__4_i_5_n_0;
  wire diff_r0_carry__4_i_6_n_0;
  wire diff_r0_carry__4_i_7_n_0;
  wire diff_r0_carry__4_i_8_n_0;
  wire diff_r0_carry__4_i_9_n_0;
  wire diff_r0_carry__4_n_0;
  wire diff_r0_carry__4_n_1;
  wire diff_r0_carry__4_n_2;
  wire diff_r0_carry__4_n_3;
  wire diff_r0_carry__4_n_4;
  wire diff_r0_carry__4_n_5;
  wire diff_r0_carry__4_n_6;
  wire diff_r0_carry__4_n_7;
  wire diff_r0_carry__5_i_10_n_0;
  wire diff_r0_carry__5_i_11_n_0;
  wire diff_r0_carry__5_i_12_n_0;
  wire diff_r0_carry__5_i_13_n_0;
  wire diff_r0_carry__5_i_14_n_0;
  wire diff_r0_carry__5_i_15_n_0;
  wire diff_r0_carry__5_i_16_n_0;
  wire diff_r0_carry__5_i_1_n_0;
  wire diff_r0_carry__5_i_2_n_0;
  wire diff_r0_carry__5_i_3_n_0;
  wire diff_r0_carry__5_i_4_n_0;
  wire diff_r0_carry__5_i_5_n_0;
  wire diff_r0_carry__5_i_6_n_0;
  wire diff_r0_carry__5_i_7_n_0;
  wire diff_r0_carry__5_i_8_n_0;
  wire diff_r0_carry__5_i_9_n_0;
  wire diff_r0_carry__5_n_0;
  wire diff_r0_carry__5_n_1;
  wire diff_r0_carry__5_n_2;
  wire diff_r0_carry__5_n_3;
  wire diff_r0_carry__5_n_4;
  wire diff_r0_carry__5_n_5;
  wire diff_r0_carry__5_n_6;
  wire diff_r0_carry__5_n_7;
  wire diff_r0_carry__6_i_10_n_0;
  wire diff_r0_carry__6_i_11_n_0;
  wire diff_r0_carry__6_i_12_n_0;
  wire diff_r0_carry__6_i_13_n_0;
  wire diff_r0_carry__6_i_14_n_0;
  wire diff_r0_carry__6_i_15_n_0;
  wire diff_r0_carry__6_i_16_n_0;
  wire diff_r0_carry__6_i_1_n_0;
  wire diff_r0_carry__6_i_2_n_0;
  wire diff_r0_carry__6_i_3_n_0;
  wire diff_r0_carry__6_i_4_n_0;
  wire diff_r0_carry__6_i_5_n_0;
  wire diff_r0_carry__6_i_6_n_0;
  wire diff_r0_carry__6_i_7_n_0;
  wire diff_r0_carry__6_i_8_n_0;
  wire diff_r0_carry__6_i_9_n_0;
  wire diff_r0_carry__6_n_1;
  wire diff_r0_carry__6_n_2;
  wire diff_r0_carry__6_n_3;
  wire diff_r0_carry__6_n_4;
  wire diff_r0_carry__6_n_5;
  wire diff_r0_carry__6_n_6;
  wire diff_r0_carry__6_n_7;
  wire diff_r0_carry_i_10_n_0;
  wire diff_r0_carry_i_11_n_0;
  wire diff_r0_carry_i_12_n_0;
  wire diff_r0_carry_i_13_n_0;
  wire diff_r0_carry_i_14_n_0;
  wire diff_r0_carry_i_15_n_0;
  wire diff_r0_carry_i_16_n_0;
  wire diff_r0_carry_i_1_n_0;
  wire diff_r0_carry_i_2_n_0;
  wire diff_r0_carry_i_3_n_0;
  wire diff_r0_carry_i_4_n_0;
  wire diff_r0_carry_i_5_n_0;
  wire diff_r0_carry_i_6_n_0;
  wire diff_r0_carry_i_7_n_0;
  wire diff_r0_carry_i_8_n_0;
  wire diff_r0_carry_i_9_n_0;
  wire diff_r0_carry_n_0;
  wire diff_r0_carry_n_1;
  wire diff_r0_carry_n_2;
  wire diff_r0_carry_n_3;
  wire diff_r0_carry_n_4;
  wire diff_r0_carry_n_5;
  wire diff_r0_carry_n_6;
  wire diff_r0_carry_n_7;
  wire \diff_r[63]_i_2_n_0 ;
  wire diff_valid_r;
  wire diff_valid_r_reg;
  wire first_buf;
  wire first_buf2_out;
  wire first_buf4_out;
  wire first_buf6_out;
  wire \first_buf_reg_n_0_[0] ;
  wire \first_buf_reg_n_0_[1] ;
  wire \first_buf_reg_n_0_[2] ;
  wire \first_buf_reg_n_0_[3] ;
  wire lorenzo_diff_valid;
  wire o_valid_r_i_1_n_0;
  wire o_valid_r_reg_0;
  wire [1:0]p_0_in;
  wire \pred_r[63]_i_1_n_0 ;
  wire [63:0]\pred_r_reg[63]_0 ;
  wire quant_code_valid;
  wire quant_diff_valid;
  wire [0:0]quant_valid_r_reg;
  wire recon_accept;
  wire recon_buf;
  wire \recon_buf[0][63]_i_1_n_0 ;
  wire \recon_buf[1][63]_i_1_n_0 ;
  wire \recon_buf[2][63]_i_1_n_0 ;
  wire [2:0]recon_buf_count;
  wire \recon_buf_count[0]_i_1_n_0 ;
  wire \recon_buf_count[1]_i_1_n_0 ;
  wire \recon_buf_count[2]_i_1_n_0 ;
  wire \recon_buf_count[2]_i_2_n_0 ;
  wire \recon_buf_count_reg[1]_0 ;
  wire \recon_buf_count_reg[2]_0 ;
  wire [63:0]\recon_buf_reg[0]_0 ;
  wire [63:0]\recon_buf_reg[1]_1 ;
  wire [63:0]\recon_buf_reg[2]_2 ;
  wire [63:0]\recon_buf_reg[3]_3 ;
  wire [63:0]recon_head;
  wire [1:0]recon_rd_ptr;
  wire \recon_rd_ptr[0]_i_1_n_0 ;
  wire \recon_rd_ptr[1]_i_1_n_0 ;
  wire \recon_rd_ptr[1]_i_2_n_0 ;
  wire [1:0]recon_wr_ptr;
  wire \recon_wr_ptr[0]_i_1_n_0 ;
  wire \recon_wr_ptr[1]_i_2_n_0 ;
  wire rst_n;
  wire rst_n_0;
  wire [64:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire [7:7]NLW_diff_r0_carry__6_CO_UNCONNECTED;

  LUT1 #(
    .INIT(2'h1)) 
    \byte_out[7]_i_3 
       (.I0(rst_n),
        .O(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \code_bullet_r[9]_i_3 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .O(\recon_buf_count_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h000000000000FD00)) 
    \data_buf[0][63]_i_1 
       (.I0(data_buf_count[2]),
        .I1(data_buf_count[0]),
        .I2(data_buf_count[1]),
        .I3(s_axis_tvalid),
        .I4(data_wr_ptr[1]),
        .I5(data_wr_ptr[0]),
        .O(first_buf6_out));
  LUT6 #(
    .INIT(64'h4440444400000000)) 
    \data_buf[1][63]_i_1 
       (.I0(data_wr_ptr[1]),
        .I1(s_axis_tvalid),
        .I2(data_buf_count[1]),
        .I3(data_buf_count[0]),
        .I4(data_buf_count[2]),
        .I5(data_wr_ptr[0]),
        .O(first_buf4_out));
  LUT6 #(
    .INIT(64'h00000000FD000000)) 
    \data_buf[2][63]_i_1 
       (.I0(data_buf_count[2]),
        .I1(data_buf_count[0]),
        .I2(data_buf_count[1]),
        .I3(s_axis_tvalid),
        .I4(data_wr_ptr[1]),
        .I5(data_wr_ptr[0]),
        .O(first_buf2_out));
  LUT6 #(
    .INIT(64'h8880888800000000)) 
    \data_buf[3][63]_i_1 
       (.I0(data_wr_ptr[1]),
        .I1(s_axis_tvalid),
        .I2(data_buf_count[1]),
        .I3(data_buf_count[0]),
        .I4(data_buf_count[2]),
        .I5(data_wr_ptr[0]),
        .O(first_buf));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_buf_count[0]_i_1 
       (.I0(data_buf_count[0]),
        .O(\data_buf_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h3CCB)) 
    \data_buf_count[1]_i_1 
       (.I0(data_buf_count[2]),
        .I1(s_axis_tvalid),
        .I2(data_buf_count[0]),
        .I3(data_buf_count[1]),
        .O(\data_buf_count[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02FFFD00)) 
    \data_buf_count[2]_i_1 
       (.I0(data_buf_count[2]),
        .I1(data_buf_count[0]),
        .I2(data_buf_count[1]),
        .I3(s_axis_tvalid),
        .I4(p_0_in[0]),
        .O(\data_buf_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h7C81)) 
    \data_buf_count[2]_i_2 
       (.I0(s_axis_tvalid),
        .I1(data_buf_count[1]),
        .I2(data_buf_count[0]),
        .I3(data_buf_count[2]),
        .O(\data_buf_count[2]_i_2_n_0 ));
  FDRE \data_buf_count_reg[0] 
       (.C(clk),
        .CE(\data_buf_count[2]_i_1_n_0 ),
        .D(\data_buf_count[0]_i_1_n_0 ),
        .Q(data_buf_count[0]),
        .R(rst_n_0));
  FDRE \data_buf_count_reg[1] 
       (.C(clk),
        .CE(\data_buf_count[2]_i_1_n_0 ),
        .D(\data_buf_count[1]_i_1_n_0 ),
        .Q(data_buf_count[1]),
        .R(rst_n_0));
  FDRE \data_buf_count_reg[2] 
       (.C(clk),
        .CE(\data_buf_count[2]_i_1_n_0 ),
        .D(\data_buf_count[2]_i_2_n_0 ),
        .Q(data_buf_count[2]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][0] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[0]),
        .Q(\data_buf_reg[0]_4 [0]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][10] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[10]),
        .Q(\data_buf_reg[0]_4 [10]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][11] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[11]),
        .Q(\data_buf_reg[0]_4 [11]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][12] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[12]),
        .Q(\data_buf_reg[0]_4 [12]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][13] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[13]),
        .Q(\data_buf_reg[0]_4 [13]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][14] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[14]),
        .Q(\data_buf_reg[0]_4 [14]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][15] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[15]),
        .Q(\data_buf_reg[0]_4 [15]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][16] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[16]),
        .Q(\data_buf_reg[0]_4 [16]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][17] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[17]),
        .Q(\data_buf_reg[0]_4 [17]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][18] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[18]),
        .Q(\data_buf_reg[0]_4 [18]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][19] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[19]),
        .Q(\data_buf_reg[0]_4 [19]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][1] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[1]),
        .Q(\data_buf_reg[0]_4 [1]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][20] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[20]),
        .Q(\data_buf_reg[0]_4 [20]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][21] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[21]),
        .Q(\data_buf_reg[0]_4 [21]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][22] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[22]),
        .Q(\data_buf_reg[0]_4 [22]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][23] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[23]),
        .Q(\data_buf_reg[0]_4 [23]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][24] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[24]),
        .Q(\data_buf_reg[0]_4 [24]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][25] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[25]),
        .Q(\data_buf_reg[0]_4 [25]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][26] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[26]),
        .Q(\data_buf_reg[0]_4 [26]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][27] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[27]),
        .Q(\data_buf_reg[0]_4 [27]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][28] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[28]),
        .Q(\data_buf_reg[0]_4 [28]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][29] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[29]),
        .Q(\data_buf_reg[0]_4 [29]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][2] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[2]),
        .Q(\data_buf_reg[0]_4 [2]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][30] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[30]),
        .Q(\data_buf_reg[0]_4 [30]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][31] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[31]),
        .Q(\data_buf_reg[0]_4 [31]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][32] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[32]),
        .Q(\data_buf_reg[0]_4 [32]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][33] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[33]),
        .Q(\data_buf_reg[0]_4 [33]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][34] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[34]),
        .Q(\data_buf_reg[0]_4 [34]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][35] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[35]),
        .Q(\data_buf_reg[0]_4 [35]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][36] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[36]),
        .Q(\data_buf_reg[0]_4 [36]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][37] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[37]),
        .Q(\data_buf_reg[0]_4 [37]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][38] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[38]),
        .Q(\data_buf_reg[0]_4 [38]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][39] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[39]),
        .Q(\data_buf_reg[0]_4 [39]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][3] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[3]),
        .Q(\data_buf_reg[0]_4 [3]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][40] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[40]),
        .Q(\data_buf_reg[0]_4 [40]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][41] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[41]),
        .Q(\data_buf_reg[0]_4 [41]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][42] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[42]),
        .Q(\data_buf_reg[0]_4 [42]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][43] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[43]),
        .Q(\data_buf_reg[0]_4 [43]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][44] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[44]),
        .Q(\data_buf_reg[0]_4 [44]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][45] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[45]),
        .Q(\data_buf_reg[0]_4 [45]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][46] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[46]),
        .Q(\data_buf_reg[0]_4 [46]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][47] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[47]),
        .Q(\data_buf_reg[0]_4 [47]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][48] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[48]),
        .Q(\data_buf_reg[0]_4 [48]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][49] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[49]),
        .Q(\data_buf_reg[0]_4 [49]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][4] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[4]),
        .Q(\data_buf_reg[0]_4 [4]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][50] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[50]),
        .Q(\data_buf_reg[0]_4 [50]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][51] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[51]),
        .Q(\data_buf_reg[0]_4 [51]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][52] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[52]),
        .Q(\data_buf_reg[0]_4 [52]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][53] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[53]),
        .Q(\data_buf_reg[0]_4 [53]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][54] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[54]),
        .Q(\data_buf_reg[0]_4 [54]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][55] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[55]),
        .Q(\data_buf_reg[0]_4 [55]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][56] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[56]),
        .Q(\data_buf_reg[0]_4 [56]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][57] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[57]),
        .Q(\data_buf_reg[0]_4 [57]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][58] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[58]),
        .Q(\data_buf_reg[0]_4 [58]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][59] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[59]),
        .Q(\data_buf_reg[0]_4 [59]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][5] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[5]),
        .Q(\data_buf_reg[0]_4 [5]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][60] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[60]),
        .Q(\data_buf_reg[0]_4 [60]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][61] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[61]),
        .Q(\data_buf_reg[0]_4 [61]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][62] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[62]),
        .Q(\data_buf_reg[0]_4 [62]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][63] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[63]),
        .Q(\data_buf_reg[0]_4 [63]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][6] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[6]),
        .Q(\data_buf_reg[0]_4 [6]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][7] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[7]),
        .Q(\data_buf_reg[0]_4 [7]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][8] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[8]),
        .Q(\data_buf_reg[0]_4 [8]),
        .R(rst_n_0));
  FDRE \data_buf_reg[0][9] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[9]),
        .Q(\data_buf_reg[0]_4 [9]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][0] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[0]),
        .Q(\data_buf_reg[1]_5 [0]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][10] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[10]),
        .Q(\data_buf_reg[1]_5 [10]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][11] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[11]),
        .Q(\data_buf_reg[1]_5 [11]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][12] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[12]),
        .Q(\data_buf_reg[1]_5 [12]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][13] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[13]),
        .Q(\data_buf_reg[1]_5 [13]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][14] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[14]),
        .Q(\data_buf_reg[1]_5 [14]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][15] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[15]),
        .Q(\data_buf_reg[1]_5 [15]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][16] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[16]),
        .Q(\data_buf_reg[1]_5 [16]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][17] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[17]),
        .Q(\data_buf_reg[1]_5 [17]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][18] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[18]),
        .Q(\data_buf_reg[1]_5 [18]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][19] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[19]),
        .Q(\data_buf_reg[1]_5 [19]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][1] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[1]),
        .Q(\data_buf_reg[1]_5 [1]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][20] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[20]),
        .Q(\data_buf_reg[1]_5 [20]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][21] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[21]),
        .Q(\data_buf_reg[1]_5 [21]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][22] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[22]),
        .Q(\data_buf_reg[1]_5 [22]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][23] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[23]),
        .Q(\data_buf_reg[1]_5 [23]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][24] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[24]),
        .Q(\data_buf_reg[1]_5 [24]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][25] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[25]),
        .Q(\data_buf_reg[1]_5 [25]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][26] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[26]),
        .Q(\data_buf_reg[1]_5 [26]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][27] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[27]),
        .Q(\data_buf_reg[1]_5 [27]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][28] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[28]),
        .Q(\data_buf_reg[1]_5 [28]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][29] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[29]),
        .Q(\data_buf_reg[1]_5 [29]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][2] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[2]),
        .Q(\data_buf_reg[1]_5 [2]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][30] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[30]),
        .Q(\data_buf_reg[1]_5 [30]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][31] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[31]),
        .Q(\data_buf_reg[1]_5 [31]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][32] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[32]),
        .Q(\data_buf_reg[1]_5 [32]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][33] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[33]),
        .Q(\data_buf_reg[1]_5 [33]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][34] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[34]),
        .Q(\data_buf_reg[1]_5 [34]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][35] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[35]),
        .Q(\data_buf_reg[1]_5 [35]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][36] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[36]),
        .Q(\data_buf_reg[1]_5 [36]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][37] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[37]),
        .Q(\data_buf_reg[1]_5 [37]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][38] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[38]),
        .Q(\data_buf_reg[1]_5 [38]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][39] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[39]),
        .Q(\data_buf_reg[1]_5 [39]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][3] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[3]),
        .Q(\data_buf_reg[1]_5 [3]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][40] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[40]),
        .Q(\data_buf_reg[1]_5 [40]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][41] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[41]),
        .Q(\data_buf_reg[1]_5 [41]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][42] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[42]),
        .Q(\data_buf_reg[1]_5 [42]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][43] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[43]),
        .Q(\data_buf_reg[1]_5 [43]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][44] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[44]),
        .Q(\data_buf_reg[1]_5 [44]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][45] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[45]),
        .Q(\data_buf_reg[1]_5 [45]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][46] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[46]),
        .Q(\data_buf_reg[1]_5 [46]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][47] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[47]),
        .Q(\data_buf_reg[1]_5 [47]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][48] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[48]),
        .Q(\data_buf_reg[1]_5 [48]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][49] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[49]),
        .Q(\data_buf_reg[1]_5 [49]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][4] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[4]),
        .Q(\data_buf_reg[1]_5 [4]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][50] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[50]),
        .Q(\data_buf_reg[1]_5 [50]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][51] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[51]),
        .Q(\data_buf_reg[1]_5 [51]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][52] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[52]),
        .Q(\data_buf_reg[1]_5 [52]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][53] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[53]),
        .Q(\data_buf_reg[1]_5 [53]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][54] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[54]),
        .Q(\data_buf_reg[1]_5 [54]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][55] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[55]),
        .Q(\data_buf_reg[1]_5 [55]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][56] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[56]),
        .Q(\data_buf_reg[1]_5 [56]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][57] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[57]),
        .Q(\data_buf_reg[1]_5 [57]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][58] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[58]),
        .Q(\data_buf_reg[1]_5 [58]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][59] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[59]),
        .Q(\data_buf_reg[1]_5 [59]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][5] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[5]),
        .Q(\data_buf_reg[1]_5 [5]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][60] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[60]),
        .Q(\data_buf_reg[1]_5 [60]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][61] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[61]),
        .Q(\data_buf_reg[1]_5 [61]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][62] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[62]),
        .Q(\data_buf_reg[1]_5 [62]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][63] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[63]),
        .Q(\data_buf_reg[1]_5 [63]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][6] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[6]),
        .Q(\data_buf_reg[1]_5 [6]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][7] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[7]),
        .Q(\data_buf_reg[1]_5 [7]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][8] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[8]),
        .Q(\data_buf_reg[1]_5 [8]),
        .R(rst_n_0));
  FDRE \data_buf_reg[1][9] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[9]),
        .Q(\data_buf_reg[1]_5 [9]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][0] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[0]),
        .Q(\data_buf_reg[2]_6 [0]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][10] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[10]),
        .Q(\data_buf_reg[2]_6 [10]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][11] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[11]),
        .Q(\data_buf_reg[2]_6 [11]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][12] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[12]),
        .Q(\data_buf_reg[2]_6 [12]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][13] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[13]),
        .Q(\data_buf_reg[2]_6 [13]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][14] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[14]),
        .Q(\data_buf_reg[2]_6 [14]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][15] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[15]),
        .Q(\data_buf_reg[2]_6 [15]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][16] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[16]),
        .Q(\data_buf_reg[2]_6 [16]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][17] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[17]),
        .Q(\data_buf_reg[2]_6 [17]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][18] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[18]),
        .Q(\data_buf_reg[2]_6 [18]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][19] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[19]),
        .Q(\data_buf_reg[2]_6 [19]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][1] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[1]),
        .Q(\data_buf_reg[2]_6 [1]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][20] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[20]),
        .Q(\data_buf_reg[2]_6 [20]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][21] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[21]),
        .Q(\data_buf_reg[2]_6 [21]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][22] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[22]),
        .Q(\data_buf_reg[2]_6 [22]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][23] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[23]),
        .Q(\data_buf_reg[2]_6 [23]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][24] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[24]),
        .Q(\data_buf_reg[2]_6 [24]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][25] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[25]),
        .Q(\data_buf_reg[2]_6 [25]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][26] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[26]),
        .Q(\data_buf_reg[2]_6 [26]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][27] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[27]),
        .Q(\data_buf_reg[2]_6 [27]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][28] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[28]),
        .Q(\data_buf_reg[2]_6 [28]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][29] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[29]),
        .Q(\data_buf_reg[2]_6 [29]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][2] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[2]),
        .Q(\data_buf_reg[2]_6 [2]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][30] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[30]),
        .Q(\data_buf_reg[2]_6 [30]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][31] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[31]),
        .Q(\data_buf_reg[2]_6 [31]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][32] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[32]),
        .Q(\data_buf_reg[2]_6 [32]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][33] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[33]),
        .Q(\data_buf_reg[2]_6 [33]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][34] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[34]),
        .Q(\data_buf_reg[2]_6 [34]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][35] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[35]),
        .Q(\data_buf_reg[2]_6 [35]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][36] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[36]),
        .Q(\data_buf_reg[2]_6 [36]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][37] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[37]),
        .Q(\data_buf_reg[2]_6 [37]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][38] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[38]),
        .Q(\data_buf_reg[2]_6 [38]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][39] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[39]),
        .Q(\data_buf_reg[2]_6 [39]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][3] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[3]),
        .Q(\data_buf_reg[2]_6 [3]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][40] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[40]),
        .Q(\data_buf_reg[2]_6 [40]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][41] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[41]),
        .Q(\data_buf_reg[2]_6 [41]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][42] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[42]),
        .Q(\data_buf_reg[2]_6 [42]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][43] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[43]),
        .Q(\data_buf_reg[2]_6 [43]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][44] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[44]),
        .Q(\data_buf_reg[2]_6 [44]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][45] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[45]),
        .Q(\data_buf_reg[2]_6 [45]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][46] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[46]),
        .Q(\data_buf_reg[2]_6 [46]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][47] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[47]),
        .Q(\data_buf_reg[2]_6 [47]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][48] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[48]),
        .Q(\data_buf_reg[2]_6 [48]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][49] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[49]),
        .Q(\data_buf_reg[2]_6 [49]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][4] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[4]),
        .Q(\data_buf_reg[2]_6 [4]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][50] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[50]),
        .Q(\data_buf_reg[2]_6 [50]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][51] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[51]),
        .Q(\data_buf_reg[2]_6 [51]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][52] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[52]),
        .Q(\data_buf_reg[2]_6 [52]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][53] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[53]),
        .Q(\data_buf_reg[2]_6 [53]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][54] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[54]),
        .Q(\data_buf_reg[2]_6 [54]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][55] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[55]),
        .Q(\data_buf_reg[2]_6 [55]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][56] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[56]),
        .Q(\data_buf_reg[2]_6 [56]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][57] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[57]),
        .Q(\data_buf_reg[2]_6 [57]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][58] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[58]),
        .Q(\data_buf_reg[2]_6 [58]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][59] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[59]),
        .Q(\data_buf_reg[2]_6 [59]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][5] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[5]),
        .Q(\data_buf_reg[2]_6 [5]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][60] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[60]),
        .Q(\data_buf_reg[2]_6 [60]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][61] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[61]),
        .Q(\data_buf_reg[2]_6 [61]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][62] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[62]),
        .Q(\data_buf_reg[2]_6 [62]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][63] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[63]),
        .Q(\data_buf_reg[2]_6 [63]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][6] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[6]),
        .Q(\data_buf_reg[2]_6 [6]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][7] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[7]),
        .Q(\data_buf_reg[2]_6 [7]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][8] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[8]),
        .Q(\data_buf_reg[2]_6 [8]),
        .R(rst_n_0));
  FDRE \data_buf_reg[2][9] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[9]),
        .Q(\data_buf_reg[2]_6 [9]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][0] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[0]),
        .Q(\data_buf_reg[3]_7 [0]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][10] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[10]),
        .Q(\data_buf_reg[3]_7 [10]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][11] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[11]),
        .Q(\data_buf_reg[3]_7 [11]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][12] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[12]),
        .Q(\data_buf_reg[3]_7 [12]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][13] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[13]),
        .Q(\data_buf_reg[3]_7 [13]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][14] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[14]),
        .Q(\data_buf_reg[3]_7 [14]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][15] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[15]),
        .Q(\data_buf_reg[3]_7 [15]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][16] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[16]),
        .Q(\data_buf_reg[3]_7 [16]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][17] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[17]),
        .Q(\data_buf_reg[3]_7 [17]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][18] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[18]),
        .Q(\data_buf_reg[3]_7 [18]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][19] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[19]),
        .Q(\data_buf_reg[3]_7 [19]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][1] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[1]),
        .Q(\data_buf_reg[3]_7 [1]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][20] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[20]),
        .Q(\data_buf_reg[3]_7 [20]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][21] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[21]),
        .Q(\data_buf_reg[3]_7 [21]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][22] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[22]),
        .Q(\data_buf_reg[3]_7 [22]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][23] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[23]),
        .Q(\data_buf_reg[3]_7 [23]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][24] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[24]),
        .Q(\data_buf_reg[3]_7 [24]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][25] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[25]),
        .Q(\data_buf_reg[3]_7 [25]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][26] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[26]),
        .Q(\data_buf_reg[3]_7 [26]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][27] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[27]),
        .Q(\data_buf_reg[3]_7 [27]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][28] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[28]),
        .Q(\data_buf_reg[3]_7 [28]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][29] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[29]),
        .Q(\data_buf_reg[3]_7 [29]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][2] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[2]),
        .Q(\data_buf_reg[3]_7 [2]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][30] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[30]),
        .Q(\data_buf_reg[3]_7 [30]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][31] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[31]),
        .Q(\data_buf_reg[3]_7 [31]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][32] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[32]),
        .Q(\data_buf_reg[3]_7 [32]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][33] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[33]),
        .Q(\data_buf_reg[3]_7 [33]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][34] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[34]),
        .Q(\data_buf_reg[3]_7 [34]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][35] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[35]),
        .Q(\data_buf_reg[3]_7 [35]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][36] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[36]),
        .Q(\data_buf_reg[3]_7 [36]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][37] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[37]),
        .Q(\data_buf_reg[3]_7 [37]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][38] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[38]),
        .Q(\data_buf_reg[3]_7 [38]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][39] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[39]),
        .Q(\data_buf_reg[3]_7 [39]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][3] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[3]),
        .Q(\data_buf_reg[3]_7 [3]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][40] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[40]),
        .Q(\data_buf_reg[3]_7 [40]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][41] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[41]),
        .Q(\data_buf_reg[3]_7 [41]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][42] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[42]),
        .Q(\data_buf_reg[3]_7 [42]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][43] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[43]),
        .Q(\data_buf_reg[3]_7 [43]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][44] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[44]),
        .Q(\data_buf_reg[3]_7 [44]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][45] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[45]),
        .Q(\data_buf_reg[3]_7 [45]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][46] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[46]),
        .Q(\data_buf_reg[3]_7 [46]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][47] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[47]),
        .Q(\data_buf_reg[3]_7 [47]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][48] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[48]),
        .Q(\data_buf_reg[3]_7 [48]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][49] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[49]),
        .Q(\data_buf_reg[3]_7 [49]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][4] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[4]),
        .Q(\data_buf_reg[3]_7 [4]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][50] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[50]),
        .Q(\data_buf_reg[3]_7 [50]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][51] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[51]),
        .Q(\data_buf_reg[3]_7 [51]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][52] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[52]),
        .Q(\data_buf_reg[3]_7 [52]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][53] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[53]),
        .Q(\data_buf_reg[3]_7 [53]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][54] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[54]),
        .Q(\data_buf_reg[3]_7 [54]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][55] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[55]),
        .Q(\data_buf_reg[3]_7 [55]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][56] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[56]),
        .Q(\data_buf_reg[3]_7 [56]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][57] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[57]),
        .Q(\data_buf_reg[3]_7 [57]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][58] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[58]),
        .Q(\data_buf_reg[3]_7 [58]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][59] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[59]),
        .Q(\data_buf_reg[3]_7 [59]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][5] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[5]),
        .Q(\data_buf_reg[3]_7 [5]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][60] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[60]),
        .Q(\data_buf_reg[3]_7 [60]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][61] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[61]),
        .Q(\data_buf_reg[3]_7 [61]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][62] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[62]),
        .Q(\data_buf_reg[3]_7 [62]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][63] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[63]),
        .Q(\data_buf_reg[3]_7 [63]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][6] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[6]),
        .Q(\data_buf_reg[3]_7 [6]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][7] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[7]),
        .Q(\data_buf_reg[3]_7 [7]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][8] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[8]),
        .Q(\data_buf_reg[3]_7 [8]),
        .R(rst_n_0));
  FDRE \data_buf_reg[3][9] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[9]),
        .Q(\data_buf_reg[3]_7 [9]),
        .R(rst_n_0));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[0]_i_1 
       (.I0(\data_buf_reg[2]_6 [0]),
        .I1(\data_buf_reg[1]_5 [0]),
        .I2(\data_buf_reg[3]_7 [0]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [0]),
        .O(data_head[0]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[10]_i_1 
       (.I0(\data_buf_reg[2]_6 [10]),
        .I1(\data_buf_reg[1]_5 [10]),
        .I2(\data_buf_reg[3]_7 [10]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [10]),
        .O(data_head[10]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[11]_i_1 
       (.I0(\data_buf_reg[3]_7 [11]),
        .I1(\data_buf_reg[2]_6 [11]),
        .I2(\data_buf_reg[1]_5 [11]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [11]),
        .O(data_head[11]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[12]_i_1 
       (.I0(\data_buf_reg[2]_6 [12]),
        .I1(\data_buf_reg[1]_5 [12]),
        .I2(\data_buf_reg[3]_7 [12]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [12]),
        .O(data_head[12]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[13]_i_1 
       (.I0(\data_buf_reg[3]_7 [13]),
        .I1(\data_buf_reg[2]_6 [13]),
        .I2(\data_buf_reg[1]_5 [13]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [13]),
        .O(data_head[13]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[14]_i_1 
       (.I0(\data_buf_reg[3]_7 [14]),
        .I1(\data_buf_reg[2]_6 [14]),
        .I2(\data_buf_reg[0]_4 [14]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [14]),
        .O(data_head[14]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[15]_i_1 
       (.I0(\data_buf_reg[3]_7 [15]),
        .I1(\data_buf_reg[2]_6 [15]),
        .I2(\data_buf_reg[1]_5 [15]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [15]),
        .O(data_head[15]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[16]_i_1 
       (.I0(\data_buf_reg[2]_6 [16]),
        .I1(\data_buf_reg[1]_5 [16]),
        .I2(\data_buf_reg[3]_7 [16]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [16]),
        .O(data_head[16]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[17]_i_1 
       (.I0(\data_buf_reg[3]_7 [17]),
        .I1(\data_buf_reg[2]_6 [17]),
        .I2(\data_buf_reg[1]_5 [17]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [17]),
        .O(data_head[17]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[18]_i_1 
       (.I0(\data_buf_reg[2]_6 [18]),
        .I1(\data_buf_reg[1]_5 [18]),
        .I2(\data_buf_reg[3]_7 [18]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [18]),
        .O(data_head[18]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[19]_i_1 
       (.I0(\data_buf_reg[3]_7 [19]),
        .I1(\data_buf_reg[2]_6 [19]),
        .I2(\data_buf_reg[1]_5 [19]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [19]),
        .O(data_head[19]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[1]_i_1 
       (.I0(\data_buf_reg[3]_7 [1]),
        .I1(\data_buf_reg[2]_6 [1]),
        .I2(\data_buf_reg[1]_5 [1]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [1]),
        .O(data_head[1]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[20]_i_1 
       (.I0(\data_buf_reg[2]_6 [20]),
        .I1(\data_buf_reg[1]_5 [20]),
        .I2(\data_buf_reg[3]_7 [20]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [20]),
        .O(data_head[20]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[21]_i_1 
       (.I0(\data_buf_reg[3]_7 [21]),
        .I1(\data_buf_reg[2]_6 [21]),
        .I2(\data_buf_reg[1]_5 [21]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [21]),
        .O(data_head[21]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[22]_i_1 
       (.I0(\data_buf_reg[3]_7 [22]),
        .I1(\data_buf_reg[2]_6 [22]),
        .I2(\data_buf_reg[0]_4 [22]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [22]),
        .O(data_head[22]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[23]_i_1 
       (.I0(\data_buf_reg[3]_7 [23]),
        .I1(\data_buf_reg[2]_6 [23]),
        .I2(\data_buf_reg[1]_5 [23]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [23]),
        .O(data_head[23]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[24]_i_1 
       (.I0(\data_buf_reg[2]_6 [24]),
        .I1(\data_buf_reg[1]_5 [24]),
        .I2(\data_buf_reg[3]_7 [24]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [24]),
        .O(data_head[24]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[25]_i_1 
       (.I0(\data_buf_reg[3]_7 [25]),
        .I1(\data_buf_reg[2]_6 [25]),
        .I2(\data_buf_reg[1]_5 [25]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [25]),
        .O(data_head[25]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[26]_i_1 
       (.I0(\data_buf_reg[2]_6 [26]),
        .I1(\data_buf_reg[1]_5 [26]),
        .I2(\data_buf_reg[3]_7 [26]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [26]),
        .O(data_head[26]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[27]_i_1 
       (.I0(\data_buf_reg[3]_7 [27]),
        .I1(\data_buf_reg[2]_6 [27]),
        .I2(\data_buf_reg[1]_5 [27]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [27]),
        .O(data_head[27]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[28]_i_1 
       (.I0(\data_buf_reg[2]_6 [28]),
        .I1(\data_buf_reg[1]_5 [28]),
        .I2(\data_buf_reg[3]_7 [28]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [28]),
        .O(data_head[28]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[29]_i_1 
       (.I0(\data_buf_reg[3]_7 [29]),
        .I1(\data_buf_reg[2]_6 [29]),
        .I2(\data_buf_reg[1]_5 [29]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [29]),
        .O(data_head[29]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[2]_i_1 
       (.I0(\data_buf_reg[2]_6 [2]),
        .I1(\data_buf_reg[1]_5 [2]),
        .I2(\data_buf_reg[3]_7 [2]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [2]),
        .O(data_head[2]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[30]_i_1 
       (.I0(\data_buf_reg[3]_7 [30]),
        .I1(\data_buf_reg[2]_6 [30]),
        .I2(\data_buf_reg[0]_4 [30]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [30]),
        .O(data_head[30]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[31]_i_1 
       (.I0(\data_buf_reg[3]_7 [31]),
        .I1(\data_buf_reg[2]_6 [31]),
        .I2(\data_buf_reg[1]_5 [31]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [31]),
        .O(data_head[31]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[32]_i_1 
       (.I0(\data_buf_reg[2]_6 [32]),
        .I1(\data_buf_reg[1]_5 [32]),
        .I2(\data_buf_reg[3]_7 [32]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [32]),
        .O(data_head[32]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[33]_i_1 
       (.I0(\data_buf_reg[3]_7 [33]),
        .I1(\data_buf_reg[2]_6 [33]),
        .I2(\data_buf_reg[1]_5 [33]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [33]),
        .O(data_head[33]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[34]_i_1 
       (.I0(\data_buf_reg[2]_6 [34]),
        .I1(\data_buf_reg[1]_5 [34]),
        .I2(\data_buf_reg[3]_7 [34]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [34]),
        .O(data_head[34]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[35]_i_1 
       (.I0(\data_buf_reg[3]_7 [35]),
        .I1(\data_buf_reg[2]_6 [35]),
        .I2(\data_buf_reg[1]_5 [35]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [35]),
        .O(data_head[35]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[36]_i_1 
       (.I0(\data_buf_reg[2]_6 [36]),
        .I1(\data_buf_reg[1]_5 [36]),
        .I2(\data_buf_reg[3]_7 [36]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [36]),
        .O(data_head[36]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[37]_i_1 
       (.I0(\data_buf_reg[3]_7 [37]),
        .I1(\data_buf_reg[2]_6 [37]),
        .I2(\data_buf_reg[1]_5 [37]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [37]),
        .O(data_head[37]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[38]_i_1 
       (.I0(\data_buf_reg[3]_7 [38]),
        .I1(\data_buf_reg[2]_6 [38]),
        .I2(\data_buf_reg[0]_4 [38]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [38]),
        .O(data_head[38]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[39]_i_1 
       (.I0(\data_buf_reg[3]_7 [39]),
        .I1(\data_buf_reg[2]_6 [39]),
        .I2(\data_buf_reg[1]_5 [39]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [39]),
        .O(data_head[39]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[3]_i_1 
       (.I0(\data_buf_reg[3]_7 [3]),
        .I1(\data_buf_reg[2]_6 [3]),
        .I2(\data_buf_reg[1]_5 [3]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [3]),
        .O(data_head[3]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[40]_i_1 
       (.I0(\data_buf_reg[2]_6 [40]),
        .I1(\data_buf_reg[1]_5 [40]),
        .I2(\data_buf_reg[3]_7 [40]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [40]),
        .O(data_head[40]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[41]_i_1 
       (.I0(\data_buf_reg[3]_7 [41]),
        .I1(\data_buf_reg[2]_6 [41]),
        .I2(\data_buf_reg[1]_5 [41]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [41]),
        .O(data_head[41]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[42]_i_1 
       (.I0(\data_buf_reg[2]_6 [42]),
        .I1(\data_buf_reg[1]_5 [42]),
        .I2(\data_buf_reg[3]_7 [42]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [42]),
        .O(data_head[42]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[43]_i_1 
       (.I0(\data_buf_reg[3]_7 [43]),
        .I1(\data_buf_reg[2]_6 [43]),
        .I2(\data_buf_reg[1]_5 [43]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [43]),
        .O(data_head[43]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[44]_i_1 
       (.I0(\data_buf_reg[2]_6 [44]),
        .I1(\data_buf_reg[1]_5 [44]),
        .I2(\data_buf_reg[3]_7 [44]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [44]),
        .O(data_head[44]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[45]_i_1 
       (.I0(\data_buf_reg[3]_7 [45]),
        .I1(\data_buf_reg[2]_6 [45]),
        .I2(\data_buf_reg[1]_5 [45]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [45]),
        .O(data_head[45]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[46]_i_1 
       (.I0(\data_buf_reg[3]_7 [46]),
        .I1(\data_buf_reg[2]_6 [46]),
        .I2(\data_buf_reg[0]_4 [46]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [46]),
        .O(data_head[46]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[47]_i_1 
       (.I0(\data_buf_reg[3]_7 [47]),
        .I1(\data_buf_reg[2]_6 [47]),
        .I2(\data_buf_reg[1]_5 [47]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [47]),
        .O(data_head[47]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[48]_i_1 
       (.I0(\data_buf_reg[2]_6 [48]),
        .I1(\data_buf_reg[1]_5 [48]),
        .I2(\data_buf_reg[3]_7 [48]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [48]),
        .O(data_head[48]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[49]_i_1 
       (.I0(\data_buf_reg[3]_7 [49]),
        .I1(\data_buf_reg[2]_6 [49]),
        .I2(\data_buf_reg[1]_5 [49]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [49]),
        .O(data_head[49]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[4]_i_1 
       (.I0(\data_buf_reg[2]_6 [4]),
        .I1(\data_buf_reg[1]_5 [4]),
        .I2(\data_buf_reg[3]_7 [4]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [4]),
        .O(data_head[4]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[50]_i_1 
       (.I0(\data_buf_reg[2]_6 [50]),
        .I1(\data_buf_reg[1]_5 [50]),
        .I2(\data_buf_reg[3]_7 [50]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [50]),
        .O(data_head[50]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[51]_i_1 
       (.I0(\data_buf_reg[3]_7 [51]),
        .I1(\data_buf_reg[2]_6 [51]),
        .I2(\data_buf_reg[1]_5 [51]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [51]),
        .O(data_head[51]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[52]_i_1 
       (.I0(\data_buf_reg[2]_6 [52]),
        .I1(\data_buf_reg[1]_5 [52]),
        .I2(\data_buf_reg[3]_7 [52]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [52]),
        .O(data_head[52]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[53]_i_1 
       (.I0(\data_buf_reg[3]_7 [53]),
        .I1(\data_buf_reg[2]_6 [53]),
        .I2(\data_buf_reg[1]_5 [53]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [53]),
        .O(data_head[53]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[54]_i_1 
       (.I0(\data_buf_reg[3]_7 [54]),
        .I1(\data_buf_reg[2]_6 [54]),
        .I2(\data_buf_reg[0]_4 [54]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [54]),
        .O(data_head[54]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[55]_i_1 
       (.I0(\data_buf_reg[3]_7 [55]),
        .I1(\data_buf_reg[2]_6 [55]),
        .I2(\data_buf_reg[1]_5 [55]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [55]),
        .O(data_head[55]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[56]_i_1 
       (.I0(\data_buf_reg[2]_6 [56]),
        .I1(\data_buf_reg[1]_5 [56]),
        .I2(\data_buf_reg[3]_7 [56]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [56]),
        .O(data_head[56]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[57]_i_1 
       (.I0(\data_buf_reg[3]_7 [57]),
        .I1(\data_buf_reg[2]_6 [57]),
        .I2(\data_buf_reg[1]_5 [57]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [57]),
        .O(data_head[57]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[58]_i_1 
       (.I0(\data_buf_reg[2]_6 [58]),
        .I1(\data_buf_reg[1]_5 [58]),
        .I2(\data_buf_reg[3]_7 [58]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [58]),
        .O(data_head[58]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[59]_i_1 
       (.I0(\data_buf_reg[3]_7 [59]),
        .I1(\data_buf_reg[2]_6 [59]),
        .I2(\data_buf_reg[1]_5 [59]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [59]),
        .O(data_head[59]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[5]_i_1 
       (.I0(\data_buf_reg[3]_7 [5]),
        .I1(\data_buf_reg[2]_6 [5]),
        .I2(\data_buf_reg[1]_5 [5]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [5]),
        .O(data_head[5]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[60]_i_1 
       (.I0(\data_buf_reg[2]_6 [60]),
        .I1(\data_buf_reg[1]_5 [60]),
        .I2(\data_buf_reg[3]_7 [60]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [60]),
        .O(data_head[60]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[61]_i_1 
       (.I0(\data_buf_reg[3]_7 [61]),
        .I1(\data_buf_reg[2]_6 [61]),
        .I2(\data_buf_reg[1]_5 [61]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [61]),
        .O(data_head[61]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[62]_i_1 
       (.I0(\data_buf_reg[3]_7 [62]),
        .I1(\data_buf_reg[2]_6 [62]),
        .I2(\data_buf_reg[0]_4 [62]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [62]),
        .O(data_head[62]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \data_out_r[63]_i_1 
       (.I0(\data_buf_reg[0]_4 [63]),
        .I1(data_rd_ptr[1]),
        .I2(data_rd_ptr[0]),
        .I3(\data_buf_reg[1]_5 [63]),
        .I4(\data_buf_reg[2]_6 [63]),
        .I5(\data_buf_reg[3]_7 [63]),
        .O(data_head[63]));
  LUT6 #(
    .INIT(64'hAACCFFF0AACC00F0)) 
    \data_out_r[6]_i_1 
       (.I0(\data_buf_reg[3]_7 [6]),
        .I1(\data_buf_reg[2]_6 [6]),
        .I2(\data_buf_reg[0]_4 [6]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[1]_5 [6]),
        .O(data_head[6]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[7]_i_1 
       (.I0(\data_buf_reg[3]_7 [7]),
        .I1(\data_buf_reg[2]_6 [7]),
        .I2(\data_buf_reg[1]_5 [7]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [7]),
        .O(data_head[7]));
  LUT6 #(
    .INIT(64'hF0AACCFFF0AACC00)) 
    \data_out_r[8]_i_1 
       (.I0(\data_buf_reg[2]_6 [8]),
        .I1(\data_buf_reg[1]_5 [8]),
        .I2(\data_buf_reg[3]_7 [8]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [8]),
        .O(data_head[8]));
  LUT6 #(
    .INIT(64'hAACCF0FFAACCF000)) 
    \data_out_r[9]_i_1 
       (.I0(\data_buf_reg[3]_7 [9]),
        .I1(\data_buf_reg[2]_6 [9]),
        .I2(\data_buf_reg[1]_5 [9]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [9]),
        .O(data_head[9]));
  FDRE \data_out_r_reg[0] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[0]),
        .Q(\data_out_r_reg[63]_0 [0]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[10] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[10]),
        .Q(\data_out_r_reg[63]_0 [10]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[11] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[11]),
        .Q(\data_out_r_reg[63]_0 [11]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[12] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[12]),
        .Q(\data_out_r_reg[63]_0 [12]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[13] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[13]),
        .Q(\data_out_r_reg[63]_0 [13]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[14] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[14]),
        .Q(\data_out_r_reg[63]_0 [14]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[15] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[15]),
        .Q(\data_out_r_reg[63]_0 [15]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[16] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[16]),
        .Q(\data_out_r_reg[63]_0 [16]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[17] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[17]),
        .Q(\data_out_r_reg[63]_0 [17]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[18] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[18]),
        .Q(\data_out_r_reg[63]_0 [18]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[19] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[19]),
        .Q(\data_out_r_reg[63]_0 [19]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[1] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[1]),
        .Q(\data_out_r_reg[63]_0 [1]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[20] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[20]),
        .Q(\data_out_r_reg[63]_0 [20]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[21] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[21]),
        .Q(\data_out_r_reg[63]_0 [21]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[22] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[22]),
        .Q(\data_out_r_reg[63]_0 [22]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[23] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[23]),
        .Q(\data_out_r_reg[63]_0 [23]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[24] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[24]),
        .Q(\data_out_r_reg[63]_0 [24]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[25] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[25]),
        .Q(\data_out_r_reg[63]_0 [25]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[26] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[26]),
        .Q(\data_out_r_reg[63]_0 [26]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[27] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[27]),
        .Q(\data_out_r_reg[63]_0 [27]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[28] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[28]),
        .Q(\data_out_r_reg[63]_0 [28]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[29] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[29]),
        .Q(\data_out_r_reg[63]_0 [29]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[2] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[2]),
        .Q(\data_out_r_reg[63]_0 [2]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[30] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[30]),
        .Q(\data_out_r_reg[63]_0 [30]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[31] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[31]),
        .Q(\data_out_r_reg[63]_0 [31]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[32] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[32]),
        .Q(\data_out_r_reg[63]_0 [32]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[33] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[33]),
        .Q(\data_out_r_reg[63]_0 [33]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[34] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[34]),
        .Q(\data_out_r_reg[63]_0 [34]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[35] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[35]),
        .Q(\data_out_r_reg[63]_0 [35]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[36] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[36]),
        .Q(\data_out_r_reg[63]_0 [36]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[37] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[37]),
        .Q(\data_out_r_reg[63]_0 [37]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[38] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[38]),
        .Q(\data_out_r_reg[63]_0 [38]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[39] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[39]),
        .Q(\data_out_r_reg[63]_0 [39]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[3] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[3]),
        .Q(\data_out_r_reg[63]_0 [3]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[40] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[40]),
        .Q(\data_out_r_reg[63]_0 [40]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[41] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[41]),
        .Q(\data_out_r_reg[63]_0 [41]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[42] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[42]),
        .Q(\data_out_r_reg[63]_0 [42]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[43] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[43]),
        .Q(\data_out_r_reg[63]_0 [43]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[44] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[44]),
        .Q(\data_out_r_reg[63]_0 [44]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[45] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[45]),
        .Q(\data_out_r_reg[63]_0 [45]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[46] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[46]),
        .Q(\data_out_r_reg[63]_0 [46]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[47] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[47]),
        .Q(\data_out_r_reg[63]_0 [47]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[48] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[48]),
        .Q(\data_out_r_reg[63]_0 [48]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[49] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[49]),
        .Q(\data_out_r_reg[63]_0 [49]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[4] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[4]),
        .Q(\data_out_r_reg[63]_0 [4]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[50] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[50]),
        .Q(\data_out_r_reg[63]_0 [50]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[51] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[51]),
        .Q(\data_out_r_reg[63]_0 [51]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[52] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[52]),
        .Q(\data_out_r_reg[63]_0 [52]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[53] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[53]),
        .Q(\data_out_r_reg[63]_0 [53]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[54] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[54]),
        .Q(\data_out_r_reg[63]_0 [54]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[55] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[55]),
        .Q(\data_out_r_reg[63]_0 [55]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[56] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[56]),
        .Q(\data_out_r_reg[63]_0 [56]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[57] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[57]),
        .Q(\data_out_r_reg[63]_0 [57]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[58] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[58]),
        .Q(\data_out_r_reg[63]_0 [58]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[59] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[59]),
        .Q(\data_out_r_reg[63]_0 [59]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[5] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[5]),
        .Q(\data_out_r_reg[63]_0 [5]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[60] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[60]),
        .Q(\data_out_r_reg[63]_0 [60]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[61] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[61]),
        .Q(\data_out_r_reg[63]_0 [61]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[62] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[62]),
        .Q(\data_out_r_reg[63]_0 [62]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[63] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[63]),
        .Q(\data_out_r_reg[63]_0 [63]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[6] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[6]),
        .Q(\data_out_r_reg[63]_0 [6]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[7] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[7]),
        .Q(\data_out_r_reg[63]_0 [7]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[8] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[8]),
        .Q(\data_out_r_reg[63]_0 [8]),
        .R(rst_n_0));
  FDRE \data_out_r_reg[9] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(data_head[9]),
        .Q(\data_out_r_reg[63]_0 [9]),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_rd_ptr[0]_i_1 
       (.I0(data_rd_ptr[0]),
        .O(\data_rd_ptr[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000FEFF)) 
    \data_rd_ptr[1]_i_1 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(\data_rd_ptr[1]_i_3_n_0 ),
        .I4(\data_rd_ptr[1]_i_4_n_0 ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \data_rd_ptr[1]_i_2 
       (.I0(data_rd_ptr[1]),
        .I1(data_rd_ptr[0]),
        .O(\data_rd_ptr[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0F5533000F5533FF)) 
    \data_rd_ptr[1]_i_3 
       (.I0(\first_buf_reg_n_0_[2] ),
        .I1(\first_buf_reg_n_0_[1] ),
        .I2(\first_buf_reg_n_0_[3] ),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\first_buf_reg_n_0_[0] ),
        .O(\data_rd_ptr[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF0101010101)) 
    \data_rd_ptr[1]_i_4 
       (.I0(data_buf_count[1]),
        .I1(data_buf_count[0]),
        .I2(data_buf_count[2]),
        .I3(diff_valid_r),
        .I4(\diff_r[63]_i_2_n_0 ),
        .I5(lorenzo_diff_valid),
        .O(\data_rd_ptr[1]_i_4_n_0 ));
  FDRE \data_rd_ptr_reg[0] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(\data_rd_ptr[0]_i_1_n_0 ),
        .Q(data_rd_ptr[0]),
        .R(rst_n_0));
  FDRE \data_rd_ptr_reg[1] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(\data_rd_ptr[1]_i_2_n_0 ),
        .Q(data_rd_ptr[1]),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_wr_ptr[0]_i_1 
       (.I0(data_wr_ptr[0]),
        .O(\data_wr_ptr[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA8AA)) 
    \data_wr_ptr[1]_i_1 
       (.I0(s_axis_tvalid),
        .I1(data_buf_count[1]),
        .I2(data_buf_count[0]),
        .I3(data_buf_count[2]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \data_wr_ptr[1]_i_2 
       (.I0(data_wr_ptr[0]),
        .I1(data_wr_ptr[1]),
        .O(\data_wr_ptr[1]_i_2_n_0 ));
  FDRE \data_wr_ptr_reg[0] 
       (.C(clk),
        .CE(p_0_in[1]),
        .D(\data_wr_ptr[0]_i_1_n_0 ),
        .Q(data_wr_ptr[0]),
        .R(rst_n_0));
  FDRE \data_wr_ptr_reg[1] 
       (.C(clk),
        .CE(p_0_in[1]),
        .D(\data_wr_ptr[1]_i_2_n_0 ),
        .Q(data_wr_ptr[1]),
        .R(rst_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry
       (.CI(1'b1),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry_n_0,diff_r0_carry_n_1,diff_r0_carry_n_2,diff_r0_carry_n_3,diff_r0_carry_n_4,diff_r0_carry_n_5,diff_r0_carry_n_6,diff_r0_carry_n_7}),
        .DI(data_head[7:0]),
        .O(diff_r0[7:0]),
        .S({diff_r0_carry_i_1_n_0,diff_r0_carry_i_2_n_0,diff_r0_carry_i_3_n_0,diff_r0_carry_i_4_n_0,diff_r0_carry_i_5_n_0,diff_r0_carry_i_6_n_0,diff_r0_carry_i_7_n_0,diff_r0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__0
       (.CI(diff_r0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__0_n_0,diff_r0_carry__0_n_1,diff_r0_carry__0_n_2,diff_r0_carry__0_n_3,diff_r0_carry__0_n_4,diff_r0_carry__0_n_5,diff_r0_carry__0_n_6,diff_r0_carry__0_n_7}),
        .DI(data_head[15:8]),
        .O(diff_r0[15:8]),
        .S({diff_r0_carry__0_i_1_n_0,diff_r0_carry__0_i_2_n_0,diff_r0_carry__0_i_3_n_0,diff_r0_carry__0_i_4_n_0,diff_r0_carry__0_i_5_n_0,diff_r0_carry__0_i_6_n_0,diff_r0_carry__0_i_7_n_0,diff_r0_carry__0_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_1
       (.I0(data_head[15]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_9_n_0),
        .O(diff_r0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__0_i_10
       (.I0(\recon_buf_reg[3]_3 [14]),
        .I1(\recon_buf_reg[2]_2 [14]),
        .I2(\recon_buf_reg[0]_0 [14]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [14]),
        .O(diff_r0_carry__0_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__0_i_11
       (.I0(\recon_buf_reg[3]_3 [13]),
        .I1(\recon_buf_reg[2]_2 [13]),
        .I2(\recon_buf_reg[1]_1 [13]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [13]),
        .O(diff_r0_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__0_i_12
       (.I0(\recon_buf_reg[2]_2 [12]),
        .I1(\recon_buf_reg[0]_0 [12]),
        .I2(\recon_buf_reg[3]_3 [12]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [12]),
        .O(diff_r0_carry__0_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__0_i_13
       (.I0(\recon_buf_reg[3]_3 [11]),
        .I1(\recon_buf_reg[2]_2 [11]),
        .I2(\recon_buf_reg[0]_0 [11]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [11]),
        .O(diff_r0_carry__0_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__0_i_14
       (.I0(\recon_buf_reg[3]_3 [10]),
        .I1(\recon_buf_reg[2]_2 [10]),
        .I2(\recon_buf_reg[0]_0 [10]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [10]),
        .O(diff_r0_carry__0_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__0_i_15
       (.I0(\recon_buf_reg[3]_3 [9]),
        .I1(\recon_buf_reg[2]_2 [9]),
        .I2(\recon_buf_reg[0]_0 [9]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [9]),
        .O(diff_r0_carry__0_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__0_i_16
       (.I0(\recon_buf_reg[3]_3 [8]),
        .I1(\recon_buf_reg[2]_2 [8]),
        .I2(\recon_buf_reg[1]_1 [8]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [8]),
        .O(diff_r0_carry__0_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_2
       (.I0(data_head[14]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_10_n_0),
        .O(diff_r0_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_3
       (.I0(data_head[13]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_11_n_0),
        .O(diff_r0_carry__0_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_4
       (.I0(data_head[12]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_12_n_0),
        .O(diff_r0_carry__0_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_5
       (.I0(data_head[11]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_13_n_0),
        .O(diff_r0_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_6
       (.I0(data_head[10]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_14_n_0),
        .O(diff_r0_carry__0_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_7
       (.I0(data_head[9]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_15_n_0),
        .O(diff_r0_carry__0_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__0_i_8
       (.I0(data_head[8]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__0_i_16_n_0),
        .O(diff_r0_carry__0_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__0_i_9
       (.I0(\recon_buf_reg[2]_2 [15]),
        .I1(\recon_buf_reg[1]_1 [15]),
        .I2(\recon_buf_reg[3]_3 [15]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [15]),
        .O(diff_r0_carry__0_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__1
       (.CI(diff_r0_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__1_n_0,diff_r0_carry__1_n_1,diff_r0_carry__1_n_2,diff_r0_carry__1_n_3,diff_r0_carry__1_n_4,diff_r0_carry__1_n_5,diff_r0_carry__1_n_6,diff_r0_carry__1_n_7}),
        .DI(data_head[23:16]),
        .O(diff_r0[23:16]),
        .S({diff_r0_carry__1_i_1_n_0,diff_r0_carry__1_i_2_n_0,diff_r0_carry__1_i_3_n_0,diff_r0_carry__1_i_4_n_0,diff_r0_carry__1_i_5_n_0,diff_r0_carry__1_i_6_n_0,diff_r0_carry__1_i_7_n_0,diff_r0_carry__1_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_1
       (.I0(data_head[23]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_9_n_0),
        .O(diff_r0_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__1_i_10
       (.I0(\recon_buf_reg[3]_3 [22]),
        .I1(\recon_buf_reg[2]_2 [22]),
        .I2(\recon_buf_reg[0]_0 [22]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [22]),
        .O(diff_r0_carry__1_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__1_i_11
       (.I0(\recon_buf_reg[3]_3 [21]),
        .I1(\recon_buf_reg[2]_2 [21]),
        .I2(\recon_buf_reg[1]_1 [21]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [21]),
        .O(diff_r0_carry__1_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__1_i_12
       (.I0(\recon_buf_reg[2]_2 [20]),
        .I1(\recon_buf_reg[0]_0 [20]),
        .I2(\recon_buf_reg[3]_3 [20]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [20]),
        .O(diff_r0_carry__1_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__1_i_13
       (.I0(\recon_buf_reg[3]_3 [19]),
        .I1(\recon_buf_reg[2]_2 [19]),
        .I2(\recon_buf_reg[0]_0 [19]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [19]),
        .O(diff_r0_carry__1_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__1_i_14
       (.I0(\recon_buf_reg[3]_3 [18]),
        .I1(\recon_buf_reg[2]_2 [18]),
        .I2(\recon_buf_reg[0]_0 [18]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [18]),
        .O(diff_r0_carry__1_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__1_i_15
       (.I0(\recon_buf_reg[3]_3 [17]),
        .I1(\recon_buf_reg[2]_2 [17]),
        .I2(\recon_buf_reg[0]_0 [17]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [17]),
        .O(diff_r0_carry__1_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__1_i_16
       (.I0(\recon_buf_reg[3]_3 [16]),
        .I1(\recon_buf_reg[2]_2 [16]),
        .I2(\recon_buf_reg[1]_1 [16]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [16]),
        .O(diff_r0_carry__1_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_2
       (.I0(data_head[22]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_10_n_0),
        .O(diff_r0_carry__1_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_3
       (.I0(data_head[21]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_11_n_0),
        .O(diff_r0_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_4
       (.I0(data_head[20]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_12_n_0),
        .O(diff_r0_carry__1_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_5
       (.I0(data_head[19]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_13_n_0),
        .O(diff_r0_carry__1_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_6
       (.I0(data_head[18]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_14_n_0),
        .O(diff_r0_carry__1_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_7
       (.I0(data_head[17]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_15_n_0),
        .O(diff_r0_carry__1_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__1_i_8
       (.I0(data_head[16]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__1_i_16_n_0),
        .O(diff_r0_carry__1_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__1_i_9
       (.I0(\recon_buf_reg[2]_2 [23]),
        .I1(\recon_buf_reg[1]_1 [23]),
        .I2(\recon_buf_reg[3]_3 [23]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [23]),
        .O(diff_r0_carry__1_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__2
       (.CI(diff_r0_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__2_n_0,diff_r0_carry__2_n_1,diff_r0_carry__2_n_2,diff_r0_carry__2_n_3,diff_r0_carry__2_n_4,diff_r0_carry__2_n_5,diff_r0_carry__2_n_6,diff_r0_carry__2_n_7}),
        .DI(data_head[31:24]),
        .O(diff_r0[31:24]),
        .S({diff_r0_carry__2_i_1_n_0,diff_r0_carry__2_i_2_n_0,diff_r0_carry__2_i_3_n_0,diff_r0_carry__2_i_4_n_0,diff_r0_carry__2_i_5_n_0,diff_r0_carry__2_i_6_n_0,diff_r0_carry__2_i_7_n_0,diff_r0_carry__2_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_1
       (.I0(data_head[31]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_9_n_0),
        .O(diff_r0_carry__2_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__2_i_10
       (.I0(\recon_buf_reg[3]_3 [30]),
        .I1(\recon_buf_reg[2]_2 [30]),
        .I2(\recon_buf_reg[0]_0 [30]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [30]),
        .O(diff_r0_carry__2_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__2_i_11
       (.I0(\recon_buf_reg[3]_3 [29]),
        .I1(\recon_buf_reg[2]_2 [29]),
        .I2(\recon_buf_reg[1]_1 [29]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [29]),
        .O(diff_r0_carry__2_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__2_i_12
       (.I0(\recon_buf_reg[2]_2 [28]),
        .I1(\recon_buf_reg[0]_0 [28]),
        .I2(\recon_buf_reg[3]_3 [28]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [28]),
        .O(diff_r0_carry__2_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__2_i_13
       (.I0(\recon_buf_reg[3]_3 [27]),
        .I1(\recon_buf_reg[2]_2 [27]),
        .I2(\recon_buf_reg[0]_0 [27]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [27]),
        .O(diff_r0_carry__2_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__2_i_14
       (.I0(\recon_buf_reg[3]_3 [26]),
        .I1(\recon_buf_reg[2]_2 [26]),
        .I2(\recon_buf_reg[0]_0 [26]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [26]),
        .O(diff_r0_carry__2_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__2_i_15
       (.I0(\recon_buf_reg[3]_3 [25]),
        .I1(\recon_buf_reg[2]_2 [25]),
        .I2(\recon_buf_reg[0]_0 [25]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [25]),
        .O(diff_r0_carry__2_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__2_i_16
       (.I0(\recon_buf_reg[3]_3 [24]),
        .I1(\recon_buf_reg[2]_2 [24]),
        .I2(\recon_buf_reg[1]_1 [24]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [24]),
        .O(diff_r0_carry__2_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_2
       (.I0(data_head[30]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_10_n_0),
        .O(diff_r0_carry__2_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_3
       (.I0(data_head[29]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_11_n_0),
        .O(diff_r0_carry__2_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_4
       (.I0(data_head[28]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_12_n_0),
        .O(diff_r0_carry__2_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_5
       (.I0(data_head[27]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_13_n_0),
        .O(diff_r0_carry__2_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_6
       (.I0(data_head[26]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_14_n_0),
        .O(diff_r0_carry__2_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_7
       (.I0(data_head[25]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_15_n_0),
        .O(diff_r0_carry__2_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__2_i_8
       (.I0(data_head[24]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__2_i_16_n_0),
        .O(diff_r0_carry__2_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__2_i_9
       (.I0(\recon_buf_reg[2]_2 [31]),
        .I1(\recon_buf_reg[1]_1 [31]),
        .I2(\recon_buf_reg[3]_3 [31]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [31]),
        .O(diff_r0_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__3
       (.CI(diff_r0_carry__2_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__3_n_0,diff_r0_carry__3_n_1,diff_r0_carry__3_n_2,diff_r0_carry__3_n_3,diff_r0_carry__3_n_4,diff_r0_carry__3_n_5,diff_r0_carry__3_n_6,diff_r0_carry__3_n_7}),
        .DI(data_head[39:32]),
        .O(diff_r0[39:32]),
        .S({diff_r0_carry__3_i_1_n_0,diff_r0_carry__3_i_2_n_0,diff_r0_carry__3_i_3_n_0,diff_r0_carry__3_i_4_n_0,diff_r0_carry__3_i_5_n_0,diff_r0_carry__3_i_6_n_0,diff_r0_carry__3_i_7_n_0,diff_r0_carry__3_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_1
       (.I0(data_head[39]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_9_n_0),
        .O(diff_r0_carry__3_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__3_i_10
       (.I0(\recon_buf_reg[3]_3 [38]),
        .I1(\recon_buf_reg[2]_2 [38]),
        .I2(\recon_buf_reg[0]_0 [38]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [38]),
        .O(diff_r0_carry__3_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__3_i_11
       (.I0(\recon_buf_reg[3]_3 [37]),
        .I1(\recon_buf_reg[2]_2 [37]),
        .I2(\recon_buf_reg[1]_1 [37]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [37]),
        .O(diff_r0_carry__3_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__3_i_12
       (.I0(\recon_buf_reg[2]_2 [36]),
        .I1(\recon_buf_reg[0]_0 [36]),
        .I2(\recon_buf_reg[3]_3 [36]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [36]),
        .O(diff_r0_carry__3_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__3_i_13
       (.I0(\recon_buf_reg[3]_3 [35]),
        .I1(\recon_buf_reg[2]_2 [35]),
        .I2(\recon_buf_reg[0]_0 [35]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [35]),
        .O(diff_r0_carry__3_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__3_i_14
       (.I0(\recon_buf_reg[3]_3 [34]),
        .I1(\recon_buf_reg[2]_2 [34]),
        .I2(\recon_buf_reg[0]_0 [34]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [34]),
        .O(diff_r0_carry__3_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__3_i_15
       (.I0(\recon_buf_reg[3]_3 [33]),
        .I1(\recon_buf_reg[2]_2 [33]),
        .I2(\recon_buf_reg[0]_0 [33]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [33]),
        .O(diff_r0_carry__3_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__3_i_16
       (.I0(\recon_buf_reg[3]_3 [32]),
        .I1(\recon_buf_reg[2]_2 [32]),
        .I2(\recon_buf_reg[1]_1 [32]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [32]),
        .O(diff_r0_carry__3_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_2
       (.I0(data_head[38]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_10_n_0),
        .O(diff_r0_carry__3_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_3
       (.I0(data_head[37]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_11_n_0),
        .O(diff_r0_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_4
       (.I0(data_head[36]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_12_n_0),
        .O(diff_r0_carry__3_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_5
       (.I0(data_head[35]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_13_n_0),
        .O(diff_r0_carry__3_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_6
       (.I0(data_head[34]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_14_n_0),
        .O(diff_r0_carry__3_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_7
       (.I0(data_head[33]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_15_n_0),
        .O(diff_r0_carry__3_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__3_i_8
       (.I0(data_head[32]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__3_i_16_n_0),
        .O(diff_r0_carry__3_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__3_i_9
       (.I0(\recon_buf_reg[2]_2 [39]),
        .I1(\recon_buf_reg[1]_1 [39]),
        .I2(\recon_buf_reg[3]_3 [39]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [39]),
        .O(diff_r0_carry__3_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__4
       (.CI(diff_r0_carry__3_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__4_n_0,diff_r0_carry__4_n_1,diff_r0_carry__4_n_2,diff_r0_carry__4_n_3,diff_r0_carry__4_n_4,diff_r0_carry__4_n_5,diff_r0_carry__4_n_6,diff_r0_carry__4_n_7}),
        .DI(data_head[47:40]),
        .O(diff_r0[47:40]),
        .S({diff_r0_carry__4_i_1_n_0,diff_r0_carry__4_i_2_n_0,diff_r0_carry__4_i_3_n_0,diff_r0_carry__4_i_4_n_0,diff_r0_carry__4_i_5_n_0,diff_r0_carry__4_i_6_n_0,diff_r0_carry__4_i_7_n_0,diff_r0_carry__4_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_1
       (.I0(data_head[47]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_9_n_0),
        .O(diff_r0_carry__4_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__4_i_10
       (.I0(\recon_buf_reg[3]_3 [46]),
        .I1(\recon_buf_reg[2]_2 [46]),
        .I2(\recon_buf_reg[0]_0 [46]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [46]),
        .O(diff_r0_carry__4_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__4_i_11
       (.I0(\recon_buf_reg[3]_3 [45]),
        .I1(\recon_buf_reg[2]_2 [45]),
        .I2(\recon_buf_reg[1]_1 [45]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [45]),
        .O(diff_r0_carry__4_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__4_i_12
       (.I0(\recon_buf_reg[2]_2 [44]),
        .I1(\recon_buf_reg[0]_0 [44]),
        .I2(\recon_buf_reg[3]_3 [44]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [44]),
        .O(diff_r0_carry__4_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__4_i_13
       (.I0(\recon_buf_reg[3]_3 [43]),
        .I1(\recon_buf_reg[2]_2 [43]),
        .I2(\recon_buf_reg[0]_0 [43]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [43]),
        .O(diff_r0_carry__4_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__4_i_14
       (.I0(\recon_buf_reg[3]_3 [42]),
        .I1(\recon_buf_reg[2]_2 [42]),
        .I2(\recon_buf_reg[0]_0 [42]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [42]),
        .O(diff_r0_carry__4_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__4_i_15
       (.I0(\recon_buf_reg[3]_3 [41]),
        .I1(\recon_buf_reg[2]_2 [41]),
        .I2(\recon_buf_reg[0]_0 [41]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [41]),
        .O(diff_r0_carry__4_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__4_i_16
       (.I0(\recon_buf_reg[3]_3 [40]),
        .I1(\recon_buf_reg[2]_2 [40]),
        .I2(\recon_buf_reg[1]_1 [40]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [40]),
        .O(diff_r0_carry__4_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_2
       (.I0(data_head[46]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_10_n_0),
        .O(diff_r0_carry__4_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_3
       (.I0(data_head[45]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_11_n_0),
        .O(diff_r0_carry__4_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_4
       (.I0(data_head[44]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_12_n_0),
        .O(diff_r0_carry__4_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_5
       (.I0(data_head[43]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_13_n_0),
        .O(diff_r0_carry__4_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_6
       (.I0(data_head[42]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_14_n_0),
        .O(diff_r0_carry__4_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_7
       (.I0(data_head[41]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_15_n_0),
        .O(diff_r0_carry__4_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__4_i_8
       (.I0(data_head[40]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__4_i_16_n_0),
        .O(diff_r0_carry__4_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__4_i_9
       (.I0(\recon_buf_reg[2]_2 [47]),
        .I1(\recon_buf_reg[1]_1 [47]),
        .I2(\recon_buf_reg[3]_3 [47]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [47]),
        .O(diff_r0_carry__4_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__5
       (.CI(diff_r0_carry__4_n_0),
        .CI_TOP(1'b0),
        .CO({diff_r0_carry__5_n_0,diff_r0_carry__5_n_1,diff_r0_carry__5_n_2,diff_r0_carry__5_n_3,diff_r0_carry__5_n_4,diff_r0_carry__5_n_5,diff_r0_carry__5_n_6,diff_r0_carry__5_n_7}),
        .DI(data_head[55:48]),
        .O(diff_r0[55:48]),
        .S({diff_r0_carry__5_i_1_n_0,diff_r0_carry__5_i_2_n_0,diff_r0_carry__5_i_3_n_0,diff_r0_carry__5_i_4_n_0,diff_r0_carry__5_i_5_n_0,diff_r0_carry__5_i_6_n_0,diff_r0_carry__5_i_7_n_0,diff_r0_carry__5_i_8_n_0}));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_1
       (.I0(data_head[55]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_9_n_0),
        .O(diff_r0_carry__5_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__5_i_10
       (.I0(\recon_buf_reg[3]_3 [54]),
        .I1(\recon_buf_reg[2]_2 [54]),
        .I2(\recon_buf_reg[0]_0 [54]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [54]),
        .O(diff_r0_carry__5_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__5_i_11
       (.I0(\recon_buf_reg[3]_3 [53]),
        .I1(\recon_buf_reg[2]_2 [53]),
        .I2(\recon_buf_reg[1]_1 [53]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [53]),
        .O(diff_r0_carry__5_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__5_i_12
       (.I0(\recon_buf_reg[2]_2 [52]),
        .I1(\recon_buf_reg[0]_0 [52]),
        .I2(\recon_buf_reg[3]_3 [52]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [52]),
        .O(diff_r0_carry__5_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__5_i_13
       (.I0(\recon_buf_reg[3]_3 [51]),
        .I1(\recon_buf_reg[2]_2 [51]),
        .I2(\recon_buf_reg[0]_0 [51]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [51]),
        .O(diff_r0_carry__5_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__5_i_14
       (.I0(\recon_buf_reg[3]_3 [50]),
        .I1(\recon_buf_reg[2]_2 [50]),
        .I2(\recon_buf_reg[0]_0 [50]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [50]),
        .O(diff_r0_carry__5_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__5_i_15
       (.I0(\recon_buf_reg[3]_3 [49]),
        .I1(\recon_buf_reg[2]_2 [49]),
        .I2(\recon_buf_reg[0]_0 [49]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [49]),
        .O(diff_r0_carry__5_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__5_i_16
       (.I0(\recon_buf_reg[3]_3 [48]),
        .I1(\recon_buf_reg[2]_2 [48]),
        .I2(\recon_buf_reg[1]_1 [48]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [48]),
        .O(diff_r0_carry__5_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_2
       (.I0(data_head[54]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_10_n_0),
        .O(diff_r0_carry__5_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_3
       (.I0(data_head[53]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_11_n_0),
        .O(diff_r0_carry__5_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_4
       (.I0(data_head[52]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_12_n_0),
        .O(diff_r0_carry__5_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_5
       (.I0(data_head[51]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_13_n_0),
        .O(diff_r0_carry__5_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_6
       (.I0(data_head[50]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_14_n_0),
        .O(diff_r0_carry__5_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_7
       (.I0(data_head[49]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_15_n_0),
        .O(diff_r0_carry__5_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__5_i_8
       (.I0(data_head[48]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__5_i_16_n_0),
        .O(diff_r0_carry__5_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry__5_i_9
       (.I0(\recon_buf_reg[2]_2 [55]),
        .I1(\recon_buf_reg[1]_1 [55]),
        .I2(\recon_buf_reg[3]_3 [55]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [55]),
        .O(diff_r0_carry__5_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 diff_r0_carry__6
       (.CI(diff_r0_carry__5_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_diff_r0_carry__6_CO_UNCONNECTED[7],diff_r0_carry__6_n_1,diff_r0_carry__6_n_2,diff_r0_carry__6_n_3,diff_r0_carry__6_n_4,diff_r0_carry__6_n_5,diff_r0_carry__6_n_6,diff_r0_carry__6_n_7}),
        .DI({1'b0,data_head[62:56]}),
        .O(diff_r0[63:56]),
        .S({diff_r0_carry__6_i_1_n_0,diff_r0_carry__6_i_2_n_0,diff_r0_carry__6_i_3_n_0,diff_r0_carry__6_i_4_n_0,diff_r0_carry__6_i_5_n_0,diff_r0_carry__6_i_6_n_0,diff_r0_carry__6_i_7_n_0,diff_r0_carry__6_i_8_n_0}));
  LUT3 #(
    .INIT(8'h78)) 
    diff_r0_carry__6_i_1
       (.I0(recon_head[63]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_9_n_0),
        .O(diff_r0_carry__6_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__6_i_10
       (.I0(\recon_buf_reg[3]_3 [62]),
        .I1(\recon_buf_reg[2]_2 [62]),
        .I2(\recon_buf_reg[0]_0 [62]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [62]),
        .O(diff_r0_carry__6_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__6_i_11
       (.I0(\recon_buf_reg[3]_3 [61]),
        .I1(\recon_buf_reg[2]_2 [61]),
        .I2(\recon_buf_reg[1]_1 [61]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [61]),
        .O(diff_r0_carry__6_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry__6_i_12
       (.I0(\recon_buf_reg[2]_2 [60]),
        .I1(\recon_buf_reg[0]_0 [60]),
        .I2(\recon_buf_reg[3]_3 [60]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [60]),
        .O(diff_r0_carry__6_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__6_i_13
       (.I0(\recon_buf_reg[3]_3 [59]),
        .I1(\recon_buf_reg[2]_2 [59]),
        .I2(\recon_buf_reg[0]_0 [59]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [59]),
        .O(diff_r0_carry__6_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__6_i_14
       (.I0(\recon_buf_reg[3]_3 [58]),
        .I1(\recon_buf_reg[2]_2 [58]),
        .I2(\recon_buf_reg[0]_0 [58]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [58]),
        .O(diff_r0_carry__6_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry__6_i_15
       (.I0(\recon_buf_reg[3]_3 [57]),
        .I1(\recon_buf_reg[2]_2 [57]),
        .I2(\recon_buf_reg[0]_0 [57]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [57]),
        .O(diff_r0_carry__6_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__6_i_16
       (.I0(\recon_buf_reg[3]_3 [56]),
        .I1(\recon_buf_reg[2]_2 [56]),
        .I2(\recon_buf_reg[1]_1 [56]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [56]),
        .O(diff_r0_carry__6_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_2
       (.I0(data_head[62]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_10_n_0),
        .O(diff_r0_carry__6_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_3
       (.I0(data_head[61]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_11_n_0),
        .O(diff_r0_carry__6_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_4
       (.I0(data_head[60]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_12_n_0),
        .O(diff_r0_carry__6_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_5
       (.I0(data_head[59]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_13_n_0),
        .O(diff_r0_carry__6_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_6
       (.I0(data_head[58]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_14_n_0),
        .O(diff_r0_carry__6_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_7
       (.I0(data_head[57]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_15_n_0),
        .O(diff_r0_carry__6_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry__6_i_8
       (.I0(data_head[56]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry__6_i_16_n_0),
        .O(diff_r0_carry__6_i_8_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry__6_i_9
       (.I0(\data_buf_reg[3]_7 [63]),
        .I1(\data_buf_reg[2]_6 [63]),
        .I2(\data_buf_reg[1]_5 [63]),
        .I3(data_rd_ptr[0]),
        .I4(data_rd_ptr[1]),
        .I5(\data_buf_reg[0]_4 [63]),
        .O(diff_r0_carry__6_i_9_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_1
       (.I0(data_head[7]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_9_n_0),
        .O(diff_r0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry_i_10
       (.I0(\recon_buf_reg[3]_3 [6]),
        .I1(\recon_buf_reg[2]_2 [6]),
        .I2(\recon_buf_reg[0]_0 [6]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [6]),
        .O(diff_r0_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry_i_11
       (.I0(\recon_buf_reg[3]_3 [5]),
        .I1(\recon_buf_reg[2]_2 [5]),
        .I2(\recon_buf_reg[1]_1 [5]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [5]),
        .O(diff_r0_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h0F0055330FFF5533)) 
    diff_r0_carry_i_12
       (.I0(\recon_buf_reg[2]_2 [4]),
        .I1(\recon_buf_reg[0]_0 [4]),
        .I2(\recon_buf_reg[3]_3 [4]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [4]),
        .O(diff_r0_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry_i_13
       (.I0(\recon_buf_reg[3]_3 [3]),
        .I1(\recon_buf_reg[2]_2 [3]),
        .I2(\recon_buf_reg[0]_0 [3]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [3]),
        .O(diff_r0_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry_i_14
       (.I0(\recon_buf_reg[3]_3 [2]),
        .I1(\recon_buf_reg[2]_2 [2]),
        .I2(\recon_buf_reg[0]_0 [2]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [2]),
        .O(diff_r0_carry_i_14_n_0));
  LUT6 #(
    .INIT(64'h5500330F55FF330F)) 
    diff_r0_carry_i_15
       (.I0(\recon_buf_reg[3]_3 [1]),
        .I1(\recon_buf_reg[2]_2 [1]),
        .I2(\recon_buf_reg[0]_0 [1]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[1]_1 [1]),
        .O(diff_r0_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'h55330F0055330FFF)) 
    diff_r0_carry_i_16
       (.I0(\recon_buf_reg[3]_3 [0]),
        .I1(\recon_buf_reg[2]_2 [0]),
        .I2(\recon_buf_reg[1]_1 [0]),
        .I3(recon_rd_ptr[0]),
        .I4(recon_rd_ptr[1]),
        .I5(\recon_buf_reg[0]_0 [0]),
        .O(diff_r0_carry_i_16_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_2
       (.I0(data_head[6]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_10_n_0),
        .O(diff_r0_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_3
       (.I0(data_head[5]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_11_n_0),
        .O(diff_r0_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_4
       (.I0(data_head[4]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_12_n_0),
        .O(diff_r0_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_5
       (.I0(data_head[3]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_13_n_0),
        .O(diff_r0_carry_i_5_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_6
       (.I0(data_head[2]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_14_n_0),
        .O(diff_r0_carry_i_6_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_7
       (.I0(data_head[1]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_15_n_0),
        .O(diff_r0_carry_i_7_n_0));
  LUT3 #(
    .INIT(8'h59)) 
    diff_r0_carry_i_8
       (.I0(data_head[0]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(diff_r0_carry_i_16_n_0),
        .O(diff_r0_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h0F3355000F3355FF)) 
    diff_r0_carry_i_9
       (.I0(\recon_buf_reg[2]_2 [7]),
        .I1(\recon_buf_reg[1]_1 [7]),
        .I2(\recon_buf_reg[3]_3 [7]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [7]),
        .O(diff_r0_carry_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \diff_r[63]_i_1 
       (.I0(lorenzo_diff_valid),
        .I1(\diff_r[63]_i_2_n_0 ),
        .I2(diff_valid_r),
        .O(E));
  LUT6 #(
    .INIT(64'h0000FDFFFDFFFDFF)) 
    \diff_r[63]_i_2 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(quant_diff_valid),
        .I4(diff_valid_r_reg),
        .I5(quant_code_valid),
        .O(\diff_r[63]_i_2_n_0 ));
  FDRE \diff_r_reg[0] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[0]),
        .Q(Q[0]),
        .R(rst_n_0));
  FDRE \diff_r_reg[10] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[10]),
        .Q(Q[10]),
        .R(rst_n_0));
  FDRE \diff_r_reg[11] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[11]),
        .Q(Q[11]),
        .R(rst_n_0));
  FDRE \diff_r_reg[12] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[12]),
        .Q(Q[12]),
        .R(rst_n_0));
  FDRE \diff_r_reg[13] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[13]),
        .Q(Q[13]),
        .R(rst_n_0));
  FDRE \diff_r_reg[14] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[14]),
        .Q(Q[14]),
        .R(rst_n_0));
  FDRE \diff_r_reg[15] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[15]),
        .Q(Q[15]),
        .R(rst_n_0));
  FDRE \diff_r_reg[16] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[16]),
        .Q(Q[16]),
        .R(rst_n_0));
  FDRE \diff_r_reg[17] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[17]),
        .Q(Q[17]),
        .R(rst_n_0));
  FDRE \diff_r_reg[18] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[18]),
        .Q(Q[18]),
        .R(rst_n_0));
  FDRE \diff_r_reg[19] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[19]),
        .Q(Q[19]),
        .R(rst_n_0));
  FDRE \diff_r_reg[1] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[1]),
        .Q(Q[1]),
        .R(rst_n_0));
  FDRE \diff_r_reg[20] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[20]),
        .Q(Q[20]),
        .R(rst_n_0));
  FDRE \diff_r_reg[21] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[21]),
        .Q(Q[21]),
        .R(rst_n_0));
  FDRE \diff_r_reg[22] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[22]),
        .Q(Q[22]),
        .R(rst_n_0));
  FDRE \diff_r_reg[23] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[23]),
        .Q(Q[23]),
        .R(rst_n_0));
  FDRE \diff_r_reg[24] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[24]),
        .Q(Q[24]),
        .R(rst_n_0));
  FDRE \diff_r_reg[25] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[25]),
        .Q(Q[25]),
        .R(rst_n_0));
  FDRE \diff_r_reg[26] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[26]),
        .Q(Q[26]),
        .R(rst_n_0));
  FDRE \diff_r_reg[27] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[27]),
        .Q(Q[27]),
        .R(rst_n_0));
  FDRE \diff_r_reg[28] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[28]),
        .Q(Q[28]),
        .R(rst_n_0));
  FDRE \diff_r_reg[29] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[29]),
        .Q(Q[29]),
        .R(rst_n_0));
  FDRE \diff_r_reg[2] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[2]),
        .Q(Q[2]),
        .R(rst_n_0));
  FDRE \diff_r_reg[30] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[30]),
        .Q(Q[30]),
        .R(rst_n_0));
  FDRE \diff_r_reg[31] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[31]),
        .Q(Q[31]),
        .R(rst_n_0));
  FDRE \diff_r_reg[32] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[32]),
        .Q(Q[32]),
        .R(rst_n_0));
  FDRE \diff_r_reg[33] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[33]),
        .Q(Q[33]),
        .R(rst_n_0));
  FDRE \diff_r_reg[34] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[34]),
        .Q(Q[34]),
        .R(rst_n_0));
  FDRE \diff_r_reg[35] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[35]),
        .Q(Q[35]),
        .R(rst_n_0));
  FDRE \diff_r_reg[36] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[36]),
        .Q(Q[36]),
        .R(rst_n_0));
  FDRE \diff_r_reg[37] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[37]),
        .Q(Q[37]),
        .R(rst_n_0));
  FDRE \diff_r_reg[38] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[38]),
        .Q(Q[38]),
        .R(rst_n_0));
  FDRE \diff_r_reg[39] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[39]),
        .Q(Q[39]),
        .R(rst_n_0));
  FDRE \diff_r_reg[3] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[3]),
        .Q(Q[3]),
        .R(rst_n_0));
  FDRE \diff_r_reg[40] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[40]),
        .Q(Q[40]),
        .R(rst_n_0));
  FDRE \diff_r_reg[41] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[41]),
        .Q(Q[41]),
        .R(rst_n_0));
  FDRE \diff_r_reg[42] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[42]),
        .Q(Q[42]),
        .R(rst_n_0));
  FDRE \diff_r_reg[43] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[43]),
        .Q(Q[43]),
        .R(rst_n_0));
  FDRE \diff_r_reg[44] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[44]),
        .Q(Q[44]),
        .R(rst_n_0));
  FDRE \diff_r_reg[45] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[45]),
        .Q(Q[45]),
        .R(rst_n_0));
  FDRE \diff_r_reg[46] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[46]),
        .Q(Q[46]),
        .R(rst_n_0));
  FDRE \diff_r_reg[47] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[47]),
        .Q(Q[47]),
        .R(rst_n_0));
  FDRE \diff_r_reg[48] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[48]),
        .Q(Q[48]),
        .R(rst_n_0));
  FDRE \diff_r_reg[49] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[49]),
        .Q(Q[49]),
        .R(rst_n_0));
  FDRE \diff_r_reg[4] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[4]),
        .Q(Q[4]),
        .R(rst_n_0));
  FDRE \diff_r_reg[50] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[50]),
        .Q(Q[50]),
        .R(rst_n_0));
  FDRE \diff_r_reg[51] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[51]),
        .Q(Q[51]),
        .R(rst_n_0));
  FDRE \diff_r_reg[52] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[52]),
        .Q(Q[52]),
        .R(rst_n_0));
  FDRE \diff_r_reg[53] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[53]),
        .Q(Q[53]),
        .R(rst_n_0));
  FDRE \diff_r_reg[54] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[54]),
        .Q(Q[54]),
        .R(rst_n_0));
  FDRE \diff_r_reg[55] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[55]),
        .Q(Q[55]),
        .R(rst_n_0));
  FDRE \diff_r_reg[56] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[56]),
        .Q(Q[56]),
        .R(rst_n_0));
  FDRE \diff_r_reg[57] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[57]),
        .Q(Q[57]),
        .R(rst_n_0));
  FDRE \diff_r_reg[58] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[58]),
        .Q(Q[58]),
        .R(rst_n_0));
  FDRE \diff_r_reg[59] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[59]),
        .Q(Q[59]),
        .R(rst_n_0));
  FDRE \diff_r_reg[5] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[5]),
        .Q(Q[5]),
        .R(rst_n_0));
  FDRE \diff_r_reg[60] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[60]),
        .Q(Q[60]),
        .R(rst_n_0));
  FDRE \diff_r_reg[61] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[61]),
        .Q(Q[61]),
        .R(rst_n_0));
  FDRE \diff_r_reg[62] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[62]),
        .Q(Q[62]),
        .R(rst_n_0));
  FDRE \diff_r_reg[63] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[63]),
        .Q(Q[63]),
        .R(rst_n_0));
  FDRE \diff_r_reg[6] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[6]),
        .Q(Q[6]),
        .R(rst_n_0));
  FDRE \diff_r_reg[7] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[7]),
        .Q(Q[7]),
        .R(rst_n_0));
  FDRE \diff_r_reg[8] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[8]),
        .Q(Q[8]),
        .R(rst_n_0));
  FDRE \diff_r_reg[9] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(diff_r0[9]),
        .Q(Q[9]),
        .R(rst_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    diff_valid_r_i_1
       (.I0(lorenzo_diff_valid),
        .I1(\diff_r[63]_i_2_n_0 ),
        .I2(diff_valid_r),
        .O(o_valid_r_reg_0));
  FDRE \first_buf_reg[0] 
       (.C(clk),
        .CE(first_buf6_out),
        .D(s_axis_tdata[64]),
        .Q(\first_buf_reg_n_0_[0] ),
        .R(rst_n_0));
  FDRE \first_buf_reg[1] 
       (.C(clk),
        .CE(first_buf4_out),
        .D(s_axis_tdata[64]),
        .Q(\first_buf_reg_n_0_[1] ),
        .R(rst_n_0));
  FDRE \first_buf_reg[2] 
       (.C(clk),
        .CE(first_buf2_out),
        .D(s_axis_tdata[64]),
        .Q(\first_buf_reg_n_0_[2] ),
        .R(rst_n_0));
  FDRE \first_buf_reg[3] 
       (.C(clk),
        .CE(first_buf),
        .D(s_axis_tdata[64]),
        .Q(\first_buf_reg_n_0_[3] ),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT4 #(
    .INIT(16'hBAAA)) 
    o_valid_r_i_1
       (.I0(p_0_in[0]),
        .I1(\diff_r[63]_i_2_n_0 ),
        .I2(diff_valid_r),
        .I3(lorenzo_diff_valid),
        .O(o_valid_r_i_1_n_0));
  FDRE o_valid_r_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_valid_r_i_1_n_0),
        .Q(lorenzo_diff_valid),
        .R(rst_n_0));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[0]_i_1 
       (.I0(\recon_buf_reg[0]_0 [0]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [0]),
        .I4(\recon_buf_reg[2]_2 [0]),
        .I5(\recon_buf_reg[3]_3 [0]),
        .O(recon_head[0]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[10]_i_1 
       (.I0(\recon_buf_reg[1]_1 [10]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [10]),
        .I4(\recon_buf_reg[2]_2 [10]),
        .I5(\recon_buf_reg[3]_3 [10]),
        .O(recon_head[10]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[11]_i_1 
       (.I0(\recon_buf_reg[1]_1 [11]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [11]),
        .I4(\recon_buf_reg[2]_2 [11]),
        .I5(\recon_buf_reg[3]_3 [11]),
        .O(recon_head[11]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[12]_i_1 
       (.I0(\recon_buf_reg[1]_1 [12]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [12]),
        .I4(\recon_buf_reg[0]_0 [12]),
        .I5(\recon_buf_reg[2]_2 [12]),
        .O(recon_head[12]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[13]_i_1 
       (.I0(\recon_buf_reg[0]_0 [13]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [13]),
        .I4(\recon_buf_reg[2]_2 [13]),
        .I5(\recon_buf_reg[3]_3 [13]),
        .O(recon_head[13]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[14]_i_1 
       (.I0(\recon_buf_reg[1]_1 [14]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [14]),
        .I4(\recon_buf_reg[2]_2 [14]),
        .I5(\recon_buf_reg[3]_3 [14]),
        .O(recon_head[14]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[15]_i_1 
       (.I0(\recon_buf_reg[0]_0 [15]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [15]),
        .I4(\recon_buf_reg[1]_1 [15]),
        .I5(\recon_buf_reg[2]_2 [15]),
        .O(recon_head[15]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[16]_i_1 
       (.I0(\recon_buf_reg[0]_0 [16]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [16]),
        .I4(\recon_buf_reg[2]_2 [16]),
        .I5(\recon_buf_reg[3]_3 [16]),
        .O(recon_head[16]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[17]_i_1 
       (.I0(\recon_buf_reg[1]_1 [17]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [17]),
        .I4(\recon_buf_reg[2]_2 [17]),
        .I5(\recon_buf_reg[3]_3 [17]),
        .O(recon_head[17]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[18]_i_1 
       (.I0(\recon_buf_reg[1]_1 [18]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [18]),
        .I4(\recon_buf_reg[2]_2 [18]),
        .I5(\recon_buf_reg[3]_3 [18]),
        .O(recon_head[18]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[19]_i_1 
       (.I0(\recon_buf_reg[1]_1 [19]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [19]),
        .I4(\recon_buf_reg[2]_2 [19]),
        .I5(\recon_buf_reg[3]_3 [19]),
        .O(recon_head[19]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[1]_i_1 
       (.I0(\recon_buf_reg[1]_1 [1]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [1]),
        .I4(\recon_buf_reg[2]_2 [1]),
        .I5(\recon_buf_reg[3]_3 [1]),
        .O(recon_head[1]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[20]_i_1 
       (.I0(\recon_buf_reg[1]_1 [20]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [20]),
        .I4(\recon_buf_reg[0]_0 [20]),
        .I5(\recon_buf_reg[2]_2 [20]),
        .O(recon_head[20]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[21]_i_1 
       (.I0(\recon_buf_reg[0]_0 [21]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [21]),
        .I4(\recon_buf_reg[2]_2 [21]),
        .I5(\recon_buf_reg[3]_3 [21]),
        .O(recon_head[21]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[22]_i_1 
       (.I0(\recon_buf_reg[1]_1 [22]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [22]),
        .I4(\recon_buf_reg[2]_2 [22]),
        .I5(\recon_buf_reg[3]_3 [22]),
        .O(recon_head[22]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[23]_i_1 
       (.I0(\recon_buf_reg[0]_0 [23]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [23]),
        .I4(\recon_buf_reg[1]_1 [23]),
        .I5(\recon_buf_reg[2]_2 [23]),
        .O(recon_head[23]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[24]_i_1 
       (.I0(\recon_buf_reg[0]_0 [24]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [24]),
        .I4(\recon_buf_reg[2]_2 [24]),
        .I5(\recon_buf_reg[3]_3 [24]),
        .O(recon_head[24]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[25]_i_1 
       (.I0(\recon_buf_reg[1]_1 [25]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [25]),
        .I4(\recon_buf_reg[2]_2 [25]),
        .I5(\recon_buf_reg[3]_3 [25]),
        .O(recon_head[25]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[26]_i_1 
       (.I0(\recon_buf_reg[1]_1 [26]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [26]),
        .I4(\recon_buf_reg[2]_2 [26]),
        .I5(\recon_buf_reg[3]_3 [26]),
        .O(recon_head[26]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[27]_i_1 
       (.I0(\recon_buf_reg[1]_1 [27]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [27]),
        .I4(\recon_buf_reg[2]_2 [27]),
        .I5(\recon_buf_reg[3]_3 [27]),
        .O(recon_head[27]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[28]_i_1 
       (.I0(\recon_buf_reg[1]_1 [28]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [28]),
        .I4(\recon_buf_reg[0]_0 [28]),
        .I5(\recon_buf_reg[2]_2 [28]),
        .O(recon_head[28]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[29]_i_1 
       (.I0(\recon_buf_reg[0]_0 [29]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [29]),
        .I4(\recon_buf_reg[2]_2 [29]),
        .I5(\recon_buf_reg[3]_3 [29]),
        .O(recon_head[29]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[2]_i_1 
       (.I0(\recon_buf_reg[1]_1 [2]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [2]),
        .I4(\recon_buf_reg[2]_2 [2]),
        .I5(\recon_buf_reg[3]_3 [2]),
        .O(recon_head[2]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[30]_i_1 
       (.I0(\recon_buf_reg[1]_1 [30]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [30]),
        .I4(\recon_buf_reg[2]_2 [30]),
        .I5(\recon_buf_reg[3]_3 [30]),
        .O(recon_head[30]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[31]_i_1 
       (.I0(\recon_buf_reg[0]_0 [31]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [31]),
        .I4(\recon_buf_reg[1]_1 [31]),
        .I5(\recon_buf_reg[2]_2 [31]),
        .O(recon_head[31]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[32]_i_1 
       (.I0(\recon_buf_reg[0]_0 [32]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [32]),
        .I4(\recon_buf_reg[2]_2 [32]),
        .I5(\recon_buf_reg[3]_3 [32]),
        .O(recon_head[32]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[33]_i_1 
       (.I0(\recon_buf_reg[1]_1 [33]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [33]),
        .I4(\recon_buf_reg[2]_2 [33]),
        .I5(\recon_buf_reg[3]_3 [33]),
        .O(recon_head[33]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[34]_i_1 
       (.I0(\recon_buf_reg[1]_1 [34]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [34]),
        .I4(\recon_buf_reg[2]_2 [34]),
        .I5(\recon_buf_reg[3]_3 [34]),
        .O(recon_head[34]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[35]_i_1 
       (.I0(\recon_buf_reg[1]_1 [35]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [35]),
        .I4(\recon_buf_reg[2]_2 [35]),
        .I5(\recon_buf_reg[3]_3 [35]),
        .O(recon_head[35]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[36]_i_1 
       (.I0(\recon_buf_reg[1]_1 [36]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [36]),
        .I4(\recon_buf_reg[0]_0 [36]),
        .I5(\recon_buf_reg[2]_2 [36]),
        .O(recon_head[36]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[37]_i_1 
       (.I0(\recon_buf_reg[0]_0 [37]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [37]),
        .I4(\recon_buf_reg[2]_2 [37]),
        .I5(\recon_buf_reg[3]_3 [37]),
        .O(recon_head[37]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[38]_i_1 
       (.I0(\recon_buf_reg[1]_1 [38]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [38]),
        .I4(\recon_buf_reg[2]_2 [38]),
        .I5(\recon_buf_reg[3]_3 [38]),
        .O(recon_head[38]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[39]_i_1 
       (.I0(\recon_buf_reg[0]_0 [39]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [39]),
        .I4(\recon_buf_reg[1]_1 [39]),
        .I5(\recon_buf_reg[2]_2 [39]),
        .O(recon_head[39]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[3]_i_1 
       (.I0(\recon_buf_reg[1]_1 [3]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [3]),
        .I4(\recon_buf_reg[2]_2 [3]),
        .I5(\recon_buf_reg[3]_3 [3]),
        .O(recon_head[3]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[40]_i_1 
       (.I0(\recon_buf_reg[0]_0 [40]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [40]),
        .I4(\recon_buf_reg[2]_2 [40]),
        .I5(\recon_buf_reg[3]_3 [40]),
        .O(recon_head[40]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[41]_i_1 
       (.I0(\recon_buf_reg[1]_1 [41]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [41]),
        .I4(\recon_buf_reg[2]_2 [41]),
        .I5(\recon_buf_reg[3]_3 [41]),
        .O(recon_head[41]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[42]_i_1 
       (.I0(\recon_buf_reg[1]_1 [42]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [42]),
        .I4(\recon_buf_reg[2]_2 [42]),
        .I5(\recon_buf_reg[3]_3 [42]),
        .O(recon_head[42]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[43]_i_1 
       (.I0(\recon_buf_reg[1]_1 [43]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [43]),
        .I4(\recon_buf_reg[2]_2 [43]),
        .I5(\recon_buf_reg[3]_3 [43]),
        .O(recon_head[43]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[44]_i_1 
       (.I0(\recon_buf_reg[1]_1 [44]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [44]),
        .I4(\recon_buf_reg[0]_0 [44]),
        .I5(\recon_buf_reg[2]_2 [44]),
        .O(recon_head[44]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[45]_i_1 
       (.I0(\recon_buf_reg[0]_0 [45]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [45]),
        .I4(\recon_buf_reg[2]_2 [45]),
        .I5(\recon_buf_reg[3]_3 [45]),
        .O(recon_head[45]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[46]_i_1 
       (.I0(\recon_buf_reg[1]_1 [46]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [46]),
        .I4(\recon_buf_reg[2]_2 [46]),
        .I5(\recon_buf_reg[3]_3 [46]),
        .O(recon_head[46]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[47]_i_1 
       (.I0(\recon_buf_reg[0]_0 [47]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [47]),
        .I4(\recon_buf_reg[1]_1 [47]),
        .I5(\recon_buf_reg[2]_2 [47]),
        .O(recon_head[47]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[48]_i_1 
       (.I0(\recon_buf_reg[0]_0 [48]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [48]),
        .I4(\recon_buf_reg[2]_2 [48]),
        .I5(\recon_buf_reg[3]_3 [48]),
        .O(recon_head[48]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[49]_i_1 
       (.I0(\recon_buf_reg[1]_1 [49]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [49]),
        .I4(\recon_buf_reg[2]_2 [49]),
        .I5(\recon_buf_reg[3]_3 [49]),
        .O(recon_head[49]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[4]_i_1 
       (.I0(\recon_buf_reg[1]_1 [4]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [4]),
        .I4(\recon_buf_reg[0]_0 [4]),
        .I5(\recon_buf_reg[2]_2 [4]),
        .O(recon_head[4]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[50]_i_1 
       (.I0(\recon_buf_reg[1]_1 [50]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [50]),
        .I4(\recon_buf_reg[2]_2 [50]),
        .I5(\recon_buf_reg[3]_3 [50]),
        .O(recon_head[50]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[51]_i_1 
       (.I0(\recon_buf_reg[1]_1 [51]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [51]),
        .I4(\recon_buf_reg[2]_2 [51]),
        .I5(\recon_buf_reg[3]_3 [51]),
        .O(recon_head[51]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[52]_i_1 
       (.I0(\recon_buf_reg[1]_1 [52]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [52]),
        .I4(\recon_buf_reg[0]_0 [52]),
        .I5(\recon_buf_reg[2]_2 [52]),
        .O(recon_head[52]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[53]_i_1 
       (.I0(\recon_buf_reg[0]_0 [53]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [53]),
        .I4(\recon_buf_reg[2]_2 [53]),
        .I5(\recon_buf_reg[3]_3 [53]),
        .O(recon_head[53]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[54]_i_1 
       (.I0(\recon_buf_reg[1]_1 [54]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [54]),
        .I4(\recon_buf_reg[2]_2 [54]),
        .I5(\recon_buf_reg[3]_3 [54]),
        .O(recon_head[54]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[55]_i_1 
       (.I0(\recon_buf_reg[0]_0 [55]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [55]),
        .I4(\recon_buf_reg[1]_1 [55]),
        .I5(\recon_buf_reg[2]_2 [55]),
        .O(recon_head[55]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[56]_i_1 
       (.I0(\recon_buf_reg[0]_0 [56]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [56]),
        .I4(\recon_buf_reg[2]_2 [56]),
        .I5(\recon_buf_reg[3]_3 [56]),
        .O(recon_head[56]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[57]_i_1 
       (.I0(\recon_buf_reg[1]_1 [57]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [57]),
        .I4(\recon_buf_reg[2]_2 [57]),
        .I5(\recon_buf_reg[3]_3 [57]),
        .O(recon_head[57]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[58]_i_1 
       (.I0(\recon_buf_reg[1]_1 [58]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [58]),
        .I4(\recon_buf_reg[2]_2 [58]),
        .I5(\recon_buf_reg[3]_3 [58]),
        .O(recon_head[58]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[59]_i_1 
       (.I0(\recon_buf_reg[1]_1 [59]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [59]),
        .I4(\recon_buf_reg[2]_2 [59]),
        .I5(\recon_buf_reg[3]_3 [59]),
        .O(recon_head[59]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[5]_i_1 
       (.I0(\recon_buf_reg[0]_0 [5]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [5]),
        .I4(\recon_buf_reg[2]_2 [5]),
        .I5(\recon_buf_reg[3]_3 [5]),
        .O(recon_head[5]));
  LUT6 #(
    .INIT(64'hFB3BF838CB0BC808)) 
    \pred_r[60]_i_1 
       (.I0(\recon_buf_reg[1]_1 [60]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [60]),
        .I4(\recon_buf_reg[0]_0 [60]),
        .I5(\recon_buf_reg[2]_2 [60]),
        .O(recon_head[60]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[61]_i_1 
       (.I0(\recon_buf_reg[0]_0 [61]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [61]),
        .I4(\recon_buf_reg[2]_2 [61]),
        .I5(\recon_buf_reg[3]_3 [61]),
        .O(recon_head[61]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[62]_i_1 
       (.I0(\recon_buf_reg[1]_1 [62]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [62]),
        .I4(\recon_buf_reg[2]_2 [62]),
        .I5(\recon_buf_reg[3]_3 [62]),
        .O(recon_head[62]));
  LUT3 #(
    .INIT(8'h1F)) 
    \pred_r[63]_i_1 
       (.I0(\data_rd_ptr[1]_i_4_n_0 ),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .I2(rst_n),
        .O(\pred_r[63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0CCAAFFF0CCAA00)) 
    \pred_r[63]_i_2 
       (.I0(\recon_buf_reg[2]_2 [63]),
        .I1(\recon_buf_reg[1]_1 [63]),
        .I2(\recon_buf_reg[3]_3 [63]),
        .I3(recon_rd_ptr[1]),
        .I4(recon_rd_ptr[0]),
        .I5(\recon_buf_reg[0]_0 [63]),
        .O(recon_head[63]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[6]_i_1 
       (.I0(\recon_buf_reg[1]_1 [6]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [6]),
        .I4(\recon_buf_reg[2]_2 [6]),
        .I5(\recon_buf_reg[3]_3 [6]),
        .O(recon_head[6]));
  LUT6 #(
    .INIT(64'hFE3EF232CE0EC202)) 
    \pred_r[7]_i_1 
       (.I0(\recon_buf_reg[0]_0 [7]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[3]_3 [7]),
        .I4(\recon_buf_reg[1]_1 [7]),
        .I5(\recon_buf_reg[2]_2 [7]),
        .O(recon_head[7]));
  LUT6 #(
    .INIT(64'hFECEF2C23E0E3202)) 
    \pred_r[8]_i_1 
       (.I0(\recon_buf_reg[0]_0 [8]),
        .I1(recon_rd_ptr[1]),
        .I2(recon_rd_ptr[0]),
        .I3(\recon_buf_reg[1]_1 [8]),
        .I4(\recon_buf_reg[2]_2 [8]),
        .I5(\recon_buf_reg[3]_3 [8]),
        .O(recon_head[8]));
  LUT6 #(
    .INIT(64'hFBF8CBC83B380B08)) 
    \pred_r[9]_i_1 
       (.I0(\recon_buf_reg[1]_1 [9]),
        .I1(recon_rd_ptr[0]),
        .I2(recon_rd_ptr[1]),
        .I3(\recon_buf_reg[0]_0 [9]),
        .I4(\recon_buf_reg[2]_2 [9]),
        .I5(\recon_buf_reg[3]_3 [9]),
        .O(recon_head[9]));
  FDRE \pred_r_reg[0] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[0]),
        .Q(\pred_r_reg[63]_0 [0]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[10] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[10]),
        .Q(\pred_r_reg[63]_0 [10]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[11] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[11]),
        .Q(\pred_r_reg[63]_0 [11]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[12] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[12]),
        .Q(\pred_r_reg[63]_0 [12]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[13] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[13]),
        .Q(\pred_r_reg[63]_0 [13]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[14] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[14]),
        .Q(\pred_r_reg[63]_0 [14]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[15] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[15]),
        .Q(\pred_r_reg[63]_0 [15]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[16] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[16]),
        .Q(\pred_r_reg[63]_0 [16]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[17] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[17]),
        .Q(\pred_r_reg[63]_0 [17]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[18] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[18]),
        .Q(\pred_r_reg[63]_0 [18]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[19] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[19]),
        .Q(\pred_r_reg[63]_0 [19]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[1] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[1]),
        .Q(\pred_r_reg[63]_0 [1]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[20] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[20]),
        .Q(\pred_r_reg[63]_0 [20]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[21] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[21]),
        .Q(\pred_r_reg[63]_0 [21]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[22] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[22]),
        .Q(\pred_r_reg[63]_0 [22]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[23] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[23]),
        .Q(\pred_r_reg[63]_0 [23]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[24] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[24]),
        .Q(\pred_r_reg[63]_0 [24]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[25] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[25]),
        .Q(\pred_r_reg[63]_0 [25]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[26] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[26]),
        .Q(\pred_r_reg[63]_0 [26]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[27] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[27]),
        .Q(\pred_r_reg[63]_0 [27]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[28] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[28]),
        .Q(\pred_r_reg[63]_0 [28]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[29] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[29]),
        .Q(\pred_r_reg[63]_0 [29]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[2] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[2]),
        .Q(\pred_r_reg[63]_0 [2]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[30] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[30]),
        .Q(\pred_r_reg[63]_0 [30]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[31] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[31]),
        .Q(\pred_r_reg[63]_0 [31]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[32] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[32]),
        .Q(\pred_r_reg[63]_0 [32]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[33] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[33]),
        .Q(\pred_r_reg[63]_0 [33]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[34] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[34]),
        .Q(\pred_r_reg[63]_0 [34]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[35] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[35]),
        .Q(\pred_r_reg[63]_0 [35]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[36] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[36]),
        .Q(\pred_r_reg[63]_0 [36]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[37] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[37]),
        .Q(\pred_r_reg[63]_0 [37]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[38] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[38]),
        .Q(\pred_r_reg[63]_0 [38]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[39] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[39]),
        .Q(\pred_r_reg[63]_0 [39]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[3] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[3]),
        .Q(\pred_r_reg[63]_0 [3]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[40] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[40]),
        .Q(\pred_r_reg[63]_0 [40]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[41] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[41]),
        .Q(\pred_r_reg[63]_0 [41]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[42] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[42]),
        .Q(\pred_r_reg[63]_0 [42]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[43] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[43]),
        .Q(\pred_r_reg[63]_0 [43]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[44] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[44]),
        .Q(\pred_r_reg[63]_0 [44]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[45] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[45]),
        .Q(\pred_r_reg[63]_0 [45]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[46] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[46]),
        .Q(\pred_r_reg[63]_0 [46]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[47] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[47]),
        .Q(\pred_r_reg[63]_0 [47]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[48] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[48]),
        .Q(\pred_r_reg[63]_0 [48]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[49] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[49]),
        .Q(\pred_r_reg[63]_0 [49]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[4] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[4]),
        .Q(\pred_r_reg[63]_0 [4]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[50] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[50]),
        .Q(\pred_r_reg[63]_0 [50]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[51] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[51]),
        .Q(\pred_r_reg[63]_0 [51]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[52] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[52]),
        .Q(\pred_r_reg[63]_0 [52]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[53] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[53]),
        .Q(\pred_r_reg[63]_0 [53]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[54] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[54]),
        .Q(\pred_r_reg[63]_0 [54]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[55] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[55]),
        .Q(\pred_r_reg[63]_0 [55]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[56] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[56]),
        .Q(\pred_r_reg[63]_0 [56]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[57] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[57]),
        .Q(\pred_r_reg[63]_0 [57]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[58] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[58]),
        .Q(\pred_r_reg[63]_0 [58]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[59] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[59]),
        .Q(\pred_r_reg[63]_0 [59]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[5] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[5]),
        .Q(\pred_r_reg[63]_0 [5]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[60] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[60]),
        .Q(\pred_r_reg[63]_0 [60]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[61] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[61]),
        .Q(\pred_r_reg[63]_0 [61]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[62] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[62]),
        .Q(\pred_r_reg[63]_0 [62]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[63] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[63]),
        .Q(\pred_r_reg[63]_0 [63]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[6] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[6]),
        .Q(\pred_r_reg[63]_0 [6]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[7] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[7]),
        .Q(\pred_r_reg[63]_0 [7]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[8] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[8]),
        .Q(\pred_r_reg[63]_0 [8]),
        .R(\pred_r[63]_i_1_n_0 ));
  FDRE \pred_r_reg[9] 
       (.C(clk),
        .CE(p_0_in[0]),
        .D(recon_head[9]),
        .Q(\pred_r_reg[63]_0 [9]),
        .R(\pred_r[63]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT5 #(
    .INIT(32'hABAAAAAA)) 
    quant_valid_r_i_1
       (.I0(quant_valid_r_reg),
        .I1(recon_buf_count[1]),
        .I2(recon_buf_count[0]),
        .I3(recon_buf_count[2]),
        .I4(quant_diff_valid),
        .O(\recon_buf_count_reg[1]_0 ));
  LUT6 #(
    .INIT(64'h000000000000FD00)) 
    \recon_buf[0][63]_i_1 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(quant_diff_valid),
        .I4(recon_wr_ptr[1]),
        .I5(recon_wr_ptr[0]),
        .O(\recon_buf[0][63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440444400000000)) 
    \recon_buf[1][63]_i_1 
       (.I0(recon_wr_ptr[1]),
        .I1(quant_diff_valid),
        .I2(recon_buf_count[1]),
        .I3(recon_buf_count[0]),
        .I4(recon_buf_count[2]),
        .I5(recon_wr_ptr[0]),
        .O(\recon_buf[1][63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FD000000)) 
    \recon_buf[2][63]_i_1 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(quant_diff_valid),
        .I4(recon_wr_ptr[1]),
        .I5(recon_wr_ptr[0]),
        .O(\recon_buf[2][63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8880888800000000)) 
    \recon_buf[3][63]_i_1 
       (.I0(recon_wr_ptr[1]),
        .I1(quant_diff_valid),
        .I2(recon_buf_count[1]),
        .I3(recon_buf_count[0]),
        .I4(recon_buf_count[2]),
        .I5(recon_wr_ptr[0]),
        .O(recon_buf));
  LUT1 #(
    .INIT(2'h1)) 
    \recon_buf_count[0]_i_1 
       (.I0(recon_buf_count[0]),
        .O(\recon_buf_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h3CCB)) 
    \recon_buf_count[1]_i_1 
       (.I0(recon_buf_count[2]),
        .I1(quant_diff_valid),
        .I2(recon_buf_count[0]),
        .I3(recon_buf_count[1]),
        .O(\recon_buf_count[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h02FFFD00FD00FD00)) 
    \recon_buf_count[2]_i_1 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(quant_diff_valid),
        .I4(\data_rd_ptr[1]_i_3_n_0 ),
        .I5(p_0_in[0]),
        .O(\recon_buf_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h68A9)) 
    \recon_buf_count[2]_i_2 
       (.I0(recon_buf_count[2]),
        .I1(recon_buf_count[0]),
        .I2(recon_buf_count[1]),
        .I3(quant_diff_valid),
        .O(\recon_buf_count[2]_i_2_n_0 ));
  FDRE \recon_buf_count_reg[0] 
       (.C(clk),
        .CE(\recon_buf_count[2]_i_1_n_0 ),
        .D(\recon_buf_count[0]_i_1_n_0 ),
        .Q(recon_buf_count[0]),
        .R(rst_n_0));
  FDRE \recon_buf_count_reg[1] 
       (.C(clk),
        .CE(\recon_buf_count[2]_i_1_n_0 ),
        .D(\recon_buf_count[1]_i_1_n_0 ),
        .Q(recon_buf_count[1]),
        .R(rst_n_0));
  FDRE \recon_buf_count_reg[2] 
       (.C(clk),
        .CE(\recon_buf_count[2]_i_1_n_0 ),
        .D(\recon_buf_count[2]_i_2_n_0 ),
        .Q(recon_buf_count[2]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][0] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[0]),
        .Q(\recon_buf_reg[0]_0 [0]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][10] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[10]),
        .Q(\recon_buf_reg[0]_0 [10]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][11] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[11]),
        .Q(\recon_buf_reg[0]_0 [11]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][12] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[12]),
        .Q(\recon_buf_reg[0]_0 [12]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][13] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[13]),
        .Q(\recon_buf_reg[0]_0 [13]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][14] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[14]),
        .Q(\recon_buf_reg[0]_0 [14]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][15] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[15]),
        .Q(\recon_buf_reg[0]_0 [15]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][16] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[16]),
        .Q(\recon_buf_reg[0]_0 [16]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][17] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[17]),
        .Q(\recon_buf_reg[0]_0 [17]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][18] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[18]),
        .Q(\recon_buf_reg[0]_0 [18]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][19] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[19]),
        .Q(\recon_buf_reg[0]_0 [19]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][1] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[1]),
        .Q(\recon_buf_reg[0]_0 [1]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][20] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[20]),
        .Q(\recon_buf_reg[0]_0 [20]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][21] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[21]),
        .Q(\recon_buf_reg[0]_0 [21]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][22] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[22]),
        .Q(\recon_buf_reg[0]_0 [22]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][23] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[23]),
        .Q(\recon_buf_reg[0]_0 [23]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][24] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[24]),
        .Q(\recon_buf_reg[0]_0 [24]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][25] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[25]),
        .Q(\recon_buf_reg[0]_0 [25]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][26] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[26]),
        .Q(\recon_buf_reg[0]_0 [26]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][27] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[27]),
        .Q(\recon_buf_reg[0]_0 [27]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][28] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[28]),
        .Q(\recon_buf_reg[0]_0 [28]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][29] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[29]),
        .Q(\recon_buf_reg[0]_0 [29]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][2] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[2]),
        .Q(\recon_buf_reg[0]_0 [2]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][30] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[30]),
        .Q(\recon_buf_reg[0]_0 [30]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][31] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[31]),
        .Q(\recon_buf_reg[0]_0 [31]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][32] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[32]),
        .Q(\recon_buf_reg[0]_0 [32]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][33] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[33]),
        .Q(\recon_buf_reg[0]_0 [33]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][34] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[34]),
        .Q(\recon_buf_reg[0]_0 [34]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][35] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[35]),
        .Q(\recon_buf_reg[0]_0 [35]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][36] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[36]),
        .Q(\recon_buf_reg[0]_0 [36]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][37] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[37]),
        .Q(\recon_buf_reg[0]_0 [37]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][38] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[38]),
        .Q(\recon_buf_reg[0]_0 [38]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][39] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[39]),
        .Q(\recon_buf_reg[0]_0 [39]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][3] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[3]),
        .Q(\recon_buf_reg[0]_0 [3]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][40] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[40]),
        .Q(\recon_buf_reg[0]_0 [40]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][41] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[41]),
        .Q(\recon_buf_reg[0]_0 [41]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][42] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[42]),
        .Q(\recon_buf_reg[0]_0 [42]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][43] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[43]),
        .Q(\recon_buf_reg[0]_0 [43]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][44] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[44]),
        .Q(\recon_buf_reg[0]_0 [44]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][45] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[45]),
        .Q(\recon_buf_reg[0]_0 [45]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][46] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[46]),
        .Q(\recon_buf_reg[0]_0 [46]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][47] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[47]),
        .Q(\recon_buf_reg[0]_0 [47]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][48] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[48]),
        .Q(\recon_buf_reg[0]_0 [48]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][49] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[49]),
        .Q(\recon_buf_reg[0]_0 [49]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][4] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[4]),
        .Q(\recon_buf_reg[0]_0 [4]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][50] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[50]),
        .Q(\recon_buf_reg[0]_0 [50]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][51] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[51]),
        .Q(\recon_buf_reg[0]_0 [51]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][52] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[52]),
        .Q(\recon_buf_reg[0]_0 [52]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][53] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[53]),
        .Q(\recon_buf_reg[0]_0 [53]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][54] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[54]),
        .Q(\recon_buf_reg[0]_0 [54]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][55] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[55]),
        .Q(\recon_buf_reg[0]_0 [55]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][56] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[56]),
        .Q(\recon_buf_reg[0]_0 [56]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][57] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[57]),
        .Q(\recon_buf_reg[0]_0 [57]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][58] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[58]),
        .Q(\recon_buf_reg[0]_0 [58]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][59] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[59]),
        .Q(\recon_buf_reg[0]_0 [59]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][5] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[5]),
        .Q(\recon_buf_reg[0]_0 [5]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][60] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[60]),
        .Q(\recon_buf_reg[0]_0 [60]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][61] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[61]),
        .Q(\recon_buf_reg[0]_0 [61]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][62] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[62]),
        .Q(\recon_buf_reg[0]_0 [62]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][63] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[63]),
        .Q(\recon_buf_reg[0]_0 [63]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][6] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[6]),
        .Q(\recon_buf_reg[0]_0 [6]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][7] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[7]),
        .Q(\recon_buf_reg[0]_0 [7]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][8] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[8]),
        .Q(\recon_buf_reg[0]_0 [8]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[0][9] 
       (.C(clk),
        .CE(\recon_buf[0][63]_i_1_n_0 ),
        .D(D[9]),
        .Q(\recon_buf_reg[0]_0 [9]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][0] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[0]),
        .Q(\recon_buf_reg[1]_1 [0]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][10] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[10]),
        .Q(\recon_buf_reg[1]_1 [10]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][11] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[11]),
        .Q(\recon_buf_reg[1]_1 [11]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][12] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[12]),
        .Q(\recon_buf_reg[1]_1 [12]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][13] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[13]),
        .Q(\recon_buf_reg[1]_1 [13]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][14] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[14]),
        .Q(\recon_buf_reg[1]_1 [14]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][15] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[15]),
        .Q(\recon_buf_reg[1]_1 [15]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][16] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[16]),
        .Q(\recon_buf_reg[1]_1 [16]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][17] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[17]),
        .Q(\recon_buf_reg[1]_1 [17]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][18] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[18]),
        .Q(\recon_buf_reg[1]_1 [18]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][19] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[19]),
        .Q(\recon_buf_reg[1]_1 [19]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][1] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[1]),
        .Q(\recon_buf_reg[1]_1 [1]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][20] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[20]),
        .Q(\recon_buf_reg[1]_1 [20]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][21] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[21]),
        .Q(\recon_buf_reg[1]_1 [21]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][22] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[22]),
        .Q(\recon_buf_reg[1]_1 [22]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][23] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[23]),
        .Q(\recon_buf_reg[1]_1 [23]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][24] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[24]),
        .Q(\recon_buf_reg[1]_1 [24]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][25] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[25]),
        .Q(\recon_buf_reg[1]_1 [25]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][26] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[26]),
        .Q(\recon_buf_reg[1]_1 [26]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][27] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[27]),
        .Q(\recon_buf_reg[1]_1 [27]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][28] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[28]),
        .Q(\recon_buf_reg[1]_1 [28]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][29] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[29]),
        .Q(\recon_buf_reg[1]_1 [29]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][2] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[2]),
        .Q(\recon_buf_reg[1]_1 [2]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][30] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[30]),
        .Q(\recon_buf_reg[1]_1 [30]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][31] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[31]),
        .Q(\recon_buf_reg[1]_1 [31]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][32] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[32]),
        .Q(\recon_buf_reg[1]_1 [32]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][33] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[33]),
        .Q(\recon_buf_reg[1]_1 [33]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][34] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[34]),
        .Q(\recon_buf_reg[1]_1 [34]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][35] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[35]),
        .Q(\recon_buf_reg[1]_1 [35]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][36] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[36]),
        .Q(\recon_buf_reg[1]_1 [36]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][37] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[37]),
        .Q(\recon_buf_reg[1]_1 [37]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][38] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[38]),
        .Q(\recon_buf_reg[1]_1 [38]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][39] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[39]),
        .Q(\recon_buf_reg[1]_1 [39]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][3] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[3]),
        .Q(\recon_buf_reg[1]_1 [3]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][40] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[40]),
        .Q(\recon_buf_reg[1]_1 [40]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][41] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[41]),
        .Q(\recon_buf_reg[1]_1 [41]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][42] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[42]),
        .Q(\recon_buf_reg[1]_1 [42]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][43] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[43]),
        .Q(\recon_buf_reg[1]_1 [43]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][44] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[44]),
        .Q(\recon_buf_reg[1]_1 [44]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][45] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[45]),
        .Q(\recon_buf_reg[1]_1 [45]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][46] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[46]),
        .Q(\recon_buf_reg[1]_1 [46]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][47] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[47]),
        .Q(\recon_buf_reg[1]_1 [47]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][48] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[48]),
        .Q(\recon_buf_reg[1]_1 [48]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][49] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[49]),
        .Q(\recon_buf_reg[1]_1 [49]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][4] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[4]),
        .Q(\recon_buf_reg[1]_1 [4]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][50] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[50]),
        .Q(\recon_buf_reg[1]_1 [50]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][51] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[51]),
        .Q(\recon_buf_reg[1]_1 [51]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][52] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[52]),
        .Q(\recon_buf_reg[1]_1 [52]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][53] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[53]),
        .Q(\recon_buf_reg[1]_1 [53]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][54] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[54]),
        .Q(\recon_buf_reg[1]_1 [54]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][55] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[55]),
        .Q(\recon_buf_reg[1]_1 [55]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][56] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[56]),
        .Q(\recon_buf_reg[1]_1 [56]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][57] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[57]),
        .Q(\recon_buf_reg[1]_1 [57]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][58] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[58]),
        .Q(\recon_buf_reg[1]_1 [58]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][59] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[59]),
        .Q(\recon_buf_reg[1]_1 [59]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][5] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[5]),
        .Q(\recon_buf_reg[1]_1 [5]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][60] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[60]),
        .Q(\recon_buf_reg[1]_1 [60]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][61] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[61]),
        .Q(\recon_buf_reg[1]_1 [61]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][62] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[62]),
        .Q(\recon_buf_reg[1]_1 [62]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][63] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[63]),
        .Q(\recon_buf_reg[1]_1 [63]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][6] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[6]),
        .Q(\recon_buf_reg[1]_1 [6]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][7] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[7]),
        .Q(\recon_buf_reg[1]_1 [7]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][8] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[8]),
        .Q(\recon_buf_reg[1]_1 [8]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[1][9] 
       (.C(clk),
        .CE(\recon_buf[1][63]_i_1_n_0 ),
        .D(D[9]),
        .Q(\recon_buf_reg[1]_1 [9]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][0] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[0]),
        .Q(\recon_buf_reg[2]_2 [0]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][10] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[10]),
        .Q(\recon_buf_reg[2]_2 [10]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][11] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[11]),
        .Q(\recon_buf_reg[2]_2 [11]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][12] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[12]),
        .Q(\recon_buf_reg[2]_2 [12]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][13] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[13]),
        .Q(\recon_buf_reg[2]_2 [13]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][14] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[14]),
        .Q(\recon_buf_reg[2]_2 [14]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][15] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[15]),
        .Q(\recon_buf_reg[2]_2 [15]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][16] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[16]),
        .Q(\recon_buf_reg[2]_2 [16]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][17] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[17]),
        .Q(\recon_buf_reg[2]_2 [17]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][18] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[18]),
        .Q(\recon_buf_reg[2]_2 [18]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][19] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[19]),
        .Q(\recon_buf_reg[2]_2 [19]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][1] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[1]),
        .Q(\recon_buf_reg[2]_2 [1]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][20] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[20]),
        .Q(\recon_buf_reg[2]_2 [20]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][21] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[21]),
        .Q(\recon_buf_reg[2]_2 [21]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][22] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[22]),
        .Q(\recon_buf_reg[2]_2 [22]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][23] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[23]),
        .Q(\recon_buf_reg[2]_2 [23]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][24] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[24]),
        .Q(\recon_buf_reg[2]_2 [24]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][25] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[25]),
        .Q(\recon_buf_reg[2]_2 [25]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][26] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[26]),
        .Q(\recon_buf_reg[2]_2 [26]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][27] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[27]),
        .Q(\recon_buf_reg[2]_2 [27]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][28] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[28]),
        .Q(\recon_buf_reg[2]_2 [28]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][29] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[29]),
        .Q(\recon_buf_reg[2]_2 [29]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][2] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[2]),
        .Q(\recon_buf_reg[2]_2 [2]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][30] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[30]),
        .Q(\recon_buf_reg[2]_2 [30]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][31] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[31]),
        .Q(\recon_buf_reg[2]_2 [31]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][32] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[32]),
        .Q(\recon_buf_reg[2]_2 [32]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][33] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[33]),
        .Q(\recon_buf_reg[2]_2 [33]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][34] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[34]),
        .Q(\recon_buf_reg[2]_2 [34]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][35] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[35]),
        .Q(\recon_buf_reg[2]_2 [35]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][36] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[36]),
        .Q(\recon_buf_reg[2]_2 [36]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][37] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[37]),
        .Q(\recon_buf_reg[2]_2 [37]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][38] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[38]),
        .Q(\recon_buf_reg[2]_2 [38]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][39] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[39]),
        .Q(\recon_buf_reg[2]_2 [39]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][3] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[3]),
        .Q(\recon_buf_reg[2]_2 [3]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][40] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[40]),
        .Q(\recon_buf_reg[2]_2 [40]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][41] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[41]),
        .Q(\recon_buf_reg[2]_2 [41]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][42] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[42]),
        .Q(\recon_buf_reg[2]_2 [42]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][43] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[43]),
        .Q(\recon_buf_reg[2]_2 [43]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][44] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[44]),
        .Q(\recon_buf_reg[2]_2 [44]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][45] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[45]),
        .Q(\recon_buf_reg[2]_2 [45]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][46] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[46]),
        .Q(\recon_buf_reg[2]_2 [46]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][47] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[47]),
        .Q(\recon_buf_reg[2]_2 [47]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][48] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[48]),
        .Q(\recon_buf_reg[2]_2 [48]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][49] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[49]),
        .Q(\recon_buf_reg[2]_2 [49]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][4] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[4]),
        .Q(\recon_buf_reg[2]_2 [4]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][50] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[50]),
        .Q(\recon_buf_reg[2]_2 [50]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][51] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[51]),
        .Q(\recon_buf_reg[2]_2 [51]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][52] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[52]),
        .Q(\recon_buf_reg[2]_2 [52]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][53] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[53]),
        .Q(\recon_buf_reg[2]_2 [53]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][54] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[54]),
        .Q(\recon_buf_reg[2]_2 [54]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][55] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[55]),
        .Q(\recon_buf_reg[2]_2 [55]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][56] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[56]),
        .Q(\recon_buf_reg[2]_2 [56]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][57] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[57]),
        .Q(\recon_buf_reg[2]_2 [57]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][58] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[58]),
        .Q(\recon_buf_reg[2]_2 [58]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][59] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[59]),
        .Q(\recon_buf_reg[2]_2 [59]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][5] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[5]),
        .Q(\recon_buf_reg[2]_2 [5]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][60] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[60]),
        .Q(\recon_buf_reg[2]_2 [60]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][61] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[61]),
        .Q(\recon_buf_reg[2]_2 [61]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][62] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[62]),
        .Q(\recon_buf_reg[2]_2 [62]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][63] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[63]),
        .Q(\recon_buf_reg[2]_2 [63]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][6] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[6]),
        .Q(\recon_buf_reg[2]_2 [6]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][7] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[7]),
        .Q(\recon_buf_reg[2]_2 [7]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][8] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[8]),
        .Q(\recon_buf_reg[2]_2 [8]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[2][9] 
       (.C(clk),
        .CE(\recon_buf[2][63]_i_1_n_0 ),
        .D(D[9]),
        .Q(\recon_buf_reg[2]_2 [9]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][0] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[0]),
        .Q(\recon_buf_reg[3]_3 [0]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][10] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[10]),
        .Q(\recon_buf_reg[3]_3 [10]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][11] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[11]),
        .Q(\recon_buf_reg[3]_3 [11]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][12] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[12]),
        .Q(\recon_buf_reg[3]_3 [12]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][13] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[13]),
        .Q(\recon_buf_reg[3]_3 [13]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][14] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[14]),
        .Q(\recon_buf_reg[3]_3 [14]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][15] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[15]),
        .Q(\recon_buf_reg[3]_3 [15]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][16] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[16]),
        .Q(\recon_buf_reg[3]_3 [16]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][17] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[17]),
        .Q(\recon_buf_reg[3]_3 [17]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][18] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[18]),
        .Q(\recon_buf_reg[3]_3 [18]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][19] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[19]),
        .Q(\recon_buf_reg[3]_3 [19]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][1] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[1]),
        .Q(\recon_buf_reg[3]_3 [1]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][20] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[20]),
        .Q(\recon_buf_reg[3]_3 [20]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][21] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[21]),
        .Q(\recon_buf_reg[3]_3 [21]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][22] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[22]),
        .Q(\recon_buf_reg[3]_3 [22]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][23] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[23]),
        .Q(\recon_buf_reg[3]_3 [23]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][24] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[24]),
        .Q(\recon_buf_reg[3]_3 [24]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][25] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[25]),
        .Q(\recon_buf_reg[3]_3 [25]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][26] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[26]),
        .Q(\recon_buf_reg[3]_3 [26]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][27] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[27]),
        .Q(\recon_buf_reg[3]_3 [27]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][28] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[28]),
        .Q(\recon_buf_reg[3]_3 [28]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][29] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[29]),
        .Q(\recon_buf_reg[3]_3 [29]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][2] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[2]),
        .Q(\recon_buf_reg[3]_3 [2]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][30] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[30]),
        .Q(\recon_buf_reg[3]_3 [30]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][31] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[31]),
        .Q(\recon_buf_reg[3]_3 [31]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][32] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[32]),
        .Q(\recon_buf_reg[3]_3 [32]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][33] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[33]),
        .Q(\recon_buf_reg[3]_3 [33]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][34] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[34]),
        .Q(\recon_buf_reg[3]_3 [34]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][35] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[35]),
        .Q(\recon_buf_reg[3]_3 [35]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][36] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[36]),
        .Q(\recon_buf_reg[3]_3 [36]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][37] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[37]),
        .Q(\recon_buf_reg[3]_3 [37]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][38] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[38]),
        .Q(\recon_buf_reg[3]_3 [38]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][39] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[39]),
        .Q(\recon_buf_reg[3]_3 [39]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][3] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[3]),
        .Q(\recon_buf_reg[3]_3 [3]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][40] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[40]),
        .Q(\recon_buf_reg[3]_3 [40]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][41] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[41]),
        .Q(\recon_buf_reg[3]_3 [41]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][42] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[42]),
        .Q(\recon_buf_reg[3]_3 [42]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][43] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[43]),
        .Q(\recon_buf_reg[3]_3 [43]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][44] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[44]),
        .Q(\recon_buf_reg[3]_3 [44]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][45] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[45]),
        .Q(\recon_buf_reg[3]_3 [45]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][46] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[46]),
        .Q(\recon_buf_reg[3]_3 [46]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][47] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[47]),
        .Q(\recon_buf_reg[3]_3 [47]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][48] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[48]),
        .Q(\recon_buf_reg[3]_3 [48]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][49] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[49]),
        .Q(\recon_buf_reg[3]_3 [49]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][4] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[4]),
        .Q(\recon_buf_reg[3]_3 [4]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][50] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[50]),
        .Q(\recon_buf_reg[3]_3 [50]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][51] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[51]),
        .Q(\recon_buf_reg[3]_3 [51]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][52] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[52]),
        .Q(\recon_buf_reg[3]_3 [52]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][53] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[53]),
        .Q(\recon_buf_reg[3]_3 [53]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][54] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[54]),
        .Q(\recon_buf_reg[3]_3 [54]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][55] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[55]),
        .Q(\recon_buf_reg[3]_3 [55]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][56] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[56]),
        .Q(\recon_buf_reg[3]_3 [56]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][57] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[57]),
        .Q(\recon_buf_reg[3]_3 [57]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][58] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[58]),
        .Q(\recon_buf_reg[3]_3 [58]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][59] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[59]),
        .Q(\recon_buf_reg[3]_3 [59]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][5] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[5]),
        .Q(\recon_buf_reg[3]_3 [5]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][60] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[60]),
        .Q(\recon_buf_reg[3]_3 [60]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][61] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[61]),
        .Q(\recon_buf_reg[3]_3 [61]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][62] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[62]),
        .Q(\recon_buf_reg[3]_3 [62]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][63] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[63]),
        .Q(\recon_buf_reg[3]_3 [63]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][6] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[6]),
        .Q(\recon_buf_reg[3]_3 [6]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][7] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[7]),
        .Q(\recon_buf_reg[3]_3 [7]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][8] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[8]),
        .Q(\recon_buf_reg[3]_3 [8]),
        .R(rst_n_0));
  FDRE \recon_buf_reg[3][9] 
       (.C(clk),
        .CE(recon_buf),
        .D(D[9]),
        .Q(\recon_buf_reg[3]_3 [9]),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \recon_rd_ptr[0]_i_1 
       (.I0(recon_rd_ptr[0]),
        .O(\recon_rd_ptr[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \recon_rd_ptr[1]_i_1 
       (.I0(p_0_in[0]),
        .I1(\data_rd_ptr[1]_i_3_n_0 ),
        .O(\recon_rd_ptr[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \recon_rd_ptr[1]_i_2 
       (.I0(recon_rd_ptr[0]),
        .I1(recon_rd_ptr[1]),
        .O(\recon_rd_ptr[1]_i_2_n_0 ));
  FDRE \recon_rd_ptr_reg[0] 
       (.C(clk),
        .CE(\recon_rd_ptr[1]_i_1_n_0 ),
        .D(\recon_rd_ptr[0]_i_1_n_0 ),
        .Q(recon_rd_ptr[0]),
        .R(rst_n_0));
  FDRE \recon_rd_ptr_reg[1] 
       (.C(clk),
        .CE(\recon_rd_ptr[1]_i_1_n_0 ),
        .D(\recon_rd_ptr[1]_i_2_n_0 ),
        .Q(recon_rd_ptr[1]),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \recon_wr_ptr[0]_i_1 
       (.I0(recon_wr_ptr[0]),
        .O(\recon_wr_ptr[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA8AA)) 
    \recon_wr_ptr[1]_i_1 
       (.I0(quant_diff_valid),
        .I1(recon_buf_count[1]),
        .I2(recon_buf_count[0]),
        .I3(recon_buf_count[2]),
        .O(recon_accept));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \recon_wr_ptr[1]_i_2 
       (.I0(recon_wr_ptr[0]),
        .I1(recon_wr_ptr[1]),
        .O(\recon_wr_ptr[1]_i_2_n_0 ));
  FDRE \recon_wr_ptr_reg[0] 
       (.C(clk),
        .CE(recon_accept),
        .D(\recon_wr_ptr[0]_i_1_n_0 ),
        .Q(recon_wr_ptr[0]),
        .R(rst_n_0));
  FDRE \recon_wr_ptr_reg[1] 
       (.C(clk),
        .CE(recon_accept),
        .D(\recon_wr_ptr[1]_i_2_n_0 ),
        .Q(recon_wr_ptr[1]),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    s_axis_tready_INST_0
       (.I0(data_buf_count[1]),
        .I1(data_buf_count[0]),
        .I2(data_buf_count[2]),
        .O(s_axis_tready));
endmodule

(* CHECK_LICENSE_TYPE = "sz_design_sz_encoder_0_0,sz_encoder_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "sz_encoder_top,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    s_axis_tdata,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tvalid,
    s_axis_tready,
    m_axis_byte_tdata,
    m_axis_byte_tkeep,
    m_axis_byte_tvalid,
    m_axis_byte_tlast,
    m_axis_byte_tready,
    m_axis_outlier_tdata,
    m_axis_outlier_tkeep,
    m_axis_outlier_tvalid,
    m_axis_outlier_tlast,
    m_axis_outlier_tready,
    flush,
    flush_done,
    padding_bits);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis_byte:m_axis_outlier:s_axis, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [127:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TKEEP" *) input [15:0]s_axis_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_byte TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_byte, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [7:0]m_axis_byte_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_byte TKEEP" *) output [0:0]m_axis_byte_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_byte TVALID" *) output m_axis_byte_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_byte TLAST" *) output m_axis_byte_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_byte TREADY" *) input m_axis_byte_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_outlier TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_outlier, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [127:0]m_axis_outlier_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_outlier TKEEP" *) output [15:0]m_axis_outlier_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_outlier TVALID" *) output m_axis_outlier_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_outlier TLAST" *) output m_axis_outlier_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_outlier TREADY" *) input m_axis_outlier_tready;
  input flush;
  output flush_done;
  output [3:0]padding_bits;

  wire \<const0> ;
  wire \<const1> ;
  wire clk;
  wire flush;
  wire flush_done;
  wire [7:0]m_axis_byte_tdata;
  wire m_axis_byte_tlast;
  wire m_axis_byte_tready;
  wire m_axis_byte_tvalid;
  wire [95:0]\^m_axis_outlier_tdata ;
  wire m_axis_outlier_tlast;
  wire m_axis_outlier_tready;
  wire m_axis_outlier_tvalid;
  wire [3:0]padding_bits;
  wire rst_n;
  wire [127:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire [0:0]NLW_inst_m_axis_byte_tkeep_UNCONNECTED;
  wire [127:96]NLW_inst_m_axis_outlier_tdata_UNCONNECTED;
  wire [15:0]NLW_inst_m_axis_outlier_tkeep_UNCONNECTED;

  assign m_axis_byte_tkeep[0] = \<const1> ;
  assign m_axis_outlier_tdata[127] = \<const0> ;
  assign m_axis_outlier_tdata[126] = \<const0> ;
  assign m_axis_outlier_tdata[125] = \<const0> ;
  assign m_axis_outlier_tdata[124] = \<const0> ;
  assign m_axis_outlier_tdata[123] = \<const0> ;
  assign m_axis_outlier_tdata[122] = \<const0> ;
  assign m_axis_outlier_tdata[121] = \<const0> ;
  assign m_axis_outlier_tdata[120] = \<const0> ;
  assign m_axis_outlier_tdata[119] = \<const0> ;
  assign m_axis_outlier_tdata[118] = \<const0> ;
  assign m_axis_outlier_tdata[117] = \<const0> ;
  assign m_axis_outlier_tdata[116] = \<const0> ;
  assign m_axis_outlier_tdata[115] = \<const0> ;
  assign m_axis_outlier_tdata[114] = \<const0> ;
  assign m_axis_outlier_tdata[113] = \<const0> ;
  assign m_axis_outlier_tdata[112] = \<const0> ;
  assign m_axis_outlier_tdata[111] = \<const0> ;
  assign m_axis_outlier_tdata[110] = \<const0> ;
  assign m_axis_outlier_tdata[109] = \<const0> ;
  assign m_axis_outlier_tdata[108] = \<const0> ;
  assign m_axis_outlier_tdata[107] = \<const0> ;
  assign m_axis_outlier_tdata[106] = \<const0> ;
  assign m_axis_outlier_tdata[105] = \<const0> ;
  assign m_axis_outlier_tdata[104] = \<const0> ;
  assign m_axis_outlier_tdata[103] = \<const0> ;
  assign m_axis_outlier_tdata[102] = \<const0> ;
  assign m_axis_outlier_tdata[101] = \<const0> ;
  assign m_axis_outlier_tdata[100] = \<const0> ;
  assign m_axis_outlier_tdata[99] = \<const0> ;
  assign m_axis_outlier_tdata[98] = \<const0> ;
  assign m_axis_outlier_tdata[97] = \<const0> ;
  assign m_axis_outlier_tdata[96] = \<const0> ;
  assign m_axis_outlier_tdata[95:0] = \^m_axis_outlier_tdata [95:0];
  assign m_axis_outlier_tkeep[15] = \<const1> ;
  assign m_axis_outlier_tkeep[14] = \<const1> ;
  assign m_axis_outlier_tkeep[13] = \<const1> ;
  assign m_axis_outlier_tkeep[12] = \<const1> ;
  assign m_axis_outlier_tkeep[11] = \<const1> ;
  assign m_axis_outlier_tkeep[10] = \<const1> ;
  assign m_axis_outlier_tkeep[9] = \<const1> ;
  assign m_axis_outlier_tkeep[8] = \<const1> ;
  assign m_axis_outlier_tkeep[7] = \<const1> ;
  assign m_axis_outlier_tkeep[6] = \<const1> ;
  assign m_axis_outlier_tkeep[5] = \<const1> ;
  assign m_axis_outlier_tkeep[4] = \<const1> ;
  assign m_axis_outlier_tkeep[3] = \<const1> ;
  assign m_axis_outlier_tkeep[2] = \<const1> ;
  assign m_axis_outlier_tkeep[1] = \<const1> ;
  assign m_axis_outlier_tkeep[0] = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  (* CODE_BITS = "11" *) 
  (* FRAC_BITS = "55" *) 
  (* K = "6" *) 
  (* RADIUS = "512" *) 
  (* WIDTH = "64" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sz_encoder_top inst
       (.clk(clk),
        .flush(flush),
        .flush_done(flush_done),
        .m_axis_byte_tdata(m_axis_byte_tdata),
        .m_axis_byte_tkeep(NLW_inst_m_axis_byte_tkeep_UNCONNECTED[0]),
        .m_axis_byte_tlast(m_axis_byte_tlast),
        .m_axis_byte_tready(m_axis_byte_tready),
        .m_axis_byte_tvalid(m_axis_byte_tvalid),
        .m_axis_outlier_tdata({NLW_inst_m_axis_outlier_tdata_UNCONNECTED[127:96],\^m_axis_outlier_tdata }),
        .m_axis_outlier_tkeep(NLW_inst_m_axis_outlier_tkeep_UNCONNECTED[15:0]),
        .m_axis_outlier_tlast(m_axis_outlier_tlast),
        .m_axis_outlier_tready(m_axis_outlier_tready),
        .m_axis_outlier_tvalid(m_axis_outlier_tvalid),
        .padding_bits(padding_bits),
        .rst_n(rst_n),
        .s_axis_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_axis_tdata[64:0]}),
        .s_axis_tkeep({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tlast(1'b0),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* CODE_BITS = "11" *) (* FRAC_BITS = "55" *) (* K = "6" *) 
(* RADIUS = "512" *) (* WIDTH = "64" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sz_encoder_top
   (clk,
    rst_n,
    s_axis_tdata,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tvalid,
    s_axis_tready,
    m_axis_byte_tdata,
    m_axis_byte_tkeep,
    m_axis_byte_tvalid,
    m_axis_byte_tlast,
    m_axis_byte_tready,
    m_axis_outlier_tdata,
    m_axis_outlier_tkeep,
    m_axis_outlier_tvalid,
    m_axis_outlier_tlast,
    m_axis_outlier_tready,
    flush,
    flush_done,
    padding_bits);
  input clk;
  input rst_n;
  input [127:0]s_axis_tdata;
  input [15:0]s_axis_tkeep;
  input s_axis_tlast;
  input s_axis_tvalid;
  output s_axis_tready;
  output [7:0]m_axis_byte_tdata;
  output [0:0]m_axis_byte_tkeep;
  output m_axis_byte_tvalid;
  output m_axis_byte_tlast;
  input m_axis_byte_tready;
  output [127:0]m_axis_outlier_tdata;
  output [15:0]m_axis_outlier_tkeep;
  output m_axis_outlier_tvalid;
  output m_axis_outlier_tlast;
  input m_axis_outlier_tready;
  input flush;
  output flush_done;
  output [3:0]padding_bits;

  wire \<const0> ;
  wire clk;
  wire code_valid_r0;
  wire diff_valid_r;
  wire flush;
  wire flush_done_d1;
  wire [9:0]huffman_code_in;
  wire input_accept;
  wire [63:0]lorenzo_data_out;
  wire [63:0]lorenzo_diff;
  wire [63:0]lorenzo_pred;
  wire lut_valid_r;
  wire [7:0]m_axis_byte_tdata;
  wire m_axis_byte_tlast;
  wire m_axis_byte_tready;
  wire m_axis_byte_tvalid;
  wire [95:0]\^m_axis_outlier_tdata ;
  wire m_axis_outlier_tlast;
  wire m_axis_outlier_tready;
  wire m_axis_outlier_tvalid;
  wire outlier_valid01_out;
  wire [3:0]padding_bits;
  wire quant_code_valid;
  wire [63:0]quant_diff_feedback;
  wire quant_diff_valid;
  wire rst_n;
  wire [127:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire u_huffman_n_4;
  wire u_huffman_n_5;
  wire u_lorenzo_n_0;
  wire u_lorenzo_n_3;
  wire u_lorenzo_n_4;
  wire u_lorenzo_n_5;
  wire u_quantize_n_10;
  wire u_quantize_n_11;
  wire u_quantize_n_12;
  wire u_quantize_n_13;
  wire u_quantize_n_14;
  wire u_quantize_n_15;
  wire u_quantize_n_16;
  wire u_quantize_n_17;
  wire u_quantize_n_18;
  wire u_quantize_n_19;
  wire u_quantize_n_20;
  wire u_quantize_n_21;
  wire u_quantize_n_22;
  wire u_quantize_n_23;
  wire u_quantize_n_24;
  wire u_quantize_n_25;
  wire u_quantize_n_26;
  wire u_quantize_n_27;
  wire u_quantize_n_28;
  wire u_quantize_n_29;
  wire u_quantize_n_30;
  wire u_quantize_n_31;
  wire u_quantize_n_32;
  wire u_quantize_n_33;
  wire u_quantize_n_34;
  wire u_quantize_n_35;
  wire u_quantize_n_36;
  wire u_quantize_n_37;
  wire u_quantize_n_38;
  wire u_quantize_n_39;
  wire u_quantize_n_4;
  wire u_quantize_n_40;
  wire u_quantize_n_41;
  wire u_quantize_n_42;
  wire u_quantize_n_43;
  wire u_quantize_n_44;
  wire u_quantize_n_45;
  wire u_quantize_n_46;
  wire u_quantize_n_47;
  wire u_quantize_n_48;
  wire u_quantize_n_49;
  wire u_quantize_n_5;
  wire u_quantize_n_50;
  wire u_quantize_n_51;
  wire u_quantize_n_52;
  wire u_quantize_n_53;
  wire u_quantize_n_54;
  wire u_quantize_n_55;
  wire u_quantize_n_56;
  wire u_quantize_n_57;
  wire u_quantize_n_58;
  wire u_quantize_n_59;
  wire u_quantize_n_6;
  wire u_quantize_n_60;
  wire u_quantize_n_61;
  wire u_quantize_n_62;
  wire u_quantize_n_63;
  wire u_quantize_n_64;
  wire u_quantize_n_65;
  wire u_quantize_n_66;
  wire u_quantize_n_67;
  wire u_quantize_n_7;
  wire u_quantize_n_8;
  wire u_quantize_n_9;

  assign flush_done = m_axis_byte_tlast;
  assign m_axis_byte_tkeep[0] = \<const0> ;
  assign m_axis_outlier_tdata[127] = \<const0> ;
  assign m_axis_outlier_tdata[126] = \<const0> ;
  assign m_axis_outlier_tdata[125] = \<const0> ;
  assign m_axis_outlier_tdata[124] = \<const0> ;
  assign m_axis_outlier_tdata[123] = \<const0> ;
  assign m_axis_outlier_tdata[122] = \<const0> ;
  assign m_axis_outlier_tdata[121] = \<const0> ;
  assign m_axis_outlier_tdata[120] = \<const0> ;
  assign m_axis_outlier_tdata[119] = \<const0> ;
  assign m_axis_outlier_tdata[118] = \<const0> ;
  assign m_axis_outlier_tdata[117] = \<const0> ;
  assign m_axis_outlier_tdata[116] = \<const0> ;
  assign m_axis_outlier_tdata[115] = \<const0> ;
  assign m_axis_outlier_tdata[114] = \<const0> ;
  assign m_axis_outlier_tdata[113] = \<const0> ;
  assign m_axis_outlier_tdata[112] = \<const0> ;
  assign m_axis_outlier_tdata[111] = \<const0> ;
  assign m_axis_outlier_tdata[110] = \<const0> ;
  assign m_axis_outlier_tdata[109] = \<const0> ;
  assign m_axis_outlier_tdata[108] = \<const0> ;
  assign m_axis_outlier_tdata[107] = \<const0> ;
  assign m_axis_outlier_tdata[106] = \<const0> ;
  assign m_axis_outlier_tdata[105] = \<const0> ;
  assign m_axis_outlier_tdata[104] = \<const0> ;
  assign m_axis_outlier_tdata[103] = \<const0> ;
  assign m_axis_outlier_tdata[102] = \<const0> ;
  assign m_axis_outlier_tdata[101] = \<const0> ;
  assign m_axis_outlier_tdata[100] = \<const0> ;
  assign m_axis_outlier_tdata[99] = \<const0> ;
  assign m_axis_outlier_tdata[98] = \<const0> ;
  assign m_axis_outlier_tdata[97] = \<const0> ;
  assign m_axis_outlier_tdata[96] = \<const0> ;
  assign m_axis_outlier_tdata[95:0] = \^m_axis_outlier_tdata [95:0];
  assign m_axis_outlier_tkeep[15] = \<const0> ;
  assign m_axis_outlier_tkeep[14] = \<const0> ;
  assign m_axis_outlier_tkeep[13] = \<const0> ;
  assign m_axis_outlier_tkeep[12] = \<const0> ;
  assign m_axis_outlier_tkeep[11] = \<const0> ;
  assign m_axis_outlier_tkeep[10] = \<const0> ;
  assign m_axis_outlier_tkeep[9] = \<const0> ;
  assign m_axis_outlier_tkeep[8] = \<const0> ;
  assign m_axis_outlier_tkeep[7] = \<const0> ;
  assign m_axis_outlier_tkeep[6] = \<const0> ;
  assign m_axis_outlier_tkeep[5] = \<const0> ;
  assign m_axis_outlier_tkeep[4] = \<const0> ;
  assign m_axis_outlier_tkeep[3] = \<const0> ;
  assign m_axis_outlier_tkeep[2] = \<const0> ;
  assign m_axis_outlier_tkeep[1] = \<const0> ;
  assign m_axis_outlier_tkeep[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  FDCE flush_done_d1_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(u_lorenzo_n_0),
        .D(m_axis_byte_tlast),
        .Q(flush_done_d1));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_huffman_encoder u_huffman
       (.D(huffman_code_in),
        .\byte_out_reg[0] (u_lorenzo_n_0),
        .byte_valid_reg(m_axis_byte_tvalid),
        .clk(clk),
        .flush(flush),
        .flush_done_d1(flush_done_d1),
        .flush_done_reg(m_axis_byte_tlast),
        .lut_valid_r(lut_valid_r),
        .lut_valid_r_reg_0(u_huffman_n_5),
        .m_axis_byte_tdata(m_axis_byte_tdata),
        .m_axis_byte_tready(m_axis_byte_tready),
        .m_axis_outlier_tdata(\^m_axis_outlier_tdata ),
        .m_axis_outlier_tlast(m_axis_outlier_tlast),
        .m_axis_outlier_tready(m_axis_outlier_tready),
        .m_axis_outlier_tready_0(u_huffman_n_4),
        .m_axis_outlier_tvalid(m_axis_outlier_tvalid),
        .outlier_valid01_out(outlier_valid01_out),
        .\outlier_value_reg[63]_0 ({u_quantize_n_4,u_quantize_n_5,u_quantize_n_6,u_quantize_n_7,u_quantize_n_8,u_quantize_n_9,u_quantize_n_10,u_quantize_n_11,u_quantize_n_12,u_quantize_n_13,u_quantize_n_14,u_quantize_n_15,u_quantize_n_16,u_quantize_n_17,u_quantize_n_18,u_quantize_n_19,u_quantize_n_20,u_quantize_n_21,u_quantize_n_22,u_quantize_n_23,u_quantize_n_24,u_quantize_n_25,u_quantize_n_26,u_quantize_n_27,u_quantize_n_28,u_quantize_n_29,u_quantize_n_30,u_quantize_n_31,u_quantize_n_32,u_quantize_n_33,u_quantize_n_34,u_quantize_n_35,u_quantize_n_36,u_quantize_n_37,u_quantize_n_38,u_quantize_n_39,u_quantize_n_40,u_quantize_n_41,u_quantize_n_42,u_quantize_n_43,u_quantize_n_44,u_quantize_n_45,u_quantize_n_46,u_quantize_n_47,u_quantize_n_48,u_quantize_n_49,u_quantize_n_50,u_quantize_n_51,u_quantize_n_52,u_quantize_n_53,u_quantize_n_54,u_quantize_n_55,u_quantize_n_56,u_quantize_n_57,u_quantize_n_58,u_quantize_n_59,u_quantize_n_60,u_quantize_n_61,u_quantize_n_62,u_quantize_n_63,u_quantize_n_64,u_quantize_n_65,u_quantize_n_66,u_quantize_n_67}),
        .padding_bits(padding_bits),
        .quant_code_valid(quant_code_valid));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_lorenzo_1d u_lorenzo
       (.D(quant_diff_feedback),
        .E(input_accept),
        .Q(lorenzo_diff),
        .clk(clk),
        .\data_out_r_reg[63]_0 (lorenzo_data_out),
        .diff_valid_r(diff_valid_r),
        .diff_valid_r_reg(u_huffman_n_5),
        .o_valid_r_reg_0(u_lorenzo_n_5),
        .\pred_r_reg[63]_0 (lorenzo_pred),
        .quant_code_valid(quant_code_valid),
        .quant_diff_valid(quant_diff_valid),
        .quant_valid_r_reg(code_valid_r0),
        .\recon_buf_count_reg[1]_0 (u_lorenzo_n_4),
        .\recon_buf_count_reg[2]_0 (u_lorenzo_n_3),
        .rst_n(rst_n),
        .rst_n_0(u_lorenzo_n_0),
        .s_axis_tdata(s_axis_tdata[64:0]),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sz_quantize u_quantize
       (.D(quant_diff_feedback),
        .E(code_valid_r0),
        .SR(u_lorenzo_n_0),
        .clk(clk),
        .\code_bullet_r_reg[9]_0 (u_lorenzo_n_3),
        .code_valid_r_reg_0(u_huffman_n_4),
        .\data_out_r_reg[63]_0 ({u_quantize_n_4,u_quantize_n_5,u_quantize_n_6,u_quantize_n_7,u_quantize_n_8,u_quantize_n_9,u_quantize_n_10,u_quantize_n_11,u_quantize_n_12,u_quantize_n_13,u_quantize_n_14,u_quantize_n_15,u_quantize_n_16,u_quantize_n_17,u_quantize_n_18,u_quantize_n_19,u_quantize_n_20,u_quantize_n_21,u_quantize_n_22,u_quantize_n_23,u_quantize_n_24,u_quantize_n_25,u_quantize_n_26,u_quantize_n_27,u_quantize_n_28,u_quantize_n_29,u_quantize_n_30,u_quantize_n_31,u_quantize_n_32,u_quantize_n_33,u_quantize_n_34,u_quantize_n_35,u_quantize_n_36,u_quantize_n_37,u_quantize_n_38,u_quantize_n_39,u_quantize_n_40,u_quantize_n_41,u_quantize_n_42,u_quantize_n_43,u_quantize_n_44,u_quantize_n_45,u_quantize_n_46,u_quantize_n_47,u_quantize_n_48,u_quantize_n_49,u_quantize_n_50,u_quantize_n_51,u_quantize_n_52,u_quantize_n_53,u_quantize_n_54,u_quantize_n_55,u_quantize_n_56,u_quantize_n_57,u_quantize_n_58,u_quantize_n_59,u_quantize_n_60,u_quantize_n_61,u_quantize_n_62,u_quantize_n_63,u_quantize_n_64,u_quantize_n_65,u_quantize_n_66,u_quantize_n_67}),
        .\data_r_reg[63]_0 (lorenzo_data_out),
        .\diff_r_reg[63]_0 (input_accept),
        .\diff_r_reg[63]_1 (lorenzo_diff),
        .diff_valid_r(diff_valid_r),
        .diff_valid_r_reg_0(u_lorenzo_n_5),
        .is_quantizable_r_reg_0(huffman_code_in),
        .lut_valid_r(lut_valid_r),
        .outlier_valid01_out(outlier_valid01_out),
        .\pred_r_reg[63]_0 (lorenzo_pred),
        .quant_code_valid(quant_code_valid),
        .quant_diff_valid(quant_diff_valid),
        .quant_valid_r_reg_0(u_lorenzo_n_4));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sz_quantize
   (E,
    quant_diff_valid,
    quant_code_valid,
    diff_valid_r,
    \data_out_r_reg[63]_0 ,
    D,
    is_quantizable_r_reg_0,
    SR,
    clk,
    quant_valid_r_reg_0,
    diff_valid_r_reg_0,
    code_valid_r_reg_0,
    lut_valid_r,
    \code_bullet_r_reg[9]_0 ,
    outlier_valid01_out,
    \diff_r_reg[63]_0 ,
    \diff_r_reg[63]_1 ,
    \pred_r_reg[63]_0 ,
    \data_r_reg[63]_0 );
  output [0:0]E;
  output quant_diff_valid;
  output quant_code_valid;
  output diff_valid_r;
  output [63:0]\data_out_r_reg[63]_0 ;
  output [63:0]D;
  output [9:0]is_quantizable_r_reg_0;
  input [0:0]SR;
  input clk;
  input quant_valid_r_reg_0;
  input diff_valid_r_reg_0;
  input code_valid_r_reg_0;
  input lut_valid_r;
  input \code_bullet_r_reg[9]_0 ;
  input outlier_valid01_out;
  input [0:0]\diff_r_reg[63]_0 ;
  input [63:0]\diff_r_reg[63]_1 ;
  input [63:0]\pred_r_reg[63]_0 ;
  input [63:0]\data_r_reg[63]_0 ;

  wire [63:0]D;
  wire [0:0]E;
  wire [0:0]SR;
  wire [63:49]abs_diff0;
  wire [63:63]abs_recon_error;
  wire [63:1]abs_recon_error0;
  wire capacity_ok;
  wire capacity_ok_carry_i_10_n_0;
  wire capacity_ok_carry_i_11_n_0;
  wire capacity_ok_carry_i_12_n_0;
  wire capacity_ok_carry_i_1_n_0;
  wire capacity_ok_carry_i_2_n_0;
  wire capacity_ok_carry_i_3_n_0;
  wire capacity_ok_carry_i_4_n_0;
  wire capacity_ok_carry_i_5_n_0;
  wire capacity_ok_carry_i_6_n_0;
  wire capacity_ok_carry_i_7_n_0;
  wire capacity_ok_carry_i_8_n_0;
  wire capacity_ok_carry_i_9_n_0;
  wire capacity_ok_carry_n_6;
  wire capacity_ok_carry_n_7;
  wire clk;
  wire [9:9]code_bullet_comb;
  wire \code_bullet_r[1]_i_2_n_0 ;
  wire \code_bullet_r[2]_i_2_n_0 ;
  wire \code_bullet_r[2]_i_3_n_0 ;
  wire \code_bullet_r[3]_i_2_n_0 ;
  wire \code_bullet_r[4]_i_2_n_0 ;
  wire \code_bullet_r[4]_i_3_n_0 ;
  wire \code_bullet_r[5]_i_2_n_0 ;
  wire \code_bullet_r[5]_i_3_n_0 ;
  wire \code_bullet_r[6]_i_2_n_0 ;
  wire \code_bullet_r[7]_i_2_n_0 ;
  wire \code_bullet_r[7]_i_3_n_0 ;
  wire \code_bullet_r[8]_i_2_n_0 ;
  wire \code_bullet_r[9]_i_4_n_0 ;
  wire \code_bullet_r[9]_i_5_n_0 ;
  wire \code_bullet_r_reg[9]_0 ;
  wire code_valid_r_i_1_n_0;
  wire code_valid_r_reg_0;
  wire [63:0]\data_out_r_reg[63]_0 ;
  wire [63:0]data_r;
  wire [63:0]\data_r_reg[63]_0 ;
  wire [63:0]diff_r;
  wire [0:0]\diff_r_reg[63]_0 ;
  wire [63:0]\diff_r_reg[63]_1 ;
  wire diff_valid_r;
  wire diff_valid_r_reg_0;
  wire is_quantizable_comb;
  wire [9:0]is_quantizable_r_reg_0;
  wire lut_valid_r;
  wire outlier_valid01_out;
  wire overbound_ok;
  wire overbound_ok_carry__0_i_10_n_0;
  wire overbound_ok_carry__0_i_10_n_1;
  wire overbound_ok_carry__0_i_10_n_2;
  wire overbound_ok_carry__0_i_10_n_3;
  wire overbound_ok_carry__0_i_10_n_4;
  wire overbound_ok_carry__0_i_10_n_5;
  wire overbound_ok_carry__0_i_10_n_6;
  wire overbound_ok_carry__0_i_10_n_7;
  wire overbound_ok_carry__0_i_11_n_0;
  wire overbound_ok_carry__0_i_12_n_0;
  wire overbound_ok_carry__0_i_13_n_0;
  wire overbound_ok_carry__0_i_14_n_0;
  wire overbound_ok_carry__0_i_15_n_0;
  wire overbound_ok_carry__0_i_16_n_0;
  wire overbound_ok_carry__0_i_17_n_0;
  wire overbound_ok_carry__0_i_18_n_0;
  wire overbound_ok_carry__0_i_19_n_0;
  wire overbound_ok_carry__0_i_1_n_0;
  wire overbound_ok_carry__0_i_20_n_0;
  wire overbound_ok_carry__0_i_21_n_0;
  wire overbound_ok_carry__0_i_22_n_0;
  wire overbound_ok_carry__0_i_23_n_0;
  wire overbound_ok_carry__0_i_24_n_0;
  wire overbound_ok_carry__0_i_25_n_0;
  wire overbound_ok_carry__0_i_26_n_0;
  wire overbound_ok_carry__0_i_2_n_0;
  wire overbound_ok_carry__0_i_3_n_0;
  wire overbound_ok_carry__0_i_4_n_0;
  wire overbound_ok_carry__0_i_5_n_0;
  wire overbound_ok_carry__0_i_6_n_0;
  wire overbound_ok_carry__0_i_7_n_0;
  wire overbound_ok_carry__0_i_8_n_0;
  wire overbound_ok_carry__0_i_9_n_0;
  wire overbound_ok_carry__0_i_9_n_1;
  wire overbound_ok_carry__0_i_9_n_2;
  wire overbound_ok_carry__0_i_9_n_3;
  wire overbound_ok_carry__0_i_9_n_4;
  wire overbound_ok_carry__0_i_9_n_5;
  wire overbound_ok_carry__0_i_9_n_6;
  wire overbound_ok_carry__0_i_9_n_7;
  wire overbound_ok_carry__0_n_0;
  wire overbound_ok_carry__0_n_1;
  wire overbound_ok_carry__0_n_2;
  wire overbound_ok_carry__0_n_3;
  wire overbound_ok_carry__0_n_4;
  wire overbound_ok_carry__0_n_5;
  wire overbound_ok_carry__0_n_6;
  wire overbound_ok_carry__0_n_7;
  wire overbound_ok_carry__1_i_10_n_0;
  wire overbound_ok_carry__1_i_10_n_1;
  wire overbound_ok_carry__1_i_10_n_2;
  wire overbound_ok_carry__1_i_10_n_3;
  wire overbound_ok_carry__1_i_10_n_4;
  wire overbound_ok_carry__1_i_10_n_5;
  wire overbound_ok_carry__1_i_10_n_6;
  wire overbound_ok_carry__1_i_10_n_7;
  wire overbound_ok_carry__1_i_11_n_0;
  wire overbound_ok_carry__1_i_11_n_1;
  wire overbound_ok_carry__1_i_11_n_2;
  wire overbound_ok_carry__1_i_11_n_3;
  wire overbound_ok_carry__1_i_11_n_4;
  wire overbound_ok_carry__1_i_11_n_5;
  wire overbound_ok_carry__1_i_11_n_6;
  wire overbound_ok_carry__1_i_11_n_7;
  wire overbound_ok_carry__1_i_12_n_0;
  wire overbound_ok_carry__1_i_13_n_0;
  wire overbound_ok_carry__1_i_14_n_0;
  wire overbound_ok_carry__1_i_15_n_0;
  wire overbound_ok_carry__1_i_16_n_0;
  wire overbound_ok_carry__1_i_17_n_0;
  wire overbound_ok_carry__1_i_18_n_0;
  wire overbound_ok_carry__1_i_19_n_0;
  wire overbound_ok_carry__1_i_1_n_0;
  wire overbound_ok_carry__1_i_20_n_0;
  wire overbound_ok_carry__1_i_21_n_0;
  wire overbound_ok_carry__1_i_22_n_0;
  wire overbound_ok_carry__1_i_23_n_0;
  wire overbound_ok_carry__1_i_24_n_0;
  wire overbound_ok_carry__1_i_25_n_0;
  wire overbound_ok_carry__1_i_26_n_0;
  wire overbound_ok_carry__1_i_27_n_0;
  wire overbound_ok_carry__1_i_2_n_0;
  wire overbound_ok_carry__1_i_3_n_0;
  wire overbound_ok_carry__1_i_4_n_0;
  wire overbound_ok_carry__1_i_5_n_0;
  wire overbound_ok_carry__1_i_6_n_0;
  wire overbound_ok_carry__1_i_7_n_0;
  wire overbound_ok_carry__1_i_8_n_0;
  wire overbound_ok_carry__1_i_9_n_0;
  wire overbound_ok_carry__1_n_0;
  wire overbound_ok_carry__1_n_1;
  wire overbound_ok_carry__1_n_2;
  wire overbound_ok_carry__1_n_3;
  wire overbound_ok_carry__1_n_4;
  wire overbound_ok_carry__1_n_5;
  wire overbound_ok_carry__1_n_6;
  wire overbound_ok_carry__1_n_7;
  wire overbound_ok_carry__2_i_10_n_0;
  wire overbound_ok_carry__2_i_11_n_0;
  wire overbound_ok_carry__2_i_12_n_0;
  wire overbound_ok_carry__2_i_13_n_0;
  wire overbound_ok_carry__2_i_14_n_0;
  wire overbound_ok_carry__2_i_15_n_0;
  wire overbound_ok_carry__2_i_16_n_0;
  wire overbound_ok_carry__2_i_2_n_0;
  wire overbound_ok_carry__2_i_3_n_0;
  wire overbound_ok_carry__2_i_4_n_0;
  wire overbound_ok_carry__2_i_5_n_0;
  wire overbound_ok_carry__2_i_6_n_0;
  wire overbound_ok_carry__2_i_7_n_0;
  wire overbound_ok_carry__2_i_8_n_0;
  wire overbound_ok_carry__2_i_9_n_2;
  wire overbound_ok_carry__2_i_9_n_3;
  wire overbound_ok_carry__2_i_9_n_4;
  wire overbound_ok_carry__2_i_9_n_5;
  wire overbound_ok_carry__2_i_9_n_6;
  wire overbound_ok_carry__2_i_9_n_7;
  wire overbound_ok_carry__2_n_2;
  wire overbound_ok_carry__2_n_3;
  wire overbound_ok_carry__2_n_4;
  wire overbound_ok_carry__2_n_5;
  wire overbound_ok_carry__2_n_6;
  wire overbound_ok_carry__2_n_7;
  wire overbound_ok_carry_i_10_n_0;
  wire overbound_ok_carry_i_10_n_1;
  wire overbound_ok_carry_i_10_n_2;
  wire overbound_ok_carry_i_10_n_3;
  wire overbound_ok_carry_i_10_n_4;
  wire overbound_ok_carry_i_10_n_5;
  wire overbound_ok_carry_i_10_n_6;
  wire overbound_ok_carry_i_10_n_7;
  wire overbound_ok_carry_i_11_n_0;
  wire overbound_ok_carry_i_11_n_1;
  wire overbound_ok_carry_i_11_n_2;
  wire overbound_ok_carry_i_11_n_3;
  wire overbound_ok_carry_i_11_n_4;
  wire overbound_ok_carry_i_11_n_5;
  wire overbound_ok_carry_i_11_n_6;
  wire overbound_ok_carry_i_11_n_7;
  wire overbound_ok_carry_i_12_n_0;
  wire overbound_ok_carry_i_12_n_1;
  wire overbound_ok_carry_i_12_n_2;
  wire overbound_ok_carry_i_12_n_3;
  wire overbound_ok_carry_i_12_n_4;
  wire overbound_ok_carry_i_12_n_5;
  wire overbound_ok_carry_i_12_n_6;
  wire overbound_ok_carry_i_12_n_7;
  wire overbound_ok_carry_i_13_n_0;
  wire overbound_ok_carry_i_14_n_0;
  wire overbound_ok_carry_i_15_n_0;
  wire overbound_ok_carry_i_16_n_0;
  wire overbound_ok_carry_i_17_n_0;
  wire overbound_ok_carry_i_18_n_0;
  wire overbound_ok_carry_i_19_n_0;
  wire overbound_ok_carry_i_1_n_0;
  wire overbound_ok_carry_i_20_n_0;
  wire overbound_ok_carry_i_21_n_0;
  wire overbound_ok_carry_i_22_n_0;
  wire overbound_ok_carry_i_23_n_0;
  wire overbound_ok_carry_i_24_n_0;
  wire overbound_ok_carry_i_25_n_0;
  wire overbound_ok_carry_i_26_n_0;
  wire overbound_ok_carry_i_27_n_0;
  wire overbound_ok_carry_i_28_n_0;
  wire overbound_ok_carry_i_29_n_0;
  wire overbound_ok_carry_i_2_n_0;
  wire overbound_ok_carry_i_30_n_0;
  wire overbound_ok_carry_i_31_n_0;
  wire overbound_ok_carry_i_32_n_0;
  wire overbound_ok_carry_i_33_n_0;
  wire overbound_ok_carry_i_34_n_0;
  wire overbound_ok_carry_i_35_n_0;
  wire overbound_ok_carry_i_36_n_0;
  wire overbound_ok_carry_i_3_n_0;
  wire overbound_ok_carry_i_4_n_0;
  wire overbound_ok_carry_i_5_n_0;
  wire overbound_ok_carry_i_6_n_0;
  wire overbound_ok_carry_i_7_n_0;
  wire overbound_ok_carry_i_8_n_0;
  wire overbound_ok_carry_i_9_n_0;
  wire overbound_ok_carry_n_0;
  wire overbound_ok_carry_n_1;
  wire overbound_ok_carry_n_2;
  wire overbound_ok_carry_n_3;
  wire overbound_ok_carry_n_4;
  wire overbound_ok_carry_n_5;
  wire overbound_ok_carry_n_6;
  wire overbound_ok_carry_n_7;
  wire [63:0]pred_r;
  wire [63:0]\pred_r_reg[63]_0 ;
  wire [9:0]quant_code;
  wire quant_code_valid;
  wire [63:0]quant_data_out;
  wire [63:50]quant_diff_comb;
  wire [63:50]quant_diff_feedback0;
  wire \quant_diff_r[60]_i_2_n_0 ;
  wire \quant_diff_r[62]_i_2_n_0 ;
  wire \quant_diff_r[62]_i_3_n_0 ;
  wire \quant_diff_r[63]_i_2_n_0 ;
  wire \quant_diff_r[63]_i_3_n_0 ;
  wire [63:59]quant_diff_raw;
  wire quant_diff_valid;
  wire quant_is_quantizable_fb;
  wire [63:0]quant_pred_out;
  wire quant_valid_r_reg_0;
  wire \recon_buf[0][57]_i_10_n_0 ;
  wire \recon_buf[0][57]_i_3_n_0 ;
  wire \recon_buf[0][57]_i_4_n_0 ;
  wire \recon_buf[0][57]_i_5_n_0 ;
  wire \recon_buf[0][57]_i_6_n_0 ;
  wire \recon_buf[0][57]_i_7_n_0 ;
  wire \recon_buf[0][57]_i_8_n_0 ;
  wire \recon_buf[0][57]_i_9_n_0 ;
  wire \recon_buf[0][63]_i_4_n_0 ;
  wire \recon_buf[0][63]_i_5_n_0 ;
  wire \recon_buf[0][63]_i_6_n_0 ;
  wire \recon_buf[0][63]_i_7_n_0 ;
  wire \recon_buf[0][63]_i_8_n_0 ;
  wire \recon_buf[0][63]_i_9_n_0 ;
  wire \recon_buf_reg[0][57]_i_2_n_0 ;
  wire \recon_buf_reg[0][57]_i_2_n_1 ;
  wire \recon_buf_reg[0][57]_i_2_n_2 ;
  wire \recon_buf_reg[0][57]_i_2_n_3 ;
  wire \recon_buf_reg[0][57]_i_2_n_4 ;
  wire \recon_buf_reg[0][57]_i_2_n_5 ;
  wire \recon_buf_reg[0][57]_i_2_n_6 ;
  wire \recon_buf_reg[0][57]_i_2_n_7 ;
  wire \recon_buf_reg[0][63]_i_3_n_3 ;
  wire \recon_buf_reg[0][63]_i_3_n_4 ;
  wire \recon_buf_reg[0][63]_i_3_n_5 ;
  wire \recon_buf_reg[0][63]_i_3_n_6 ;
  wire \recon_buf_reg[0][63]_i_3_n_7 ;
  wire [63:1]recon_error;
  wire recon_error__0_carry__0_i_1_n_0;
  wire recon_error__0_carry__0_i_2_n_0;
  wire recon_error__0_carry__0_i_3_n_0;
  wire recon_error__0_carry__0_i_4_n_0;
  wire recon_error__0_carry__0_i_5_n_0;
  wire recon_error__0_carry__0_i_6_n_0;
  wire recon_error__0_carry__0_i_7_n_0;
  wire recon_error__0_carry__0_i_8_n_0;
  wire recon_error__0_carry__0_n_0;
  wire recon_error__0_carry__0_n_1;
  wire recon_error__0_carry__0_n_2;
  wire recon_error__0_carry__0_n_3;
  wire recon_error__0_carry__0_n_4;
  wire recon_error__0_carry__0_n_5;
  wire recon_error__0_carry__0_n_6;
  wire recon_error__0_carry__0_n_7;
  wire recon_error__0_carry__1_i_1_n_0;
  wire recon_error__0_carry__1_i_2_n_0;
  wire recon_error__0_carry__1_i_3_n_0;
  wire recon_error__0_carry__1_i_4_n_0;
  wire recon_error__0_carry__1_i_5_n_0;
  wire recon_error__0_carry__1_i_6_n_0;
  wire recon_error__0_carry__1_i_7_n_0;
  wire recon_error__0_carry__1_i_8_n_0;
  wire recon_error__0_carry__1_n_0;
  wire recon_error__0_carry__1_n_1;
  wire recon_error__0_carry__1_n_2;
  wire recon_error__0_carry__1_n_3;
  wire recon_error__0_carry__1_n_4;
  wire recon_error__0_carry__1_n_5;
  wire recon_error__0_carry__1_n_6;
  wire recon_error__0_carry__1_n_7;
  wire recon_error__0_carry__2_i_1_n_0;
  wire recon_error__0_carry__2_i_2_n_0;
  wire recon_error__0_carry__2_i_3_n_0;
  wire recon_error__0_carry__2_i_4_n_0;
  wire recon_error__0_carry__2_i_5_n_0;
  wire recon_error__0_carry__2_i_6_n_0;
  wire recon_error__0_carry__2_i_7_n_0;
  wire recon_error__0_carry__2_i_8_n_0;
  wire recon_error__0_carry__2_n_0;
  wire recon_error__0_carry__2_n_1;
  wire recon_error__0_carry__2_n_2;
  wire recon_error__0_carry__2_n_3;
  wire recon_error__0_carry__2_n_4;
  wire recon_error__0_carry__2_n_5;
  wire recon_error__0_carry__2_n_6;
  wire recon_error__0_carry__2_n_7;
  wire recon_error__0_carry__3_i_1_n_0;
  wire recon_error__0_carry__3_i_2_n_0;
  wire recon_error__0_carry__3_i_3_n_0;
  wire recon_error__0_carry__3_i_4_n_0;
  wire recon_error__0_carry__3_i_5_n_0;
  wire recon_error__0_carry__3_i_6_n_0;
  wire recon_error__0_carry__3_i_7_n_0;
  wire recon_error__0_carry__3_i_8_n_0;
  wire recon_error__0_carry__3_n_0;
  wire recon_error__0_carry__3_n_1;
  wire recon_error__0_carry__3_n_2;
  wire recon_error__0_carry__3_n_3;
  wire recon_error__0_carry__3_n_4;
  wire recon_error__0_carry__3_n_5;
  wire recon_error__0_carry__3_n_6;
  wire recon_error__0_carry__3_n_7;
  wire recon_error__0_carry__4_i_1_n_0;
  wire recon_error__0_carry__4_i_2_n_0;
  wire recon_error__0_carry__4_i_3_n_0;
  wire recon_error__0_carry__4_i_4_n_0;
  wire recon_error__0_carry__4_i_5_n_0;
  wire recon_error__0_carry__4_i_6_n_0;
  wire recon_error__0_carry__4_i_7_n_0;
  wire recon_error__0_carry__4_i_8_n_0;
  wire recon_error__0_carry__4_n_0;
  wire recon_error__0_carry__4_n_1;
  wire recon_error__0_carry__4_n_2;
  wire recon_error__0_carry__4_n_3;
  wire recon_error__0_carry__4_n_4;
  wire recon_error__0_carry__4_n_5;
  wire recon_error__0_carry__4_n_6;
  wire recon_error__0_carry__4_n_7;
  wire recon_error__0_carry__5_i_1_n_0;
  wire recon_error__0_carry__5_i_2_n_0;
  wire recon_error__0_carry__5_i_3_n_0;
  wire recon_error__0_carry__5_i_4_n_0;
  wire recon_error__0_carry__5_i_5_n_0;
  wire recon_error__0_carry__5_i_6_n_0;
  wire recon_error__0_carry__5_i_7_n_0;
  wire recon_error__0_carry__5_i_8_n_0;
  wire recon_error__0_carry__5_n_0;
  wire recon_error__0_carry__5_n_1;
  wire recon_error__0_carry__5_n_2;
  wire recon_error__0_carry__5_n_3;
  wire recon_error__0_carry__5_n_4;
  wire recon_error__0_carry__5_n_5;
  wire recon_error__0_carry__5_n_6;
  wire recon_error__0_carry__5_n_7;
  wire recon_error__0_carry__6_i_1_n_0;
  wire recon_error__0_carry__6_i_2_n_0;
  wire recon_error__0_carry__6_i_3_n_0;
  wire recon_error__0_carry__6_i_4_n_0;
  wire recon_error__0_carry__6_i_5_n_0;
  wire recon_error__0_carry__6_i_6_n_0;
  wire recon_error__0_carry__6_i_7_n_0;
  wire recon_error__0_carry__6_n_2;
  wire recon_error__0_carry__6_n_3;
  wire recon_error__0_carry__6_n_4;
  wire recon_error__0_carry__6_n_5;
  wire recon_error__0_carry__6_n_6;
  wire recon_error__0_carry__6_n_7;
  wire recon_error__0_carry_i_1_n_0;
  wire recon_error__0_carry_i_2_n_0;
  wire recon_error__0_carry_i_3_n_0;
  wire recon_error__0_carry_i_4_n_0;
  wire recon_error__0_carry_i_5_n_0;
  wire recon_error__0_carry_i_6_n_0;
  wire recon_error__0_carry_i_7_n_0;
  wire recon_error__0_carry_i_8_n_0;
  wire recon_error__0_carry_i_9_n_0;
  wire recon_error__0_carry_n_0;
  wire recon_error__0_carry_n_1;
  wire recon_error__0_carry_n_2;
  wire recon_error__0_carry_n_3;
  wire recon_error__0_carry_n_4;
  wire recon_error__0_carry_n_5;
  wire recon_error__0_carry_n_6;
  wire recon_error__0_carry_n_7;
  wire recon_error_carry__0_i_1_n_0;
  wire recon_error_carry__0_i_2_n_0;
  wire recon_error_carry__0_i_3_n_0;
  wire recon_error_carry__0_i_4_n_0;
  wire recon_error_carry__0_i_5_n_0;
  wire recon_error_carry__0_i_6_n_0;
  wire recon_error_carry__0_i_7_n_0;
  wire recon_error_carry__0_i_8_n_0;
  wire recon_error_carry__0_n_0;
  wire recon_error_carry__0_n_1;
  wire recon_error_carry__0_n_2;
  wire recon_error_carry__0_n_3;
  wire recon_error_carry__0_n_4;
  wire recon_error_carry__0_n_5;
  wire recon_error_carry__0_n_6;
  wire recon_error_carry__0_n_7;
  wire recon_error_carry__1_i_1_n_0;
  wire recon_error_carry__1_i_2_n_0;
  wire recon_error_carry__1_i_3_n_0;
  wire recon_error_carry__1_i_4_n_0;
  wire recon_error_carry__1_i_5_n_0;
  wire recon_error_carry__1_i_6_n_0;
  wire recon_error_carry__1_i_7_n_0;
  wire recon_error_carry__1_i_8_n_0;
  wire recon_error_carry__1_n_0;
  wire recon_error_carry__1_n_1;
  wire recon_error_carry__1_n_2;
  wire recon_error_carry__1_n_3;
  wire recon_error_carry__1_n_4;
  wire recon_error_carry__1_n_5;
  wire recon_error_carry__1_n_6;
  wire recon_error_carry__1_n_7;
  wire recon_error_carry__2_i_1_n_0;
  wire recon_error_carry__2_i_2_n_0;
  wire recon_error_carry__2_i_3_n_0;
  wire recon_error_carry__2_i_4_n_0;
  wire recon_error_carry__2_i_5_n_0;
  wire recon_error_carry__2_i_6_n_0;
  wire recon_error_carry__2_i_7_n_0;
  wire recon_error_carry__2_i_8_n_0;
  wire recon_error_carry__2_n_0;
  wire recon_error_carry__2_n_1;
  wire recon_error_carry__2_n_2;
  wire recon_error_carry__2_n_3;
  wire recon_error_carry__2_n_4;
  wire recon_error_carry__2_n_5;
  wire recon_error_carry__2_n_6;
  wire recon_error_carry__2_n_7;
  wire recon_error_carry__3_i_1_n_0;
  wire recon_error_carry__3_i_2_n_0;
  wire recon_error_carry__3_i_3_n_0;
  wire recon_error_carry__3_i_4_n_0;
  wire recon_error_carry__3_i_5_n_0;
  wire recon_error_carry__3_i_6_n_0;
  wire recon_error_carry__3_i_7_n_0;
  wire recon_error_carry__3_i_8_n_0;
  wire recon_error_carry__3_n_0;
  wire recon_error_carry__3_n_1;
  wire recon_error_carry__3_n_2;
  wire recon_error_carry__3_n_3;
  wire recon_error_carry__3_n_4;
  wire recon_error_carry__3_n_5;
  wire recon_error_carry__3_n_6;
  wire recon_error_carry__3_n_7;
  wire recon_error_carry__4_i_1_n_0;
  wire recon_error_carry__4_i_2_n_0;
  wire recon_error_carry__4_i_3_n_0;
  wire recon_error_carry__4_i_4_n_0;
  wire recon_error_carry__4_i_5_n_0;
  wire recon_error_carry__4_i_6_n_0;
  wire recon_error_carry__4_i_7_n_0;
  wire recon_error_carry__4_i_8_n_0;
  wire recon_error_carry__4_n_0;
  wire recon_error_carry__4_n_1;
  wire recon_error_carry__4_n_2;
  wire recon_error_carry__4_n_3;
  wire recon_error_carry__4_n_4;
  wire recon_error_carry__4_n_5;
  wire recon_error_carry__4_n_6;
  wire recon_error_carry__4_n_7;
  wire recon_error_carry__5_i_1_n_0;
  wire recon_error_carry__5_i_2_n_0;
  wire recon_error_carry__5_i_3_n_0;
  wire recon_error_carry__5_i_4_n_0;
  wire recon_error_carry__5_i_5_n_0;
  wire recon_error_carry__5_i_6_n_0;
  wire recon_error_carry__5_i_7_n_0;
  wire recon_error_carry__5_i_8_n_0;
  wire recon_error_carry__5_i_9_n_0;
  wire recon_error_carry__5_n_0;
  wire recon_error_carry__5_n_1;
  wire recon_error_carry__5_n_2;
  wire recon_error_carry__5_n_3;
  wire recon_error_carry__5_n_4;
  wire recon_error_carry__5_n_5;
  wire recon_error_carry__5_n_6;
  wire recon_error_carry__5_n_7;
  wire recon_error_carry__6_i_1_n_0;
  wire recon_error_carry__6_i_2_n_0;
  wire recon_error_carry__6_i_3_n_0;
  wire recon_error_carry__6_i_4_n_0;
  wire recon_error_carry__6_i_5_n_0;
  wire recon_error_carry__6_i_6_n_0;
  wire recon_error_carry__6_i_7_n_0;
  wire recon_error_carry__6_n_2;
  wire recon_error_carry__6_n_3;
  wire recon_error_carry__6_n_4;
  wire recon_error_carry__6_n_5;
  wire recon_error_carry__6_n_6;
  wire recon_error_carry__6_n_7;
  wire recon_error_carry_i_1_n_0;
  wire recon_error_carry_i_2_n_0;
  wire recon_error_carry_i_3_n_0;
  wire recon_error_carry_i_4_n_0;
  wire recon_error_carry_i_5_n_0;
  wire recon_error_carry_i_6_n_0;
  wire recon_error_carry_i_7_n_0;
  wire recon_error_carry_i_8_n_0;
  wire recon_error_carry_n_0;
  wire recon_error_carry_n_1;
  wire recon_error_carry_n_2;
  wire recon_error_carry_n_3;
  wire recon_error_carry_n_4;
  wire recon_error_carry_n_5;
  wire recon_error_carry_n_6;
  wire recon_error_carry_n_7;
  wire [7:3]NLW_capacity_ok_carry_CO_UNCONNECTED;
  wire [7:0]NLW_capacity_ok_carry_O_UNCONNECTED;
  wire [7:0]NLW_overbound_ok_carry_O_UNCONNECTED;
  wire [7:0]NLW_overbound_ok_carry__0_O_UNCONNECTED;
  wire [7:0]NLW_overbound_ok_carry__1_O_UNCONNECTED;
  wire [7:7]NLW_overbound_ok_carry__2_CO_UNCONNECTED;
  wire [7:0]NLW_overbound_ok_carry__2_O_UNCONNECTED;
  wire [7:6]NLW_overbound_ok_carry__2_i_9_CO_UNCONNECTED;
  wire [7:7]NLW_overbound_ok_carry__2_i_9_O_UNCONNECTED;
  wire [7:5]\NLW_recon_buf_reg[0][63]_i_3_CO_UNCONNECTED ;
  wire [7:6]\NLW_recon_buf_reg[0][63]_i_3_O_UNCONNECTED ;
  wire [7:1]NLW_recon_error__0_carry_O_UNCONNECTED;
  wire [7:0]NLW_recon_error__0_carry__0_O_UNCONNECTED;
  wire [7:0]NLW_recon_error__0_carry__1_O_UNCONNECTED;
  wire [7:0]NLW_recon_error__0_carry__2_O_UNCONNECTED;
  wire [7:0]NLW_recon_error__0_carry__3_O_UNCONNECTED;
  wire [7:0]NLW_recon_error__0_carry__4_O_UNCONNECTED;
  wire [7:6]NLW_recon_error__0_carry__6_CO_UNCONNECTED;
  wire [7:7]NLW_recon_error__0_carry__6_O_UNCONNECTED;
  wire [0:0]NLW_recon_error_carry_O_UNCONNECTED;
  wire [7:6]NLW_recon_error_carry__6_CO_UNCONNECTED;
  wire [7:7]NLW_recon_error_carry__6_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 capacity_ok_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({NLW_capacity_ok_carry_CO_UNCONNECTED[7:3],capacity_ok,capacity_ok_carry_n_6,capacity_ok_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,capacity_ok_carry_i_1_n_0}),
        .O(NLW_capacity_ok_carry_O_UNCONNECTED[7:0]),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,capacity_ok_carry_i_2_n_0,capacity_ok_carry_i_3_n_0,capacity_ok_carry_i_4_n_0}));
  LUT5 #(
    .INIT(32'hFFFF1080)) 
    capacity_ok_carry_i_1
       (.I0(abs_diff0[59]),
        .I1(abs_diff0[60]),
        .I2(diff_r[63]),
        .I3(capacity_ok_carry_i_5_n_0),
        .I4(capacity_ok_carry_i_6_n_0),
        .O(capacity_ok_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT3 #(
    .INIT(8'hF7)) 
    capacity_ok_carry_i_10
       (.I0(abs_diff0[60]),
        .I1(abs_diff0[59]),
        .I2(capacity_ok_carry_i_5_n_0),
        .O(capacity_ok_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    capacity_ok_carry_i_11
       (.I0(diff_r[58]),
        .I1(diff_r[56]),
        .I2(\code_bullet_r[5]_i_3_n_0 ),
        .I3(diff_r[55]),
        .I4(diff_r[57]),
        .I5(diff_r[59]),
        .O(capacity_ok_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    capacity_ok_carry_i_12
       (.I0(abs_diff0[55]),
        .I1(abs_diff0[56]),
        .I2(abs_diff0[57]),
        .I3(abs_diff0[58]),
        .I4(abs_diff0[54]),
        .I5(abs_diff0[53]),
        .O(capacity_ok_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h4F4F404F4F4F4F4F)) 
    capacity_ok_carry_i_2
       (.I0(abs_diff0[63]),
        .I1(capacity_ok_carry_i_7_n_0),
        .I2(diff_r[63]),
        .I3(diff_r[61]),
        .I4(\quant_diff_r[63]_i_2_n_0 ),
        .I5(diff_r[62]),
        .O(capacity_ok_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hEEEFEEEEFEEEEEEE)) 
    capacity_ok_carry_i_3
       (.I0(capacity_ok_carry_i_8_n_0),
        .I1(capacity_ok_carry_i_9_n_0),
        .I2(abs_diff0[61]),
        .I3(abs_diff0[62]),
        .I4(diff_r[63]),
        .I5(capacity_ok_carry_i_10_n_0),
        .O(capacity_ok_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h00F0000F44444444)) 
    capacity_ok_carry_i_4
       (.I0(diff_r[60]),
        .I1(capacity_ok_carry_i_11_n_0),
        .I2(capacity_ok_carry_i_5_n_0),
        .I3(abs_diff0[60]),
        .I4(abs_diff0[59]),
        .I5(diff_r[63]),
        .O(capacity_ok_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    capacity_ok_carry_i_5
       (.I0(capacity_ok_carry_i_12_n_0),
        .I1(abs_diff0[49]),
        .I2(abs_diff0[50]),
        .I3(abs_diff0[51]),
        .I4(abs_diff0[52]),
        .O(capacity_ok_carry_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT4 #(
    .INIT(16'h0410)) 
    capacity_ok_carry_i_6
       (.I0(diff_r[63]),
        .I1(diff_r[59]),
        .I2(\code_bullet_r[9]_i_5_n_0 ),
        .I3(diff_r[60]),
        .O(capacity_ok_carry_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    capacity_ok_carry_i_7
       (.I0(abs_diff0[62]),
        .I1(abs_diff0[61]),
        .I2(capacity_ok_carry_i_5_n_0),
        .I3(abs_diff0[59]),
        .I4(abs_diff0[60]),
        .O(capacity_ok_carry_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT4 #(
    .INIT(16'h0020)) 
    capacity_ok_carry_i_8
       (.I0(diff_r[62]),
        .I1(\quant_diff_r[63]_i_2_n_0 ),
        .I2(diff_r[61]),
        .I3(diff_r[63]),
        .O(capacity_ok_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    capacity_ok_carry_i_9
       (.I0(diff_r[63]),
        .I1(diff_r[61]),
        .I2(diff_r[62]),
        .I3(\quant_diff_r[63]_i_2_n_0 ),
        .O(capacity_ok_carry_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT5 #(
    .INIT(32'h55AA3C3C)) 
    \code_bullet_r[0]_i_1 
       (.I0(abs_diff0[50]),
        .I1(diff_r[49]),
        .I2(diff_r[50]),
        .I3(abs_diff0[49]),
        .I4(diff_r[63]),
        .O(quant_diff_comb[50]));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \code_bullet_r[1]_i_1 
       (.I0(abs_diff0[50]),
        .I1(abs_diff0[49]),
        .I2(diff_r[63]),
        .I3(abs_diff0[51]),
        .I4(\code_bullet_r[1]_i_2_n_0 ),
        .I5(diff_r[51]),
        .O(quant_diff_comb[51]));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \code_bullet_r[1]_i_2 
       (.I0(diff_r[49]),
        .I1(diff_r[50]),
        .O(\code_bullet_r[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7B48487B)) 
    \code_bullet_r[2]_i_1 
       (.I0(\code_bullet_r[2]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[52]),
        .I3(\code_bullet_r[2]_i_3_n_0 ),
        .I4(diff_r[52]),
        .O(quant_diff_comb[52]));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \code_bullet_r[2]_i_2 
       (.I0(abs_diff0[49]),
        .I1(abs_diff0[50]),
        .I2(abs_diff0[51]),
        .O(\code_bullet_r[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \code_bullet_r[2]_i_3 
       (.I0(diff_r[50]),
        .I1(diff_r[49]),
        .I2(diff_r[51]),
        .O(\code_bullet_r[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \code_bullet_r[3]_i_1 
       (.I0(\code_bullet_r[2]_i_2_n_0 ),
        .I1(abs_diff0[52]),
        .I2(diff_r[63]),
        .I3(abs_diff0[53]),
        .I4(\code_bullet_r[3]_i_2_n_0 ),
        .I5(diff_r[53]),
        .O(quant_diff_comb[53]));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \code_bullet_r[3]_i_2 
       (.I0(diff_r[51]),
        .I1(diff_r[49]),
        .I2(diff_r[50]),
        .I3(diff_r[52]),
        .O(\code_bullet_r[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7B48487B)) 
    \code_bullet_r[4]_i_1 
       (.I0(\code_bullet_r[4]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[54]),
        .I3(\code_bullet_r[4]_i_3_n_0 ),
        .I4(diff_r[54]),
        .O(quant_diff_comb[54]));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \code_bullet_r[4]_i_2 
       (.I0(abs_diff0[49]),
        .I1(abs_diff0[50]),
        .I2(abs_diff0[51]),
        .I3(abs_diff0[52]),
        .I4(abs_diff0[53]),
        .O(\code_bullet_r[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \code_bullet_r[4]_i_3 
       (.I0(diff_r[52]),
        .I1(diff_r[50]),
        .I2(diff_r[49]),
        .I3(diff_r[51]),
        .I4(diff_r[53]),
        .O(\code_bullet_r[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h7B48487B)) 
    \code_bullet_r[5]_i_1 
       (.I0(\code_bullet_r[5]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[55]),
        .I3(\code_bullet_r[5]_i_3_n_0 ),
        .I4(diff_r[55]),
        .O(quant_diff_comb[55]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \code_bullet_r[5]_i_2 
       (.I0(abs_diff0[53]),
        .I1(abs_diff0[52]),
        .I2(abs_diff0[51]),
        .I3(abs_diff0[50]),
        .I4(abs_diff0[49]),
        .I5(abs_diff0[54]),
        .O(\code_bullet_r[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \code_bullet_r[5]_i_3 
       (.I0(diff_r[53]),
        .I1(diff_r[51]),
        .I2(diff_r[49]),
        .I3(diff_r[50]),
        .I4(diff_r[52]),
        .I5(diff_r[54]),
        .O(\code_bullet_r[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \code_bullet_r[6]_i_1 
       (.I0(\code_bullet_r[5]_i_2_n_0 ),
        .I1(abs_diff0[55]),
        .I2(diff_r[63]),
        .I3(abs_diff0[56]),
        .I4(\code_bullet_r[6]_i_2_n_0 ),
        .I5(diff_r[56]),
        .O(quant_diff_comb[56]));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \code_bullet_r[6]_i_2 
       (.I0(\code_bullet_r[5]_i_3_n_0 ),
        .I1(diff_r[55]),
        .O(\code_bullet_r[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7B48487B)) 
    \code_bullet_r[7]_i_1 
       (.I0(\code_bullet_r[7]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[57]),
        .I3(\code_bullet_r[7]_i_3_n_0 ),
        .I4(diff_r[57]),
        .O(quant_diff_comb[57]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \code_bullet_r[7]_i_2 
       (.I0(abs_diff0[55]),
        .I1(abs_diff0[53]),
        .I2(abs_diff0[52]),
        .I3(\code_bullet_r[2]_i_2_n_0 ),
        .I4(abs_diff0[54]),
        .I5(abs_diff0[56]),
        .O(\code_bullet_r[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \code_bullet_r[7]_i_3 
       (.I0(diff_r[55]),
        .I1(\code_bullet_r[5]_i_3_n_0 ),
        .I2(diff_r[56]),
        .O(\code_bullet_r[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \code_bullet_r[8]_i_1 
       (.I0(\code_bullet_r[7]_i_2_n_0 ),
        .I1(abs_diff0[57]),
        .I2(diff_r[63]),
        .I3(abs_diff0[58]),
        .I4(\code_bullet_r[8]_i_2_n_0 ),
        .I5(diff_r[58]),
        .O(quant_diff_comb[58]));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT4 #(
    .INIT(16'hDFFF)) 
    \code_bullet_r[8]_i_2 
       (.I0(diff_r[56]),
        .I1(\code_bullet_r[5]_i_3_n_0 ),
        .I2(diff_r[55]),
        .I3(diff_r[57]),
        .O(\code_bullet_r[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000A2AAA2AAA2AA)) 
    \code_bullet_r[9]_i_1 
       (.I0(diff_valid_r),
        .I1(quant_code_valid),
        .I2(code_valid_r_reg_0),
        .I3(lut_valid_r),
        .I4(quant_diff_valid),
        .I5(\code_bullet_r_reg[9]_0 ),
        .O(E));
  LUT5 #(
    .INIT(32'hAA3C553C)) 
    \code_bullet_r[9]_i_2 
       (.I0(\code_bullet_r[9]_i_4_n_0 ),
        .I1(diff_r[59]),
        .I2(\code_bullet_r[9]_i_5_n_0 ),
        .I3(diff_r[63]),
        .I4(abs_diff0[59]),
        .O(code_bullet_comb));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \code_bullet_r[9]_i_4 
       (.I0(\code_bullet_r[7]_i_2_n_0 ),
        .I1(abs_diff0[57]),
        .I2(abs_diff0[58]),
        .O(\code_bullet_r[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \code_bullet_r[9]_i_5 
       (.I0(diff_r[57]),
        .I1(diff_r[55]),
        .I2(\code_bullet_r[5]_i_3_n_0 ),
        .I3(diff_r[56]),
        .I4(diff_r[58]),
        .O(\code_bullet_r[9]_i_5_n_0 ));
  FDRE \code_bullet_r_reg[0] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[50]),
        .Q(quant_code[0]),
        .R(SR));
  FDRE \code_bullet_r_reg[1] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[51]),
        .Q(quant_code[1]),
        .R(SR));
  FDRE \code_bullet_r_reg[2] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[52]),
        .Q(quant_code[2]),
        .R(SR));
  FDRE \code_bullet_r_reg[3] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[53]),
        .Q(quant_code[3]),
        .R(SR));
  FDRE \code_bullet_r_reg[4] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[54]),
        .Q(quant_code[4]),
        .R(SR));
  FDRE \code_bullet_r_reg[5] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[55]),
        .Q(quant_code[5]),
        .R(SR));
  FDRE \code_bullet_r_reg[6] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[56]),
        .Q(quant_code[6]),
        .R(SR));
  FDRE \code_bullet_r_reg[7] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[57]),
        .Q(quant_code[7]),
        .R(SR));
  FDRE \code_bullet_r_reg[8] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[58]),
        .Q(quant_code[8]),
        .R(SR));
  FDRE \code_bullet_r_reg[9] 
       (.C(clk),
        .CE(E),
        .D(code_bullet_comb),
        .Q(quant_code[9]),
        .R(SR));
  LUT4 #(
    .INIT(16'hBAAA)) 
    code_valid_r_i_1
       (.I0(E),
        .I1(code_valid_r_reg_0),
        .I2(lut_valid_r),
        .I3(quant_code_valid),
        .O(code_valid_r_i_1_n_0));
  FDRE code_valid_r_reg
       (.C(clk),
        .CE(1'b1),
        .D(code_valid_r_i_1_n_0),
        .Q(quant_code_valid),
        .R(SR));
  FDRE \data_out_r_reg[0] 
       (.C(clk),
        .CE(E),
        .D(data_r[0]),
        .Q(quant_data_out[0]),
        .R(SR));
  FDRE \data_out_r_reg[10] 
       (.C(clk),
        .CE(E),
        .D(data_r[10]),
        .Q(quant_data_out[10]),
        .R(SR));
  FDRE \data_out_r_reg[11] 
       (.C(clk),
        .CE(E),
        .D(data_r[11]),
        .Q(quant_data_out[11]),
        .R(SR));
  FDRE \data_out_r_reg[12] 
       (.C(clk),
        .CE(E),
        .D(data_r[12]),
        .Q(quant_data_out[12]),
        .R(SR));
  FDRE \data_out_r_reg[13] 
       (.C(clk),
        .CE(E),
        .D(data_r[13]),
        .Q(quant_data_out[13]),
        .R(SR));
  FDRE \data_out_r_reg[14] 
       (.C(clk),
        .CE(E),
        .D(data_r[14]),
        .Q(quant_data_out[14]),
        .R(SR));
  FDRE \data_out_r_reg[15] 
       (.C(clk),
        .CE(E),
        .D(data_r[15]),
        .Q(quant_data_out[15]),
        .R(SR));
  FDRE \data_out_r_reg[16] 
       (.C(clk),
        .CE(E),
        .D(data_r[16]),
        .Q(quant_data_out[16]),
        .R(SR));
  FDRE \data_out_r_reg[17] 
       (.C(clk),
        .CE(E),
        .D(data_r[17]),
        .Q(quant_data_out[17]),
        .R(SR));
  FDRE \data_out_r_reg[18] 
       (.C(clk),
        .CE(E),
        .D(data_r[18]),
        .Q(quant_data_out[18]),
        .R(SR));
  FDRE \data_out_r_reg[19] 
       (.C(clk),
        .CE(E),
        .D(data_r[19]),
        .Q(quant_data_out[19]),
        .R(SR));
  FDRE \data_out_r_reg[1] 
       (.C(clk),
        .CE(E),
        .D(data_r[1]),
        .Q(quant_data_out[1]),
        .R(SR));
  FDRE \data_out_r_reg[20] 
       (.C(clk),
        .CE(E),
        .D(data_r[20]),
        .Q(quant_data_out[20]),
        .R(SR));
  FDRE \data_out_r_reg[21] 
       (.C(clk),
        .CE(E),
        .D(data_r[21]),
        .Q(quant_data_out[21]),
        .R(SR));
  FDRE \data_out_r_reg[22] 
       (.C(clk),
        .CE(E),
        .D(data_r[22]),
        .Q(quant_data_out[22]),
        .R(SR));
  FDRE \data_out_r_reg[23] 
       (.C(clk),
        .CE(E),
        .D(data_r[23]),
        .Q(quant_data_out[23]),
        .R(SR));
  FDRE \data_out_r_reg[24] 
       (.C(clk),
        .CE(E),
        .D(data_r[24]),
        .Q(quant_data_out[24]),
        .R(SR));
  FDRE \data_out_r_reg[25] 
       (.C(clk),
        .CE(E),
        .D(data_r[25]),
        .Q(quant_data_out[25]),
        .R(SR));
  FDRE \data_out_r_reg[26] 
       (.C(clk),
        .CE(E),
        .D(data_r[26]),
        .Q(quant_data_out[26]),
        .R(SR));
  FDRE \data_out_r_reg[27] 
       (.C(clk),
        .CE(E),
        .D(data_r[27]),
        .Q(quant_data_out[27]),
        .R(SR));
  FDRE \data_out_r_reg[28] 
       (.C(clk),
        .CE(E),
        .D(data_r[28]),
        .Q(quant_data_out[28]),
        .R(SR));
  FDRE \data_out_r_reg[29] 
       (.C(clk),
        .CE(E),
        .D(data_r[29]),
        .Q(quant_data_out[29]),
        .R(SR));
  FDRE \data_out_r_reg[2] 
       (.C(clk),
        .CE(E),
        .D(data_r[2]),
        .Q(quant_data_out[2]),
        .R(SR));
  FDRE \data_out_r_reg[30] 
       (.C(clk),
        .CE(E),
        .D(data_r[30]),
        .Q(quant_data_out[30]),
        .R(SR));
  FDRE \data_out_r_reg[31] 
       (.C(clk),
        .CE(E),
        .D(data_r[31]),
        .Q(quant_data_out[31]),
        .R(SR));
  FDRE \data_out_r_reg[32] 
       (.C(clk),
        .CE(E),
        .D(data_r[32]),
        .Q(quant_data_out[32]),
        .R(SR));
  FDRE \data_out_r_reg[33] 
       (.C(clk),
        .CE(E),
        .D(data_r[33]),
        .Q(quant_data_out[33]),
        .R(SR));
  FDRE \data_out_r_reg[34] 
       (.C(clk),
        .CE(E),
        .D(data_r[34]),
        .Q(quant_data_out[34]),
        .R(SR));
  FDRE \data_out_r_reg[35] 
       (.C(clk),
        .CE(E),
        .D(data_r[35]),
        .Q(quant_data_out[35]),
        .R(SR));
  FDRE \data_out_r_reg[36] 
       (.C(clk),
        .CE(E),
        .D(data_r[36]),
        .Q(quant_data_out[36]),
        .R(SR));
  FDRE \data_out_r_reg[37] 
       (.C(clk),
        .CE(E),
        .D(data_r[37]),
        .Q(quant_data_out[37]),
        .R(SR));
  FDRE \data_out_r_reg[38] 
       (.C(clk),
        .CE(E),
        .D(data_r[38]),
        .Q(quant_data_out[38]),
        .R(SR));
  FDRE \data_out_r_reg[39] 
       (.C(clk),
        .CE(E),
        .D(data_r[39]),
        .Q(quant_data_out[39]),
        .R(SR));
  FDRE \data_out_r_reg[3] 
       (.C(clk),
        .CE(E),
        .D(data_r[3]),
        .Q(quant_data_out[3]),
        .R(SR));
  FDRE \data_out_r_reg[40] 
       (.C(clk),
        .CE(E),
        .D(data_r[40]),
        .Q(quant_data_out[40]),
        .R(SR));
  FDRE \data_out_r_reg[41] 
       (.C(clk),
        .CE(E),
        .D(data_r[41]),
        .Q(quant_data_out[41]),
        .R(SR));
  FDRE \data_out_r_reg[42] 
       (.C(clk),
        .CE(E),
        .D(data_r[42]),
        .Q(quant_data_out[42]),
        .R(SR));
  FDRE \data_out_r_reg[43] 
       (.C(clk),
        .CE(E),
        .D(data_r[43]),
        .Q(quant_data_out[43]),
        .R(SR));
  FDRE \data_out_r_reg[44] 
       (.C(clk),
        .CE(E),
        .D(data_r[44]),
        .Q(quant_data_out[44]),
        .R(SR));
  FDRE \data_out_r_reg[45] 
       (.C(clk),
        .CE(E),
        .D(data_r[45]),
        .Q(quant_data_out[45]),
        .R(SR));
  FDRE \data_out_r_reg[46] 
       (.C(clk),
        .CE(E),
        .D(data_r[46]),
        .Q(quant_data_out[46]),
        .R(SR));
  FDRE \data_out_r_reg[47] 
       (.C(clk),
        .CE(E),
        .D(data_r[47]),
        .Q(quant_data_out[47]),
        .R(SR));
  FDRE \data_out_r_reg[48] 
       (.C(clk),
        .CE(E),
        .D(data_r[48]),
        .Q(quant_data_out[48]),
        .R(SR));
  FDRE \data_out_r_reg[49] 
       (.C(clk),
        .CE(E),
        .D(data_r[49]),
        .Q(quant_data_out[49]),
        .R(SR));
  FDRE \data_out_r_reg[4] 
       (.C(clk),
        .CE(E),
        .D(data_r[4]),
        .Q(quant_data_out[4]),
        .R(SR));
  FDRE \data_out_r_reg[50] 
       (.C(clk),
        .CE(E),
        .D(data_r[50]),
        .Q(quant_data_out[50]),
        .R(SR));
  FDRE \data_out_r_reg[51] 
       (.C(clk),
        .CE(E),
        .D(data_r[51]),
        .Q(quant_data_out[51]),
        .R(SR));
  FDRE \data_out_r_reg[52] 
       (.C(clk),
        .CE(E),
        .D(data_r[52]),
        .Q(quant_data_out[52]),
        .R(SR));
  FDRE \data_out_r_reg[53] 
       (.C(clk),
        .CE(E),
        .D(data_r[53]),
        .Q(quant_data_out[53]),
        .R(SR));
  FDRE \data_out_r_reg[54] 
       (.C(clk),
        .CE(E),
        .D(data_r[54]),
        .Q(quant_data_out[54]),
        .R(SR));
  FDRE \data_out_r_reg[55] 
       (.C(clk),
        .CE(E),
        .D(data_r[55]),
        .Q(quant_data_out[55]),
        .R(SR));
  FDRE \data_out_r_reg[56] 
       (.C(clk),
        .CE(E),
        .D(data_r[56]),
        .Q(quant_data_out[56]),
        .R(SR));
  FDRE \data_out_r_reg[57] 
       (.C(clk),
        .CE(E),
        .D(data_r[57]),
        .Q(quant_data_out[57]),
        .R(SR));
  FDRE \data_out_r_reg[58] 
       (.C(clk),
        .CE(E),
        .D(data_r[58]),
        .Q(quant_data_out[58]),
        .R(SR));
  FDRE \data_out_r_reg[59] 
       (.C(clk),
        .CE(E),
        .D(data_r[59]),
        .Q(quant_data_out[59]),
        .R(SR));
  FDRE \data_out_r_reg[5] 
       (.C(clk),
        .CE(E),
        .D(data_r[5]),
        .Q(quant_data_out[5]),
        .R(SR));
  FDRE \data_out_r_reg[60] 
       (.C(clk),
        .CE(E),
        .D(data_r[60]),
        .Q(quant_data_out[60]),
        .R(SR));
  FDRE \data_out_r_reg[61] 
       (.C(clk),
        .CE(E),
        .D(data_r[61]),
        .Q(quant_data_out[61]),
        .R(SR));
  FDRE \data_out_r_reg[62] 
       (.C(clk),
        .CE(E),
        .D(data_r[62]),
        .Q(quant_data_out[62]),
        .R(SR));
  FDRE \data_out_r_reg[63] 
       (.C(clk),
        .CE(E),
        .D(data_r[63]),
        .Q(quant_data_out[63]),
        .R(SR));
  FDRE \data_out_r_reg[6] 
       (.C(clk),
        .CE(E),
        .D(data_r[6]),
        .Q(quant_data_out[6]),
        .R(SR));
  FDRE \data_out_r_reg[7] 
       (.C(clk),
        .CE(E),
        .D(data_r[7]),
        .Q(quant_data_out[7]),
        .R(SR));
  FDRE \data_out_r_reg[8] 
       (.C(clk),
        .CE(E),
        .D(data_r[8]),
        .Q(quant_data_out[8]),
        .R(SR));
  FDRE \data_out_r_reg[9] 
       (.C(clk),
        .CE(E),
        .D(data_r[9]),
        .Q(quant_data_out[9]),
        .R(SR));
  FDRE \data_r_reg[0] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [0]),
        .Q(data_r[0]),
        .R(SR));
  FDRE \data_r_reg[10] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [10]),
        .Q(data_r[10]),
        .R(SR));
  FDRE \data_r_reg[11] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [11]),
        .Q(data_r[11]),
        .R(SR));
  FDRE \data_r_reg[12] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [12]),
        .Q(data_r[12]),
        .R(SR));
  FDRE \data_r_reg[13] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [13]),
        .Q(data_r[13]),
        .R(SR));
  FDRE \data_r_reg[14] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [14]),
        .Q(data_r[14]),
        .R(SR));
  FDRE \data_r_reg[15] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [15]),
        .Q(data_r[15]),
        .R(SR));
  FDRE \data_r_reg[16] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [16]),
        .Q(data_r[16]),
        .R(SR));
  FDRE \data_r_reg[17] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [17]),
        .Q(data_r[17]),
        .R(SR));
  FDRE \data_r_reg[18] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [18]),
        .Q(data_r[18]),
        .R(SR));
  FDRE \data_r_reg[19] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [19]),
        .Q(data_r[19]),
        .R(SR));
  FDRE \data_r_reg[1] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [1]),
        .Q(data_r[1]),
        .R(SR));
  FDRE \data_r_reg[20] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [20]),
        .Q(data_r[20]),
        .R(SR));
  FDRE \data_r_reg[21] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [21]),
        .Q(data_r[21]),
        .R(SR));
  FDRE \data_r_reg[22] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [22]),
        .Q(data_r[22]),
        .R(SR));
  FDRE \data_r_reg[23] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [23]),
        .Q(data_r[23]),
        .R(SR));
  FDRE \data_r_reg[24] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [24]),
        .Q(data_r[24]),
        .R(SR));
  FDRE \data_r_reg[25] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [25]),
        .Q(data_r[25]),
        .R(SR));
  FDRE \data_r_reg[26] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [26]),
        .Q(data_r[26]),
        .R(SR));
  FDRE \data_r_reg[27] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [27]),
        .Q(data_r[27]),
        .R(SR));
  FDRE \data_r_reg[28] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [28]),
        .Q(data_r[28]),
        .R(SR));
  FDRE \data_r_reg[29] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [29]),
        .Q(data_r[29]),
        .R(SR));
  FDRE \data_r_reg[2] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [2]),
        .Q(data_r[2]),
        .R(SR));
  FDRE \data_r_reg[30] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [30]),
        .Q(data_r[30]),
        .R(SR));
  FDRE \data_r_reg[31] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [31]),
        .Q(data_r[31]),
        .R(SR));
  FDRE \data_r_reg[32] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [32]),
        .Q(data_r[32]),
        .R(SR));
  FDRE \data_r_reg[33] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [33]),
        .Q(data_r[33]),
        .R(SR));
  FDRE \data_r_reg[34] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [34]),
        .Q(data_r[34]),
        .R(SR));
  FDRE \data_r_reg[35] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [35]),
        .Q(data_r[35]),
        .R(SR));
  FDRE \data_r_reg[36] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [36]),
        .Q(data_r[36]),
        .R(SR));
  FDRE \data_r_reg[37] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [37]),
        .Q(data_r[37]),
        .R(SR));
  FDRE \data_r_reg[38] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [38]),
        .Q(data_r[38]),
        .R(SR));
  FDRE \data_r_reg[39] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [39]),
        .Q(data_r[39]),
        .R(SR));
  FDRE \data_r_reg[3] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [3]),
        .Q(data_r[3]),
        .R(SR));
  FDRE \data_r_reg[40] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [40]),
        .Q(data_r[40]),
        .R(SR));
  FDRE \data_r_reg[41] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [41]),
        .Q(data_r[41]),
        .R(SR));
  FDRE \data_r_reg[42] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [42]),
        .Q(data_r[42]),
        .R(SR));
  FDRE \data_r_reg[43] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [43]),
        .Q(data_r[43]),
        .R(SR));
  FDRE \data_r_reg[44] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [44]),
        .Q(data_r[44]),
        .R(SR));
  FDRE \data_r_reg[45] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [45]),
        .Q(data_r[45]),
        .R(SR));
  FDRE \data_r_reg[46] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [46]),
        .Q(data_r[46]),
        .R(SR));
  FDRE \data_r_reg[47] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [47]),
        .Q(data_r[47]),
        .R(SR));
  FDRE \data_r_reg[48] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [48]),
        .Q(data_r[48]),
        .R(SR));
  FDRE \data_r_reg[49] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [49]),
        .Q(data_r[49]),
        .R(SR));
  FDRE \data_r_reg[4] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [4]),
        .Q(data_r[4]),
        .R(SR));
  FDRE \data_r_reg[50] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [50]),
        .Q(data_r[50]),
        .R(SR));
  FDRE \data_r_reg[51] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [51]),
        .Q(data_r[51]),
        .R(SR));
  FDRE \data_r_reg[52] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [52]),
        .Q(data_r[52]),
        .R(SR));
  FDRE \data_r_reg[53] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [53]),
        .Q(data_r[53]),
        .R(SR));
  FDRE \data_r_reg[54] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [54]),
        .Q(data_r[54]),
        .R(SR));
  FDRE \data_r_reg[55] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [55]),
        .Q(data_r[55]),
        .R(SR));
  FDRE \data_r_reg[56] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [56]),
        .Q(data_r[56]),
        .R(SR));
  FDRE \data_r_reg[57] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [57]),
        .Q(data_r[57]),
        .R(SR));
  FDRE \data_r_reg[58] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [58]),
        .Q(data_r[58]),
        .R(SR));
  FDRE \data_r_reg[59] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [59]),
        .Q(data_r[59]),
        .R(SR));
  FDRE \data_r_reg[5] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [5]),
        .Q(data_r[5]),
        .R(SR));
  FDRE \data_r_reg[60] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [60]),
        .Q(data_r[60]),
        .R(SR));
  FDRE \data_r_reg[61] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [61]),
        .Q(data_r[61]),
        .R(SR));
  FDRE \data_r_reg[62] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [62]),
        .Q(data_r[62]),
        .R(SR));
  FDRE \data_r_reg[63] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [63]),
        .Q(data_r[63]),
        .R(SR));
  FDRE \data_r_reg[6] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [6]),
        .Q(data_r[6]),
        .R(SR));
  FDRE \data_r_reg[7] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [7]),
        .Q(data_r[7]),
        .R(SR));
  FDRE \data_r_reg[8] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [8]),
        .Q(data_r[8]),
        .R(SR));
  FDRE \data_r_reg[9] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\data_r_reg[63]_0 [9]),
        .Q(data_r[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_1
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[9]),
        .O(is_quantizable_r_reg_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_10
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[0]),
        .O(is_quantizable_r_reg_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_2
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[8]),
        .O(is_quantizable_r_reg_0[8]));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_3
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[7]),
        .O(is_quantizable_r_reg_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_4
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[6]),
        .O(is_quantizable_r_reg_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_5
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[5]),
        .O(is_quantizable_r_reg_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_6
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[4]),
        .O(is_quantizable_r_reg_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_7
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[3]),
        .O(is_quantizable_r_reg_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_8
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[2]),
        .O(is_quantizable_r_reg_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT2 #(
    .INIT(4'h8)) 
    data_reg_i_9
       (.I0(quant_is_quantizable_fb),
        .I1(quant_code[1]),
        .O(is_quantizable_r_reg_0[1]));
  FDRE \diff_r_reg[0] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [0]),
        .Q(diff_r[0]),
        .R(SR));
  FDRE \diff_r_reg[10] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [10]),
        .Q(diff_r[10]),
        .R(SR));
  FDRE \diff_r_reg[11] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [11]),
        .Q(diff_r[11]),
        .R(SR));
  FDRE \diff_r_reg[12] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [12]),
        .Q(diff_r[12]),
        .R(SR));
  FDRE \diff_r_reg[13] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [13]),
        .Q(diff_r[13]),
        .R(SR));
  FDRE \diff_r_reg[14] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [14]),
        .Q(diff_r[14]),
        .R(SR));
  FDRE \diff_r_reg[15] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [15]),
        .Q(diff_r[15]),
        .R(SR));
  FDRE \diff_r_reg[16] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [16]),
        .Q(diff_r[16]),
        .R(SR));
  FDRE \diff_r_reg[17] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [17]),
        .Q(diff_r[17]),
        .R(SR));
  FDRE \diff_r_reg[18] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [18]),
        .Q(diff_r[18]),
        .R(SR));
  FDRE \diff_r_reg[19] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [19]),
        .Q(diff_r[19]),
        .R(SR));
  FDRE \diff_r_reg[1] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [1]),
        .Q(diff_r[1]),
        .R(SR));
  FDRE \diff_r_reg[20] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [20]),
        .Q(diff_r[20]),
        .R(SR));
  FDRE \diff_r_reg[21] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [21]),
        .Q(diff_r[21]),
        .R(SR));
  FDRE \diff_r_reg[22] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [22]),
        .Q(diff_r[22]),
        .R(SR));
  FDRE \diff_r_reg[23] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [23]),
        .Q(diff_r[23]),
        .R(SR));
  FDRE \diff_r_reg[24] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [24]),
        .Q(diff_r[24]),
        .R(SR));
  FDRE \diff_r_reg[25] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [25]),
        .Q(diff_r[25]),
        .R(SR));
  FDRE \diff_r_reg[26] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [26]),
        .Q(diff_r[26]),
        .R(SR));
  FDRE \diff_r_reg[27] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [27]),
        .Q(diff_r[27]),
        .R(SR));
  FDRE \diff_r_reg[28] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [28]),
        .Q(diff_r[28]),
        .R(SR));
  FDRE \diff_r_reg[29] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [29]),
        .Q(diff_r[29]),
        .R(SR));
  FDRE \diff_r_reg[2] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [2]),
        .Q(diff_r[2]),
        .R(SR));
  FDRE \diff_r_reg[30] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [30]),
        .Q(diff_r[30]),
        .R(SR));
  FDRE \diff_r_reg[31] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [31]),
        .Q(diff_r[31]),
        .R(SR));
  FDRE \diff_r_reg[32] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [32]),
        .Q(diff_r[32]),
        .R(SR));
  FDRE \diff_r_reg[33] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [33]),
        .Q(diff_r[33]),
        .R(SR));
  FDRE \diff_r_reg[34] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [34]),
        .Q(diff_r[34]),
        .R(SR));
  FDRE \diff_r_reg[35] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [35]),
        .Q(diff_r[35]),
        .R(SR));
  FDRE \diff_r_reg[36] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [36]),
        .Q(diff_r[36]),
        .R(SR));
  FDRE \diff_r_reg[37] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [37]),
        .Q(diff_r[37]),
        .R(SR));
  FDRE \diff_r_reg[38] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [38]),
        .Q(diff_r[38]),
        .R(SR));
  FDRE \diff_r_reg[39] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [39]),
        .Q(diff_r[39]),
        .R(SR));
  FDRE \diff_r_reg[3] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [3]),
        .Q(diff_r[3]),
        .R(SR));
  FDRE \diff_r_reg[40] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [40]),
        .Q(diff_r[40]),
        .R(SR));
  FDRE \diff_r_reg[41] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [41]),
        .Q(diff_r[41]),
        .R(SR));
  FDRE \diff_r_reg[42] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [42]),
        .Q(diff_r[42]),
        .R(SR));
  FDRE \diff_r_reg[43] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [43]),
        .Q(diff_r[43]),
        .R(SR));
  FDRE \diff_r_reg[44] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [44]),
        .Q(diff_r[44]),
        .R(SR));
  FDRE \diff_r_reg[45] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [45]),
        .Q(diff_r[45]),
        .R(SR));
  FDRE \diff_r_reg[46] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [46]),
        .Q(diff_r[46]),
        .R(SR));
  FDRE \diff_r_reg[47] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [47]),
        .Q(diff_r[47]),
        .R(SR));
  FDRE \diff_r_reg[48] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [48]),
        .Q(diff_r[48]),
        .R(SR));
  FDRE \diff_r_reg[49] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [49]),
        .Q(diff_r[49]),
        .R(SR));
  FDRE \diff_r_reg[4] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [4]),
        .Q(diff_r[4]),
        .R(SR));
  FDRE \diff_r_reg[50] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [50]),
        .Q(diff_r[50]),
        .R(SR));
  FDRE \diff_r_reg[51] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [51]),
        .Q(diff_r[51]),
        .R(SR));
  FDRE \diff_r_reg[52] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [52]),
        .Q(diff_r[52]),
        .R(SR));
  FDRE \diff_r_reg[53] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [53]),
        .Q(diff_r[53]),
        .R(SR));
  FDRE \diff_r_reg[54] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [54]),
        .Q(diff_r[54]),
        .R(SR));
  FDRE \diff_r_reg[55] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [55]),
        .Q(diff_r[55]),
        .R(SR));
  FDRE \diff_r_reg[56] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [56]),
        .Q(diff_r[56]),
        .R(SR));
  FDRE \diff_r_reg[57] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [57]),
        .Q(diff_r[57]),
        .R(SR));
  FDRE \diff_r_reg[58] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [58]),
        .Q(diff_r[58]),
        .R(SR));
  FDRE \diff_r_reg[59] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [59]),
        .Q(diff_r[59]),
        .R(SR));
  FDRE \diff_r_reg[5] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [5]),
        .Q(diff_r[5]),
        .R(SR));
  FDRE \diff_r_reg[60] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [60]),
        .Q(diff_r[60]),
        .R(SR));
  FDRE \diff_r_reg[61] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [61]),
        .Q(diff_r[61]),
        .R(SR));
  FDRE \diff_r_reg[62] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [62]),
        .Q(diff_r[62]),
        .R(SR));
  FDRE \diff_r_reg[63] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [63]),
        .Q(diff_r[63]),
        .R(SR));
  FDRE \diff_r_reg[6] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [6]),
        .Q(diff_r[6]),
        .R(SR));
  FDRE \diff_r_reg[7] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [7]),
        .Q(diff_r[7]),
        .R(SR));
  FDRE \diff_r_reg[8] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [8]),
        .Q(diff_r[8]),
        .R(SR));
  FDRE \diff_r_reg[9] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\diff_r_reg[63]_1 [9]),
        .Q(diff_r[9]),
        .R(SR));
  FDRE diff_valid_r_reg
       (.C(clk),
        .CE(1'b1),
        .D(diff_valid_r_reg_0),
        .Q(diff_valid_r),
        .R(SR));
  LUT2 #(
    .INIT(4'h8)) 
    is_quantizable_r_i_1
       (.I0(capacity_ok),
        .I1(overbound_ok),
        .O(is_quantizable_comb));
  FDRE is_quantizable_r_reg
       (.C(clk),
        .CE(E),
        .D(is_quantizable_comb),
        .Q(quant_is_quantizable_fb),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[0]_i_1 
       (.I0(quant_data_out[0]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[10]_i_1 
       (.I0(quant_data_out[10]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [10]));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[11]_i_1 
       (.I0(quant_data_out[11]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [11]));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[12]_i_1 
       (.I0(quant_data_out[12]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [12]));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[13]_i_1 
       (.I0(quant_data_out[13]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [13]));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[14]_i_1 
       (.I0(quant_data_out[14]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [14]));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[15]_i_1 
       (.I0(quant_data_out[15]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [15]));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[16]_i_1 
       (.I0(quant_data_out[16]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [16]));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[17]_i_1 
       (.I0(quant_data_out[17]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [17]));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[18]_i_1 
       (.I0(quant_data_out[18]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [18]));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[19]_i_1 
       (.I0(quant_data_out[19]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [19]));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[1]_i_1 
       (.I0(quant_data_out[1]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[20]_i_1 
       (.I0(quant_data_out[20]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [20]));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[21]_i_1 
       (.I0(quant_data_out[21]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [21]));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[22]_i_1 
       (.I0(quant_data_out[22]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [22]));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[23]_i_1 
       (.I0(quant_data_out[23]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [23]));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[24]_i_1 
       (.I0(quant_data_out[24]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [24]));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[25]_i_1 
       (.I0(quant_data_out[25]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [25]));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[26]_i_1 
       (.I0(quant_data_out[26]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [26]));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[27]_i_1 
       (.I0(quant_data_out[27]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [27]));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[28]_i_1 
       (.I0(quant_data_out[28]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [28]));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[29]_i_1 
       (.I0(quant_data_out[29]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [29]));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[2]_i_1 
       (.I0(quant_data_out[2]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[30]_i_1 
       (.I0(quant_data_out[30]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [30]));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[31]_i_1 
       (.I0(quant_data_out[31]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [31]));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[32]_i_1 
       (.I0(quant_data_out[32]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [32]));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[33]_i_1 
       (.I0(quant_data_out[33]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [33]));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[34]_i_1 
       (.I0(quant_data_out[34]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [34]));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[35]_i_1 
       (.I0(quant_data_out[35]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [35]));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[36]_i_1 
       (.I0(quant_data_out[36]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [36]));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[37]_i_1 
       (.I0(quant_data_out[37]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [37]));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[38]_i_1 
       (.I0(quant_data_out[38]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [38]));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[39]_i_1 
       (.I0(quant_data_out[39]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [39]));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[3]_i_1 
       (.I0(quant_data_out[3]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[40]_i_1 
       (.I0(quant_data_out[40]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [40]));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[41]_i_1 
       (.I0(quant_data_out[41]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [41]));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[42]_i_1 
       (.I0(quant_data_out[42]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [42]));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[43]_i_1 
       (.I0(quant_data_out[43]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [43]));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[44]_i_1 
       (.I0(quant_data_out[44]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [44]));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[45]_i_1 
       (.I0(quant_data_out[45]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [45]));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[46]_i_1 
       (.I0(quant_data_out[46]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [46]));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[47]_i_1 
       (.I0(quant_data_out[47]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [47]));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[48]_i_1 
       (.I0(quant_data_out[48]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [48]));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[49]_i_1 
       (.I0(quant_data_out[49]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [49]));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[4]_i_1 
       (.I0(quant_data_out[4]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [4]));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[50]_i_1 
       (.I0(quant_data_out[50]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [50]));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[51]_i_1 
       (.I0(quant_data_out[51]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [51]));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[52]_i_1 
       (.I0(quant_data_out[52]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [52]));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[53]_i_1 
       (.I0(quant_data_out[53]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [53]));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[54]_i_1 
       (.I0(quant_data_out[54]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [54]));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[55]_i_1 
       (.I0(quant_data_out[55]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [55]));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[56]_i_1 
       (.I0(quant_data_out[56]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [56]));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[57]_i_1 
       (.I0(quant_data_out[57]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [57]));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[58]_i_1 
       (.I0(quant_data_out[58]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [58]));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[59]_i_1 
       (.I0(quant_data_out[59]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [59]));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[5]_i_1 
       (.I0(quant_data_out[5]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[60]_i_1 
       (.I0(quant_data_out[60]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [60]));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[61]_i_1 
       (.I0(quant_data_out[61]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [61]));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[62]_i_1 
       (.I0(quant_data_out[62]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [62]));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[63]_i_1 
       (.I0(quant_data_out[63]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [63]));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[6]_i_1 
       (.I0(quant_data_out[6]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [6]));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[7]_i_1 
       (.I0(quant_data_out[7]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [7]));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[8]_i_1 
       (.I0(quant_data_out[8]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [8]));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outlier_value[9]_i_1 
       (.I0(quant_data_out[9]),
        .I1(outlier_valid01_out),
        .O(\data_out_r_reg[63]_0 [9]));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 overbound_ok_carry
       (.CI(overbound_ok_carry_i_1_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry_n_0,overbound_ok_carry_n_1,overbound_ok_carry_n_2,overbound_ok_carry_n_3,overbound_ok_carry_n_4,overbound_ok_carry_n_5,overbound_ok_carry_n_6,overbound_ok_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_overbound_ok_carry_O_UNCONNECTED[7:0]),
        .S({overbound_ok_carry_i_2_n_0,overbound_ok_carry_i_3_n_0,overbound_ok_carry_i_4_n_0,overbound_ok_carry_i_5_n_0,overbound_ok_carry_i_6_n_0,overbound_ok_carry_i_7_n_0,overbound_ok_carry_i_8_n_0,overbound_ok_carry_i_9_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 overbound_ok_carry__0
       (.CI(overbound_ok_carry_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__0_n_0,overbound_ok_carry__0_n_1,overbound_ok_carry__0_n_2,overbound_ok_carry__0_n_3,overbound_ok_carry__0_n_4,overbound_ok_carry__0_n_5,overbound_ok_carry__0_n_6,overbound_ok_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_overbound_ok_carry__0_O_UNCONNECTED[7:0]),
        .S({overbound_ok_carry__0_i_1_n_0,overbound_ok_carry__0_i_2_n_0,overbound_ok_carry__0_i_3_n_0,overbound_ok_carry__0_i_4_n_0,overbound_ok_carry__0_i_5_n_0,overbound_ok_carry__0_i_6_n_0,overbound_ok_carry__0_i_7_n_0,overbound_ok_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_1
       (.I0(abs_recon_error0[32]),
        .I1(abs_recon_error0[33]),
        .I2(recon_error[63]),
        .I3(recon_error[32]),
        .I4(recon_error[33]),
        .O(overbound_ok_carry__0_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry__0_i_10
       (.CI(overbound_ok_carry__0_i_9_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__0_i_10_n_0,overbound_ok_carry__0_i_10_n_1,overbound_ok_carry__0_i_10_n_2,overbound_ok_carry__0_i_10_n_3,overbound_ok_carry__0_i_10_n_4,overbound_ok_carry__0_i_10_n_5,overbound_ok_carry__0_i_10_n_6,overbound_ok_carry__0_i_10_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[40:33]),
        .S({overbound_ok_carry__0_i_19_n_0,overbound_ok_carry__0_i_20_n_0,overbound_ok_carry__0_i_21_n_0,overbound_ok_carry__0_i_22_n_0,overbound_ok_carry__0_i_23_n_0,overbound_ok_carry__0_i_24_n_0,overbound_ok_carry__0_i_25_n_0,overbound_ok_carry__0_i_26_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_11
       (.I0(recon_error[32]),
        .O(overbound_ok_carry__0_i_11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_12
       (.I0(recon_error[31]),
        .O(overbound_ok_carry__0_i_12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_13
       (.I0(recon_error[30]),
        .O(overbound_ok_carry__0_i_13_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_14
       (.I0(recon_error[29]),
        .O(overbound_ok_carry__0_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_15
       (.I0(recon_error[28]),
        .O(overbound_ok_carry__0_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_16
       (.I0(recon_error[27]),
        .O(overbound_ok_carry__0_i_16_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_17
       (.I0(recon_error[26]),
        .O(overbound_ok_carry__0_i_17_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_18
       (.I0(recon_error[25]),
        .O(overbound_ok_carry__0_i_18_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_19
       (.I0(recon_error[40]),
        .O(overbound_ok_carry__0_i_19_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_2
       (.I0(abs_recon_error0[30]),
        .I1(abs_recon_error0[31]),
        .I2(recon_error[63]),
        .I3(recon_error[30]),
        .I4(recon_error[31]),
        .O(overbound_ok_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_20
       (.I0(recon_error[39]),
        .O(overbound_ok_carry__0_i_20_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_21
       (.I0(recon_error[38]),
        .O(overbound_ok_carry__0_i_21_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_22
       (.I0(recon_error[37]),
        .O(overbound_ok_carry__0_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_23
       (.I0(recon_error[36]),
        .O(overbound_ok_carry__0_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_24
       (.I0(recon_error[35]),
        .O(overbound_ok_carry__0_i_24_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_25
       (.I0(recon_error[34]),
        .O(overbound_ok_carry__0_i_25_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__0_i_26
       (.I0(recon_error[33]),
        .O(overbound_ok_carry__0_i_26_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_3
       (.I0(abs_recon_error0[28]),
        .I1(abs_recon_error0[29]),
        .I2(recon_error[63]),
        .I3(recon_error[28]),
        .I4(recon_error[29]),
        .O(overbound_ok_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_4
       (.I0(abs_recon_error0[26]),
        .I1(abs_recon_error0[27]),
        .I2(recon_error[63]),
        .I3(recon_error[26]),
        .I4(recon_error[27]),
        .O(overbound_ok_carry__0_i_4_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_5
       (.I0(abs_recon_error0[24]),
        .I1(abs_recon_error0[25]),
        .I2(recon_error[63]),
        .I3(recon_error[24]),
        .I4(recon_error[25]),
        .O(overbound_ok_carry__0_i_5_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_6
       (.I0(abs_recon_error0[22]),
        .I1(abs_recon_error0[23]),
        .I2(recon_error[63]),
        .I3(recon_error[22]),
        .I4(recon_error[23]),
        .O(overbound_ok_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_7
       (.I0(abs_recon_error0[20]),
        .I1(abs_recon_error0[21]),
        .I2(recon_error[63]),
        .I3(recon_error[20]),
        .I4(recon_error[21]),
        .O(overbound_ok_carry__0_i_7_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__0_i_8
       (.I0(abs_recon_error0[18]),
        .I1(abs_recon_error0[19]),
        .I2(recon_error[63]),
        .I3(recon_error[18]),
        .I4(recon_error[19]),
        .O(overbound_ok_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry__0_i_9
       (.CI(overbound_ok_carry_i_12_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__0_i_9_n_0,overbound_ok_carry__0_i_9_n_1,overbound_ok_carry__0_i_9_n_2,overbound_ok_carry__0_i_9_n_3,overbound_ok_carry__0_i_9_n_4,overbound_ok_carry__0_i_9_n_5,overbound_ok_carry__0_i_9_n_6,overbound_ok_carry__0_i_9_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[32:25]),
        .S({overbound_ok_carry__0_i_11_n_0,overbound_ok_carry__0_i_12_n_0,overbound_ok_carry__0_i_13_n_0,overbound_ok_carry__0_i_14_n_0,overbound_ok_carry__0_i_15_n_0,overbound_ok_carry__0_i_16_n_0,overbound_ok_carry__0_i_17_n_0,overbound_ok_carry__0_i_18_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 overbound_ok_carry__1
       (.CI(overbound_ok_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__1_n_0,overbound_ok_carry__1_n_1,overbound_ok_carry__1_n_2,overbound_ok_carry__1_n_3,overbound_ok_carry__1_n_4,overbound_ok_carry__1_n_5,overbound_ok_carry__1_n_6,overbound_ok_carry__1_n_7}),
        .DI({overbound_ok_carry__1_i_1_n_0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_overbound_ok_carry__1_O_UNCONNECTED[7:0]),
        .S({overbound_ok_carry__1_i_2_n_0,overbound_ok_carry__1_i_3_n_0,overbound_ok_carry__1_i_4_n_0,overbound_ok_carry__1_i_5_n_0,overbound_ok_carry__1_i_6_n_0,overbound_ok_carry__1_i_7_n_0,overbound_ok_carry__1_i_8_n_0,overbound_ok_carry__1_i_9_n_0}));
  LUT3 #(
    .INIT(8'h47)) 
    overbound_ok_carry__1_i_1
       (.I0(abs_recon_error0[49]),
        .I1(recon_error[63]),
        .I2(recon_error[49]),
        .O(overbound_ok_carry__1_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry__1_i_10
       (.CI(overbound_ok_carry__1_i_11_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__1_i_10_n_0,overbound_ok_carry__1_i_10_n_1,overbound_ok_carry__1_i_10_n_2,overbound_ok_carry__1_i_10_n_3,overbound_ok_carry__1_i_10_n_4,overbound_ok_carry__1_i_10_n_5,overbound_ok_carry__1_i_10_n_6,overbound_ok_carry__1_i_10_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[56:49]),
        .S({overbound_ok_carry__1_i_12_n_0,overbound_ok_carry__1_i_13_n_0,overbound_ok_carry__1_i_14_n_0,overbound_ok_carry__1_i_15_n_0,overbound_ok_carry__1_i_16_n_0,overbound_ok_carry__1_i_17_n_0,overbound_ok_carry__1_i_18_n_0,overbound_ok_carry__1_i_19_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry__1_i_11
       (.CI(overbound_ok_carry__0_i_10_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry__1_i_11_n_0,overbound_ok_carry__1_i_11_n_1,overbound_ok_carry__1_i_11_n_2,overbound_ok_carry__1_i_11_n_3,overbound_ok_carry__1_i_11_n_4,overbound_ok_carry__1_i_11_n_5,overbound_ok_carry__1_i_11_n_6,overbound_ok_carry__1_i_11_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[48:41]),
        .S({overbound_ok_carry__1_i_20_n_0,overbound_ok_carry__1_i_21_n_0,overbound_ok_carry__1_i_22_n_0,overbound_ok_carry__1_i_23_n_0,overbound_ok_carry__1_i_24_n_0,overbound_ok_carry__1_i_25_n_0,overbound_ok_carry__1_i_26_n_0,overbound_ok_carry__1_i_27_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_12
       (.I0(recon_error[56]),
        .O(overbound_ok_carry__1_i_12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_13
       (.I0(recon_error[55]),
        .O(overbound_ok_carry__1_i_13_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_14
       (.I0(recon_error[54]),
        .O(overbound_ok_carry__1_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_15
       (.I0(recon_error[53]),
        .O(overbound_ok_carry__1_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_16
       (.I0(recon_error[52]),
        .O(overbound_ok_carry__1_i_16_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_17
       (.I0(recon_error[51]),
        .O(overbound_ok_carry__1_i_17_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_18
       (.I0(recon_error[50]),
        .O(overbound_ok_carry__1_i_18_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_19
       (.I0(recon_error[49]),
        .O(overbound_ok_carry__1_i_19_n_0));
  LUT5 #(
    .INIT(32'h20202F20)) 
    overbound_ok_carry__1_i_2
       (.I0(abs_recon_error0[49]),
        .I1(abs_recon_error0[48]),
        .I2(recon_error[63]),
        .I3(recon_error[49]),
        .I4(recon_error[48]),
        .O(overbound_ok_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_20
       (.I0(recon_error[48]),
        .O(overbound_ok_carry__1_i_20_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_21
       (.I0(recon_error[47]),
        .O(overbound_ok_carry__1_i_21_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_22
       (.I0(recon_error[46]),
        .O(overbound_ok_carry__1_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_23
       (.I0(recon_error[45]),
        .O(overbound_ok_carry__1_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_24
       (.I0(recon_error[44]),
        .O(overbound_ok_carry__1_i_24_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_25
       (.I0(recon_error[43]),
        .O(overbound_ok_carry__1_i_25_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_26
       (.I0(recon_error[42]),
        .O(overbound_ok_carry__1_i_26_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__1_i_27
       (.I0(recon_error[41]),
        .O(overbound_ok_carry__1_i_27_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_3
       (.I0(abs_recon_error0[46]),
        .I1(abs_recon_error0[47]),
        .I2(recon_error[63]),
        .I3(recon_error[46]),
        .I4(recon_error[47]),
        .O(overbound_ok_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_4
       (.I0(abs_recon_error0[44]),
        .I1(abs_recon_error0[45]),
        .I2(recon_error[63]),
        .I3(recon_error[44]),
        .I4(recon_error[45]),
        .O(overbound_ok_carry__1_i_4_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_5
       (.I0(abs_recon_error0[42]),
        .I1(abs_recon_error0[43]),
        .I2(recon_error[63]),
        .I3(recon_error[42]),
        .I4(recon_error[43]),
        .O(overbound_ok_carry__1_i_5_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_6
       (.I0(abs_recon_error0[40]),
        .I1(abs_recon_error0[41]),
        .I2(recon_error[63]),
        .I3(recon_error[40]),
        .I4(recon_error[41]),
        .O(overbound_ok_carry__1_i_6_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_7
       (.I0(abs_recon_error0[38]),
        .I1(abs_recon_error0[39]),
        .I2(recon_error[63]),
        .I3(recon_error[38]),
        .I4(recon_error[39]),
        .O(overbound_ok_carry__1_i_7_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_8
       (.I0(abs_recon_error0[36]),
        .I1(abs_recon_error0[37]),
        .I2(recon_error[63]),
        .I3(recon_error[36]),
        .I4(recon_error[37]),
        .O(overbound_ok_carry__1_i_8_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__1_i_9
       (.I0(abs_recon_error0[34]),
        .I1(abs_recon_error0[35]),
        .I2(recon_error[63]),
        .I3(recon_error[34]),
        .I4(recon_error[35]),
        .O(overbound_ok_carry__1_i_9_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 overbound_ok_carry__2
       (.CI(overbound_ok_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_overbound_ok_carry__2_CO_UNCONNECTED[7],overbound_ok,overbound_ok_carry__2_n_2,overbound_ok_carry__2_n_3,overbound_ok_carry__2_n_4,overbound_ok_carry__2_n_5,overbound_ok_carry__2_n_6,overbound_ok_carry__2_n_7}),
        .DI({1'b0,abs_recon_error,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_overbound_ok_carry__2_O_UNCONNECTED[7:0]),
        .S({1'b0,overbound_ok_carry__2_i_2_n_0,overbound_ok_carry__2_i_3_n_0,overbound_ok_carry__2_i_4_n_0,overbound_ok_carry__2_i_5_n_0,overbound_ok_carry__2_i_6_n_0,overbound_ok_carry__2_i_7_n_0,overbound_ok_carry__2_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    overbound_ok_carry__2_i_1
       (.I0(abs_recon_error0[63]),
        .I1(recon_error[63]),
        .O(abs_recon_error));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_10
       (.I0(recon_error[63]),
        .O(overbound_ok_carry__2_i_10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_11
       (.I0(recon_error[62]),
        .O(overbound_ok_carry__2_i_11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_12
       (.I0(recon_error[61]),
        .O(overbound_ok_carry__2_i_12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_13
       (.I0(recon_error[60]),
        .O(overbound_ok_carry__2_i_13_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_14
       (.I0(recon_error[59]),
        .O(overbound_ok_carry__2_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_15
       (.I0(recon_error[58]),
        .O(overbound_ok_carry__2_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry__2_i_16
       (.I0(recon_error[57]),
        .O(overbound_ok_carry__2_i_16_n_0));
  LUT4 #(
    .INIT(16'h101F)) 
    overbound_ok_carry__2_i_2
       (.I0(abs_recon_error0[62]),
        .I1(abs_recon_error0[63]),
        .I2(recon_error[63]),
        .I3(recon_error[62]),
        .O(overbound_ok_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_3
       (.I0(abs_recon_error0[60]),
        .I1(abs_recon_error0[61]),
        .I2(recon_error[63]),
        .I3(recon_error[60]),
        .I4(recon_error[61]),
        .O(overbound_ok_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_4
       (.I0(abs_recon_error0[58]),
        .I1(abs_recon_error0[59]),
        .I2(recon_error[63]),
        .I3(recon_error[58]),
        .I4(recon_error[59]),
        .O(overbound_ok_carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_5
       (.I0(abs_recon_error0[56]),
        .I1(abs_recon_error0[57]),
        .I2(recon_error[63]),
        .I3(recon_error[56]),
        .I4(recon_error[57]),
        .O(overbound_ok_carry__2_i_5_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_6
       (.I0(abs_recon_error0[54]),
        .I1(abs_recon_error0[55]),
        .I2(recon_error[63]),
        .I3(recon_error[54]),
        .I4(recon_error[55]),
        .O(overbound_ok_carry__2_i_6_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_7
       (.I0(abs_recon_error0[52]),
        .I1(abs_recon_error0[53]),
        .I2(recon_error[63]),
        .I3(recon_error[52]),
        .I4(recon_error[53]),
        .O(overbound_ok_carry__2_i_7_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry__2_i_8
       (.I0(abs_recon_error0[50]),
        .I1(abs_recon_error0[51]),
        .I2(recon_error[63]),
        .I3(recon_error[50]),
        .I4(recon_error[51]),
        .O(overbound_ok_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry__2_i_9
       (.CI(overbound_ok_carry__1_i_10_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_overbound_ok_carry__2_i_9_CO_UNCONNECTED[7:6],overbound_ok_carry__2_i_9_n_2,overbound_ok_carry__2_i_9_n_3,overbound_ok_carry__2_i_9_n_4,overbound_ok_carry__2_i_9_n_5,overbound_ok_carry__2_i_9_n_6,overbound_ok_carry__2_i_9_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_overbound_ok_carry__2_i_9_O_UNCONNECTED[7],abs_recon_error0[63:57]}),
        .S({1'b0,overbound_ok_carry__2_i_10_n_0,overbound_ok_carry__2_i_11_n_0,overbound_ok_carry__2_i_12_n_0,overbound_ok_carry__2_i_13_n_0,overbound_ok_carry__2_i_14_n_0,overbound_ok_carry__2_i_15_n_0,overbound_ok_carry__2_i_16_n_0}));
  LUT4 #(
    .INIT(16'h0407)) 
    overbound_ok_carry_i_1
       (.I0(abs_recon_error0[1]),
        .I1(recon_error[63]),
        .I2(diff_r[0]),
        .I3(recon_error[1]),
        .O(overbound_ok_carry_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry_i_10
       (.CI(recon_error__0_carry_i_1_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry_i_10_n_0,overbound_ok_carry_i_10_n_1,overbound_ok_carry_i_10_n_2,overbound_ok_carry_i_10_n_3,overbound_ok_carry_i_10_n_4,overbound_ok_carry_i_10_n_5,overbound_ok_carry_i_10_n_6,overbound_ok_carry_i_10_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[8:1]),
        .S({overbound_ok_carry_i_13_n_0,overbound_ok_carry_i_14_n_0,overbound_ok_carry_i_15_n_0,overbound_ok_carry_i_16_n_0,overbound_ok_carry_i_17_n_0,overbound_ok_carry_i_18_n_0,overbound_ok_carry_i_19_n_0,overbound_ok_carry_i_20_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry_i_11
       (.CI(overbound_ok_carry_i_10_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry_i_11_n_0,overbound_ok_carry_i_11_n_1,overbound_ok_carry_i_11_n_2,overbound_ok_carry_i_11_n_3,overbound_ok_carry_i_11_n_4,overbound_ok_carry_i_11_n_5,overbound_ok_carry_i_11_n_6,overbound_ok_carry_i_11_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[16:9]),
        .S({overbound_ok_carry_i_21_n_0,overbound_ok_carry_i_22_n_0,overbound_ok_carry_i_23_n_0,overbound_ok_carry_i_24_n_0,overbound_ok_carry_i_25_n_0,overbound_ok_carry_i_26_n_0,overbound_ok_carry_i_27_n_0,overbound_ok_carry_i_28_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 overbound_ok_carry_i_12
       (.CI(overbound_ok_carry_i_11_n_0),
        .CI_TOP(1'b0),
        .CO({overbound_ok_carry_i_12_n_0,overbound_ok_carry_i_12_n_1,overbound_ok_carry_i_12_n_2,overbound_ok_carry_i_12_n_3,overbound_ok_carry_i_12_n_4,overbound_ok_carry_i_12_n_5,overbound_ok_carry_i_12_n_6,overbound_ok_carry_i_12_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_recon_error0[24:17]),
        .S({overbound_ok_carry_i_29_n_0,overbound_ok_carry_i_30_n_0,overbound_ok_carry_i_31_n_0,overbound_ok_carry_i_32_n_0,overbound_ok_carry_i_33_n_0,overbound_ok_carry_i_34_n_0,overbound_ok_carry_i_35_n_0,overbound_ok_carry_i_36_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_13
       (.I0(recon_error[8]),
        .O(overbound_ok_carry_i_13_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_14
       (.I0(recon_error[7]),
        .O(overbound_ok_carry_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_15
       (.I0(recon_error[6]),
        .O(overbound_ok_carry_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_16
       (.I0(recon_error[5]),
        .O(overbound_ok_carry_i_16_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_17
       (.I0(recon_error[4]),
        .O(overbound_ok_carry_i_17_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_18
       (.I0(recon_error[3]),
        .O(overbound_ok_carry_i_18_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_19
       (.I0(recon_error[2]),
        .O(overbound_ok_carry_i_19_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_2
       (.I0(abs_recon_error0[16]),
        .I1(abs_recon_error0[17]),
        .I2(recon_error[63]),
        .I3(recon_error[16]),
        .I4(recon_error[17]),
        .O(overbound_ok_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_20
       (.I0(recon_error[1]),
        .O(overbound_ok_carry_i_20_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_21
       (.I0(recon_error[16]),
        .O(overbound_ok_carry_i_21_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_22
       (.I0(recon_error[15]),
        .O(overbound_ok_carry_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_23
       (.I0(recon_error[14]),
        .O(overbound_ok_carry_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_24
       (.I0(recon_error[13]),
        .O(overbound_ok_carry_i_24_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_25
       (.I0(recon_error[12]),
        .O(overbound_ok_carry_i_25_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_26
       (.I0(recon_error[11]),
        .O(overbound_ok_carry_i_26_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_27
       (.I0(recon_error[10]),
        .O(overbound_ok_carry_i_27_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_28
       (.I0(recon_error[9]),
        .O(overbound_ok_carry_i_28_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_29
       (.I0(recon_error[24]),
        .O(overbound_ok_carry_i_29_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_3
       (.I0(abs_recon_error0[14]),
        .I1(abs_recon_error0[15]),
        .I2(recon_error[63]),
        .I3(recon_error[14]),
        .I4(recon_error[15]),
        .O(overbound_ok_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_30
       (.I0(recon_error[23]),
        .O(overbound_ok_carry_i_30_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_31
       (.I0(recon_error[22]),
        .O(overbound_ok_carry_i_31_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_32
       (.I0(recon_error[21]),
        .O(overbound_ok_carry_i_32_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_33
       (.I0(recon_error[20]),
        .O(overbound_ok_carry_i_33_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_34
       (.I0(recon_error[19]),
        .O(overbound_ok_carry_i_34_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_35
       (.I0(recon_error[18]),
        .O(overbound_ok_carry_i_35_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    overbound_ok_carry_i_36
       (.I0(recon_error[17]),
        .O(overbound_ok_carry_i_36_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_4
       (.I0(abs_recon_error0[12]),
        .I1(abs_recon_error0[13]),
        .I2(recon_error[63]),
        .I3(recon_error[12]),
        .I4(recon_error[13]),
        .O(overbound_ok_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_5
       (.I0(abs_recon_error0[10]),
        .I1(abs_recon_error0[11]),
        .I2(recon_error[63]),
        .I3(recon_error[10]),
        .I4(recon_error[11]),
        .O(overbound_ok_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_6
       (.I0(abs_recon_error0[8]),
        .I1(abs_recon_error0[9]),
        .I2(recon_error[63]),
        .I3(recon_error[8]),
        .I4(recon_error[9]),
        .O(overbound_ok_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_7
       (.I0(abs_recon_error0[6]),
        .I1(abs_recon_error0[7]),
        .I2(recon_error[63]),
        .I3(recon_error[6]),
        .I4(recon_error[7]),
        .O(overbound_ok_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_8
       (.I0(abs_recon_error0[4]),
        .I1(abs_recon_error0[5]),
        .I2(recon_error[63]),
        .I3(recon_error[4]),
        .I4(recon_error[5]),
        .O(overbound_ok_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'h1010101F)) 
    overbound_ok_carry_i_9
       (.I0(abs_recon_error0[2]),
        .I1(abs_recon_error0[3]),
        .I2(recon_error[63]),
        .I3(recon_error[2]),
        .I4(recon_error[3]),
        .O(overbound_ok_carry_i_9_n_0));
  FDRE \pred_out_r_reg[0] 
       (.C(clk),
        .CE(E),
        .D(pred_r[0]),
        .Q(quant_pred_out[0]),
        .R(SR));
  FDRE \pred_out_r_reg[10] 
       (.C(clk),
        .CE(E),
        .D(pred_r[10]),
        .Q(quant_pred_out[10]),
        .R(SR));
  FDRE \pred_out_r_reg[11] 
       (.C(clk),
        .CE(E),
        .D(pred_r[11]),
        .Q(quant_pred_out[11]),
        .R(SR));
  FDRE \pred_out_r_reg[12] 
       (.C(clk),
        .CE(E),
        .D(pred_r[12]),
        .Q(quant_pred_out[12]),
        .R(SR));
  FDRE \pred_out_r_reg[13] 
       (.C(clk),
        .CE(E),
        .D(pred_r[13]),
        .Q(quant_pred_out[13]),
        .R(SR));
  FDRE \pred_out_r_reg[14] 
       (.C(clk),
        .CE(E),
        .D(pred_r[14]),
        .Q(quant_pred_out[14]),
        .R(SR));
  FDRE \pred_out_r_reg[15] 
       (.C(clk),
        .CE(E),
        .D(pred_r[15]),
        .Q(quant_pred_out[15]),
        .R(SR));
  FDRE \pred_out_r_reg[16] 
       (.C(clk),
        .CE(E),
        .D(pred_r[16]),
        .Q(quant_pred_out[16]),
        .R(SR));
  FDRE \pred_out_r_reg[17] 
       (.C(clk),
        .CE(E),
        .D(pred_r[17]),
        .Q(quant_pred_out[17]),
        .R(SR));
  FDRE \pred_out_r_reg[18] 
       (.C(clk),
        .CE(E),
        .D(pred_r[18]),
        .Q(quant_pred_out[18]),
        .R(SR));
  FDRE \pred_out_r_reg[19] 
       (.C(clk),
        .CE(E),
        .D(pred_r[19]),
        .Q(quant_pred_out[19]),
        .R(SR));
  FDRE \pred_out_r_reg[1] 
       (.C(clk),
        .CE(E),
        .D(pred_r[1]),
        .Q(quant_pred_out[1]),
        .R(SR));
  FDRE \pred_out_r_reg[20] 
       (.C(clk),
        .CE(E),
        .D(pred_r[20]),
        .Q(quant_pred_out[20]),
        .R(SR));
  FDRE \pred_out_r_reg[21] 
       (.C(clk),
        .CE(E),
        .D(pred_r[21]),
        .Q(quant_pred_out[21]),
        .R(SR));
  FDRE \pred_out_r_reg[22] 
       (.C(clk),
        .CE(E),
        .D(pred_r[22]),
        .Q(quant_pred_out[22]),
        .R(SR));
  FDRE \pred_out_r_reg[23] 
       (.C(clk),
        .CE(E),
        .D(pred_r[23]),
        .Q(quant_pred_out[23]),
        .R(SR));
  FDRE \pred_out_r_reg[24] 
       (.C(clk),
        .CE(E),
        .D(pred_r[24]),
        .Q(quant_pred_out[24]),
        .R(SR));
  FDRE \pred_out_r_reg[25] 
       (.C(clk),
        .CE(E),
        .D(pred_r[25]),
        .Q(quant_pred_out[25]),
        .R(SR));
  FDRE \pred_out_r_reg[26] 
       (.C(clk),
        .CE(E),
        .D(pred_r[26]),
        .Q(quant_pred_out[26]),
        .R(SR));
  FDRE \pred_out_r_reg[27] 
       (.C(clk),
        .CE(E),
        .D(pred_r[27]),
        .Q(quant_pred_out[27]),
        .R(SR));
  FDRE \pred_out_r_reg[28] 
       (.C(clk),
        .CE(E),
        .D(pred_r[28]),
        .Q(quant_pred_out[28]),
        .R(SR));
  FDRE \pred_out_r_reg[29] 
       (.C(clk),
        .CE(E),
        .D(pred_r[29]),
        .Q(quant_pred_out[29]),
        .R(SR));
  FDRE \pred_out_r_reg[2] 
       (.C(clk),
        .CE(E),
        .D(pred_r[2]),
        .Q(quant_pred_out[2]),
        .R(SR));
  FDRE \pred_out_r_reg[30] 
       (.C(clk),
        .CE(E),
        .D(pred_r[30]),
        .Q(quant_pred_out[30]),
        .R(SR));
  FDRE \pred_out_r_reg[31] 
       (.C(clk),
        .CE(E),
        .D(pred_r[31]),
        .Q(quant_pred_out[31]),
        .R(SR));
  FDRE \pred_out_r_reg[32] 
       (.C(clk),
        .CE(E),
        .D(pred_r[32]),
        .Q(quant_pred_out[32]),
        .R(SR));
  FDRE \pred_out_r_reg[33] 
       (.C(clk),
        .CE(E),
        .D(pred_r[33]),
        .Q(quant_pred_out[33]),
        .R(SR));
  FDRE \pred_out_r_reg[34] 
       (.C(clk),
        .CE(E),
        .D(pred_r[34]),
        .Q(quant_pred_out[34]),
        .R(SR));
  FDRE \pred_out_r_reg[35] 
       (.C(clk),
        .CE(E),
        .D(pred_r[35]),
        .Q(quant_pred_out[35]),
        .R(SR));
  FDRE \pred_out_r_reg[36] 
       (.C(clk),
        .CE(E),
        .D(pred_r[36]),
        .Q(quant_pred_out[36]),
        .R(SR));
  FDRE \pred_out_r_reg[37] 
       (.C(clk),
        .CE(E),
        .D(pred_r[37]),
        .Q(quant_pred_out[37]),
        .R(SR));
  FDRE \pred_out_r_reg[38] 
       (.C(clk),
        .CE(E),
        .D(pred_r[38]),
        .Q(quant_pred_out[38]),
        .R(SR));
  FDRE \pred_out_r_reg[39] 
       (.C(clk),
        .CE(E),
        .D(pred_r[39]),
        .Q(quant_pred_out[39]),
        .R(SR));
  FDRE \pred_out_r_reg[3] 
       (.C(clk),
        .CE(E),
        .D(pred_r[3]),
        .Q(quant_pred_out[3]),
        .R(SR));
  FDRE \pred_out_r_reg[40] 
       (.C(clk),
        .CE(E),
        .D(pred_r[40]),
        .Q(quant_pred_out[40]),
        .R(SR));
  FDRE \pred_out_r_reg[41] 
       (.C(clk),
        .CE(E),
        .D(pred_r[41]),
        .Q(quant_pred_out[41]),
        .R(SR));
  FDRE \pred_out_r_reg[42] 
       (.C(clk),
        .CE(E),
        .D(pred_r[42]),
        .Q(quant_pred_out[42]),
        .R(SR));
  FDRE \pred_out_r_reg[43] 
       (.C(clk),
        .CE(E),
        .D(pred_r[43]),
        .Q(quant_pred_out[43]),
        .R(SR));
  FDRE \pred_out_r_reg[44] 
       (.C(clk),
        .CE(E),
        .D(pred_r[44]),
        .Q(quant_pred_out[44]),
        .R(SR));
  FDRE \pred_out_r_reg[45] 
       (.C(clk),
        .CE(E),
        .D(pred_r[45]),
        .Q(quant_pred_out[45]),
        .R(SR));
  FDRE \pred_out_r_reg[46] 
       (.C(clk),
        .CE(E),
        .D(pred_r[46]),
        .Q(quant_pred_out[46]),
        .R(SR));
  FDRE \pred_out_r_reg[47] 
       (.C(clk),
        .CE(E),
        .D(pred_r[47]),
        .Q(quant_pred_out[47]),
        .R(SR));
  FDRE \pred_out_r_reg[48] 
       (.C(clk),
        .CE(E),
        .D(pred_r[48]),
        .Q(quant_pred_out[48]),
        .R(SR));
  FDRE \pred_out_r_reg[49] 
       (.C(clk),
        .CE(E),
        .D(pred_r[49]),
        .Q(quant_pred_out[49]),
        .R(SR));
  FDRE \pred_out_r_reg[4] 
       (.C(clk),
        .CE(E),
        .D(pred_r[4]),
        .Q(quant_pred_out[4]),
        .R(SR));
  FDRE \pred_out_r_reg[50] 
       (.C(clk),
        .CE(E),
        .D(pred_r[50]),
        .Q(quant_pred_out[50]),
        .R(SR));
  FDRE \pred_out_r_reg[51] 
       (.C(clk),
        .CE(E),
        .D(pred_r[51]),
        .Q(quant_pred_out[51]),
        .R(SR));
  FDRE \pred_out_r_reg[52] 
       (.C(clk),
        .CE(E),
        .D(pred_r[52]),
        .Q(quant_pred_out[52]),
        .R(SR));
  FDRE \pred_out_r_reg[53] 
       (.C(clk),
        .CE(E),
        .D(pred_r[53]),
        .Q(quant_pred_out[53]),
        .R(SR));
  FDRE \pred_out_r_reg[54] 
       (.C(clk),
        .CE(E),
        .D(pred_r[54]),
        .Q(quant_pred_out[54]),
        .R(SR));
  FDRE \pred_out_r_reg[55] 
       (.C(clk),
        .CE(E),
        .D(pred_r[55]),
        .Q(quant_pred_out[55]),
        .R(SR));
  FDRE \pred_out_r_reg[56] 
       (.C(clk),
        .CE(E),
        .D(pred_r[56]),
        .Q(quant_pred_out[56]),
        .R(SR));
  FDRE \pred_out_r_reg[57] 
       (.C(clk),
        .CE(E),
        .D(pred_r[57]),
        .Q(quant_pred_out[57]),
        .R(SR));
  FDRE \pred_out_r_reg[58] 
       (.C(clk),
        .CE(E),
        .D(pred_r[58]),
        .Q(quant_pred_out[58]),
        .R(SR));
  FDRE \pred_out_r_reg[59] 
       (.C(clk),
        .CE(E),
        .D(pred_r[59]),
        .Q(quant_pred_out[59]),
        .R(SR));
  FDRE \pred_out_r_reg[5] 
       (.C(clk),
        .CE(E),
        .D(pred_r[5]),
        .Q(quant_pred_out[5]),
        .R(SR));
  FDRE \pred_out_r_reg[60] 
       (.C(clk),
        .CE(E),
        .D(pred_r[60]),
        .Q(quant_pred_out[60]),
        .R(SR));
  FDRE \pred_out_r_reg[61] 
       (.C(clk),
        .CE(E),
        .D(pred_r[61]),
        .Q(quant_pred_out[61]),
        .R(SR));
  FDRE \pred_out_r_reg[62] 
       (.C(clk),
        .CE(E),
        .D(pred_r[62]),
        .Q(quant_pred_out[62]),
        .R(SR));
  FDRE \pred_out_r_reg[63] 
       (.C(clk),
        .CE(E),
        .D(pred_r[63]),
        .Q(quant_pred_out[63]),
        .R(SR));
  FDRE \pred_out_r_reg[6] 
       (.C(clk),
        .CE(E),
        .D(pred_r[6]),
        .Q(quant_pred_out[6]),
        .R(SR));
  FDRE \pred_out_r_reg[7] 
       (.C(clk),
        .CE(E),
        .D(pred_r[7]),
        .Q(quant_pred_out[7]),
        .R(SR));
  FDRE \pred_out_r_reg[8] 
       (.C(clk),
        .CE(E),
        .D(pred_r[8]),
        .Q(quant_pred_out[8]),
        .R(SR));
  FDRE \pred_out_r_reg[9] 
       (.C(clk),
        .CE(E),
        .D(pred_r[9]),
        .Q(quant_pred_out[9]),
        .R(SR));
  FDRE \pred_r_reg[0] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [0]),
        .Q(pred_r[0]),
        .R(SR));
  FDRE \pred_r_reg[10] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [10]),
        .Q(pred_r[10]),
        .R(SR));
  FDRE \pred_r_reg[11] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [11]),
        .Q(pred_r[11]),
        .R(SR));
  FDRE \pred_r_reg[12] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [12]),
        .Q(pred_r[12]),
        .R(SR));
  FDRE \pred_r_reg[13] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [13]),
        .Q(pred_r[13]),
        .R(SR));
  FDRE \pred_r_reg[14] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [14]),
        .Q(pred_r[14]),
        .R(SR));
  FDRE \pred_r_reg[15] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [15]),
        .Q(pred_r[15]),
        .R(SR));
  FDRE \pred_r_reg[16] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [16]),
        .Q(pred_r[16]),
        .R(SR));
  FDRE \pred_r_reg[17] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [17]),
        .Q(pred_r[17]),
        .R(SR));
  FDRE \pred_r_reg[18] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [18]),
        .Q(pred_r[18]),
        .R(SR));
  FDRE \pred_r_reg[19] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [19]),
        .Q(pred_r[19]),
        .R(SR));
  FDRE \pred_r_reg[1] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [1]),
        .Q(pred_r[1]),
        .R(SR));
  FDRE \pred_r_reg[20] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [20]),
        .Q(pred_r[20]),
        .R(SR));
  FDRE \pred_r_reg[21] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [21]),
        .Q(pred_r[21]),
        .R(SR));
  FDRE \pred_r_reg[22] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [22]),
        .Q(pred_r[22]),
        .R(SR));
  FDRE \pred_r_reg[23] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [23]),
        .Q(pred_r[23]),
        .R(SR));
  FDRE \pred_r_reg[24] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [24]),
        .Q(pred_r[24]),
        .R(SR));
  FDRE \pred_r_reg[25] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [25]),
        .Q(pred_r[25]),
        .R(SR));
  FDRE \pred_r_reg[26] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [26]),
        .Q(pred_r[26]),
        .R(SR));
  FDRE \pred_r_reg[27] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [27]),
        .Q(pred_r[27]),
        .R(SR));
  FDRE \pred_r_reg[28] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [28]),
        .Q(pred_r[28]),
        .R(SR));
  FDRE \pred_r_reg[29] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [29]),
        .Q(pred_r[29]),
        .R(SR));
  FDRE \pred_r_reg[2] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [2]),
        .Q(pred_r[2]),
        .R(SR));
  FDRE \pred_r_reg[30] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [30]),
        .Q(pred_r[30]),
        .R(SR));
  FDRE \pred_r_reg[31] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [31]),
        .Q(pred_r[31]),
        .R(SR));
  FDRE \pred_r_reg[32] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [32]),
        .Q(pred_r[32]),
        .R(SR));
  FDRE \pred_r_reg[33] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [33]),
        .Q(pred_r[33]),
        .R(SR));
  FDRE \pred_r_reg[34] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [34]),
        .Q(pred_r[34]),
        .R(SR));
  FDRE \pred_r_reg[35] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [35]),
        .Q(pred_r[35]),
        .R(SR));
  FDRE \pred_r_reg[36] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [36]),
        .Q(pred_r[36]),
        .R(SR));
  FDRE \pred_r_reg[37] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [37]),
        .Q(pred_r[37]),
        .R(SR));
  FDRE \pred_r_reg[38] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [38]),
        .Q(pred_r[38]),
        .R(SR));
  FDRE \pred_r_reg[39] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [39]),
        .Q(pred_r[39]),
        .R(SR));
  FDRE \pred_r_reg[3] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [3]),
        .Q(pred_r[3]),
        .R(SR));
  FDRE \pred_r_reg[40] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [40]),
        .Q(pred_r[40]),
        .R(SR));
  FDRE \pred_r_reg[41] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [41]),
        .Q(pred_r[41]),
        .R(SR));
  FDRE \pred_r_reg[42] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [42]),
        .Q(pred_r[42]),
        .R(SR));
  FDRE \pred_r_reg[43] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [43]),
        .Q(pred_r[43]),
        .R(SR));
  FDRE \pred_r_reg[44] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [44]),
        .Q(pred_r[44]),
        .R(SR));
  FDRE \pred_r_reg[45] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [45]),
        .Q(pred_r[45]),
        .R(SR));
  FDRE \pred_r_reg[46] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [46]),
        .Q(pred_r[46]),
        .R(SR));
  FDRE \pred_r_reg[47] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [47]),
        .Q(pred_r[47]),
        .R(SR));
  FDRE \pred_r_reg[48] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [48]),
        .Q(pred_r[48]),
        .R(SR));
  FDRE \pred_r_reg[49] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [49]),
        .Q(pred_r[49]),
        .R(SR));
  FDRE \pred_r_reg[4] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [4]),
        .Q(pred_r[4]),
        .R(SR));
  FDRE \pred_r_reg[50] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [50]),
        .Q(pred_r[50]),
        .R(SR));
  FDRE \pred_r_reg[51] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [51]),
        .Q(pred_r[51]),
        .R(SR));
  FDRE \pred_r_reg[52] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [52]),
        .Q(pred_r[52]),
        .R(SR));
  FDRE \pred_r_reg[53] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [53]),
        .Q(pred_r[53]),
        .R(SR));
  FDRE \pred_r_reg[54] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [54]),
        .Q(pred_r[54]),
        .R(SR));
  FDRE \pred_r_reg[55] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [55]),
        .Q(pred_r[55]),
        .R(SR));
  FDRE \pred_r_reg[56] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [56]),
        .Q(pred_r[56]),
        .R(SR));
  FDRE \pred_r_reg[57] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [57]),
        .Q(pred_r[57]),
        .R(SR));
  FDRE \pred_r_reg[58] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [58]),
        .Q(pred_r[58]),
        .R(SR));
  FDRE \pred_r_reg[59] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [59]),
        .Q(pred_r[59]),
        .R(SR));
  FDRE \pred_r_reg[5] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [5]),
        .Q(pred_r[5]),
        .R(SR));
  FDRE \pred_r_reg[60] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [60]),
        .Q(pred_r[60]),
        .R(SR));
  FDRE \pred_r_reg[61] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [61]),
        .Q(pred_r[61]),
        .R(SR));
  FDRE \pred_r_reg[62] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [62]),
        .Q(pred_r[62]),
        .R(SR));
  FDRE \pred_r_reg[63] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [63]),
        .Q(pred_r[63]),
        .R(SR));
  FDRE \pred_r_reg[6] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [6]),
        .Q(pred_r[6]),
        .R(SR));
  FDRE \pred_r_reg[7] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [7]),
        .Q(pred_r[7]),
        .R(SR));
  FDRE \pred_r_reg[8] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [8]),
        .Q(pred_r[8]),
        .R(SR));
  FDRE \pred_r_reg[9] 
       (.C(clk),
        .CE(\diff_r_reg[63]_0 ),
        .D(\pred_r_reg[63]_0 [9]),
        .Q(pred_r[9]),
        .R(SR));
  LUT5 #(
    .INIT(32'h55C3AAC3)) 
    \quant_diff_r[59]_i_1 
       (.I0(\code_bullet_r[9]_i_4_n_0 ),
        .I1(diff_r[59]),
        .I2(\code_bullet_r[9]_i_5_n_0 ),
        .I3(diff_r[63]),
        .I4(abs_diff0[59]),
        .O(quant_diff_comb[59]));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \quant_diff_r[60]_i_1 
       (.I0(\code_bullet_r[9]_i_4_n_0 ),
        .I1(abs_diff0[59]),
        .I2(diff_r[63]),
        .I3(abs_diff0[60]),
        .I4(\quant_diff_r[60]_i_2_n_0 ),
        .I5(diff_r[60]),
        .O(quant_diff_comb[60]));
  LUT6 #(
    .INIT(64'hF7FFFFFFFFFFFFFF)) 
    \quant_diff_r[60]_i_2 
       (.I0(diff_r[58]),
        .I1(diff_r[56]),
        .I2(\code_bullet_r[5]_i_3_n_0 ),
        .I3(diff_r[55]),
        .I4(diff_r[57]),
        .I5(diff_r[59]),
        .O(\quant_diff_r[60]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7B48487B)) 
    \quant_diff_r[61]_i_1 
       (.I0(\quant_diff_r[62]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[61]),
        .I3(\quant_diff_r[63]_i_2_n_0 ),
        .I4(diff_r[61]),
        .O(quant_diff_comb[61]));
  LUT6 #(
    .INIT(64'h1FEF10E010E01FEF)) 
    \quant_diff_r[62]_i_1 
       (.I0(\quant_diff_r[62]_i_2_n_0 ),
        .I1(abs_diff0[61]),
        .I2(diff_r[63]),
        .I3(abs_diff0[62]),
        .I4(\quant_diff_r[62]_i_3_n_0 ),
        .I5(diff_r[62]),
        .O(quant_diff_comb[62]));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \quant_diff_r[62]_i_2 
       (.I0(abs_diff0[60]),
        .I1(abs_diff0[59]),
        .I2(abs_diff0[58]),
        .I3(abs_diff0[57]),
        .I4(\code_bullet_r[7]_i_2_n_0 ),
        .O(\quant_diff_r[62]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \quant_diff_r[62]_i_3 
       (.I0(\quant_diff_r[63]_i_2_n_0 ),
        .I1(diff_r[61]),
        .O(\quant_diff_r[62]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT5 #(
    .INIT(32'hFFFF0400)) 
    \quant_diff_r[63]_i_1 
       (.I0(diff_r[63]),
        .I1(diff_r[61]),
        .I2(\quant_diff_r[63]_i_2_n_0 ),
        .I3(diff_r[62]),
        .I4(\quant_diff_r[63]_i_3_n_0 ),
        .O(quant_diff_comb[63]));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \quant_diff_r[63]_i_2 
       (.I0(\quant_diff_r[60]_i_2_n_0 ),
        .I1(diff_r[60]),
        .O(\quant_diff_r[63]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h22222228)) 
    \quant_diff_r[63]_i_3 
       (.I0(diff_r[63]),
        .I1(abs_diff0[63]),
        .I2(abs_diff0[62]),
        .I3(abs_diff0[61]),
        .I4(\quant_diff_r[62]_i_2_n_0 ),
        .O(\quant_diff_r[63]_i_3_n_0 ));
  FDRE \quant_diff_r_reg[59] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[59]),
        .Q(quant_diff_raw[59]),
        .R(SR));
  FDRE \quant_diff_r_reg[60] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[60]),
        .Q(quant_diff_raw[60]),
        .R(SR));
  FDRE \quant_diff_r_reg[61] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[61]),
        .Q(quant_diff_raw[61]),
        .R(SR));
  FDRE \quant_diff_r_reg[62] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[62]),
        .Q(quant_diff_raw[62]),
        .R(SR));
  FDRE \quant_diff_r_reg[63] 
       (.C(clk),
        .CE(E),
        .D(quant_diff_comb[63]),
        .Q(quant_diff_raw[63]),
        .R(SR));
  FDRE quant_valid_r_reg
       (.C(clk),
        .CE(1'b1),
        .D(quant_valid_r_reg_0),
        .Q(quant_diff_valid),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][0]_i_1 
       (.I0(quant_pred_out[0]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][10]_i_1 
       (.I0(quant_pred_out[10]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[10]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][11]_i_1 
       (.I0(quant_pred_out[11]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[11]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][12]_i_1 
       (.I0(quant_pred_out[12]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[12]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][13]_i_1 
       (.I0(quant_pred_out[13]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[13]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][14]_i_1 
       (.I0(quant_pred_out[14]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[14]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][15]_i_1 
       (.I0(quant_pred_out[15]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[15]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][16]_i_1 
       (.I0(quant_pred_out[16]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[16]),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][17]_i_1 
       (.I0(quant_pred_out[17]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[17]),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][18]_i_1 
       (.I0(quant_pred_out[18]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[18]),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][19]_i_1 
       (.I0(quant_pred_out[19]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[19]),
        .O(D[19]));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][1]_i_1 
       (.I0(quant_pred_out[1]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][20]_i_1 
       (.I0(quant_pred_out[20]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[20]),
        .O(D[20]));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][21]_i_1 
       (.I0(quant_pred_out[21]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[21]),
        .O(D[21]));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][22]_i_1 
       (.I0(quant_pred_out[22]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[22]),
        .O(D[22]));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][23]_i_1 
       (.I0(quant_pred_out[23]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[23]),
        .O(D[23]));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][24]_i_1 
       (.I0(quant_pred_out[24]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[24]),
        .O(D[24]));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][25]_i_1 
       (.I0(quant_pred_out[25]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[25]),
        .O(D[25]));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][26]_i_1 
       (.I0(quant_pred_out[26]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[26]),
        .O(D[26]));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][27]_i_1 
       (.I0(quant_pred_out[27]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[27]),
        .O(D[27]));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][28]_i_1 
       (.I0(quant_pred_out[28]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[28]),
        .O(D[28]));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][29]_i_1 
       (.I0(quant_pred_out[29]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[29]),
        .O(D[29]));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][2]_i_1 
       (.I0(quant_pred_out[2]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][30]_i_1 
       (.I0(quant_pred_out[30]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[30]),
        .O(D[30]));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][31]_i_1 
       (.I0(quant_pred_out[31]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[31]),
        .O(D[31]));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][32]_i_1 
       (.I0(quant_pred_out[32]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[32]),
        .O(D[32]));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][33]_i_1 
       (.I0(quant_pred_out[33]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[33]),
        .O(D[33]));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][34]_i_1 
       (.I0(quant_pred_out[34]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[34]),
        .O(D[34]));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][35]_i_1 
       (.I0(quant_pred_out[35]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[35]),
        .O(D[35]));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][36]_i_1 
       (.I0(quant_pred_out[36]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[36]),
        .O(D[36]));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][37]_i_1 
       (.I0(quant_pred_out[37]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[37]),
        .O(D[37]));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][38]_i_1 
       (.I0(quant_pred_out[38]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[38]),
        .O(D[38]));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][39]_i_1 
       (.I0(quant_pred_out[39]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[39]),
        .O(D[39]));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][3]_i_1 
       (.I0(quant_pred_out[3]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][40]_i_1 
       (.I0(quant_pred_out[40]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[40]),
        .O(D[40]));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][41]_i_1 
       (.I0(quant_pred_out[41]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[41]),
        .O(D[41]));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][42]_i_1 
       (.I0(quant_pred_out[42]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[42]),
        .O(D[42]));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][43]_i_1 
       (.I0(quant_pred_out[43]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[43]),
        .O(D[43]));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][44]_i_1 
       (.I0(quant_pred_out[44]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[44]),
        .O(D[44]));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][45]_i_1 
       (.I0(quant_pred_out[45]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[45]),
        .O(D[45]));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][46]_i_1 
       (.I0(quant_pred_out[46]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[46]),
        .O(D[46]));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][47]_i_1 
       (.I0(quant_pred_out[47]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[47]),
        .O(D[47]));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][48]_i_1 
       (.I0(quant_pred_out[48]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[48]),
        .O(D[48]));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][49]_i_1 
       (.I0(quant_pred_out[49]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[49]),
        .O(D[49]));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][4]_i_1 
       (.I0(quant_pred_out[4]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][50]_i_1 
       (.I0(quant_diff_feedback0[50]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[50]),
        .O(D[50]));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][51]_i_1 
       (.I0(quant_diff_feedback0[51]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[51]),
        .O(D[51]));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][52]_i_1 
       (.I0(quant_diff_feedback0[52]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[52]),
        .O(D[52]));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][53]_i_1 
       (.I0(quant_diff_feedback0[53]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[53]),
        .O(D[53]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][54]_i_1 
       (.I0(quant_diff_feedback0[54]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[54]),
        .O(D[54]));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][55]_i_1 
       (.I0(quant_diff_feedback0[55]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[55]),
        .O(D[55]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][56]_i_1 
       (.I0(quant_diff_feedback0[56]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[56]),
        .O(D[56]));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][57]_i_1 
       (.I0(quant_diff_feedback0[57]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[57]),
        .O(D[57]));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_10 
       (.I0(quant_pred_out[50]),
        .I1(quant_code[0]),
        .O(\recon_buf[0][57]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_3 
       (.I0(quant_pred_out[57]),
        .I1(quant_code[7]),
        .O(\recon_buf[0][57]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_4 
       (.I0(quant_pred_out[56]),
        .I1(quant_code[6]),
        .O(\recon_buf[0][57]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_5 
       (.I0(quant_pred_out[55]),
        .I1(quant_code[5]),
        .O(\recon_buf[0][57]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_6 
       (.I0(quant_pred_out[54]),
        .I1(quant_code[4]),
        .O(\recon_buf[0][57]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_7 
       (.I0(quant_pred_out[53]),
        .I1(quant_code[3]),
        .O(\recon_buf[0][57]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_8 
       (.I0(quant_pred_out[52]),
        .I1(quant_code[2]),
        .O(\recon_buf[0][57]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][57]_i_9 
       (.I0(quant_pred_out[51]),
        .I1(quant_code[1]),
        .O(\recon_buf[0][57]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][58]_i_1 
       (.I0(quant_diff_feedback0[58]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[58]),
        .O(D[58]));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][59]_i_1 
       (.I0(quant_diff_feedback0[59]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[59]),
        .O(D[59]));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][5]_i_1 
       (.I0(quant_pred_out[5]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][60]_i_1 
       (.I0(quant_diff_feedback0[60]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[60]),
        .O(D[60]));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][61]_i_1 
       (.I0(quant_diff_feedback0[61]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[61]),
        .O(D[61]));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][62]_i_1 
       (.I0(quant_diff_feedback0[62]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[62]),
        .O(D[62]));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][63]_i_2 
       (.I0(quant_diff_feedback0[63]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[63]),
        .O(D[63]));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_4 
       (.I0(quant_diff_raw[63]),
        .I1(quant_pred_out[63]),
        .O(\recon_buf[0][63]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_5 
       (.I0(quant_pred_out[62]),
        .I1(quant_diff_raw[62]),
        .O(\recon_buf[0][63]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_6 
       (.I0(quant_pred_out[61]),
        .I1(quant_diff_raw[61]),
        .O(\recon_buf[0][63]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_7 
       (.I0(quant_pred_out[60]),
        .I1(quant_diff_raw[60]),
        .O(\recon_buf[0][63]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_8 
       (.I0(quant_pred_out[59]),
        .I1(quant_diff_raw[59]),
        .O(\recon_buf[0][63]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \recon_buf[0][63]_i_9 
       (.I0(quant_pred_out[58]),
        .I1(quant_code[8]),
        .O(\recon_buf[0][63]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][6]_i_1 
       (.I0(quant_pred_out[6]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][7]_i_1 
       (.I0(quant_pred_out[7]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[7]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][8]_i_1 
       (.I0(quant_pred_out[8]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[8]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \recon_buf[0][9]_i_1 
       (.I0(quant_pred_out[9]),
        .I1(quant_is_quantizable_fb),
        .I2(quant_data_out[9]),
        .O(D[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \recon_buf_reg[0][57]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\recon_buf_reg[0][57]_i_2_n_0 ,\recon_buf_reg[0][57]_i_2_n_1 ,\recon_buf_reg[0][57]_i_2_n_2 ,\recon_buf_reg[0][57]_i_2_n_3 ,\recon_buf_reg[0][57]_i_2_n_4 ,\recon_buf_reg[0][57]_i_2_n_5 ,\recon_buf_reg[0][57]_i_2_n_6 ,\recon_buf_reg[0][57]_i_2_n_7 }),
        .DI(quant_pred_out[57:50]),
        .O(quant_diff_feedback0[57:50]),
        .S({\recon_buf[0][57]_i_3_n_0 ,\recon_buf[0][57]_i_4_n_0 ,\recon_buf[0][57]_i_5_n_0 ,\recon_buf[0][57]_i_6_n_0 ,\recon_buf[0][57]_i_7_n_0 ,\recon_buf[0][57]_i_8_n_0 ,\recon_buf[0][57]_i_9_n_0 ,\recon_buf[0][57]_i_10_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \recon_buf_reg[0][63]_i_3 
       (.CI(\recon_buf_reg[0][57]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_recon_buf_reg[0][63]_i_3_CO_UNCONNECTED [7:5],\recon_buf_reg[0][63]_i_3_n_3 ,\recon_buf_reg[0][63]_i_3_n_4 ,\recon_buf_reg[0][63]_i_3_n_5 ,\recon_buf_reg[0][63]_i_3_n_6 ,\recon_buf_reg[0][63]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,quant_pred_out[62:58]}),
        .O({\NLW_recon_buf_reg[0][63]_i_3_O_UNCONNECTED [7:6],quant_diff_feedback0[63:58]}),
        .S({1'b0,1'b0,\recon_buf[0][63]_i_4_n_0 ,\recon_buf[0][63]_i_5_n_0 ,\recon_buf[0][63]_i_6_n_0 ,\recon_buf[0][63]_i_7_n_0 ,\recon_buf[0][63]_i_8_n_0 ,\recon_buf[0][63]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry
       (.CI(recon_error__0_carry_i_1_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry_n_0,recon_error__0_carry_n_1,recon_error__0_carry_n_2,recon_error__0_carry_n_3,recon_error__0_carry_n_4,recon_error__0_carry_n_5,recon_error__0_carry_n_6,recon_error__0_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_recon_error__0_carry_O_UNCONNECTED[7:1],recon_error[1]}),
        .S({recon_error__0_carry_i_2_n_0,recon_error__0_carry_i_3_n_0,recon_error__0_carry_i_4_n_0,recon_error__0_carry_i_5_n_0,recon_error__0_carry_i_6_n_0,recon_error__0_carry_i_7_n_0,recon_error__0_carry_i_8_n_0,recon_error__0_carry_i_9_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__0
       (.CI(recon_error__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__0_n_0,recon_error__0_carry__0_n_1,recon_error__0_carry__0_n_2,recon_error__0_carry__0_n_3,recon_error__0_carry__0_n_4,recon_error__0_carry__0_n_5,recon_error__0_carry__0_n_6,recon_error__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_recon_error__0_carry__0_O_UNCONNECTED[7:0]),
        .S({recon_error__0_carry__0_i_1_n_0,recon_error__0_carry__0_i_2_n_0,recon_error__0_carry__0_i_3_n_0,recon_error__0_carry__0_i_4_n_0,recon_error__0_carry__0_i_5_n_0,recon_error__0_carry__0_i_6_n_0,recon_error__0_carry__0_i_7_n_0,recon_error__0_carry__0_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_1
       (.I0(diff_r[16]),
        .O(recon_error__0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_2
       (.I0(diff_r[15]),
        .O(recon_error__0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_3
       (.I0(diff_r[14]),
        .O(recon_error__0_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_4
       (.I0(diff_r[13]),
        .O(recon_error__0_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_5
       (.I0(diff_r[12]),
        .O(recon_error__0_carry__0_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_6
       (.I0(diff_r[11]),
        .O(recon_error__0_carry__0_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_7
       (.I0(diff_r[10]),
        .O(recon_error__0_carry__0_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__0_i_8
       (.I0(diff_r[9]),
        .O(recon_error__0_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__1
       (.CI(recon_error__0_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__1_n_0,recon_error__0_carry__1_n_1,recon_error__0_carry__1_n_2,recon_error__0_carry__1_n_3,recon_error__0_carry__1_n_4,recon_error__0_carry__1_n_5,recon_error__0_carry__1_n_6,recon_error__0_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_recon_error__0_carry__1_O_UNCONNECTED[7:0]),
        .S({recon_error__0_carry__1_i_1_n_0,recon_error__0_carry__1_i_2_n_0,recon_error__0_carry__1_i_3_n_0,recon_error__0_carry__1_i_4_n_0,recon_error__0_carry__1_i_5_n_0,recon_error__0_carry__1_i_6_n_0,recon_error__0_carry__1_i_7_n_0,recon_error__0_carry__1_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_1
       (.I0(diff_r[24]),
        .O(recon_error__0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_2
       (.I0(diff_r[23]),
        .O(recon_error__0_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_3
       (.I0(diff_r[22]),
        .O(recon_error__0_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_4
       (.I0(diff_r[21]),
        .O(recon_error__0_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_5
       (.I0(diff_r[20]),
        .O(recon_error__0_carry__1_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_6
       (.I0(diff_r[19]),
        .O(recon_error__0_carry__1_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_7
       (.I0(diff_r[18]),
        .O(recon_error__0_carry__1_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__1_i_8
       (.I0(diff_r[17]),
        .O(recon_error__0_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__2
       (.CI(recon_error__0_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__2_n_0,recon_error__0_carry__2_n_1,recon_error__0_carry__2_n_2,recon_error__0_carry__2_n_3,recon_error__0_carry__2_n_4,recon_error__0_carry__2_n_5,recon_error__0_carry__2_n_6,recon_error__0_carry__2_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_recon_error__0_carry__2_O_UNCONNECTED[7:0]),
        .S({recon_error__0_carry__2_i_1_n_0,recon_error__0_carry__2_i_2_n_0,recon_error__0_carry__2_i_3_n_0,recon_error__0_carry__2_i_4_n_0,recon_error__0_carry__2_i_5_n_0,recon_error__0_carry__2_i_6_n_0,recon_error__0_carry__2_i_7_n_0,recon_error__0_carry__2_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_1
       (.I0(diff_r[32]),
        .O(recon_error__0_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_2
       (.I0(diff_r[31]),
        .O(recon_error__0_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_3
       (.I0(diff_r[30]),
        .O(recon_error__0_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_4
       (.I0(diff_r[29]),
        .O(recon_error__0_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_5
       (.I0(diff_r[28]),
        .O(recon_error__0_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_6
       (.I0(diff_r[27]),
        .O(recon_error__0_carry__2_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_7
       (.I0(diff_r[26]),
        .O(recon_error__0_carry__2_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__2_i_8
       (.I0(diff_r[25]),
        .O(recon_error__0_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__3
       (.CI(recon_error__0_carry__2_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__3_n_0,recon_error__0_carry__3_n_1,recon_error__0_carry__3_n_2,recon_error__0_carry__3_n_3,recon_error__0_carry__3_n_4,recon_error__0_carry__3_n_5,recon_error__0_carry__3_n_6,recon_error__0_carry__3_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_recon_error__0_carry__3_O_UNCONNECTED[7:0]),
        .S({recon_error__0_carry__3_i_1_n_0,recon_error__0_carry__3_i_2_n_0,recon_error__0_carry__3_i_3_n_0,recon_error__0_carry__3_i_4_n_0,recon_error__0_carry__3_i_5_n_0,recon_error__0_carry__3_i_6_n_0,recon_error__0_carry__3_i_7_n_0,recon_error__0_carry__3_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_1
       (.I0(diff_r[40]),
        .O(recon_error__0_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_2
       (.I0(diff_r[39]),
        .O(recon_error__0_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_3
       (.I0(diff_r[38]),
        .O(recon_error__0_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_4
       (.I0(diff_r[37]),
        .O(recon_error__0_carry__3_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_5
       (.I0(diff_r[36]),
        .O(recon_error__0_carry__3_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_6
       (.I0(diff_r[35]),
        .O(recon_error__0_carry__3_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_7
       (.I0(diff_r[34]),
        .O(recon_error__0_carry__3_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__3_i_8
       (.I0(diff_r[33]),
        .O(recon_error__0_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__4
       (.CI(recon_error__0_carry__3_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__4_n_0,recon_error__0_carry__4_n_1,recon_error__0_carry__4_n_2,recon_error__0_carry__4_n_3,recon_error__0_carry__4_n_4,recon_error__0_carry__4_n_5,recon_error__0_carry__4_n_6,recon_error__0_carry__4_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_recon_error__0_carry__4_O_UNCONNECTED[7:0]),
        .S({recon_error__0_carry__4_i_1_n_0,recon_error__0_carry__4_i_2_n_0,recon_error__0_carry__4_i_3_n_0,recon_error__0_carry__4_i_4_n_0,recon_error__0_carry__4_i_5_n_0,recon_error__0_carry__4_i_6_n_0,recon_error__0_carry__4_i_7_n_0,recon_error__0_carry__4_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_1
       (.I0(diff_r[48]),
        .O(recon_error__0_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_2
       (.I0(diff_r[47]),
        .O(recon_error__0_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_3
       (.I0(diff_r[46]),
        .O(recon_error__0_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_4
       (.I0(diff_r[45]),
        .O(recon_error__0_carry__4_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_5
       (.I0(diff_r[44]),
        .O(recon_error__0_carry__4_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_6
       (.I0(diff_r[43]),
        .O(recon_error__0_carry__4_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_7
       (.I0(diff_r[42]),
        .O(recon_error__0_carry__4_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__4_i_8
       (.I0(diff_r[41]),
        .O(recon_error__0_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__5
       (.CI(recon_error__0_carry__4_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error__0_carry__5_n_0,recon_error__0_carry__5_n_1,recon_error__0_carry__5_n_2,recon_error__0_carry__5_n_3,recon_error__0_carry__5_n_4,recon_error__0_carry__5_n_5,recon_error__0_carry__5_n_6,recon_error__0_carry__5_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(abs_diff0[56:49]),
        .S({recon_error__0_carry__5_i_1_n_0,recon_error__0_carry__5_i_2_n_0,recon_error__0_carry__5_i_3_n_0,recon_error__0_carry__5_i_4_n_0,recon_error__0_carry__5_i_5_n_0,recon_error__0_carry__5_i_6_n_0,recon_error__0_carry__5_i_7_n_0,recon_error__0_carry__5_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_1
       (.I0(diff_r[56]),
        .O(recon_error__0_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_2
       (.I0(diff_r[55]),
        .O(recon_error__0_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_3
       (.I0(diff_r[54]),
        .O(recon_error__0_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_4
       (.I0(diff_r[53]),
        .O(recon_error__0_carry__5_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_5
       (.I0(diff_r[52]),
        .O(recon_error__0_carry__5_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_6
       (.I0(diff_r[51]),
        .O(recon_error__0_carry__5_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_7
       (.I0(diff_r[50]),
        .O(recon_error__0_carry__5_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__5_i_8
       (.I0(diff_r[49]),
        .O(recon_error__0_carry__5_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error__0_carry__6
       (.CI(recon_error__0_carry__5_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_recon_error__0_carry__6_CO_UNCONNECTED[7:6],recon_error__0_carry__6_n_2,recon_error__0_carry__6_n_3,recon_error__0_carry__6_n_4,recon_error__0_carry__6_n_5,recon_error__0_carry__6_n_6,recon_error__0_carry__6_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_recon_error__0_carry__6_O_UNCONNECTED[7],abs_diff0[63:57]}),
        .S({1'b0,recon_error__0_carry__6_i_1_n_0,recon_error__0_carry__6_i_2_n_0,recon_error__0_carry__6_i_3_n_0,recon_error__0_carry__6_i_4_n_0,recon_error__0_carry__6_i_5_n_0,recon_error__0_carry__6_i_6_n_0,recon_error__0_carry__6_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_1
       (.I0(diff_r[63]),
        .O(recon_error__0_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_2
       (.I0(diff_r[62]),
        .O(recon_error__0_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_3
       (.I0(diff_r[61]),
        .O(recon_error__0_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_4
       (.I0(diff_r[60]),
        .O(recon_error__0_carry__6_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_5
       (.I0(diff_r[59]),
        .O(recon_error__0_carry__6_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_6
       (.I0(diff_r[58]),
        .O(recon_error__0_carry__6_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry__6_i_7
       (.I0(diff_r[57]),
        .O(recon_error__0_carry__6_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_1
       (.I0(diff_r[0]),
        .O(recon_error__0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_2
       (.I0(diff_r[8]),
        .O(recon_error__0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_3
       (.I0(diff_r[7]),
        .O(recon_error__0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_4
       (.I0(diff_r[6]),
        .O(recon_error__0_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_5
       (.I0(diff_r[5]),
        .O(recon_error__0_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_6
       (.I0(diff_r[4]),
        .O(recon_error__0_carry_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_7
       (.I0(diff_r[3]),
        .O(recon_error__0_carry_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_8
       (.I0(diff_r[2]),
        .O(recon_error__0_carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error__0_carry_i_9
       (.I0(diff_r[1]),
        .O(recon_error__0_carry_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry
       (.CI(recon_error__0_carry_i_1_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry_n_0,recon_error_carry_n_1,recon_error_carry_n_2,recon_error_carry_n_3,recon_error_carry_n_4,recon_error_carry_n_5,recon_error_carry_n_6,recon_error_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({recon_error[8:2],NLW_recon_error_carry_O_UNCONNECTED[0]}),
        .S({recon_error_carry_i_1_n_0,recon_error_carry_i_2_n_0,recon_error_carry_i_3_n_0,recon_error_carry_i_4_n_0,recon_error_carry_i_5_n_0,recon_error_carry_i_6_n_0,recon_error_carry_i_7_n_0,recon_error_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__0
       (.CI(recon_error_carry_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__0_n_0,recon_error_carry__0_n_1,recon_error_carry__0_n_2,recon_error_carry__0_n_3,recon_error_carry__0_n_4,recon_error_carry__0_n_5,recon_error_carry__0_n_6,recon_error_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(recon_error[16:9]),
        .S({recon_error_carry__0_i_1_n_0,recon_error_carry__0_i_2_n_0,recon_error_carry__0_i_3_n_0,recon_error_carry__0_i_4_n_0,recon_error_carry__0_i_5_n_0,recon_error_carry__0_i_6_n_0,recon_error_carry__0_i_7_n_0,recon_error_carry__0_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_1
       (.I0(diff_r[16]),
        .O(recon_error_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_2
       (.I0(diff_r[15]),
        .O(recon_error_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_3
       (.I0(diff_r[14]),
        .O(recon_error_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_4
       (.I0(diff_r[13]),
        .O(recon_error_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_5
       (.I0(diff_r[12]),
        .O(recon_error_carry__0_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_6
       (.I0(diff_r[11]),
        .O(recon_error_carry__0_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_7
       (.I0(diff_r[10]),
        .O(recon_error_carry__0_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__0_i_8
       (.I0(diff_r[9]),
        .O(recon_error_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__1
       (.CI(recon_error_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__1_n_0,recon_error_carry__1_n_1,recon_error_carry__1_n_2,recon_error_carry__1_n_3,recon_error_carry__1_n_4,recon_error_carry__1_n_5,recon_error_carry__1_n_6,recon_error_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(recon_error[24:17]),
        .S({recon_error_carry__1_i_1_n_0,recon_error_carry__1_i_2_n_0,recon_error_carry__1_i_3_n_0,recon_error_carry__1_i_4_n_0,recon_error_carry__1_i_5_n_0,recon_error_carry__1_i_6_n_0,recon_error_carry__1_i_7_n_0,recon_error_carry__1_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_1
       (.I0(diff_r[24]),
        .O(recon_error_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_2
       (.I0(diff_r[23]),
        .O(recon_error_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_3
       (.I0(diff_r[22]),
        .O(recon_error_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_4
       (.I0(diff_r[21]),
        .O(recon_error_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_5
       (.I0(diff_r[20]),
        .O(recon_error_carry__1_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_6
       (.I0(diff_r[19]),
        .O(recon_error_carry__1_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_7
       (.I0(diff_r[18]),
        .O(recon_error_carry__1_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__1_i_8
       (.I0(diff_r[17]),
        .O(recon_error_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__2
       (.CI(recon_error_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__2_n_0,recon_error_carry__2_n_1,recon_error_carry__2_n_2,recon_error_carry__2_n_3,recon_error_carry__2_n_4,recon_error_carry__2_n_5,recon_error_carry__2_n_6,recon_error_carry__2_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(recon_error[32:25]),
        .S({recon_error_carry__2_i_1_n_0,recon_error_carry__2_i_2_n_0,recon_error_carry__2_i_3_n_0,recon_error_carry__2_i_4_n_0,recon_error_carry__2_i_5_n_0,recon_error_carry__2_i_6_n_0,recon_error_carry__2_i_7_n_0,recon_error_carry__2_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_1
       (.I0(diff_r[32]),
        .O(recon_error_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_2
       (.I0(diff_r[31]),
        .O(recon_error_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_3
       (.I0(diff_r[30]),
        .O(recon_error_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_4
       (.I0(diff_r[29]),
        .O(recon_error_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_5
       (.I0(diff_r[28]),
        .O(recon_error_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_6
       (.I0(diff_r[27]),
        .O(recon_error_carry__2_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_7
       (.I0(diff_r[26]),
        .O(recon_error_carry__2_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__2_i_8
       (.I0(diff_r[25]),
        .O(recon_error_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__3
       (.CI(recon_error_carry__2_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__3_n_0,recon_error_carry__3_n_1,recon_error_carry__3_n_2,recon_error_carry__3_n_3,recon_error_carry__3_n_4,recon_error_carry__3_n_5,recon_error_carry__3_n_6,recon_error_carry__3_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(recon_error[40:33]),
        .S({recon_error_carry__3_i_1_n_0,recon_error_carry__3_i_2_n_0,recon_error_carry__3_i_3_n_0,recon_error_carry__3_i_4_n_0,recon_error_carry__3_i_5_n_0,recon_error_carry__3_i_6_n_0,recon_error_carry__3_i_7_n_0,recon_error_carry__3_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_1
       (.I0(diff_r[40]),
        .O(recon_error_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_2
       (.I0(diff_r[39]),
        .O(recon_error_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_3
       (.I0(diff_r[38]),
        .O(recon_error_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_4
       (.I0(diff_r[37]),
        .O(recon_error_carry__3_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_5
       (.I0(diff_r[36]),
        .O(recon_error_carry__3_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_6
       (.I0(diff_r[35]),
        .O(recon_error_carry__3_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_7
       (.I0(diff_r[34]),
        .O(recon_error_carry__3_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__3_i_8
       (.I0(diff_r[33]),
        .O(recon_error_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__4
       (.CI(recon_error_carry__3_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__4_n_0,recon_error_carry__4_n_1,recon_error_carry__4_n_2,recon_error_carry__4_n_3,recon_error_carry__4_n_4,recon_error_carry__4_n_5,recon_error_carry__4_n_6,recon_error_carry__4_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(recon_error[48:41]),
        .S({recon_error_carry__4_i_1_n_0,recon_error_carry__4_i_2_n_0,recon_error_carry__4_i_3_n_0,recon_error_carry__4_i_4_n_0,recon_error_carry__4_i_5_n_0,recon_error_carry__4_i_6_n_0,recon_error_carry__4_i_7_n_0,recon_error_carry__4_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_1
       (.I0(diff_r[48]),
        .O(recon_error_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_2
       (.I0(diff_r[47]),
        .O(recon_error_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_3
       (.I0(diff_r[46]),
        .O(recon_error_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_4
       (.I0(diff_r[45]),
        .O(recon_error_carry__4_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_5
       (.I0(diff_r[44]),
        .O(recon_error_carry__4_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_6
       (.I0(diff_r[43]),
        .O(recon_error_carry__4_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_7
       (.I0(diff_r[42]),
        .O(recon_error_carry__4_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__4_i_8
       (.I0(diff_r[41]),
        .O(recon_error_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__5
       (.CI(recon_error_carry__4_n_0),
        .CI_TOP(1'b0),
        .CO({recon_error_carry__5_n_0,recon_error_carry__5_n_1,recon_error_carry__5_n_2,recon_error_carry__5_n_3,recon_error_carry__5_n_4,recon_error_carry__5_n_5,recon_error_carry__5_n_6,recon_error_carry__5_n_7}),
        .DI({quant_diff_comb[56:51],recon_error_carry__5_i_1_n_0,1'b0}),
        .O(recon_error[56:49]),
        .S({recon_error_carry__5_i_2_n_0,recon_error_carry__5_i_3_n_0,recon_error_carry__5_i_4_n_0,recon_error_carry__5_i_5_n_0,recon_error_carry__5_i_6_n_0,recon_error_carry__5_i_7_n_0,recon_error_carry__5_i_8_n_0,recon_error_carry__5_i_9_n_0}));
  LUT5 #(
    .INIT(32'h55AA3C3C)) 
    recon_error_carry__5_i_1
       (.I0(abs_diff0[50]),
        .I1(diff_r[49]),
        .I2(diff_r[50]),
        .I3(abs_diff0[49]),
        .I4(diff_r[63]),
        .O(recon_error_carry__5_i_1_n_0));
  LUT6 #(
    .INIT(64'h1FEF10E0EF1FE010)) 
    recon_error_carry__5_i_2
       (.I0(\code_bullet_r[5]_i_2_n_0 ),
        .I1(abs_diff0[55]),
        .I2(diff_r[63]),
        .I3(abs_diff0[56]),
        .I4(\code_bullet_r[6]_i_2_n_0 ),
        .I5(diff_r[56]),
        .O(recon_error_carry__5_i_2_n_0));
  LUT5 #(
    .INIT(32'h7B48B784)) 
    recon_error_carry__5_i_3
       (.I0(\code_bullet_r[5]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[55]),
        .I3(\code_bullet_r[5]_i_3_n_0 ),
        .I4(diff_r[55]),
        .O(recon_error_carry__5_i_3_n_0));
  LUT5 #(
    .INIT(32'h7B48B784)) 
    recon_error_carry__5_i_4
       (.I0(\code_bullet_r[4]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[54]),
        .I3(\code_bullet_r[4]_i_3_n_0 ),
        .I4(diff_r[54]),
        .O(recon_error_carry__5_i_4_n_0));
  LUT6 #(
    .INIT(64'h1FEF10E0EF1FE010)) 
    recon_error_carry__5_i_5
       (.I0(\code_bullet_r[2]_i_2_n_0 ),
        .I1(abs_diff0[52]),
        .I2(diff_r[63]),
        .I3(abs_diff0[53]),
        .I4(\code_bullet_r[3]_i_2_n_0 ),
        .I5(diff_r[53]),
        .O(recon_error_carry__5_i_5_n_0));
  LUT5 #(
    .INIT(32'h7B48B784)) 
    recon_error_carry__5_i_6
       (.I0(\code_bullet_r[2]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[52]),
        .I3(\code_bullet_r[2]_i_3_n_0 ),
        .I4(diff_r[52]),
        .O(recon_error_carry__5_i_6_n_0));
  LUT6 #(
    .INIT(64'h3A3A3ACACACACA3A)) 
    recon_error_carry__5_i_7
       (.I0(\code_bullet_r[1]_i_2_n_0 ),
        .I1(abs_diff0[51]),
        .I2(diff_r[63]),
        .I3(abs_diff0[49]),
        .I4(abs_diff0[50]),
        .I5(diff_r[51]),
        .O(recon_error_carry__5_i_7_n_0));
  LUT5 #(
    .INIT(32'h278D8D27)) 
    recon_error_carry__5_i_8
       (.I0(diff_r[63]),
        .I1(abs_diff0[49]),
        .I2(diff_r[49]),
        .I3(abs_diff0[50]),
        .I4(diff_r[50]),
        .O(recon_error_carry__5_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry__5_i_9
       (.I0(diff_r[49]),
        .O(recon_error_carry__5_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 recon_error_carry__6
       (.CI(recon_error_carry__5_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_recon_error_carry__6_CO_UNCONNECTED[7:6],recon_error_carry__6_n_2,recon_error_carry__6_n_3,recon_error_carry__6_n_4,recon_error_carry__6_n_5,recon_error_carry__6_n_6,recon_error_carry__6_n_7}),
        .DI({1'b0,1'b0,quant_diff_comb[62:57]}),
        .O({NLW_recon_error_carry__6_O_UNCONNECTED[7],recon_error[63:57]}),
        .S({1'b0,recon_error_carry__6_i_1_n_0,recon_error_carry__6_i_2_n_0,recon_error_carry__6_i_3_n_0,recon_error_carry__6_i_4_n_0,recon_error_carry__6_i_5_n_0,recon_error_carry__6_i_6_n_0,recon_error_carry__6_i_7_n_0}));
  LUT5 #(
    .INIT(32'hFFFF5155)) 
    recon_error_carry__6_i_1
       (.I0(diff_r[63]),
        .I1(diff_r[61]),
        .I2(\quant_diff_r[63]_i_2_n_0 ),
        .I3(diff_r[62]),
        .I4(\quant_diff_r[63]_i_3_n_0 ),
        .O(recon_error_carry__6_i_1_n_0));
  LUT6 #(
    .INIT(64'h1FEF10E0EF1FE010)) 
    recon_error_carry__6_i_2
       (.I0(\quant_diff_r[62]_i_2_n_0 ),
        .I1(abs_diff0[61]),
        .I2(diff_r[63]),
        .I3(abs_diff0[62]),
        .I4(\quant_diff_r[62]_i_3_n_0 ),
        .I5(diff_r[62]),
        .O(recon_error_carry__6_i_2_n_0));
  LUT5 #(
    .INIT(32'h7B48B784)) 
    recon_error_carry__6_i_3
       (.I0(\quant_diff_r[62]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[61]),
        .I3(\quant_diff_r[63]_i_2_n_0 ),
        .I4(diff_r[61]),
        .O(recon_error_carry__6_i_3_n_0));
  LUT6 #(
    .INIT(64'h1FEF10E0EF1FE010)) 
    recon_error_carry__6_i_4
       (.I0(\code_bullet_r[9]_i_4_n_0 ),
        .I1(abs_diff0[59]),
        .I2(diff_r[63]),
        .I3(abs_diff0[60]),
        .I4(\quant_diff_r[60]_i_2_n_0 ),
        .I5(diff_r[60]),
        .O(recon_error_carry__6_i_4_n_0));
  LUT5 #(
    .INIT(32'h66F099F0)) 
    recon_error_carry__6_i_5
       (.I0(\code_bullet_r[9]_i_4_n_0 ),
        .I1(diff_r[59]),
        .I2(\code_bullet_r[9]_i_5_n_0 ),
        .I3(diff_r[63]),
        .I4(abs_diff0[59]),
        .O(recon_error_carry__6_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FEF10E0EF1FE010)) 
    recon_error_carry__6_i_6
       (.I0(\code_bullet_r[7]_i_2_n_0 ),
        .I1(abs_diff0[57]),
        .I2(diff_r[63]),
        .I3(abs_diff0[58]),
        .I4(\code_bullet_r[8]_i_2_n_0 ),
        .I5(diff_r[58]),
        .O(recon_error_carry__6_i_6_n_0));
  LUT5 #(
    .INIT(32'h7B48B784)) 
    recon_error_carry__6_i_7
       (.I0(\code_bullet_r[7]_i_2_n_0 ),
        .I1(diff_r[63]),
        .I2(abs_diff0[57]),
        .I3(\code_bullet_r[7]_i_3_n_0 ),
        .I4(diff_r[57]),
        .O(recon_error_carry__6_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_1
       (.I0(diff_r[8]),
        .O(recon_error_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_2
       (.I0(diff_r[7]),
        .O(recon_error_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_3
       (.I0(diff_r[6]),
        .O(recon_error_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_4
       (.I0(diff_r[5]),
        .O(recon_error_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_5
       (.I0(diff_r[4]),
        .O(recon_error_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_6
       (.I0(diff_r[3]),
        .O(recon_error_carry_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_7
       (.I0(diff_r[2]),
        .O(recon_error_carry_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    recon_error_carry_i_8
       (.I0(diff_r[1]),
        .O(recon_error_carry_i_8_n_0));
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
