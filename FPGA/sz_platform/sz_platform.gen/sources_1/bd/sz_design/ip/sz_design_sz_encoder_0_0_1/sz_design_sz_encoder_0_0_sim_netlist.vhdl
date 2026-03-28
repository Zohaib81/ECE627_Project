-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Mon Mar 23 19:07:52 2026
-- Host        : RP-LT05 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/627_proj/sz_platform/sz_platform.gen/sources_1/bd/sz_design/ip/sz_design_sz_encoder_0_0_1/sz_design_sz_encoder_0_0_sim_netlist.vhdl
-- Design      : sz_design_sz_encoder_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_bit_packer is
  port (
    \state_r__0\ : out STD_LOGIC;
    byte_valid_reg_0 : out STD_LOGIC;
    flush_done_reg_0 : out STD_LOGIC;
    m_axis_outlier_tready_0 : out STD_LOGIC;
    data_reg : out STD_LOGIC;
    data_reg_0 : out STD_LOGIC;
    data_reg_1 : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \code_r_reg[7]\ : out STD_LOGIC;
    \sample_idx_reg[30]\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \cnt_r_reg[3]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    sel : out STD_LOGIC;
    lut_valid_r_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    lut_valid_r_reg_0 : out STD_LOGIC;
    m_axis_outlier_tvalid : out STD_LOGIC;
    m_axis_outlier_tdata : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axis_outlier_tlast : out STD_LOGIC;
    \cnt_r_reg[0]_0\ : out STD_LOGIC;
    data_reg_2 : out STD_LOGIC;
    data_reg_3 : out STD_LOGIC;
    data_reg_4 : out STD_LOGIC;
    data_reg_5 : out STD_LOGIC;
    data_reg_6 : out STD_LOGIC;
    data_reg_7 : out STD_LOGIC;
    data_reg_8 : out STD_LOGIC;
    data_reg_9 : out STD_LOGIC;
    data_reg_10 : out STD_LOGIC;
    data_reg_11 : out STD_LOGIC;
    data_reg_12 : out STD_LOGIC;
    data_reg_13 : out STD_LOGIC;
    data_reg_14 : out STD_LOGIC;
    data_reg_15 : out STD_LOGIC;
    data_reg_16 : out STD_LOGIC;
    \buf_r_reg[2]_0\ : out STD_LOGIC;
    data_reg_17 : out STD_LOGIC;
    data_reg_18 : out STD_LOGIC;
    data_reg_19 : out STD_LOGIC;
    data_reg_20 : out STD_LOGIC;
    \cnt_r_reg[2]_0\ : out STD_LOGIC;
    \buf_r_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    data_reg_21 : out STD_LOGIC;
    \pend_r_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_byte_tdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    padding_bits : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    \byte_out_reg[0]_0\ : in STD_LOGIC;
    m_axis_byte_tready : in STD_LOGIC;
    flush_d1 : in STD_LOGIC;
    byte_valid_reg_1 : in STD_LOGIC;
    byte_valid_reg_2 : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 );
    \byte_out_reg[1]_0\ : in STD_LOGIC;
    \byte_out_reg[1]_1\ : in STD_LOGIC;
    \buf_r_reg[0]_0\ : in STD_LOGIC;
    \buf_r_reg[1]_1\ : in STD_LOGIC;
    \buf_r_reg[2]_1\ : in STD_LOGIC;
    \buf_r_reg[3]_0\ : in STD_LOGIC;
    \cnt_r_reg[2]_1\ : in STD_LOGIC;
    m_axis_outlier_tready : in STD_LOGIC;
    flush_done_d1 : in STD_LOGIC;
    outlier_valid : in STD_LOGIC;
    outlier_idx0 : in STD_LOGIC_VECTOR ( 30 downto 0 );
    \out\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    outlier_valid_reg : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 3 downto 0 );
    quant_code_valid : in STD_LOGIC;
    lut_valid_r_reg_1 : in STD_LOGIC;
    \m_axis_outlier_tdata[95]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \m_axis_outlier_tdata[63]\ : in STD_LOGIC_VECTOR ( 63 downto 0 );
    \byte_out[7]_i_8_0\ : in STD_LOGIC;
    \byte_out_reg[3]_0\ : in STD_LOGIC;
    DOUTADOUT : in STD_LOGIC_VECTOR ( 11 downto 0 );
    \byte_out_reg[2]_0\ : in STD_LOGIC;
    \cnt_r_reg[3]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \pend_r_reg[7]_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_bit_packer : entity is "bit_packer";
end sz_design_sz_encoder_0_0_bit_packer;

architecture STRUCTURE of sz_design_sz_encoder_0_0_bit_packer is
  signal FSM_sequential_state_r_i_1_n_0 : STD_LOGIC;
  signal buf_r : STD_LOGIC;
  signal \buf_r[5]_i_3_n_0\ : STD_LOGIC;
  signal \buf_r[5]_i_4_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_10_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_11_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_3_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_4_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_5_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_6_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_8_n_0\ : STD_LOGIC;
  signal \buf_r[6]_i_9_n_0\ : STD_LOGIC;
  signal \^buf_r_reg[1]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^buf_r_reg[2]_0\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[0]\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[2]\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[5]\ : STD_LOGIC;
  signal \buf_r_reg_n_0_[6]\ : STD_LOGIC;
  signal \byte_out[1]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[1]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[2]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[2]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[2]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[3]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[3]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[3]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_10_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_5_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_6_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_7_n_0\ : STD_LOGIC;
  signal \byte_out[4]_i_8_n_0\ : STD_LOGIC;
  signal \byte_out[5]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[5]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[5]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[5]_i_5_n_0\ : STD_LOGIC;
  signal \byte_out[5]_i_6_n_0\ : STD_LOGIC;
  signal \byte_out[6]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[6]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[6]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[6]_i_5_n_0\ : STD_LOGIC;
  signal \byte_out[6]_i_6_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_10_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_11_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_12_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_13_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_14_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_16_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_17_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_19_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_20_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_21_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_22_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_26_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_27_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_31_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_32_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_33_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_34_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_35_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_36_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_37_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_4_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_6_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_8_n_0\ : STD_LOGIC;
  signal \byte_out[7]_i_9_n_0\ : STD_LOGIC;
  signal byte_out_c : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal byte_valid_c : STD_LOGIC;
  signal byte_valid_i_3_n_0 : STD_LOGIC;
  signal \^byte_valid_reg_0\ : STD_LOGIC;
  signal \cnt_r[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_r[1]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_r[2]_i_1_n_0\ : STD_LOGIC;
  signal \^cnt_r_reg[0]_0\ : STD_LOGIC;
  signal \^cnt_r_reg[2]_0\ : STD_LOGIC;
  signal \^cnt_r_reg[3]_0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^code_r_reg[7]\ : STD_LOGIC;
  signal \^data_reg\ : STD_LOGIC;
  signal \^data_reg_0\ : STD_LOGIC;
  signal \^data_reg_1\ : STD_LOGIC;
  signal \^data_reg_10\ : STD_LOGIC;
  signal \^data_reg_11\ : STD_LOGIC;
  signal \^data_reg_12\ : STD_LOGIC;
  signal \^data_reg_13\ : STD_LOGIC;
  signal \^data_reg_14\ : STD_LOGIC;
  signal \^data_reg_15\ : STD_LOGIC;
  signal \^data_reg_16\ : STD_LOGIC;
  signal \^data_reg_17\ : STD_LOGIC;
  signal \^data_reg_18\ : STD_LOGIC;
  signal \^data_reg_19\ : STD_LOGIC;
  signal \^data_reg_2\ : STD_LOGIC;
  signal \^data_reg_20\ : STD_LOGIC;
  signal \^data_reg_3\ : STD_LOGIC;
  signal \^data_reg_4\ : STD_LOGIC;
  signal \^data_reg_5\ : STD_LOGIC;
  signal \^data_reg_8\ : STD_LOGIC;
  signal \^data_reg_9\ : STD_LOGIC;
  signal flush_done_c : STD_LOGIC;
  signal \^flush_done_reg_0\ : STD_LOGIC;
  signal \^m_axis_outlier_tready_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \padding_bits[3]_i_1_n_0\ : STD_LOGIC;
  signal \padding_bits[3]_i_2_n_0\ : STD_LOGIC;
  signal pend_r : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \pend_r[0]_i_8_n_0\ : STD_LOGIC;
  signal \pend_r[0]_i_9_n_0\ : STD_LOGIC;
  signal \pend_r[3]_i_6_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_13_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_14_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_15_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_1_n_0\ : STD_LOGIC;
  signal ready0 : STD_LOGIC;
  signal \^state_r__0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of FSM_sequential_state_r_i_1 : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of FSM_sequential_state_r_reg : label is "S_RUN:0,S_PEND:1,";
  attribute SOFT_HLUTNM of \buf_r[0]_i_1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \buf_r[0]_i_3\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \buf_r[1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \buf_r[2]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \buf_r[3]_i_1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \buf_r[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \buf_r[5]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \buf_r[5]_i_4\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \buf_r[6]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \buf_r[6]_i_10\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \buf_r[6]_i_11\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \buf_r[6]_i_4\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \buf_r[6]_i_6\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \buf_r[6]_i_7\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \buf_r[6]_i_8\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \byte_out[2]_i_2\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \byte_out[3]_i_4\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \byte_out[3]_i_6\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \byte_out[4]_i_4\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \byte_out[4]_i_5\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \byte_out[4]_i_7\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \byte_out[4]_i_9\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \byte_out[5]_i_4\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \byte_out[5]_i_6\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \byte_out[5]_i_7\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \byte_out[6]_i_4\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \byte_out[6]_i_6\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \byte_out[6]_i_7\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \byte_out[7]_i_12\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \byte_out[7]_i_13\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \byte_out[7]_i_15\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \byte_out[7]_i_18\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \byte_out[7]_i_23\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \byte_out[7]_i_30\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \byte_out[7]_i_37\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \byte_out[7]_i_9\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \cnt_r[0]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cnt_r[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cnt_r[2]_i_1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \code_r[9]_i_1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \diff_r[63]_i_3\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of flush_done_i_1 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of lut_valid_r_i_1 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[0]_INST_0\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[10]_INST_0\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[11]_INST_0\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[12]_INST_0\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[13]_INST_0\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[14]_INST_0\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[15]_INST_0\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[16]_INST_0\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[17]_INST_0\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[18]_INST_0\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[19]_INST_0\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[1]_INST_0\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[20]_INST_0\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[21]_INST_0\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[22]_INST_0\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[23]_INST_0\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[24]_INST_0\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[25]_INST_0\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[26]_INST_0\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[27]_INST_0\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[28]_INST_0\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[29]_INST_0\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[2]_INST_0\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[30]_INST_0\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[31]_INST_0\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[32]_INST_0\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[33]_INST_0\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[34]_INST_0\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[35]_INST_0\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[36]_INST_0\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[37]_INST_0\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[38]_INST_0\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[39]_INST_0\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[3]_INST_0\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[40]_INST_0\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[41]_INST_0\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[42]_INST_0\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[43]_INST_0\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[44]_INST_0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[45]_INST_0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[46]_INST_0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[47]_INST_0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[48]_INST_0\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[49]_INST_0\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[4]_INST_0\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[50]_INST_0\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[51]_INST_0\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[52]_INST_0\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[53]_INST_0\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[54]_INST_0\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[55]_INST_0\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[56]_INST_0\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[57]_INST_0\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[58]_INST_0\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[59]_INST_0\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[5]_INST_0\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[60]_INST_0\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[61]_INST_0\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[62]_INST_0\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[63]_INST_0\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[64]_INST_0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[65]_INST_0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[66]_INST_0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[67]_INST_0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[68]_INST_0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[69]_INST_0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[6]_INST_0\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[70]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[71]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[72]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[73]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[74]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[75]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[76]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[77]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[78]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[79]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[7]_INST_0\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[80]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[81]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[82]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[83]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[84]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[85]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[86]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[87]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[88]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[89]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[8]_INST_0\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[90]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[91]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[92]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[93]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[94]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[95]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \m_axis_outlier_tdata[9]_INST_0\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of m_axis_outlier_tvalid_INST_0 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \outlier_idx[0]_i_1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \outlier_idx[10]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \outlier_idx[11]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \outlier_idx[12]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \outlier_idx[13]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \outlier_idx[14]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \outlier_idx[15]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \outlier_idx[16]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \outlier_idx[17]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \outlier_idx[18]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \outlier_idx[19]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \outlier_idx[1]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \outlier_idx[20]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \outlier_idx[21]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \outlier_idx[22]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \outlier_idx[23]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \outlier_idx[24]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \outlier_idx[25]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \outlier_idx[26]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \outlier_idx[27]_i_1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \outlier_idx[28]_i_1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \outlier_idx[29]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \outlier_idx[2]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \outlier_idx[30]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \outlier_idx[31]_i_1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \outlier_idx[3]_i_1\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \outlier_idx[4]_i_1\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \outlier_idx[5]_i_1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \outlier_idx[6]_i_1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \outlier_idx[7]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \outlier_idx[8]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \outlier_idx[9]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of outlier_valid_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \padding_bits[3]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \pend_r[3]_i_5\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \pend_r[7]_i_14\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \pend_r[7]_i_4\ : label is "soft_lutpair3";
begin
  \buf_r_reg[1]_0\(0) <= \^buf_r_reg[1]_0\(0);
  \buf_r_reg[2]_0\ <= \^buf_r_reg[2]_0\;
  byte_valid_reg_0 <= \^byte_valid_reg_0\;
  \cnt_r_reg[0]_0\ <= \^cnt_r_reg[0]_0\;
  \cnt_r_reg[2]_0\ <= \^cnt_r_reg[2]_0\;
  \cnt_r_reg[3]_0\(3 downto 0) <= \^cnt_r_reg[3]_0\(3 downto 0);
  \code_r_reg[7]\ <= \^code_r_reg[7]\;
  data_reg <= \^data_reg\;
  data_reg_0 <= \^data_reg_0\;
  data_reg_1 <= \^data_reg_1\;
  data_reg_10 <= \^data_reg_10\;
  data_reg_11 <= \^data_reg_11\;
  data_reg_12 <= \^data_reg_12\;
  data_reg_13 <= \^data_reg_13\;
  data_reg_14 <= \^data_reg_14\;
  data_reg_15 <= \^data_reg_15\;
  data_reg_16 <= \^data_reg_16\;
  data_reg_17 <= \^data_reg_17\;
  data_reg_18 <= \^data_reg_18\;
  data_reg_19 <= \^data_reg_19\;
  data_reg_2 <= \^data_reg_2\;
  data_reg_20 <= \^data_reg_20\;
  data_reg_3 <= \^data_reg_3\;
  data_reg_4 <= \^data_reg_4\;
  data_reg_5 <= \^data_reg_5\;
  data_reg_8 <= \^data_reg_8\;
  data_reg_9 <= \^data_reg_9\;
  flush_done_reg_0 <= \^flush_done_reg_0\;
  m_axis_outlier_tready_0 <= \^m_axis_outlier_tready_0\;
  \state_r__0\ <= \^state_r__0\;
FSM_sequential_state_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00F08808"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => byte_valid_reg_1,
      I2 => \^byte_valid_reg_0\,
      I3 => m_axis_byte_tready,
      I4 => \^state_r__0\,
      O => FSM_sequential_state_r_i_1_n_0
    );
FSM_sequential_state_r_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \byte_out_reg[0]_0\,
      D => FSM_sequential_state_r_i_1_n_0,
      Q => \^state_r__0\
    );
\buf_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \buf_r_reg[0]_0\,
      O => p_0_in(0)
    );
\buf_r[0]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"01FF"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \buf_r_reg_n_0_[0]\,
      O => \^cnt_r_reg[2]_0\
    );
\buf_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \buf_r_reg[1]_1\,
      O => p_0_in(1)
    );
\buf_r[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFAAABFFFF"
    )
        port map (
      I0 => DOUTADOUT(10),
      I1 => \^cnt_r_reg[3]_0\(2),
      I2 => \^cnt_r_reg[3]_0\(0),
      I3 => \^cnt_r_reg[3]_0\(1),
      I4 => \buf_r_reg_n_0_[0]\,
      I5 => DOUTADOUT(11),
      O => data_reg_21
    );
\buf_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \buf_r_reg[2]_1\,
      O => p_0_in(2)
    );
\buf_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \buf_r_reg[3]_0\,
      O => p_0_in(3)
    );
\buf_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \^data_reg\,
      O => p_0_in(4)
    );
\buf_r[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => \buf_r[5]_i_3_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \^data_reg_20\,
      I3 => DOUTADOUT(0),
      O => \^data_reg\
    );
\buf_r[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFF8FBFBFB"
    )
        port map (
      I0 => \buf_r[6]_i_10_n_0\,
      I1 => DOUTADOUT(9),
      I2 => DOUTADOUT(10),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => \buf_r_reg_n_0_[3]\,
      I5 => DOUTADOUT(11),
      O => \^data_reg_20\
    );
\buf_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \^data_reg_0\,
      O => p_0_in(5)
    );
\buf_r[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00B8"
    )
        port map (
      I0 => \buf_r[5]_i_3_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \buf_r[6]_i_5_n_0\,
      I3 => DOUTADOUT(1),
      O => \^data_reg_0\
    );
\buf_r[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFCBBFFFFFC88"
    )
        port map (
      I0 => \^buf_r_reg[2]_0\,
      I1 => DOUTADOUT(9),
      I2 => \^cnt_r_reg[2]_0\,
      I3 => DOUTADOUT(10),
      I4 => DOUTADOUT(11),
      I5 => \buf_r[5]_i_4_n_0\,
      O => \buf_r[5]_i_3_n_0\
    );
\buf_r[5]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"57FF"
    )
        port map (
      I0 => \buf_r_reg_n_0_[4]\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(2),
      O => \buf_r[5]_i_4_n_0\
    );
\buf_r[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \^data_reg_1\,
      O => p_0_in(6)
    );
\buf_r[6]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"57"
    )
        port map (
      I0 => \^buf_r_reg[1]_0\(0),
      I1 => \^cnt_r_reg[3]_0\(1),
      I2 => \^cnt_r_reg[3]_0\(2),
      O => \buf_r[6]_i_10_n_0\
    );
\buf_r[6]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(1),
      I1 => \^cnt_r_reg[3]_0\(2),
      I2 => \buf_r_reg_n_0_[5]\,
      O => \buf_r[6]_i_11_n_0\
    );
\buf_r[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFB800B8"
    )
        port map (
      I0 => \buf_r[6]_i_3_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \buf_r[6]_i_4_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \buf_r[6]_i_5_n_0\,
      I5 => DOUTADOUT(2),
      O => \^data_reg_1\
    );
\buf_r[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFF4F7F7FFF7F7"
    )
        port map (
      I0 => \buf_r_reg_n_0_[0]\,
      I1 => DOUTADOUT(10),
      I2 => DOUTADOUT(11),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => \buf_r[6]_i_6_n_0\,
      I5 => \buf_r_reg_n_0_[4]\,
      O => \buf_r[6]_i_3_n_0\
    );
\buf_r[6]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBF8"
    )
        port map (
      I0 => \^buf_r_reg[2]_0\,
      I1 => DOUTADOUT(10),
      I2 => DOUTADOUT(11),
      I3 => \buf_r[6]_i_8_n_0\,
      O => \buf_r[6]_i_4_n_0\
    );
\buf_r[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFCBBFFFFFC88"
    )
        port map (
      I0 => \buf_r[6]_i_9_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \buf_r[6]_i_10_n_0\,
      I3 => DOUTADOUT(10),
      I4 => DOUTADOUT(11),
      I5 => \buf_r[6]_i_11_n_0\,
      O => \buf_r[6]_i_5_n_0\
    );
\buf_r[6]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(0),
      I1 => \^cnt_r_reg[3]_0\(1),
      O => \buf_r[6]_i_6_n_0\
    );
\buf_r[6]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"557F"
    )
        port map (
      I0 => \buf_r_reg_n_0_[2]\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(2),
      O => \^buf_r_reg[2]_0\
    );
\buf_r[6]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(1),
      I1 => \^cnt_r_reg[3]_0\(2),
      I2 => \buf_r_reg_n_0_[6]\,
      I3 => \^cnt_r_reg[3]_0\(0),
      O => \buf_r[6]_i_8_n_0\
    );
\buf_r[6]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \buf_r_reg_n_0_[3]\,
      O => \buf_r[6]_i_9_n_0\
    );
\buf_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(0),
      Q => \buf_r_reg_n_0_[0]\
    );
\buf_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(1),
      Q => \^buf_r_reg[1]_0\(0)
    );
\buf_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(2),
      Q => \buf_r_reg_n_0_[2]\
    );
\buf_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(3),
      Q => \buf_r_reg_n_0_[3]\
    );
\buf_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(4),
      Q => \buf_r_reg_n_0_[4]\
    );
\buf_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(5),
      Q => \buf_r_reg_n_0_[5]\
    );
\buf_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => p_0_in(6),
      Q => \buf_r_reg_n_0_[6]\
    );
\byte_out[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[1]_i_2_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out_reg[1]_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[2]_i_4_n_0\,
      I5 => \byte_out[1]_i_4_n_0\,
      O => byte_out_c(1)
    );
\byte_out[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEABAAAAAAAAAAAA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => byte_valid_i_3_n_0,
      I5 => \byte_out[5]_i_5_n_0\,
      O => \byte_out[1]_i_2_n_0\
    );
\byte_out[1]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(1),
      O => \byte_out[1]_i_4_n_0\
    );
\byte_out[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888AAA8A88888888"
    )
        port map (
      I0 => \byte_out[2]_i_2_n_0\,
      I1 => \byte_out[2]_i_3_n_0\,
      I2 => \byte_out[2]_i_4_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[3]_i_3_n_0\,
      I5 => \^m_axis_outlier_tready_0\,
      O => byte_out_c(2)
    );
\byte_out[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => pend_r(2),
      I1 => \^state_r__0\,
      O => \byte_out[2]_i_2_n_0\
    );
\byte_out[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEABAAAAAAAAAAAA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => byte_valid_i_3_n_0,
      I5 => \byte_out[6]_i_6_n_0\,
      O => \byte_out[2]_i_3_n_0\
    );
\byte_out[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^data_reg_9\,
      I1 => \byte_out[4]_i_10_n_0\,
      I2 => \^cnt_r_reg[0]_0\,
      I3 => \byte_out_reg[2]_0\,
      I4 => \cnt_r_reg[2]_1\,
      I5 => \^data_reg_10\,
      O => \byte_out[2]_i_4_n_0\
    );
\byte_out[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[3]_i_2_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out[3]_i_3_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[4]_i_3_n_0\,
      I5 => \byte_out[3]_i_4_n_0\,
      O => byte_out_c(3)
    );
\byte_out[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEABAAAAAAAAAAAA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => byte_valid_i_3_n_0,
      I5 => \byte_out[7]_i_11_n_0\,
      O => \byte_out[3]_i_2_n_0\
    );
\byte_out[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^data_reg_2\,
      I1 => \byte_out[7]_i_14_n_0\,
      I2 => \^cnt_r_reg[0]_0\,
      I3 => \byte_out_reg[3]_0\,
      I4 => \cnt_r_reg[2]_1\,
      I5 => \^data_reg_5\,
      O => \byte_out[3]_i_3_n_0\
    );
\byte_out[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(3),
      O => \byte_out[3]_i_4_n_0\
    );
\byte_out[3]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8FF"
    )
        port map (
      I0 => \byte_out[7]_i_26_n_0\,
      I1 => byte_valid_reg_2,
      I2 => \byte_out[7]_i_27_n_0\,
      I3 => \byte_out[7]_i_8_0\,
      O => \^data_reg_5\
    );
\byte_out[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[4]_i_2_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out[4]_i_3_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[5]_i_3_n_0\,
      I5 => \byte_out[4]_i_4_n_0\,
      O => byte_out_c(4)
    );
\byte_out[4]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8FF"
    )
        port map (
      I0 => \^data_reg_12\,
      I1 => byte_valid_reg_2,
      I2 => \^data_reg_13\,
      I3 => \byte_out[7]_i_8_0\,
      O => \byte_out[4]_i_10_n_0\
    );
\byte_out[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBBBFBFFAAAAAAAA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \byte_out[4]_i_5_n_0\,
      I2 => \byte_out[4]_i_6_n_0\,
      I3 => \byte_out[4]_i_7_n_0\,
      I4 => \byte_out[4]_i_8_n_0\,
      I5 => byte_valid_i_3_n_0,
      O => \byte_out[4]_i_2_n_0\
    );
\byte_out[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^data_reg_10\,
      I1 => \byte_out[7]_i_17_n_0\,
      I2 => \^cnt_r_reg[0]_0\,
      I3 => \^data_reg_9\,
      I4 => \cnt_r_reg[2]_1\,
      I5 => \byte_out[4]_i_10_n_0\,
      O => \byte_out[4]_i_3_n_0\
    );
\byte_out[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(4),
      O => \byte_out[4]_i_4_n_0\
    );
\byte_out[4]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEFFFFF"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(1),
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(2),
      I3 => \^cnt_r_reg[3]_0\(3),
      I4 => \buf_r_reg_n_0_[0]\,
      O => \byte_out[4]_i_5_n_0\
    );
\byte_out[4]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00B8008800B80000"
    )
        port map (
      I0 => \^buf_r_reg[1]_0\(0),
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \buf_r_reg_n_0_[2]\,
      I3 => \^cnt_r_reg[3]_0\(3),
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[4]_i_6_n_0\
    );
\byte_out[4]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(0),
      I1 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[4]_i_7_n_0\
    );
\byte_out[4]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5FFF3FFF5FFFFFF"
    )
        port map (
      I0 => \buf_r_reg_n_0_[3]\,
      I1 => \buf_r_reg_n_0_[4]\,
      I2 => \^cnt_r_reg[3]_0\(3),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => \^cnt_r_reg[3]_0\(0),
      I5 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[4]_i_8_n_0\
    );
\byte_out[4]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E2FF"
    )
        port map (
      I0 => \^data_reg_14\,
      I1 => byte_valid_reg_2,
      I2 => \^data_reg\,
      I3 => \byte_out[7]_i_8_0\,
      O => \^data_reg_9\
    );
\byte_out[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[5]_i_2_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out[5]_i_3_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[6]_i_3_n_0\,
      I5 => \byte_out[5]_i_4_n_0\,
      O => byte_out_c(5)
    );
\byte_out[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EFAAAAAA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \byte_out[5]_i_5_n_0\,
      I2 => \byte_out[7]_i_12_n_0\,
      I3 => byte_valid_i_3_n_0,
      I4 => \byte_out[5]_i_6_n_0\,
      O => \byte_out[5]_i_2_n_0\
    );
\byte_out[5]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \byte_out[7]_i_16_n_0\,
      I1 => \^cnt_r_reg[0]_0\,
      I2 => \^data_reg_2\,
      I3 => \cnt_r_reg[2]_1\,
      I4 => \byte_out[7]_i_14_n_0\,
      O => \byte_out[5]_i_3_n_0\
    );
\byte_out[5]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(5),
      O => \byte_out[5]_i_4_n_0\
    );
\byte_out[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3300000000002020"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \^cnt_r_reg[3]_0\(3),
      I2 => \^buf_r_reg[1]_0\(0),
      I3 => \buf_r_reg_n_0_[0]\,
      I4 => \^cnt_r_reg[3]_0\(1),
      I5 => \^cnt_r_reg[3]_0\(0),
      O => \byte_out[5]_i_5_n_0\
    );
\byte_out[5]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7E56FFD7"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \^cnt_r_reg[3]_0\(1),
      I2 => \^cnt_r_reg[3]_0\(0),
      I3 => \byte_out[7]_i_22_n_0\,
      I4 => \byte_out[7]_i_20_n_0\,
      O => \byte_out[5]_i_6_n_0\
    );
\byte_out[5]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E2FF"
    )
        port map (
      I0 => \^data_reg_15\,
      I1 => byte_valid_reg_2,
      I2 => \^data_reg_0\,
      I3 => \byte_out[7]_i_8_0\,
      O => \^data_reg_2\
    );
\byte_out[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[6]_i_2_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out[6]_i_3_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[7]_i_6_n_0\,
      I5 => \byte_out[6]_i_4_n_0\,
      O => byte_out_c(6)
    );
\byte_out[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAABABA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \byte_out[6]_i_5_n_0\,
      I2 => byte_valid_i_3_n_0,
      I3 => \byte_out[6]_i_6_n_0\,
      I4 => \byte_out[7]_i_12_n_0\,
      O => \byte_out[6]_i_2_n_0\
    );
\byte_out[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \byte_out[7]_i_19_n_0\,
      I1 => \^cnt_r_reg[0]_0\,
      I2 => \^data_reg_10\,
      I3 => \cnt_r_reg[2]_1\,
      I4 => \byte_out[7]_i_17_n_0\,
      O => \byte_out[6]_i_3_n_0\
    );
\byte_out[6]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(6),
      O => \byte_out[6]_i_4_n_0\
    );
\byte_out[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E8032803E803E803"
    )
        port map (
      I0 => \byte_out[4]_i_8_n_0\,
      I1 => \^cnt_r_reg[3]_0\(1),
      I2 => \^cnt_r_reg[3]_0\(0),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => \^cnt_r_reg[3]_0\(3),
      I5 => \buf_r_reg_n_0_[5]\,
      O => \byte_out[6]_i_5_n_0\
    );
\byte_out[6]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F40F0400"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(3),
      I1 => \buf_r_reg_n_0_[0]\,
      I2 => \^cnt_r_reg[3]_0\(0),
      I3 => \^cnt_r_reg[3]_0\(1),
      I4 => \byte_out[4]_i_6_n_0\,
      O => \byte_out[6]_i_6_n_0\
    );
\byte_out[6]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E2FF"
    )
        port map (
      I0 => \^data_reg_11\,
      I1 => byte_valid_reg_2,
      I2 => \^data_reg_1\,
      I3 => \byte_out[7]_i_8_0\,
      O => \^data_reg_10\
    );
\byte_out[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => m_axis_byte_tready,
      I1 => \^byte_valid_reg_0\,
      O => ready0
    );
\byte_out[7]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F300AA00AA0000FF"
    )
        port map (
      I0 => \byte_out[7]_i_20_n_0\,
      I1 => \buf_r_reg_n_0_[6]\,
      I2 => \^cnt_r_reg[3]_0\(3),
      I3 => \^cnt_r_reg[3]_0\(2),
      I4 => \^cnt_r_reg[3]_0\(0),
      I5 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[7]_i_10_n_0\
    );
\byte_out[7]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EB28"
    )
        port map (
      I0 => \byte_out[7]_i_21_n_0\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \byte_out[7]_i_22_n_0\,
      O => \byte_out[7]_i_11_n_0\
    );
\byte_out[7]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"56"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \^cnt_r_reg[3]_0\(1),
      I2 => \^cnt_r_reg[3]_0\(0),
      O => \byte_out[7]_i_12_n_0\
    );
\byte_out[7]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => m_axis_byte_tready,
      I2 => \^byte_valid_reg_0\,
      O => \byte_out[7]_i_13_n_0\
    );
\byte_out[7]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E2FF"
    )
        port map (
      I0 => \^data_reg_16\,
      I1 => byte_valid_reg_2,
      I2 => \^data_reg_19\,
      I3 => \byte_out[7]_i_8_0\,
      O => \byte_out[7]_i_14_n_0\
    );
\byte_out[7]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^data_reg_15\,
      I1 => \byte_out[7]_i_8_0\,
      O => \^data_reg_3\
    );
\byte_out[7]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFFFA0FFCFFFCFFF"
    )
        port map (
      I0 => \byte_out[7]_i_26_n_0\,
      I1 => \byte_out[7]_i_27_n_0\,
      I2 => \cnt_r_reg[2]_1\,
      I3 => \byte_out[7]_i_8_0\,
      I4 => \^data_reg_4\,
      I5 => byte_valid_reg_2,
      O => \byte_out[7]_i_16_n_0\
    );
\byte_out[7]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BBF3"
    )
        port map (
      I0 => \^data_reg_17\,
      I1 => \byte_out[7]_i_8_0\,
      I2 => \^data_reg_18\,
      I3 => byte_valid_reg_2,
      O => \byte_out[7]_i_17_n_0\
    );
\byte_out[7]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^data_reg_11\,
      I1 => \byte_out[7]_i_8_0\,
      O => \^data_reg_8\
    );
\byte_out[7]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFFFA0FFCFFFCFFF"
    )
        port map (
      I0 => \^data_reg_12\,
      I1 => \^data_reg_13\,
      I2 => \cnt_r_reg[2]_1\,
      I3 => \byte_out[7]_i_8_0\,
      I4 => \^data_reg_14\,
      I5 => byte_valid_reg_2,
      O => \byte_out[7]_i_19_n_0\
    );
\byte_out[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAEEEAE"
    )
        port map (
      I0 => \byte_out[7]_i_4_n_0\,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => \byte_out[7]_i_6_n_0\,
      I3 => \byte_out_reg[1]_1\,
      I4 => \byte_out[7]_i_8_n_0\,
      I5 => \byte_out[7]_i_9_n_0\,
      O => byte_out_c(7)
    );
\byte_out[7]_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF47FFFFFF77FFFF"
    )
        port map (
      I0 => \buf_r_reg_n_0_[4]\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \buf_r_reg_n_0_[5]\,
      I3 => \^cnt_r_reg[3]_0\(3),
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[7]_i_20_n_0\
    );
\byte_out[7]_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00B800B800B80088"
    )
        port map (
      I0 => \buf_r_reg_n_0_[0]\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^buf_r_reg[1]_0\(0),
      I3 => \^cnt_r_reg[3]_0\(3),
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => \^cnt_r_reg[3]_0\(1),
      O => \byte_out[7]_i_21_n_0\
    );
\byte_out[7]_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8B88800"
    )
        port map (
      I0 => \buf_r_reg_n_0_[2]\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \buf_r_reg_n_0_[3]\,
      I3 => \^cnt_r_reg[3]_0\(1),
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => \^cnt_r_reg[3]_0\(3),
      O => \byte_out[7]_i_22_n_0\
    );
\byte_out[7]_i_23\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \byte_out[7]_i_31_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \byte_out[7]_i_32_n_0\,
      O => \^data_reg_16\
    );
\byte_out[7]_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => \buf_r[6]_i_4_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \pend_r[3]_i_6_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \pend_r[0]_i_8_n_0\,
      I5 => DOUTADOUT(5),
      O => \^data_reg_19\
    );
\byte_out[7]_i_25\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => \pend_r[7]_i_14_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \pend_r[7]_i_15_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \byte_out[7]_i_33_n_0\,
      O => \^data_reg_15\
    );
\byte_out[7]_i_26\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => \buf_r[6]_i_3_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \buf_r[6]_i_4_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \pend_r[0]_i_9_n_0\,
      I5 => DOUTADOUT(3),
      O => \byte_out[7]_i_26_n_0\
    );
\byte_out[7]_i_27\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => \pend_r[7]_i_15_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \byte_out[7]_i_34_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \byte_out[7]_i_35_n_0\,
      O => \byte_out[7]_i_27_n_0\
    );
\byte_out[7]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8BBB888B8BBB8BB"
    )
        port map (
      I0 => \byte_out[7]_i_32_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \byte_out[7]_i_36_n_0\,
      I3 => DOUTADOUT(9),
      I4 => \byte_out[7]_i_37_n_0\,
      I5 => DOUTADOUT(10),
      O => \^data_reg_18\
    );
\byte_out[7]_i_29\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \byte_out[7]_i_33_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \pend_r[7]_i_15_n_0\,
      I3 => DOUTADOUT(9),
      I4 => \byte_out[7]_i_34_n_0\,
      O => \^data_reg_11\
    );
\byte_out[7]_i_30\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \byte_out[7]_i_35_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \byte_out[7]_i_31_n_0\,
      O => \^data_reg_13\
    );
\byte_out[7]_i_31\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFFFA0FFCFFFCFFF"
    )
        port map (
      I0 => \^buf_r_reg[2]_0\,
      I1 => \buf_r[6]_i_8_n_0\,
      I2 => DOUTADOUT(9),
      I3 => DOUTADOUT(11),
      I4 => \buf_r[5]_i_4_n_0\,
      I5 => DOUTADOUT(10),
      O => \byte_out[7]_i_31_n_0\
    );
\byte_out[7]_i_32\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF70FFFFFFFFFF"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \buf_r_reg_n_0_[3]\,
      I2 => DOUTADOUT(9),
      I3 => DOUTADOUT(11),
      I4 => \buf_r[6]_i_11_n_0\,
      I5 => DOUTADOUT(10),
      O => \byte_out[7]_i_32_n_0\
    );
\byte_out[7]_i_33\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCBBFC88FFFFFFFF"
    )
        port map (
      I0 => \buf_r[6]_i_9_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \buf_r[6]_i_10_n_0\,
      I3 => DOUTADOUT(10),
      I4 => \buf_r[6]_i_11_n_0\,
      I5 => DOUTADOUT(11),
      O => \byte_out[7]_i_33_n_0\
    );
\byte_out[7]_i_34\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8FF"
    )
        port map (
      I0 => \^buf_r_reg[2]_0\,
      I1 => DOUTADOUT(10),
      I2 => \buf_r[6]_i_8_n_0\,
      I3 => DOUTADOUT(11),
      O => \byte_out[7]_i_34_n_0\
    );
\byte_out[7]_i_35\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFFFA0FFCFFFCFFF"
    )
        port map (
      I0 => \buf_r[6]_i_10_n_0\,
      I1 => \buf_r[6]_i_11_n_0\,
      I2 => DOUTADOUT(9),
      I3 => DOUTADOUT(11),
      I4 => \buf_r[6]_i_9_n_0\,
      I5 => DOUTADOUT(10),
      O => \byte_out[7]_i_35_n_0\
    );
\byte_out[7]_i_36\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"777FFFFFFFFFFFFF"
    )
        port map (
      I0 => DOUTADOUT(11),
      I1 => \buf_r_reg_n_0_[4]\,
      I2 => \^cnt_r_reg[3]_0\(0),
      I3 => \^cnt_r_reg[3]_0\(1),
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => DOUTADOUT(10),
      O => \byte_out[7]_i_36_n_0\
    );
\byte_out[7]_i_37\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(0),
      I1 => \buf_r_reg_n_0_[6]\,
      I2 => \^cnt_r_reg[3]_0\(2),
      I3 => \^cnt_r_reg[3]_0\(1),
      I4 => DOUTADOUT(11),
      O => \byte_out[7]_i_37_n_0\
    );
\byte_out[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAABABA"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => \byte_out[7]_i_10_n_0\,
      I2 => byte_valid_i_3_n_0,
      I3 => \byte_out[7]_i_11_n_0\,
      I4 => \byte_out[7]_i_12_n_0\,
      O => \byte_out[7]_i_4_n_0\
    );
\byte_out[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000008AFF0000"
    )
        port map (
      I0 => m_axis_outlier_tready,
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      I3 => outlier_valid,
      I4 => lut_valid_r_reg_1,
      I5 => \byte_out[7]_i_13_n_0\,
      O => \^m_axis_outlier_tready_0\
    );
\byte_out[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8BBFFFFB8BB0000"
    )
        port map (
      I0 => \byte_out[7]_i_14_n_0\,
      I1 => \cnt_r_reg[2]_1\,
      I2 => \^data_reg_3\,
      I3 => byte_valid_reg_2,
      I4 => \^cnt_r_reg[0]_0\,
      I5 => \byte_out[7]_i_16_n_0\,
      O => \byte_out[7]_i_6_n_0\
    );
\byte_out[7]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8BBFFFFB8BB0000"
    )
        port map (
      I0 => \byte_out[7]_i_17_n_0\,
      I1 => \cnt_r_reg[2]_1\,
      I2 => \^data_reg_8\,
      I3 => byte_valid_reg_2,
      I4 => \^cnt_r_reg[0]_0\,
      I5 => \byte_out[7]_i_19_n_0\,
      O => \byte_out[7]_i_8_n_0\
    );
\byte_out[7]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state_r__0\,
      I1 => pend_r(7),
      O => \byte_out[7]_i_9_n_0\
    );
\byte_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => D(0),
      Q => m_axis_byte_tdata(0)
    );
\byte_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(1),
      Q => m_axis_byte_tdata(1)
    );
\byte_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(2),
      Q => m_axis_byte_tdata(2)
    );
\byte_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(3),
      Q => m_axis_byte_tdata(3)
    );
\byte_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(4),
      Q => m_axis_byte_tdata(4)
    );
\byte_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(5),
      Q => m_axis_byte_tdata(5)
    );
\byte_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(6),
      Q => m_axis_byte_tdata(6)
    );
\byte_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_out_c(7),
      Q => m_axis_byte_tdata(7)
    );
byte_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFCFEFC"
    )
        port map (
      I0 => byte_valid_reg_1,
      I1 => \^state_r__0\,
      I2 => byte_valid_i_3_n_0,
      I3 => \^m_axis_outlier_tready_0\,
      I4 => byte_valid_reg_2,
      O => byte_valid_c
    );
byte_valid_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444444444440"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => flush_d1,
      I2 => \^cnt_r_reg[3]_0\(2),
      I3 => \^cnt_r_reg[3]_0\(0),
      I4 => \^cnt_r_reg[3]_0\(1),
      I5 => \^cnt_r_reg[3]_0\(3),
      O => byte_valid_i_3_n_0
    );
byte_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => byte_valid_c,
      Q => \^byte_valid_reg_0\
    );
\cnt_r[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => DOUTADOUT(8),
      O => \cnt_r[0]_i_1_n_0\
    );
\cnt_r[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"82282828"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => DOUTADOUT(9),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => DOUTADOUT(8),
      I4 => \^cnt_r_reg[3]_0\(0),
      O => \cnt_r[1]_i_1_n_0\
    );
\cnt_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \cnt_r_reg[2]_1\,
      O => \cnt_r[2]_i_1_n_0\
    );
\cnt_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAFBAAAA"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => \^byte_valid_reg_0\,
      I2 => m_axis_byte_tready,
      I3 => \^state_r__0\,
      I4 => flush_d1,
      I5 => \padding_bits[3]_i_2_n_0\,
      O => buf_r
    );
\cnt_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => \cnt_r[0]_i_1_n_0\,
      Q => \^cnt_r_reg[3]_0\(0)
    );
\cnt_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => \cnt_r[1]_i_1_n_0\,
      Q => \^cnt_r_reg[3]_0\(1)
    );
\cnt_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => \cnt_r[2]_i_1_n_0\,
      Q => \^cnt_r_reg[3]_0\(2)
    );
\cnt_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => buf_r,
      CLR => \byte_out_reg[0]_0\,
      D => \cnt_r_reg[3]_1\(0),
      Q => \^cnt_r_reg[3]_0\(3)
    );
\code_r[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => lut_valid_r_reg_1,
      O => lut_valid_r_reg(0)
    );
\diff_r[63]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => lut_valid_r_reg_1,
      I1 => \^m_axis_outlier_tready_0\,
      O => lut_valid_r_reg_0
    );
flush_done_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => flush_d1,
      I2 => \^state_r__0\,
      O => flush_done_c
    );
flush_done_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => ready0,
      CLR => \byte_out_reg[0]_0\,
      D => flush_done_c,
      Q => \^flush_done_reg_0\
    );
lut_valid_r_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => quant_code_valid,
      I1 => \^m_axis_outlier_tready_0\,
      I2 => lut_valid_r_reg_1,
      O => sel
    );
\m_axis_outlier_tdata[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(0),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(0)
    );
\m_axis_outlier_tdata[10]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(10),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(10)
    );
\m_axis_outlier_tdata[11]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(11),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(11)
    );
\m_axis_outlier_tdata[12]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(12),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(12)
    );
\m_axis_outlier_tdata[13]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(13),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(13)
    );
\m_axis_outlier_tdata[14]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(14),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(14)
    );
\m_axis_outlier_tdata[15]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(15),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(15)
    );
\m_axis_outlier_tdata[16]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(16),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(16)
    );
\m_axis_outlier_tdata[17]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(17),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(17)
    );
\m_axis_outlier_tdata[18]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(18),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(18)
    );
\m_axis_outlier_tdata[19]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(19),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(19)
    );
\m_axis_outlier_tdata[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(1),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(1)
    );
\m_axis_outlier_tdata[20]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(20),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(20)
    );
\m_axis_outlier_tdata[21]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(21),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(21)
    );
\m_axis_outlier_tdata[22]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(22),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(22)
    );
\m_axis_outlier_tdata[23]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(23),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(23)
    );
\m_axis_outlier_tdata[24]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(24),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(24)
    );
\m_axis_outlier_tdata[25]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(25),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(25)
    );
\m_axis_outlier_tdata[26]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(26),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(26)
    );
\m_axis_outlier_tdata[27]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(27),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(27)
    );
\m_axis_outlier_tdata[28]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(28),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(28)
    );
\m_axis_outlier_tdata[29]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(29),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(29)
    );
\m_axis_outlier_tdata[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(2),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(2)
    );
\m_axis_outlier_tdata[30]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(30),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(30)
    );
\m_axis_outlier_tdata[31]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(31),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(31)
    );
\m_axis_outlier_tdata[32]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(32),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(32)
    );
\m_axis_outlier_tdata[33]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(33),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(33)
    );
\m_axis_outlier_tdata[34]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(34),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(34)
    );
\m_axis_outlier_tdata[35]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(35),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(35)
    );
\m_axis_outlier_tdata[36]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(36),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(36)
    );
\m_axis_outlier_tdata[37]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(37),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(37)
    );
\m_axis_outlier_tdata[38]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(38),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(38)
    );
\m_axis_outlier_tdata[39]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(39),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(39)
    );
\m_axis_outlier_tdata[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(3),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(3)
    );
\m_axis_outlier_tdata[40]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(40),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(40)
    );
\m_axis_outlier_tdata[41]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(41),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(41)
    );
\m_axis_outlier_tdata[42]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(42),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(42)
    );
\m_axis_outlier_tdata[43]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(43),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(43)
    );
\m_axis_outlier_tdata[44]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(44),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(44)
    );
\m_axis_outlier_tdata[45]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(45),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(45)
    );
\m_axis_outlier_tdata[46]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(46),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(46)
    );
\m_axis_outlier_tdata[47]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(47),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(47)
    );
\m_axis_outlier_tdata[48]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(48),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(48)
    );
\m_axis_outlier_tdata[49]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(49),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(49)
    );
\m_axis_outlier_tdata[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(4),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(4)
    );
\m_axis_outlier_tdata[50]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(50),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(50)
    );
\m_axis_outlier_tdata[51]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(51),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(51)
    );
\m_axis_outlier_tdata[52]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(52),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(52)
    );
\m_axis_outlier_tdata[53]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(53),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(53)
    );
\m_axis_outlier_tdata[54]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(54),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(54)
    );
\m_axis_outlier_tdata[55]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(55),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(55)
    );
\m_axis_outlier_tdata[56]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(56),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(56)
    );
\m_axis_outlier_tdata[57]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(57),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(57)
    );
\m_axis_outlier_tdata[58]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(58),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(58)
    );
\m_axis_outlier_tdata[59]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(59),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(59)
    );
\m_axis_outlier_tdata[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(5),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(5)
    );
\m_axis_outlier_tdata[60]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(60),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(60)
    );
\m_axis_outlier_tdata[61]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(61),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(61)
    );
\m_axis_outlier_tdata[62]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(62),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(62)
    );
\m_axis_outlier_tdata[63]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(63),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(63)
    );
\m_axis_outlier_tdata[64]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(0),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(64)
    );
\m_axis_outlier_tdata[65]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(1),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(65)
    );
\m_axis_outlier_tdata[66]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(2),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(66)
    );
\m_axis_outlier_tdata[67]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(3),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(67)
    );
\m_axis_outlier_tdata[68]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(4),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(68)
    );
\m_axis_outlier_tdata[69]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(5),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(69)
    );
\m_axis_outlier_tdata[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(6),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(6)
    );
\m_axis_outlier_tdata[70]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(6),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(70)
    );
\m_axis_outlier_tdata[71]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(7),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(71)
    );
\m_axis_outlier_tdata[72]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(8),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(72)
    );
\m_axis_outlier_tdata[73]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(9),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(73)
    );
\m_axis_outlier_tdata[74]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(10),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(74)
    );
\m_axis_outlier_tdata[75]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(11),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(75)
    );
\m_axis_outlier_tdata[76]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(12),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(76)
    );
\m_axis_outlier_tdata[77]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(13),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(77)
    );
\m_axis_outlier_tdata[78]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(14),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(78)
    );
\m_axis_outlier_tdata[79]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(15),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(79)
    );
\m_axis_outlier_tdata[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(7),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(7)
    );
\m_axis_outlier_tdata[80]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(16),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(80)
    );
\m_axis_outlier_tdata[81]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(17),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(81)
    );
\m_axis_outlier_tdata[82]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(18),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(82)
    );
\m_axis_outlier_tdata[83]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(19),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(83)
    );
\m_axis_outlier_tdata[84]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(20),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(84)
    );
\m_axis_outlier_tdata[85]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(21),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(85)
    );
\m_axis_outlier_tdata[86]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(22),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(86)
    );
\m_axis_outlier_tdata[87]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(23),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(87)
    );
\m_axis_outlier_tdata[88]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(24),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(88)
    );
\m_axis_outlier_tdata[89]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(25),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(89)
    );
\m_axis_outlier_tdata[8]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(8),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(8)
    );
\m_axis_outlier_tdata[90]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(26),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(90)
    );
\m_axis_outlier_tdata[91]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(27),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(91)
    );
\m_axis_outlier_tdata[92]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(28),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(92)
    );
\m_axis_outlier_tdata[93]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(29),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(93)
    );
\m_axis_outlier_tdata[94]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(30),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(94)
    );
\m_axis_outlier_tdata[95]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[95]\(31),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(95)
    );
\m_axis_outlier_tdata[9]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \m_axis_outlier_tdata[63]\(9),
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tdata(9)
    );
m_axis_outlier_tlast_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => flush_done_d1,
      I1 => \^flush_done_reg_0\,
      O => m_axis_outlier_tlast
    );
m_axis_outlier_tvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => outlier_valid,
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      O => m_axis_outlier_tvalid
    );
\outlier_idx[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^code_r_reg[7]\,
      I1 => \out\(0),
      O => \sample_idx_reg[30]\(0)
    );
\outlier_idx[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(9),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(10)
    );
\outlier_idx[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(10),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(11)
    );
\outlier_idx[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(11),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(12)
    );
\outlier_idx[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(12),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(13)
    );
\outlier_idx[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(13),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(14)
    );
\outlier_idx[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(14),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(15)
    );
\outlier_idx[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(15),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(16)
    );
\outlier_idx[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(16),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(17)
    );
\outlier_idx[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(17),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(18)
    );
\outlier_idx[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(18),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(19)
    );
\outlier_idx[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(0),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(1)
    );
\outlier_idx[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(19),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(20)
    );
\outlier_idx[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(20),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(21)
    );
\outlier_idx[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(21),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(22)
    );
\outlier_idx[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(22),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(23)
    );
\outlier_idx[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(23),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(24)
    );
\outlier_idx[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(24),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(25)
    );
\outlier_idx[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(25),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(26)
    );
\outlier_idx[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(26),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(27)
    );
\outlier_idx[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(27),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(28)
    );
\outlier_idx[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(28),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(29)
    );
\outlier_idx[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(1),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(2)
    );
\outlier_idx[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(29),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(30)
    );
\outlier_idx[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(30),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(31)
    );
\outlier_idx[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(2),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(3)
    );
\outlier_idx[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(3),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(4)
    );
\outlier_idx[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(4),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(5)
    );
\outlier_idx[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(5),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(6)
    );
\outlier_idx[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(6),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(7)
    );
\outlier_idx[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(7),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(8)
    );
\outlier_idx[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => outlier_idx0(8),
      I1 => \^code_r_reg[7]\,
      O => \sample_idx_reg[30]\(9)
    );
outlier_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF8A00"
    )
        port map (
      I0 => m_axis_outlier_tready,
      I1 => \^flush_done_reg_0\,
      I2 => flush_done_d1,
      I3 => outlier_valid,
      I4 => \^code_r_reg[7]\,
      O => E(0)
    );
outlier_valid_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000002"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => outlier_valid_reg,
      I2 => Q(2),
      I3 => Q(0),
      I4 => Q(3),
      I5 => Q(1),
      O => \^code_r_reg[7]\
    );
\padding_bits[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0004000000040004"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => flush_d1,
      I2 => \padding_bits[3]_i_2_n_0\,
      I3 => \^state_r__0\,
      I4 => m_axis_byte_tready,
      I5 => \^byte_valid_reg_0\,
      O => \padding_bits[3]_i_1_n_0\
    );
\padding_bits[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(2),
      I1 => \^cnt_r_reg[3]_0\(0),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => \^cnt_r_reg[3]_0\(3),
      O => \padding_bits[3]_i_2_n_0\
    );
\padding_bits_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \padding_bits[3]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \^cnt_r_reg[3]_0\(0),
      Q => padding_bits(0)
    );
\padding_bits_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \padding_bits[3]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \^cnt_r_reg[3]_0\(1),
      Q => padding_bits(1)
    );
\padding_bits_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \padding_bits[3]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \^cnt_r_reg[3]_0\(2),
      Q => padding_bits(2)
    );
\padding_bits_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \padding_bits[3]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \^cnt_r_reg[3]_0\(3),
      Q => padding_bits(3)
    );
\pend_r[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFB800B8"
    )
        port map (
      I0 => \pend_r[3]_i_6_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \pend_r[7]_i_14_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \pend_r[0]_i_8_n_0\,
      I5 => DOUTADOUT(6),
      O => \^data_reg_17\
    );
\pend_r[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFB800B8"
    )
        port map (
      I0 => \buf_r[6]_i_4_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \pend_r[3]_i_6_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \pend_r[0]_i_9_n_0\,
      I5 => DOUTADOUT(4),
      O => \^data_reg_12\
    );
\pend_r[0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFCCB8FFB8FF"
    )
        port map (
      I0 => \buf_r[6]_i_9_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \buf_r[6]_i_11_n_0\,
      I3 => DOUTADOUT(10),
      I4 => \buf_r[6]_i_10_n_0\,
      I5 => DOUTADOUT(11),
      O => \pend_r[0]_i_8_n_0\
    );
\pend_r[0]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFAFA0FFFFCFCF"
    )
        port map (
      I0 => \buf_r[6]_i_10_n_0\,
      I1 => \buf_r[6]_i_11_n_0\,
      I2 => DOUTADOUT(9),
      I3 => \buf_r[6]_i_9_n_0\,
      I4 => DOUTADOUT(11),
      I5 => DOUTADOUT(10),
      O => \pend_r[0]_i_9_n_0\
    );
\pend_r[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => \pend_r[3]_i_6_n_0\,
      I1 => DOUTADOUT(9),
      I2 => \pend_r[7]_i_14_n_0\,
      I3 => DOUTADOUT(8),
      I4 => \pend_r[7]_i_13_n_0\,
      I5 => DOUTADOUT(7),
      O => \^data_reg_4\
    );
\pend_r[3]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0C44"
    )
        port map (
      I0 => \byte_out[7]_i_26_n_0\,
      I1 => byte_valid_reg_1,
      I2 => \byte_out[7]_i_27_n_0\,
      I3 => byte_valid_reg_2,
      O => data_reg_7
    );
\pend_r[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFCFFFCFFF77FFFF"
    )
        port map (
      I0 => \buf_r_reg_n_0_[4]\,
      I1 => DOUTADOUT(10),
      I2 => \buf_r_reg_n_0_[0]\,
      I3 => \buf_r[6]_i_6_n_0\,
      I4 => \^cnt_r_reg[3]_0\(2),
      I5 => DOUTADOUT(11),
      O => \pend_r[3]_i_6_n_0\
    );
\pend_r[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^m_axis_outlier_tready_0\,
      I1 => byte_valid_reg_1,
      O => \pend_r[7]_i_1_n_0\
    );
\pend_r[7]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"30500000305F0000"
    )
        port map (
      I0 => \byte_out[7]_i_26_n_0\,
      I1 => \byte_out[7]_i_27_n_0\,
      I2 => \cnt_r_reg[2]_1\,
      I3 => byte_valid_reg_2,
      I4 => byte_valid_reg_1,
      I5 => \^data_reg_4\,
      O => data_reg_6
    );
\pend_r[7]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFCFAFFFFFC0AFFF"
    )
        port map (
      I0 => \buf_r[6]_i_11_n_0\,
      I1 => \buf_r[6]_i_10_n_0\,
      I2 => DOUTADOUT(9),
      I3 => DOUTADOUT(10),
      I4 => DOUTADOUT(11),
      I5 => \buf_r[6]_i_9_n_0\,
      O => \pend_r[7]_i_13_n_0\
    );
\pend_r[7]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FCBB"
    )
        port map (
      I0 => \buf_r[6]_i_8_n_0\,
      I1 => DOUTADOUT(10),
      I2 => \^buf_r_reg[2]_0\,
      I3 => DOUTADOUT(11),
      O => \pend_r[7]_i_14_n_0\
    );
\pend_r[7]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F477F77FFFFFFFF"
    )
        port map (
      I0 => \buf_r_reg_n_0_[0]\,
      I1 => DOUTADOUT(10),
      I2 => \^cnt_r_reg[3]_0\(2),
      I3 => \buf_r[6]_i_6_n_0\,
      I4 => \buf_r_reg_n_0_[4]\,
      I5 => DOUTADOUT(11),
      O => \pend_r[7]_i_15_n_0\
    );
\pend_r[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \^cnt_r_reg[3]_0\(0),
      I1 => DOUTADOUT(8),
      I2 => \^cnt_r_reg[3]_0\(1),
      I3 => DOUTADOUT(9),
      O => \^cnt_r_reg[0]_0\
    );
\pend_r[7]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \pend_r[7]_i_13_n_0\,
      I1 => DOUTADOUT(8),
      I2 => \pend_r[7]_i_14_n_0\,
      I3 => DOUTADOUT(9),
      I4 => \pend_r[7]_i_15_n_0\,
      O => \^data_reg_14\
    );
\pend_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(0),
      Q => \pend_r_reg[0]_0\(0)
    );
\pend_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(1),
      Q => pend_r(1)
    );
\pend_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(2),
      Q => pend_r(2)
    );
\pend_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(3),
      Q => pend_r(3)
    );
\pend_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(4),
      Q => pend_r(4)
    );
\pend_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(5),
      Q => pend_r(5)
    );
\pend_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(6),
      Q => pend_r(6)
    );
\pend_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pend_r[7]_i_1_n_0\,
      CLR => \byte_out_reg[0]_0\,
      D => \pend_r_reg[7]_0\(7),
      Q => pend_r(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_huffman_lut is
  port (
    DOUTADOUT : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \pend_r_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \cnt_r_reg[0]\ : out STD_LOGIC;
    data_reg_0 : out STD_LOGIC;
    data_reg_1 : out STD_LOGIC;
    data_reg_2 : out STD_LOGIC;
    data_reg_3 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    data_reg_4 : out STD_LOGIC;
    \cnt_r_reg[3]\ : out STD_LOGIC;
    data_reg_5 : out STD_LOGIC;
    data_reg_6 : out STD_LOGIC;
    \cnt_r_reg[3]_0\ : out STD_LOGIC;
    data_reg_7 : out STD_LOGIC;
    data_reg_8 : out STD_LOGIC;
    data_reg_9 : out STD_LOGIC;
    \cnt_r_reg[3]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \cnt_r_reg[3]_2\ : in STD_LOGIC;
    \byte_out_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \state_r__0\ : in STD_LOGIC;
    \byte_out_reg[0]_0\ : in STD_LOGIC;
    \pend_r_reg[0]_0\ : in STD_LOGIC;
    \byte_out_reg[0]_1\ : in STD_LOGIC;
    \cnt_r_reg[3]_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \pend_r_reg[1]\ : in STD_LOGIC;
    \pend_r_reg[5]\ : in STD_LOGIC;
    \pend_r_reg[7]\ : in STD_LOGIC;
    \pend_r_reg[7]_0\ : in STD_LOGIC;
    \pend_r[4]_i_2_0\ : in STD_LOGIC;
    \pend_r[4]_i_2_1\ : in STD_LOGIC;
    \byte_out_reg[0]_2\ : in STD_LOGIC;
    \byte_out_reg[0]_3\ : in STD_LOGIC;
    \pend_r[4]_i_2_2\ : in STD_LOGIC;
    \pend_r_reg[7]_1\ : in STD_LOGIC;
    \pend_r[1]_i_2_0\ : in STD_LOGIC;
    \pend_r[1]_i_2_1\ : in STD_LOGIC;
    \byte_out[0]_i_2_0\ : in STD_LOGIC;
    \pend_r_reg[0]_1\ : in STD_LOGIC;
    \byte_out[1]_i_3_0\ : in STD_LOGIC;
    \byte_out[1]_i_3_1\ : in STD_LOGIC;
    \byte_out[2]_i_4\ : in STD_LOGIC;
    \pend_r_reg[0]_2\ : in STD_LOGIC;
    \pend_r_reg[3]\ : in STD_LOGIC;
    \buf_r_reg[3]\ : in STD_LOGIC;
    \buf_r_reg[0]\ : in STD_LOGIC;
    \buf_r[3]_i_2_0\ : in STD_LOGIC;
    \buf_r_reg[1]\ : in STD_LOGIC;
    \buf_r[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_huffman_lut : entity is "huffman_lut";
end sz_design_sz_encoder_0_0_huffman_lut;

architecture STRUCTURE of sz_design_sz_encoder_0_0_huffman_lut is
  signal \^doutadout\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \buf_r[2]_i_3_n_0\ : STD_LOGIC;
  signal \buf_r[3]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[0]_i_2_n_0\ : STD_LOGIC;
  signal \byte_out[0]_i_3_n_0\ : STD_LOGIC;
  signal \byte_out[1]_i_5_n_0\ : STD_LOGIC;
  signal byte_valid_i_5_n_0 : STD_LOGIC;
  signal \^cnt_r_reg[0]\ : STD_LOGIC;
  signal \^cnt_r_reg[3]\ : STD_LOGIC;
  signal \^cnt_r_reg[3]_0\ : STD_LOGIC;
  signal \^data_reg_0\ : STD_LOGIC;
  signal \^data_reg_1\ : STD_LOGIC;
  signal \^data_reg_2\ : STD_LOGIC;
  signal \^data_reg_4\ : STD_LOGIC;
  signal \^data_reg_5\ : STD_LOGIC;
  signal \^data_reg_6\ : STD_LOGIC;
  signal \^data_reg_7\ : STD_LOGIC;
  signal \^data_reg_8\ : STD_LOGIC;
  signal \^data_reg_9\ : STD_LOGIC;
  signal lut_data : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \pend_r[0]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[0]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[0]_i_5_n_0\ : STD_LOGIC;
  signal \pend_r[0]_i_7_n_0\ : STD_LOGIC;
  signal \pend_r[1]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[1]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[1]_i_4_n_0\ : STD_LOGIC;
  signal \pend_r[2]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[2]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[3]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[3]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[4]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[4]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[5]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[5]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[6]_i_2_n_0\ : STD_LOGIC;
  signal \pend_r[6]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_10_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_11_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_3_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_5_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_6_n_0\ : STD_LOGIC;
  signal \pend_r[7]_i_7_n_0\ : STD_LOGIC;
  signal NLW_data_reg_CASDOUTA_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_data_reg_CASDOUTB_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_data_reg_CASDOUTPA_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_data_reg_CASDOUTPB_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_data_reg_DOUTBDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_data_reg_DOUTPADOUTP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_data_reg_DOUTPBDOUTP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \byte_out[3]_i_5\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \byte_out[7]_i_7\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of byte_valid_i_2 : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of byte_valid_i_4 : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \cnt_r[3]_i_2\ : label is "soft_lutpair93";
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ of data_reg : label is "p0_d16";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of data_reg : label is "{SYNTH-6 {cell *THIS*}}";
  attribute RDADDR_COLLISION_HWCONFIG : string;
  attribute RDADDR_COLLISION_HWCONFIG of data_reg : label is "PERFORMANCE";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of data_reg : label is 16384;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of data_reg : label is "sz_encoder_top/u_huffman/lut_inst/data_reg";
  attribute RTL_RAM_STYLE : string;
  attribute RTL_RAM_STYLE of data_reg : label is "NONE";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of data_reg : label is "RAM_SP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of data_reg : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of data_reg : label is 1023;
  attribute ram_offset : integer;
  attribute ram_offset of data_reg : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of data_reg : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of data_reg : label is 15;
  attribute SOFT_HLUTNM of \pend_r[0]_i_7\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \pend_r[1]_i_3\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \pend_r[1]_i_4\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \pend_r[2]_i_3\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \pend_r[3]_i_2\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \pend_r[4]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \pend_r[5]_i_2\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \pend_r[6]_i_2\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \pend_r[6]_i_3\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \pend_r[7]_i_10\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \pend_r[7]_i_11\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \pend_r[7]_i_3\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \pend_r[7]_i_7\ : label is "soft_lutpair92";
begin
  DOUTADOUT(11 downto 0) <= \^doutadout\(11 downto 0);
  \cnt_r_reg[0]\ <= \^cnt_r_reg[0]\;
  \cnt_r_reg[3]\ <= \^cnt_r_reg[3]\;
  \cnt_r_reg[3]_0\ <= \^cnt_r_reg[3]_0\;
  data_reg_0 <= \^data_reg_0\;
  data_reg_1 <= \^data_reg_1\;
  data_reg_2 <= \^data_reg_2\;
  data_reg_4 <= \^data_reg_4\;
  data_reg_5 <= \^data_reg_5\;
  data_reg_6 <= \^data_reg_6\;
  data_reg_7 <= \^data_reg_7\;
  data_reg_8 <= \^data_reg_8\;
  data_reg_9 <= \^data_reg_9\;
\buf_r[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFFE"
    )
        port map (
      I0 => \^doutadout\(9),
      I1 => \^doutadout\(11),
      I2 => \buf_r_reg[0]\,
      I3 => \^doutadout\(10),
      I4 => \^doutadout\(8),
      I5 => lut_data(0),
      O => \^data_reg_6\
    );
\buf_r[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000EFE0"
    )
        port map (
      I0 => \^doutadout\(9),
      I1 => \buf_r_reg[1]\,
      I2 => \^doutadout\(8),
      I3 => \buf_r[2]_i_3_n_0\,
      I4 => lut_data(1),
      O => \^data_reg_7\
    );
\buf_r[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => \buf_r[3]_i_3_n_0\,
      I1 => \^doutadout\(8),
      I2 => \buf_r[2]_i_3_n_0\,
      I3 => lut_data(2),
      O => \^data_reg_8\
    );
\buf_r[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEEEFFFFF"
    )
        port map (
      I0 => \^doutadout\(9),
      I1 => \^doutadout\(11),
      I2 => \cnt_r_reg[3]_3\(2),
      I3 => \cnt_r_reg[3]_3\(1),
      I4 => \buf_r[2]_i_2_0\(0),
      I5 => \^doutadout\(10),
      O => \buf_r[2]_i_3_n_0\
    );
\buf_r[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00B8"
    )
        port map (
      I0 => \buf_r[3]_i_3_n_0\,
      I1 => \^doutadout\(8),
      I2 => \buf_r_reg[3]\,
      I3 => lut_data(3),
      O => \^data_reg_9\
    );
\buf_r[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFBF8"
    )
        port map (
      I0 => \buf_r_reg[0]\,
      I1 => \^doutadout\(9),
      I2 => \^doutadout\(10),
      I3 => \buf_r[3]_i_2_0\,
      I4 => \^doutadout\(11),
      O => \buf_r[3]_i_3_n_0\
    );
\byte_out[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF470047004700"
    )
        port map (
      I0 => \^cnt_r_reg[0]\,
      I1 => \^data_reg_0\,
      I2 => \byte_out[0]_i_2_n_0\,
      I3 => \cnt_r_reg[3]_2\,
      I4 => \byte_out_reg[0]\(0),
      I5 => \state_r__0\,
      O => \pend_r_reg[0]\(0)
    );
\byte_out[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^data_reg_5\,
      I1 => \byte_out_reg[0]_2\,
      I2 => \pend_r_reg[0]_0\,
      I3 => \byte_out[0]_i_3_n_0\,
      I4 => \^data_reg_2\,
      I5 => \byte_out_reg[0]_3\,
      O => \byte_out[0]_i_2_n_0\
    );
\byte_out[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FFB800B8FFB8FF"
    )
        port map (
      I0 => \^data_reg_6\,
      I1 => \^cnt_r_reg[3]_0\,
      I2 => \byte_out[0]_i_2_0\,
      I3 => \^data_reg_4\,
      I4 => \pend_r_reg[0]_1\,
      I5 => \^cnt_r_reg[3]\,
      O => \byte_out[0]_i_3_n_0\
    );
\byte_out[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^data_reg_1\,
      I1 => \byte_out_reg[0]_0\,
      I2 => \pend_r_reg[0]_0\,
      I3 => \byte_out[1]_i_5_n_0\,
      I4 => \^data_reg_2\,
      I5 => \byte_out_reg[0]_1\,
      O => \^cnt_r_reg[0]\
    );
\byte_out[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FFB800B8FFB8FF"
    )
        port map (
      I0 => \^data_reg_7\,
      I1 => \^cnt_r_reg[3]_0\,
      I2 => \byte_out[1]_i_3_1\,
      I3 => \^data_reg_4\,
      I4 => \byte_out[1]_i_3_0\,
      I5 => \^cnt_r_reg[3]\,
      O => \byte_out[1]_i_5_n_0\
    );
\byte_out[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FFB800B8FFB8FF"
    )
        port map (
      I0 => \^data_reg_8\,
      I1 => \^cnt_r_reg[3]_0\,
      I2 => \byte_out[2]_i_4\,
      I3 => \^data_reg_4\,
      I4 => \pend_r_reg[0]_2\,
      I5 => \^cnt_r_reg[3]\,
      O => \^data_reg_5\
    );
\byte_out[3]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFB0BFBF"
    )
        port map (
      I0 => \^data_reg_9\,
      I1 => \^cnt_r_reg[3]_0\,
      I2 => \^data_reg_4\,
      I3 => \pend_r_reg[3]\,
      I4 => \^cnt_r_reg[3]\,
      O => \^data_reg_1\
    );
\byte_out[7]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^doutadout\(8),
      I1 => \cnt_r_reg[3]_3\(0),
      O => \^data_reg_0\
    );
byte_valid_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => byte_valid_i_5_n_0,
      I1 => \cnt_r_reg[3]_3\(3),
      I2 => \^doutadout\(11),
      O => \^cnt_r_reg[3]\
    );
byte_valid_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => byte_valid_i_5_n_0,
      I1 => \^doutadout\(11),
      I2 => \cnt_r_reg[3]_3\(3),
      O => \^data_reg_4\
    );
byte_valid_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEAEAAAAA808000"
    )
        port map (
      I0 => \^doutadout\(10),
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \^doutadout\(9),
      I4 => \cnt_r_reg[3]_3\(1),
      I5 => \cnt_r_reg[3]_3\(2),
      O => byte_valid_i_5_n_0
    );
\cnt_r[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"556A6AAAAA959555"
    )
        port map (
      I0 => \^doutadout\(10),
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \^doutadout\(9),
      I4 => \cnt_r_reg[3]_3\(1),
      I5 => \cnt_r_reg[3]_3\(2),
      O => \^data_reg_2\
    );
\cnt_r[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \^data_reg_4\,
      I2 => \cnt_r_reg[3]_2\,
      O => \cnt_r_reg[3]_1\(0)
    );
data_reg: unisim.vcomponents.RAMB18E2
    generic map(
      CASCADE_ORDER_A => "NONE",
      CASCADE_ORDER_B => "NONE",
      CLOCK_DOMAINS => "INDEPENDENT",
      DOA_REG => 0,
      DOB_REG => 0,
      ENADDRENA => "FALSE",
      ENADDRENB => "FALSE",
      INITP_00 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_01 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_00 => X"CC8FCC8ECC8DCC8CCC8BCC8ACC89CC88CC87CC86CC85CC84CC83CC82CC81CC80",
      INIT_01 => X"CC9FCC9ECC9DCC9CCC9BCC9ACC99CC98CC97CC96CC95CC94CC93CC92CC91CC90",
      INIT_02 => X"CCAFCCAECCADCCACCCABCCAACCA9CCA8CCA7CCA6CCA5CCA4CCA3CCA2CCA1CCA0",
      INIT_03 => X"CCBFCCBECCBDCCBCCCBBCCBACCB9CCB8CCB7CCB6CCB5CCB4CCB3CCB2CCB1CCB0",
      INIT_04 => X"CCCFCCCECCCDCCCCCCCBCCCACCC9CCC8CCC7CCC6CCC5CCC4CCC3CCC2CCC1CCC0",
      INIT_05 => X"CCDFCCDECCDDCCDCCCDBCCDACCD9CCD8CCD7CCD6CCD5CCD4CCD3CCD2CCD1CCD0",
      INIT_06 => X"CCEFCCEECCEDCCECCCEBCCEACCE9CCE8CCE7CCE6CCE5CCE4CCE3CCE2CCE1CCE0",
      INIT_07 => X"CCFFCCFECCFDCCFCCCFBCCFACCF9CCF8CCF7CCF6CCF5CCF4CCF3CCF2CCF1CCF0",
      INIT_08 => X"CD0FCD0ECD0DCD0CCD0BCD0ACD09CD08CD07CD06CD05CD04CD03CD02CD01CD00",
      INIT_09 => X"CD1FCD1ECD1DCD1CCD1BCD1ACD19CD18CD17CD16CD15CD14CD13CD12CD11CD10",
      INIT_0A => X"CD2FCD2ECD2DCD2CCD2BCD2ACD29CD28CD27CD26CD25CD24CD23CD22CD21CD20",
      INIT_0B => X"CD3FCD3ECD3DCD3CCD3BCD3ACD39CD38CD37CD36CD35CD34CD33CD32CD31CD30",
      INIT_0C => X"CD4FCD4ECD4DCD4CCD4BCD4ACD49CD48CD47CD46CD45CD44CD43CD42CD41CD40",
      INIT_0D => X"CD5FCD5ECD5DCD5CCD5BCD5ACD59CD58CD57CD56CD55CD54CD53CD52CD51CD50",
      INIT_0E => X"CD6FCD6ECD6DCD6CCD6BCD6ACD69CD68CD67CD66CD65CD64CD63CD62CD61CD60",
      INIT_0F => X"CD7FCD7ECD7DCD7CCD7BCD7ACD79CD78CD77CD76CD75CD74CD73CD72CD71CD70",
      INIT_10 => X"B4CEB4CDB4CCB4CBB4CAB4C9B4C8B4C7B4C6B4C5B4C4B4C3B4C2B4C1B4C0CD80",
      INIT_11 => X"B4DEB4DDB4DCB4DBB4DAB4D9B4D8B4D7B4D6B4D5B4D4B4D3B4D2B4D1B4D0B4CF",
      INIT_12 => X"B4EEB4EDB4ECB4EBB4EAB4E9B4E8B4E7B4E6B4E5B4E4B4E3B4E2B4E1B4E0B4DF",
      INIT_13 => X"B4FEB4FDB4FCB4FBB4FAB4F9B4F8B4F7B4F6B4F5B4F4B4F3B4F2B4F1B4F0B4EF",
      INIT_14 => X"B50EB50DB50CB50BB50AB509B508B507B506B505B504B503B502B501B500B4FF",
      INIT_15 => X"B51EB51DB51CB51BB51AB519B518B517B516B515B514B513B512B511B510B50F",
      INIT_16 => X"B52EB52DB52CB52BB52AB529B528B527B526B525B524B523B522B521B520B51F",
      INIT_17 => X"B53EB53DB53CB53BB53AB539B538B537B536B535B534B533B532B531B530B52F",
      INIT_18 => X"B54EB54DB54CB54BB54AB549B548B547B546B545B544B543B542B541B540B53F",
      INIT_19 => X"B55EB55DB55CB55BB55AB559B558B557B556B555B554B553B552B551B550B54F",
      INIT_1A => X"B56EB56DB56CB56BB56AB569B568B567B566B565B564B563B562B561B560B55F",
      INIT_1B => X"B57EB57DB57CB57BB57AB579B578B577B576B575B574B573B572B571B570B56F",
      INIT_1C => X"90DE90DD90DC90DB90DA90D990D890D790D690D590D490D390D290D190D0B57F",
      INIT_1D => X"90EE90ED90EC90EB90EA90E990E890E790E690E590E490E390E290E190E090DF",
      INIT_1E => X"90FE90FD90FC90FB90FA90F990F890F790F690F590F490F390F290F190F090EF",
      INIT_1F => X"50025001500070277026702570247023702270217020701F701E701D701C90FF",
      INIT_20 => X"7033703270317030702F702E702D702C702B702A702970285006500550045003",
      INIT_21 => X"910F910E910D910C910B910A9109910891079106910591049103910291019100",
      INIT_22 => X"911F911E911D911C911B911A9119911891179116911591149113911291119110",
      INIT_23 => X"912F912E912D912C912B912A9129912891279126912591249123912291219120",
      INIT_24 => X"B58FB58EB58DB58CB58BB58AB589B588B587B586B585B584B583B582B581B580",
      INIT_25 => X"B59FB59EB59DB59CB59BB59AB599B598B597B596B595B594B593B592B591B590",
      INIT_26 => X"B5AFB5AEB5ADB5ACB5ABB5AAB5A9B5A8B5A7B5A6B5A5B5A4B5A3B5A2B5A1B5A0",
      INIT_27 => X"B5BFB5BEB5BDB5BCB5BBB5BAB5B9B5B8B5B7B5B6B5B5B5B4B5B3B5B2B5B1B5B0",
      INIT_28 => X"B5CFB5CEB5CDB5CCB5CBB5CAB5C9B5C8B5C7B5C6B5C5B5C4B5C3B5C2B5C1B5C0",
      INIT_29 => X"B5DFB5DEB5DDB5DCB5DBB5DAB5D9B5D8B5D7B5D6B5D5B5D4B5D3B5D2B5D1B5D0",
      INIT_2A => X"B5EFB5EEB5EDB5ECB5EBB5EAB5E9B5E8B5E7B5E6B5E5B5E4B5E3B5E2B5E1B5E0",
      INIT_2B => X"B5FFB5FEB5FDB5FCB5FBB5FAB5F9B5F8B5F7B5F6B5F5B5F4B5F3B5F2B5F1B5F0",
      INIT_2C => X"B60FB60EB60DB60CB60BB60AB609B608B607B606B605B604B603B602B601B600",
      INIT_2D => X"B61FB61EB61DB61CB61BB61AB619B618B617B616B615B614B613B612B611B610",
      INIT_2E => X"B62FB62EB62DB62CB62BB62AB629B628B627B626B625B624B623B622B621B620",
      INIT_2F => X"B63FB63EB63DB63CB63BB63AB639B638B637B636B635B634B633B632B631B630",
      INIT_30 => X"CD90CD8FCD8ECD8DCD8CCD8BCD8ACD89CD88CD87CD86CD85CD84CD83CD82CD81",
      INIT_31 => X"CDA0CD9FCD9ECD9DCD9CCD9BCD9ACD99CD98CD97CD96CD95CD94CD93CD92CD91",
      INIT_32 => X"CDB0CDAFCDAECDADCDACCDABCDAACDA9CDA8CDA7CDA6CDA5CDA4CDA3CDA2CDA1",
      INIT_33 => X"CDC0CDBFCDBECDBDCDBCCDBBCDBACDB9CDB8CDB7CDB6CDB5CDB4CDB3CDB2CDB1",
      INIT_34 => X"CDD0CDCFCDCECDCDCDCCCDCBCDCACDC9CDC8CDC7CDC6CDC5CDC4CDC3CDC2CDC1",
      INIT_35 => X"CDE0CDDFCDDECDDDCDDCCDDBCDDACDD9CDD8CDD7CDD6CDD5CDD4CDD3CDD2CDD1",
      INIT_36 => X"CDF0CDEFCDEECDEDCDECCDEBCDEACDE9CDE8CDE7CDE6CDE5CDE4CDE3CDE2CDE1",
      INIT_37 => X"CE00CDFFCDFECDFDCDFCCDFBCDFACDF9CDF8CDF7CDF6CDF5CDF4CDF3CDF2CDF1",
      INIT_38 => X"CE10CE0FCE0ECE0DCE0CCE0BCE0ACE09CE08CE07CE06CE05CE04CE03CE02CE01",
      INIT_39 => X"CE20CE1FCE1ECE1DCE1CCE1BCE1ACE19CE18CE17CE16CE15CE14CE13CE12CE11",
      INIT_3A => X"CE30CE2FCE2ECE2DCE2CCE2BCE2ACE29CE28CE27CE26CE25CE24CE23CE22CE21",
      INIT_3B => X"CE40CE3FCE3ECE3DCE3CCE3BCE3ACE39CE38CE37CE36CE35CE34CE33CE32CE31",
      INIT_3C => X"CE50CE4FCE4ECE4DCE4CCE4BCE4ACE49CE48CE47CE46CE45CE44CE43CE42CE41",
      INIT_3D => X"CE60CE5FCE5ECE5DCE5CCE5BCE5ACE59CE58CE57CE56CE55CE54CE53CE52CE51",
      INIT_3E => X"CE70CE6FCE6ECE6DCE6CCE6BCE6ACE69CE68CE67CE66CE65CE64CE63CE62CE61",
      INIT_3F => X"CE80CE7FCE7ECE7DCE7CCE7BCE7ACE79CE78CE77CE76CE75CE74CE73CE72CE71",
      INIT_A => B"00" & X"0000",
      INIT_B => B"00" & X"0000",
      INIT_FILE => "NONE",
      RDADDRCHANGEA => "FALSE",
      RDADDRCHANGEB => "FALSE",
      READ_WIDTH_A => 18,
      READ_WIDTH_B => 0,
      RSTREG_PRIORITY_A => "RSTREG",
      RSTREG_PRIORITY_B => "RSTREG",
      SIM_COLLISION_CHECK => "ALL",
      SLEEP_ASYNC => "FALSE",
      SRVAL_A => B"00" & X"0000",
      SRVAL_B => B"00" & X"0000",
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      WRITE_WIDTH_A => 18,
      WRITE_WIDTH_B => 0
    )
        port map (
      ADDRARDADDR(13 downto 4) => D(9 downto 0),
      ADDRARDADDR(3 downto 0) => B"0000",
      ADDRBWRADDR(13 downto 0) => B"11111111111111",
      ADDRENA => '1',
      ADDRENB => '1',
      CASDIMUXA => '0',
      CASDIMUXB => '0',
      CASDINA(15 downto 0) => B"0000000000000000",
      CASDINB(15 downto 0) => B"0000000000000000",
      CASDINPA(1 downto 0) => B"00",
      CASDINPB(1 downto 0) => B"00",
      CASDOMUXA => '0',
      CASDOMUXB => '0',
      CASDOMUXEN_A => '1',
      CASDOMUXEN_B => '1',
      CASDOUTA(15 downto 0) => NLW_data_reg_CASDOUTA_UNCONNECTED(15 downto 0),
      CASDOUTB(15 downto 0) => NLW_data_reg_CASDOUTB_UNCONNECTED(15 downto 0),
      CASDOUTPA(1 downto 0) => NLW_data_reg_CASDOUTPA_UNCONNECTED(1 downto 0),
      CASDOUTPB(1 downto 0) => NLW_data_reg_CASDOUTPB_UNCONNECTED(1 downto 0),
      CASOREGIMUXA => '0',
      CASOREGIMUXB => '0',
      CASOREGIMUXEN_A => '1',
      CASOREGIMUXEN_B => '1',
      CLKARDCLK => clk,
      CLKBWRCLK => '0',
      DINADIN(15 downto 0) => B"1111111111111111",
      DINBDIN(15 downto 0) => B"1111111111111111",
      DINPADINP(1 downto 0) => B"00",
      DINPBDINP(1 downto 0) => B"11",
      DOUTADOUT(15 downto 4) => \^doutadout\(11 downto 0),
      DOUTADOUT(3 downto 0) => lut_data(3 downto 0),
      DOUTBDOUT(15 downto 0) => NLW_data_reg_DOUTBDOUT_UNCONNECTED(15 downto 0),
      DOUTPADOUTP(1 downto 0) => NLW_data_reg_DOUTPADOUTP_UNCONNECTED(1 downto 0),
      DOUTPBDOUTP(1 downto 0) => NLW_data_reg_DOUTPBDOUTP_UNCONNECTED(1 downto 0),
      ENARDEN => '1',
      ENBWREN => '0',
      REGCEAREGCE => '1',
      REGCEB => '1',
      RSTRAMARSTRAM => '0',
      RSTRAMB => '0',
      RSTREGARSTREG => '0',
      RSTREGB => '0',
      SLEEP => '0',
      WEA(1 downto 0) => B"00",
      WEBWE(3 downto 0) => B"0000"
    );
\pend_r[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EB28EBEBEB282828"
    )
        port map (
      I0 => \pend_r[1]_i_2_n_0\,
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \pend_r[0]_i_2_n_0\,
      I4 => \pend_r_reg[0]_0\,
      I5 => \pend_r[0]_i_3_n_0\,
      O => data_reg_3(0)
    );
\pend_r[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"440FFFFF440F0000"
    )
        port map (
      I0 => \pend_r_reg[0]_2\,
      I1 => \^cnt_r_reg[3]\,
      I2 => \pend_r[0]_i_5_n_0\,
      I3 => \^data_reg_4\,
      I4 => \^data_reg_2\,
      I5 => \pend_r[6]_i_3_n_0\,
      O => \pend_r[0]_i_2_n_0\
    );
\pend_r[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"404FFFFF404F0000"
    )
        port map (
      I0 => \pend_r_reg[0]_1\,
      I1 => \^cnt_r_reg[3]\,
      I2 => \^data_reg_4\,
      I3 => \pend_r[0]_i_7_n_0\,
      I4 => \^data_reg_2\,
      I5 => \pend_r[4]_i_3_n_0\,
      O => \pend_r[0]_i_3_n_0\
    );
\pend_r[0]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^data_reg_8\,
      I1 => \^cnt_r_reg[3]\,
      I2 => \byte_out[2]_i_4\,
      O => \pend_r[0]_i_5_n_0\
    );
\pend_r[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^data_reg_6\,
      I1 => \^cnt_r_reg[3]\,
      I2 => \byte_out[0]_i_2_0\,
      O => \pend_r[0]_i_7_n_0\
    );
\pend_r[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EB28"
    )
        port map (
      I0 => \pend_r[2]_i_2_n_0\,
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \pend_r[1]_i_2_n_0\,
      O => data_reg_3(1)
    );
\pend_r[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0AFAFCFC0CFC0"
    )
        port map (
      I0 => \pend_r[1]_i_3_n_0\,
      I1 => \pend_r_reg[1]\,
      I2 => \pend_r_reg[0]_0\,
      I3 => \pend_r[5]_i_3_n_0\,
      I4 => \pend_r[1]_i_4_n_0\,
      I5 => \^data_reg_2\,
      O => \pend_r[1]_i_2_n_0\
    );
\pend_r[1]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3050"
    )
        port map (
      I0 => \^data_reg_9\,
      I1 => \pend_r_reg[3]\,
      I2 => \^cnt_r_reg[3]\,
      I3 => \^data_reg_4\,
      O => \pend_r[1]_i_3_n_0\
    );
\pend_r[1]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB8CC"
    )
        port map (
      I0 => \byte_out[1]_i_3_0\,
      I1 => \^data_reg_4\,
      I2 => \^data_reg_7\,
      I3 => \^cnt_r_reg[3]\,
      I4 => \byte_out[1]_i_3_1\,
      O => \pend_r[1]_i_4_n_0\
    );
\pend_r[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFB8B8FF00B8B800"
    )
        port map (
      I0 => \pend_r[3]_i_2_n_0\,
      I1 => \pend_r_reg[0]_0\,
      I2 => \pend_r[3]_i_3_n_0\,
      I3 => \^doutadout\(8),
      I4 => \cnt_r_reg[3]_3\(0),
      I5 => \pend_r[2]_i_2_n_0\,
      O => data_reg_3(2)
    );
\pend_r[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pend_r[4]_i_3_n_0\,
      I1 => \pend_r[7]_i_10_n_0\,
      I2 => \pend_r_reg[0]_0\,
      I3 => \pend_r[2]_i_3_n_0\,
      I4 => \^data_reg_2\,
      I5 => \pend_r[6]_i_3_n_0\,
      O => \pend_r[2]_i_2_n_0\
    );
\pend_r[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F005533"
    )
        port map (
      I0 => \^data_reg_8\,
      I1 => \byte_out[2]_i_4\,
      I2 => \pend_r_reg[0]_2\,
      I3 => \^cnt_r_reg[3]\,
      I4 => \^data_reg_4\,
      O => \pend_r[2]_i_3_n_0\
    );
\pend_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EB28EBEBEB282828"
    )
        port map (
      I0 => \pend_r[4]_i_2_n_0\,
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \pend_r[3]_i_2_n_0\,
      I4 => \pend_r_reg[0]_0\,
      I5 => \pend_r[3]_i_3_n_0\,
      O => data_reg_3(3)
    );
\pend_r[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \pend_r[5]_i_3_n_0\,
      I1 => \^data_reg_2\,
      I2 => \pend_r[7]_i_11_n_0\,
      O => \pend_r[3]_i_2_n_0\
    );
\pend_r[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"440CFFFF440C0000"
    )
        port map (
      I0 => \pend_r_reg[3]\,
      I1 => \^cnt_r_reg[3]\,
      I2 => \^data_reg_9\,
      I3 => \^data_reg_4\,
      I4 => \^data_reg_2\,
      I5 => \pend_r_reg[1]\,
      O => \pend_r[3]_i_3_n_0\
    );
\pend_r[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EB28"
    )
        port map (
      I0 => \pend_r[5]_i_2_n_0\,
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \pend_r[4]_i_2_n_0\,
      O => data_reg_3(4)
    );
\pend_r[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pend_r[6]_i_3_n_0\,
      I1 => \pend_r[7]_i_7_n_0\,
      I2 => \pend_r_reg[0]_0\,
      I3 => \pend_r[4]_i_3_n_0\,
      I4 => \^data_reg_2\,
      I5 => \pend_r[7]_i_10_n_0\,
      O => \pend_r[4]_i_2_n_0\
    );
\pend_r[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \pend_r[4]_i_2_2\,
      I2 => \^data_reg_4\,
      I3 => \pend_r_reg[7]_1\,
      O => \pend_r[4]_i_3_n_0\
    );
\pend_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFB8B8FF00B8B800"
    )
        port map (
      I0 => \pend_r[7]_i_5_n_0\,
      I1 => \pend_r_reg[0]_0\,
      I2 => \pend_r[6]_i_2_n_0\,
      I3 => \^doutadout\(8),
      I4 => \cnt_r_reg[3]_3\(0),
      I5 => \pend_r[5]_i_2_n_0\,
      O => data_reg_3(5)
    );
\pend_r[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \pend_r_reg[5]\,
      I1 => \pend_r_reg[0]_0\,
      I2 => \pend_r[5]_i_3_n_0\,
      I3 => \^data_reg_2\,
      I4 => \pend_r[7]_i_11_n_0\,
      O => \pend_r[5]_i_2_n_0\
    );
\pend_r[5]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \pend_r[1]_i_2_0\,
      I2 => \^data_reg_4\,
      I3 => \pend_r[1]_i_2_1\,
      O => \pend_r[5]_i_3_n_0\
    );
\pend_r[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EB28EBEBEB282828"
    )
        port map (
      I0 => \pend_r[7]_i_6_n_0\,
      I1 => \^doutadout\(8),
      I2 => \cnt_r_reg[3]_3\(0),
      I3 => \pend_r[7]_i_5_n_0\,
      I4 => \pend_r_reg[0]_0\,
      I5 => \pend_r[6]_i_2_n_0\,
      O => data_reg_3(6)
    );
\pend_r[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \pend_r[6]_i_3_n_0\,
      I1 => \^data_reg_2\,
      I2 => \pend_r[7]_i_7_n_0\,
      O => \pend_r[6]_i_2_n_0\
    );
\pend_r[6]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \pend_r[4]_i_2_0\,
      I2 => \^data_reg_4\,
      I3 => \pend_r[4]_i_2_1\,
      O => \pend_r[6]_i_3_n_0\
    );
\pend_r[7]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \pend_r_reg[0]_1\,
      I2 => \^data_reg_4\,
      I3 => \byte_out[0]_i_2_0\,
      O => \pend_r[7]_i_10_n_0\
    );
\pend_r[7]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \byte_out[1]_i_3_0\,
      I2 => \^data_reg_4\,
      I3 => \byte_out[1]_i_3_1\,
      O => \pend_r[7]_i_11_n_0\
    );
\pend_r[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFB8B8FF00B8B800"
    )
        port map (
      I0 => \pend_r[7]_i_3_n_0\,
      I1 => \pend_r_reg[0]_0\,
      I2 => \pend_r[7]_i_5_n_0\,
      I3 => \^doutadout\(8),
      I4 => \cnt_r_reg[3]_3\(0),
      I5 => \pend_r[7]_i_6_n_0\,
      O => data_reg_3(7)
    );
\pend_r[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"888B"
    )
        port map (
      I0 => \pend_r[7]_i_7_n_0\,
      I1 => \^data_reg_2\,
      I2 => \^data_reg_4\,
      I3 => \pend_r_reg[7]_0\,
      O => \pend_r[7]_i_3_n_0\
    );
\pend_r[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F000F044"
    )
        port map (
      I0 => \pend_r_reg[7]_1\,
      I1 => \^cnt_r_reg[3]_0\,
      I2 => \pend_r[7]_i_10_n_0\,
      I3 => \^data_reg_2\,
      I4 => \^data_reg_4\,
      O => \pend_r[7]_i_5_n_0\
    );
\pend_r[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888BFFFF888B0000"
    )
        port map (
      I0 => \pend_r[7]_i_11_n_0\,
      I1 => \^data_reg_2\,
      I2 => \^data_reg_4\,
      I3 => \pend_r_reg[7]\,
      I4 => \pend_r_reg[0]_0\,
      I5 => \pend_r_reg[5]\,
      O => \pend_r[7]_i_6_n_0\
    );
\pend_r[7]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^cnt_r_reg[3]\,
      I1 => \pend_r_reg[0]_2\,
      I2 => \^data_reg_4\,
      I3 => \byte_out[2]_i_4\,
      O => \pend_r[7]_i_7_n_0\
    );
\pend_r[7]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7E"
    )
        port map (
      I0 => byte_valid_i_5_n_0,
      I1 => \cnt_r_reg[3]_3\(3),
      I2 => \^doutadout\(11),
      O => \^cnt_r_reg[3]_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_lorenzo_1d is
  port (
    rst_n_0 : out STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \recon_buf_count_reg[2]_0\ : out STD_LOGIC;
    \recon_buf_count_reg[1]_0\ : out STD_LOGIC;
    o_valid_r_reg_0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 63 downto 0 );
    \pred_r_reg[63]_0\ : out STD_LOGIC_VECTOR ( 63 downto 0 );
    \data_out_r_reg[63]_0\ : out STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axis_tdata : in STD_LOGIC_VECTOR ( 64 downto 0 );
    clk : in STD_LOGIC;
    quant_diff_valid : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    diff_valid_r : in STD_LOGIC;
    diff_valid_r_reg : in STD_LOGIC;
    quant_code_valid : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    quant_valid_r_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 63 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_lorenzo_1d : entity is "lorenzo_1d";
end sz_design_sz_encoder_0_0_lorenzo_1d;

architecture STRUCTURE of sz_design_sz_encoder_0_0_lorenzo_1d is
  signal data_buf_count : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \data_buf_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_buf_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \data_buf_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \data_buf_count[2]_i_2_n_0\ : STD_LOGIC;
  signal \data_buf_reg[0]_4\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \data_buf_reg[1]_5\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \data_buf_reg[2]_6\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \data_buf_reg[3]_7\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal data_head : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal data_rd_ptr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \data_rd_ptr[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_rd_ptr[1]_i_2_n_0\ : STD_LOGIC;
  signal \data_rd_ptr[1]_i_3_n_0\ : STD_LOGIC;
  signal \data_rd_ptr[1]_i_4_n_0\ : STD_LOGIC;
  signal data_wr_ptr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \data_wr_ptr[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_wr_ptr[1]_i_2_n_0\ : STD_LOGIC;
  signal diff_r0 : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \diff_r0_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__0_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__1_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__2_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__3_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__4_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__5_n_7\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_10_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_11_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_12_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_13_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_14_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_15_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_16_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_i_9_n_0\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_1\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_2\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_3\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_4\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_5\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_6\ : STD_LOGIC;
  signal \diff_r0_carry__6_n_7\ : STD_LOGIC;
  signal diff_r0_carry_i_10_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_11_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_12_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_13_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_14_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_15_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_16_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_1_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_2_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_3_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_4_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_5_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_6_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_7_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_8_n_0 : STD_LOGIC;
  signal diff_r0_carry_i_9_n_0 : STD_LOGIC;
  signal diff_r0_carry_n_0 : STD_LOGIC;
  signal diff_r0_carry_n_1 : STD_LOGIC;
  signal diff_r0_carry_n_2 : STD_LOGIC;
  signal diff_r0_carry_n_3 : STD_LOGIC;
  signal diff_r0_carry_n_4 : STD_LOGIC;
  signal diff_r0_carry_n_5 : STD_LOGIC;
  signal diff_r0_carry_n_6 : STD_LOGIC;
  signal diff_r0_carry_n_7 : STD_LOGIC;
  signal \diff_r[63]_i_2_n_0\ : STD_LOGIC;
  signal first_buf : STD_LOGIC;
  signal first_buf2_out : STD_LOGIC;
  signal first_buf4_out : STD_LOGIC;
  signal first_buf6_out : STD_LOGIC;
  signal \first_buf_reg_n_0_[0]\ : STD_LOGIC;
  signal \first_buf_reg_n_0_[1]\ : STD_LOGIC;
  signal \first_buf_reg_n_0_[2]\ : STD_LOGIC;
  signal \first_buf_reg_n_0_[3]\ : STD_LOGIC;
  signal lorenzo_diff_valid : STD_LOGIC;
  signal o_valid_r_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \pred_r[63]_i_1_n_0\ : STD_LOGIC;
  signal recon_accept : STD_LOGIC;
  signal recon_buf : STD_LOGIC;
  signal \recon_buf[0][63]_i_1_n_0\ : STD_LOGIC;
  signal \recon_buf[1][63]_i_1_n_0\ : STD_LOGIC;
  signal \recon_buf[2][63]_i_1_n_0\ : STD_LOGIC;
  signal recon_buf_count : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \recon_buf_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \recon_buf_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \recon_buf_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \recon_buf_count[2]_i_2_n_0\ : STD_LOGIC;
  signal \recon_buf_reg[0]_0\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \recon_buf_reg[1]_1\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \recon_buf_reg[2]_2\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \recon_buf_reg[3]_3\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal recon_head : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal recon_rd_ptr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \recon_rd_ptr[0]_i_1_n_0\ : STD_LOGIC;
  signal \recon_rd_ptr[1]_i_1_n_0\ : STD_LOGIC;
  signal \recon_rd_ptr[1]_i_2_n_0\ : STD_LOGIC;
  signal recon_wr_ptr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \recon_wr_ptr[0]_i_1_n_0\ : STD_LOGIC;
  signal \recon_wr_ptr[1]_i_2_n_0\ : STD_LOGIC;
  signal \^rst_n_0\ : STD_LOGIC;
  signal \NLW_diff_r0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \code_bullet_r[9]_i_3\ : label is "soft_lutpair100";
  attribute SOFT_HLUTNM of \data_buf_count[0]_i_1\ : label is "soft_lutpair102";
  attribute SOFT_HLUTNM of \data_buf_count[1]_i_1\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \data_buf_count[2]_i_2\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \data_rd_ptr[0]_i_1\ : label is "soft_lutpair104";
  attribute SOFT_HLUTNM of \data_rd_ptr[1]_i_2\ : label is "soft_lutpair104";
  attribute SOFT_HLUTNM of \data_wr_ptr[0]_i_1\ : label is "soft_lutpair105";
  attribute SOFT_HLUTNM of \data_wr_ptr[1]_i_2\ : label is "soft_lutpair105";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of diff_r0_carry : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \diff_r0_carry__6\ : label is 35;
  attribute SOFT_HLUTNM of \diff_r[63]_i_1\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of o_valid_r_i_1 : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of quant_valid_r_i_1 : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \recon_buf_count[1]_i_1\ : label is "soft_lutpair100";
  attribute SOFT_HLUTNM of \recon_buf_count[2]_i_2\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \recon_rd_ptr[0]_i_1\ : label is "soft_lutpair103";
  attribute SOFT_HLUTNM of \recon_rd_ptr[1]_i_2\ : label is "soft_lutpair103";
  attribute SOFT_HLUTNM of \recon_wr_ptr[0]_i_1\ : label is "soft_lutpair106";
  attribute SOFT_HLUTNM of \recon_wr_ptr[1]_i_2\ : label is "soft_lutpair106";
  attribute SOFT_HLUTNM of s_axis_tready_INST_0 : label is "soft_lutpair102";
begin
  rst_n_0 <= \^rst_n_0\;
\byte_out[7]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \^rst_n_0\
    );
\code_bullet_r[9]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      O => \recon_buf_count_reg[2]_0\
    );
\data_buf[0][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000000FD00"
    )
        port map (
      I0 => data_buf_count(2),
      I1 => data_buf_count(0),
      I2 => data_buf_count(1),
      I3 => s_axis_tvalid,
      I4 => data_wr_ptr(1),
      I5 => data_wr_ptr(0),
      O => first_buf6_out
    );
\data_buf[1][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440444400000000"
    )
        port map (
      I0 => data_wr_ptr(1),
      I1 => s_axis_tvalid,
      I2 => data_buf_count(1),
      I3 => data_buf_count(0),
      I4 => data_buf_count(2),
      I5 => data_wr_ptr(0),
      O => first_buf4_out
    );
\data_buf[2][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FD000000"
    )
        port map (
      I0 => data_buf_count(2),
      I1 => data_buf_count(0),
      I2 => data_buf_count(1),
      I3 => s_axis_tvalid,
      I4 => data_wr_ptr(1),
      I5 => data_wr_ptr(0),
      O => first_buf2_out
    );
\data_buf[3][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880888800000000"
    )
        port map (
      I0 => data_wr_ptr(1),
      I1 => s_axis_tvalid,
      I2 => data_buf_count(1),
      I3 => data_buf_count(0),
      I4 => data_buf_count(2),
      I5 => data_wr_ptr(0),
      O => first_buf
    );
\data_buf_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_buf_count(0),
      O => \data_buf_count[0]_i_1_n_0\
    );
\data_buf_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3CCB"
    )
        port map (
      I0 => data_buf_count(2),
      I1 => s_axis_tvalid,
      I2 => data_buf_count(0),
      I3 => data_buf_count(1),
      O => \data_buf_count[1]_i_1_n_0\
    );
\data_buf_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02FFFD00"
    )
        port map (
      I0 => data_buf_count(2),
      I1 => data_buf_count(0),
      I2 => data_buf_count(1),
      I3 => s_axis_tvalid,
      I4 => p_0_in(0),
      O => \data_buf_count[2]_i_1_n_0\
    );
\data_buf_count[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7C81"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => data_buf_count(1),
      I2 => data_buf_count(0),
      I3 => data_buf_count(2),
      O => \data_buf_count[2]_i_2_n_0\
    );
\data_buf_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_buf_count[2]_i_1_n_0\,
      D => \data_buf_count[0]_i_1_n_0\,
      Q => data_buf_count(0),
      R => \^rst_n_0\
    );
\data_buf_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_buf_count[2]_i_1_n_0\,
      D => \data_buf_count[1]_i_1_n_0\,
      Q => data_buf_count(1),
      R => \^rst_n_0\
    );
\data_buf_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_buf_count[2]_i_1_n_0\,
      D => \data_buf_count[2]_i_2_n_0\,
      Q => data_buf_count(2),
      R => \^rst_n_0\
    );
\data_buf_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(0),
      Q => \data_buf_reg[0]_4\(0),
      R => \^rst_n_0\
    );
\data_buf_reg[0][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(10),
      Q => \data_buf_reg[0]_4\(10),
      R => \^rst_n_0\
    );
\data_buf_reg[0][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(11),
      Q => \data_buf_reg[0]_4\(11),
      R => \^rst_n_0\
    );
\data_buf_reg[0][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(12),
      Q => \data_buf_reg[0]_4\(12),
      R => \^rst_n_0\
    );
\data_buf_reg[0][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(13),
      Q => \data_buf_reg[0]_4\(13),
      R => \^rst_n_0\
    );
\data_buf_reg[0][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(14),
      Q => \data_buf_reg[0]_4\(14),
      R => \^rst_n_0\
    );
\data_buf_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(15),
      Q => \data_buf_reg[0]_4\(15),
      R => \^rst_n_0\
    );
\data_buf_reg[0][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(16),
      Q => \data_buf_reg[0]_4\(16),
      R => \^rst_n_0\
    );
\data_buf_reg[0][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(17),
      Q => \data_buf_reg[0]_4\(17),
      R => \^rst_n_0\
    );
\data_buf_reg[0][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(18),
      Q => \data_buf_reg[0]_4\(18),
      R => \^rst_n_0\
    );
\data_buf_reg[0][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(19),
      Q => \data_buf_reg[0]_4\(19),
      R => \^rst_n_0\
    );
\data_buf_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(1),
      Q => \data_buf_reg[0]_4\(1),
      R => \^rst_n_0\
    );
\data_buf_reg[0][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(20),
      Q => \data_buf_reg[0]_4\(20),
      R => \^rst_n_0\
    );
\data_buf_reg[0][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(21),
      Q => \data_buf_reg[0]_4\(21),
      R => \^rst_n_0\
    );
\data_buf_reg[0][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(22),
      Q => \data_buf_reg[0]_4\(22),
      R => \^rst_n_0\
    );
\data_buf_reg[0][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(23),
      Q => \data_buf_reg[0]_4\(23),
      R => \^rst_n_0\
    );
\data_buf_reg[0][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(24),
      Q => \data_buf_reg[0]_4\(24),
      R => \^rst_n_0\
    );
\data_buf_reg[0][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(25),
      Q => \data_buf_reg[0]_4\(25),
      R => \^rst_n_0\
    );
\data_buf_reg[0][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(26),
      Q => \data_buf_reg[0]_4\(26),
      R => \^rst_n_0\
    );
\data_buf_reg[0][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(27),
      Q => \data_buf_reg[0]_4\(27),
      R => \^rst_n_0\
    );
\data_buf_reg[0][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(28),
      Q => \data_buf_reg[0]_4\(28),
      R => \^rst_n_0\
    );
\data_buf_reg[0][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(29),
      Q => \data_buf_reg[0]_4\(29),
      R => \^rst_n_0\
    );
\data_buf_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(2),
      Q => \data_buf_reg[0]_4\(2),
      R => \^rst_n_0\
    );
\data_buf_reg[0][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(30),
      Q => \data_buf_reg[0]_4\(30),
      R => \^rst_n_0\
    );
\data_buf_reg[0][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(31),
      Q => \data_buf_reg[0]_4\(31),
      R => \^rst_n_0\
    );
\data_buf_reg[0][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(32),
      Q => \data_buf_reg[0]_4\(32),
      R => \^rst_n_0\
    );
\data_buf_reg[0][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(33),
      Q => \data_buf_reg[0]_4\(33),
      R => \^rst_n_0\
    );
\data_buf_reg[0][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(34),
      Q => \data_buf_reg[0]_4\(34),
      R => \^rst_n_0\
    );
\data_buf_reg[0][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(35),
      Q => \data_buf_reg[0]_4\(35),
      R => \^rst_n_0\
    );
\data_buf_reg[0][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(36),
      Q => \data_buf_reg[0]_4\(36),
      R => \^rst_n_0\
    );
\data_buf_reg[0][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(37),
      Q => \data_buf_reg[0]_4\(37),
      R => \^rst_n_0\
    );
\data_buf_reg[0][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(38),
      Q => \data_buf_reg[0]_4\(38),
      R => \^rst_n_0\
    );
\data_buf_reg[0][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(39),
      Q => \data_buf_reg[0]_4\(39),
      R => \^rst_n_0\
    );
\data_buf_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(3),
      Q => \data_buf_reg[0]_4\(3),
      R => \^rst_n_0\
    );
\data_buf_reg[0][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(40),
      Q => \data_buf_reg[0]_4\(40),
      R => \^rst_n_0\
    );
\data_buf_reg[0][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(41),
      Q => \data_buf_reg[0]_4\(41),
      R => \^rst_n_0\
    );
\data_buf_reg[0][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(42),
      Q => \data_buf_reg[0]_4\(42),
      R => \^rst_n_0\
    );
\data_buf_reg[0][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(43),
      Q => \data_buf_reg[0]_4\(43),
      R => \^rst_n_0\
    );
\data_buf_reg[0][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(44),
      Q => \data_buf_reg[0]_4\(44),
      R => \^rst_n_0\
    );
\data_buf_reg[0][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(45),
      Q => \data_buf_reg[0]_4\(45),
      R => \^rst_n_0\
    );
\data_buf_reg[0][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(46),
      Q => \data_buf_reg[0]_4\(46),
      R => \^rst_n_0\
    );
\data_buf_reg[0][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(47),
      Q => \data_buf_reg[0]_4\(47),
      R => \^rst_n_0\
    );
\data_buf_reg[0][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(48),
      Q => \data_buf_reg[0]_4\(48),
      R => \^rst_n_0\
    );
\data_buf_reg[0][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(49),
      Q => \data_buf_reg[0]_4\(49),
      R => \^rst_n_0\
    );
\data_buf_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(4),
      Q => \data_buf_reg[0]_4\(4),
      R => \^rst_n_0\
    );
\data_buf_reg[0][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(50),
      Q => \data_buf_reg[0]_4\(50),
      R => \^rst_n_0\
    );
\data_buf_reg[0][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(51),
      Q => \data_buf_reg[0]_4\(51),
      R => \^rst_n_0\
    );
\data_buf_reg[0][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(52),
      Q => \data_buf_reg[0]_4\(52),
      R => \^rst_n_0\
    );
\data_buf_reg[0][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(53),
      Q => \data_buf_reg[0]_4\(53),
      R => \^rst_n_0\
    );
\data_buf_reg[0][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(54),
      Q => \data_buf_reg[0]_4\(54),
      R => \^rst_n_0\
    );
\data_buf_reg[0][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(55),
      Q => \data_buf_reg[0]_4\(55),
      R => \^rst_n_0\
    );
\data_buf_reg[0][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(56),
      Q => \data_buf_reg[0]_4\(56),
      R => \^rst_n_0\
    );
\data_buf_reg[0][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(57),
      Q => \data_buf_reg[0]_4\(57),
      R => \^rst_n_0\
    );
\data_buf_reg[0][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(58),
      Q => \data_buf_reg[0]_4\(58),
      R => \^rst_n_0\
    );
\data_buf_reg[0][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(59),
      Q => \data_buf_reg[0]_4\(59),
      R => \^rst_n_0\
    );
\data_buf_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(5),
      Q => \data_buf_reg[0]_4\(5),
      R => \^rst_n_0\
    );
\data_buf_reg[0][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(60),
      Q => \data_buf_reg[0]_4\(60),
      R => \^rst_n_0\
    );
\data_buf_reg[0][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(61),
      Q => \data_buf_reg[0]_4\(61),
      R => \^rst_n_0\
    );
\data_buf_reg[0][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(62),
      Q => \data_buf_reg[0]_4\(62),
      R => \^rst_n_0\
    );
\data_buf_reg[0][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(63),
      Q => \data_buf_reg[0]_4\(63),
      R => \^rst_n_0\
    );
\data_buf_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(6),
      Q => \data_buf_reg[0]_4\(6),
      R => \^rst_n_0\
    );
\data_buf_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(7),
      Q => \data_buf_reg[0]_4\(7),
      R => \^rst_n_0\
    );
\data_buf_reg[0][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(8),
      Q => \data_buf_reg[0]_4\(8),
      R => \^rst_n_0\
    );
\data_buf_reg[0][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(9),
      Q => \data_buf_reg[0]_4\(9),
      R => \^rst_n_0\
    );
\data_buf_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(0),
      Q => \data_buf_reg[1]_5\(0),
      R => \^rst_n_0\
    );
\data_buf_reg[1][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(10),
      Q => \data_buf_reg[1]_5\(10),
      R => \^rst_n_0\
    );
\data_buf_reg[1][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(11),
      Q => \data_buf_reg[1]_5\(11),
      R => \^rst_n_0\
    );
\data_buf_reg[1][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(12),
      Q => \data_buf_reg[1]_5\(12),
      R => \^rst_n_0\
    );
\data_buf_reg[1][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(13),
      Q => \data_buf_reg[1]_5\(13),
      R => \^rst_n_0\
    );
\data_buf_reg[1][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(14),
      Q => \data_buf_reg[1]_5\(14),
      R => \^rst_n_0\
    );
\data_buf_reg[1][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(15),
      Q => \data_buf_reg[1]_5\(15),
      R => \^rst_n_0\
    );
\data_buf_reg[1][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(16),
      Q => \data_buf_reg[1]_5\(16),
      R => \^rst_n_0\
    );
\data_buf_reg[1][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(17),
      Q => \data_buf_reg[1]_5\(17),
      R => \^rst_n_0\
    );
\data_buf_reg[1][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(18),
      Q => \data_buf_reg[1]_5\(18),
      R => \^rst_n_0\
    );
\data_buf_reg[1][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(19),
      Q => \data_buf_reg[1]_5\(19),
      R => \^rst_n_0\
    );
\data_buf_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(1),
      Q => \data_buf_reg[1]_5\(1),
      R => \^rst_n_0\
    );
\data_buf_reg[1][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(20),
      Q => \data_buf_reg[1]_5\(20),
      R => \^rst_n_0\
    );
\data_buf_reg[1][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(21),
      Q => \data_buf_reg[1]_5\(21),
      R => \^rst_n_0\
    );
\data_buf_reg[1][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(22),
      Q => \data_buf_reg[1]_5\(22),
      R => \^rst_n_0\
    );
\data_buf_reg[1][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(23),
      Q => \data_buf_reg[1]_5\(23),
      R => \^rst_n_0\
    );
\data_buf_reg[1][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(24),
      Q => \data_buf_reg[1]_5\(24),
      R => \^rst_n_0\
    );
\data_buf_reg[1][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(25),
      Q => \data_buf_reg[1]_5\(25),
      R => \^rst_n_0\
    );
\data_buf_reg[1][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(26),
      Q => \data_buf_reg[1]_5\(26),
      R => \^rst_n_0\
    );
\data_buf_reg[1][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(27),
      Q => \data_buf_reg[1]_5\(27),
      R => \^rst_n_0\
    );
\data_buf_reg[1][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(28),
      Q => \data_buf_reg[1]_5\(28),
      R => \^rst_n_0\
    );
\data_buf_reg[1][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(29),
      Q => \data_buf_reg[1]_5\(29),
      R => \^rst_n_0\
    );
\data_buf_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(2),
      Q => \data_buf_reg[1]_5\(2),
      R => \^rst_n_0\
    );
\data_buf_reg[1][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(30),
      Q => \data_buf_reg[1]_5\(30),
      R => \^rst_n_0\
    );
\data_buf_reg[1][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(31),
      Q => \data_buf_reg[1]_5\(31),
      R => \^rst_n_0\
    );
\data_buf_reg[1][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(32),
      Q => \data_buf_reg[1]_5\(32),
      R => \^rst_n_0\
    );
\data_buf_reg[1][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(33),
      Q => \data_buf_reg[1]_5\(33),
      R => \^rst_n_0\
    );
\data_buf_reg[1][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(34),
      Q => \data_buf_reg[1]_5\(34),
      R => \^rst_n_0\
    );
\data_buf_reg[1][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(35),
      Q => \data_buf_reg[1]_5\(35),
      R => \^rst_n_0\
    );
\data_buf_reg[1][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(36),
      Q => \data_buf_reg[1]_5\(36),
      R => \^rst_n_0\
    );
\data_buf_reg[1][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(37),
      Q => \data_buf_reg[1]_5\(37),
      R => \^rst_n_0\
    );
\data_buf_reg[1][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(38),
      Q => \data_buf_reg[1]_5\(38),
      R => \^rst_n_0\
    );
\data_buf_reg[1][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(39),
      Q => \data_buf_reg[1]_5\(39),
      R => \^rst_n_0\
    );
\data_buf_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(3),
      Q => \data_buf_reg[1]_5\(3),
      R => \^rst_n_0\
    );
\data_buf_reg[1][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(40),
      Q => \data_buf_reg[1]_5\(40),
      R => \^rst_n_0\
    );
\data_buf_reg[1][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(41),
      Q => \data_buf_reg[1]_5\(41),
      R => \^rst_n_0\
    );
\data_buf_reg[1][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(42),
      Q => \data_buf_reg[1]_5\(42),
      R => \^rst_n_0\
    );
\data_buf_reg[1][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(43),
      Q => \data_buf_reg[1]_5\(43),
      R => \^rst_n_0\
    );
\data_buf_reg[1][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(44),
      Q => \data_buf_reg[1]_5\(44),
      R => \^rst_n_0\
    );
\data_buf_reg[1][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(45),
      Q => \data_buf_reg[1]_5\(45),
      R => \^rst_n_0\
    );
\data_buf_reg[1][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(46),
      Q => \data_buf_reg[1]_5\(46),
      R => \^rst_n_0\
    );
\data_buf_reg[1][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(47),
      Q => \data_buf_reg[1]_5\(47),
      R => \^rst_n_0\
    );
\data_buf_reg[1][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(48),
      Q => \data_buf_reg[1]_5\(48),
      R => \^rst_n_0\
    );
\data_buf_reg[1][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(49),
      Q => \data_buf_reg[1]_5\(49),
      R => \^rst_n_0\
    );
\data_buf_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(4),
      Q => \data_buf_reg[1]_5\(4),
      R => \^rst_n_0\
    );
\data_buf_reg[1][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(50),
      Q => \data_buf_reg[1]_5\(50),
      R => \^rst_n_0\
    );
\data_buf_reg[1][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(51),
      Q => \data_buf_reg[1]_5\(51),
      R => \^rst_n_0\
    );
\data_buf_reg[1][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(52),
      Q => \data_buf_reg[1]_5\(52),
      R => \^rst_n_0\
    );
\data_buf_reg[1][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(53),
      Q => \data_buf_reg[1]_5\(53),
      R => \^rst_n_0\
    );
\data_buf_reg[1][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(54),
      Q => \data_buf_reg[1]_5\(54),
      R => \^rst_n_0\
    );
\data_buf_reg[1][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(55),
      Q => \data_buf_reg[1]_5\(55),
      R => \^rst_n_0\
    );
\data_buf_reg[1][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(56),
      Q => \data_buf_reg[1]_5\(56),
      R => \^rst_n_0\
    );
\data_buf_reg[1][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(57),
      Q => \data_buf_reg[1]_5\(57),
      R => \^rst_n_0\
    );
\data_buf_reg[1][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(58),
      Q => \data_buf_reg[1]_5\(58),
      R => \^rst_n_0\
    );
\data_buf_reg[1][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(59),
      Q => \data_buf_reg[1]_5\(59),
      R => \^rst_n_0\
    );
\data_buf_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(5),
      Q => \data_buf_reg[1]_5\(5),
      R => \^rst_n_0\
    );
\data_buf_reg[1][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(60),
      Q => \data_buf_reg[1]_5\(60),
      R => \^rst_n_0\
    );
\data_buf_reg[1][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(61),
      Q => \data_buf_reg[1]_5\(61),
      R => \^rst_n_0\
    );
\data_buf_reg[1][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(62),
      Q => \data_buf_reg[1]_5\(62),
      R => \^rst_n_0\
    );
\data_buf_reg[1][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(63),
      Q => \data_buf_reg[1]_5\(63),
      R => \^rst_n_0\
    );
\data_buf_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(6),
      Q => \data_buf_reg[1]_5\(6),
      R => \^rst_n_0\
    );
\data_buf_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(7),
      Q => \data_buf_reg[1]_5\(7),
      R => \^rst_n_0\
    );
\data_buf_reg[1][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(8),
      Q => \data_buf_reg[1]_5\(8),
      R => \^rst_n_0\
    );
\data_buf_reg[1][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(9),
      Q => \data_buf_reg[1]_5\(9),
      R => \^rst_n_0\
    );
\data_buf_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(0),
      Q => \data_buf_reg[2]_6\(0),
      R => \^rst_n_0\
    );
\data_buf_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(10),
      Q => \data_buf_reg[2]_6\(10),
      R => \^rst_n_0\
    );
\data_buf_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(11),
      Q => \data_buf_reg[2]_6\(11),
      R => \^rst_n_0\
    );
\data_buf_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(12),
      Q => \data_buf_reg[2]_6\(12),
      R => \^rst_n_0\
    );
\data_buf_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(13),
      Q => \data_buf_reg[2]_6\(13),
      R => \^rst_n_0\
    );
\data_buf_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(14),
      Q => \data_buf_reg[2]_6\(14),
      R => \^rst_n_0\
    );
\data_buf_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(15),
      Q => \data_buf_reg[2]_6\(15),
      R => \^rst_n_0\
    );
\data_buf_reg[2][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(16),
      Q => \data_buf_reg[2]_6\(16),
      R => \^rst_n_0\
    );
\data_buf_reg[2][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(17),
      Q => \data_buf_reg[2]_6\(17),
      R => \^rst_n_0\
    );
\data_buf_reg[2][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(18),
      Q => \data_buf_reg[2]_6\(18),
      R => \^rst_n_0\
    );
\data_buf_reg[2][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(19),
      Q => \data_buf_reg[2]_6\(19),
      R => \^rst_n_0\
    );
\data_buf_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(1),
      Q => \data_buf_reg[2]_6\(1),
      R => \^rst_n_0\
    );
\data_buf_reg[2][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(20),
      Q => \data_buf_reg[2]_6\(20),
      R => \^rst_n_0\
    );
\data_buf_reg[2][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(21),
      Q => \data_buf_reg[2]_6\(21),
      R => \^rst_n_0\
    );
\data_buf_reg[2][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(22),
      Q => \data_buf_reg[2]_6\(22),
      R => \^rst_n_0\
    );
\data_buf_reg[2][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(23),
      Q => \data_buf_reg[2]_6\(23),
      R => \^rst_n_0\
    );
\data_buf_reg[2][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(24),
      Q => \data_buf_reg[2]_6\(24),
      R => \^rst_n_0\
    );
\data_buf_reg[2][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(25),
      Q => \data_buf_reg[2]_6\(25),
      R => \^rst_n_0\
    );
\data_buf_reg[2][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(26),
      Q => \data_buf_reg[2]_6\(26),
      R => \^rst_n_0\
    );
\data_buf_reg[2][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(27),
      Q => \data_buf_reg[2]_6\(27),
      R => \^rst_n_0\
    );
\data_buf_reg[2][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(28),
      Q => \data_buf_reg[2]_6\(28),
      R => \^rst_n_0\
    );
\data_buf_reg[2][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(29),
      Q => \data_buf_reg[2]_6\(29),
      R => \^rst_n_0\
    );
\data_buf_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(2),
      Q => \data_buf_reg[2]_6\(2),
      R => \^rst_n_0\
    );
\data_buf_reg[2][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(30),
      Q => \data_buf_reg[2]_6\(30),
      R => \^rst_n_0\
    );
\data_buf_reg[2][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(31),
      Q => \data_buf_reg[2]_6\(31),
      R => \^rst_n_0\
    );
\data_buf_reg[2][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(32),
      Q => \data_buf_reg[2]_6\(32),
      R => \^rst_n_0\
    );
\data_buf_reg[2][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(33),
      Q => \data_buf_reg[2]_6\(33),
      R => \^rst_n_0\
    );
\data_buf_reg[2][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(34),
      Q => \data_buf_reg[2]_6\(34),
      R => \^rst_n_0\
    );
\data_buf_reg[2][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(35),
      Q => \data_buf_reg[2]_6\(35),
      R => \^rst_n_0\
    );
\data_buf_reg[2][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(36),
      Q => \data_buf_reg[2]_6\(36),
      R => \^rst_n_0\
    );
\data_buf_reg[2][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(37),
      Q => \data_buf_reg[2]_6\(37),
      R => \^rst_n_0\
    );
\data_buf_reg[2][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(38),
      Q => \data_buf_reg[2]_6\(38),
      R => \^rst_n_0\
    );
\data_buf_reg[2][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(39),
      Q => \data_buf_reg[2]_6\(39),
      R => \^rst_n_0\
    );
\data_buf_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(3),
      Q => \data_buf_reg[2]_6\(3),
      R => \^rst_n_0\
    );
\data_buf_reg[2][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(40),
      Q => \data_buf_reg[2]_6\(40),
      R => \^rst_n_0\
    );
\data_buf_reg[2][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(41),
      Q => \data_buf_reg[2]_6\(41),
      R => \^rst_n_0\
    );
\data_buf_reg[2][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(42),
      Q => \data_buf_reg[2]_6\(42),
      R => \^rst_n_0\
    );
\data_buf_reg[2][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(43),
      Q => \data_buf_reg[2]_6\(43),
      R => \^rst_n_0\
    );
\data_buf_reg[2][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(44),
      Q => \data_buf_reg[2]_6\(44),
      R => \^rst_n_0\
    );
\data_buf_reg[2][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(45),
      Q => \data_buf_reg[2]_6\(45),
      R => \^rst_n_0\
    );
\data_buf_reg[2][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(46),
      Q => \data_buf_reg[2]_6\(46),
      R => \^rst_n_0\
    );
\data_buf_reg[2][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(47),
      Q => \data_buf_reg[2]_6\(47),
      R => \^rst_n_0\
    );
\data_buf_reg[2][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(48),
      Q => \data_buf_reg[2]_6\(48),
      R => \^rst_n_0\
    );
\data_buf_reg[2][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(49),
      Q => \data_buf_reg[2]_6\(49),
      R => \^rst_n_0\
    );
\data_buf_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(4),
      Q => \data_buf_reg[2]_6\(4),
      R => \^rst_n_0\
    );
\data_buf_reg[2][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(50),
      Q => \data_buf_reg[2]_6\(50),
      R => \^rst_n_0\
    );
\data_buf_reg[2][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(51),
      Q => \data_buf_reg[2]_6\(51),
      R => \^rst_n_0\
    );
\data_buf_reg[2][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(52),
      Q => \data_buf_reg[2]_6\(52),
      R => \^rst_n_0\
    );
\data_buf_reg[2][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(53),
      Q => \data_buf_reg[2]_6\(53),
      R => \^rst_n_0\
    );
\data_buf_reg[2][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(54),
      Q => \data_buf_reg[2]_6\(54),
      R => \^rst_n_0\
    );
\data_buf_reg[2][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(55),
      Q => \data_buf_reg[2]_6\(55),
      R => \^rst_n_0\
    );
\data_buf_reg[2][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(56),
      Q => \data_buf_reg[2]_6\(56),
      R => \^rst_n_0\
    );
\data_buf_reg[2][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(57),
      Q => \data_buf_reg[2]_6\(57),
      R => \^rst_n_0\
    );
\data_buf_reg[2][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(58),
      Q => \data_buf_reg[2]_6\(58),
      R => \^rst_n_0\
    );
\data_buf_reg[2][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(59),
      Q => \data_buf_reg[2]_6\(59),
      R => \^rst_n_0\
    );
\data_buf_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(5),
      Q => \data_buf_reg[2]_6\(5),
      R => \^rst_n_0\
    );
\data_buf_reg[2][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(60),
      Q => \data_buf_reg[2]_6\(60),
      R => \^rst_n_0\
    );
\data_buf_reg[2][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(61),
      Q => \data_buf_reg[2]_6\(61),
      R => \^rst_n_0\
    );
\data_buf_reg[2][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(62),
      Q => \data_buf_reg[2]_6\(62),
      R => \^rst_n_0\
    );
\data_buf_reg[2][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(63),
      Q => \data_buf_reg[2]_6\(63),
      R => \^rst_n_0\
    );
\data_buf_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(6),
      Q => \data_buf_reg[2]_6\(6),
      R => \^rst_n_0\
    );
\data_buf_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(7),
      Q => \data_buf_reg[2]_6\(7),
      R => \^rst_n_0\
    );
\data_buf_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(8),
      Q => \data_buf_reg[2]_6\(8),
      R => \^rst_n_0\
    );
\data_buf_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(9),
      Q => \data_buf_reg[2]_6\(9),
      R => \^rst_n_0\
    );
\data_buf_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(0),
      Q => \data_buf_reg[3]_7\(0),
      R => \^rst_n_0\
    );
\data_buf_reg[3][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(10),
      Q => \data_buf_reg[3]_7\(10),
      R => \^rst_n_0\
    );
\data_buf_reg[3][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(11),
      Q => \data_buf_reg[3]_7\(11),
      R => \^rst_n_0\
    );
\data_buf_reg[3][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(12),
      Q => \data_buf_reg[3]_7\(12),
      R => \^rst_n_0\
    );
\data_buf_reg[3][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(13),
      Q => \data_buf_reg[3]_7\(13),
      R => \^rst_n_0\
    );
\data_buf_reg[3][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(14),
      Q => \data_buf_reg[3]_7\(14),
      R => \^rst_n_0\
    );
\data_buf_reg[3][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(15),
      Q => \data_buf_reg[3]_7\(15),
      R => \^rst_n_0\
    );
\data_buf_reg[3][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(16),
      Q => \data_buf_reg[3]_7\(16),
      R => \^rst_n_0\
    );
\data_buf_reg[3][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(17),
      Q => \data_buf_reg[3]_7\(17),
      R => \^rst_n_0\
    );
\data_buf_reg[3][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(18),
      Q => \data_buf_reg[3]_7\(18),
      R => \^rst_n_0\
    );
\data_buf_reg[3][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(19),
      Q => \data_buf_reg[3]_7\(19),
      R => \^rst_n_0\
    );
\data_buf_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(1),
      Q => \data_buf_reg[3]_7\(1),
      R => \^rst_n_0\
    );
\data_buf_reg[3][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(20),
      Q => \data_buf_reg[3]_7\(20),
      R => \^rst_n_0\
    );
\data_buf_reg[3][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(21),
      Q => \data_buf_reg[3]_7\(21),
      R => \^rst_n_0\
    );
\data_buf_reg[3][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(22),
      Q => \data_buf_reg[3]_7\(22),
      R => \^rst_n_0\
    );
\data_buf_reg[3][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(23),
      Q => \data_buf_reg[3]_7\(23),
      R => \^rst_n_0\
    );
\data_buf_reg[3][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(24),
      Q => \data_buf_reg[3]_7\(24),
      R => \^rst_n_0\
    );
\data_buf_reg[3][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(25),
      Q => \data_buf_reg[3]_7\(25),
      R => \^rst_n_0\
    );
\data_buf_reg[3][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(26),
      Q => \data_buf_reg[3]_7\(26),
      R => \^rst_n_0\
    );
\data_buf_reg[3][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(27),
      Q => \data_buf_reg[3]_7\(27),
      R => \^rst_n_0\
    );
\data_buf_reg[3][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(28),
      Q => \data_buf_reg[3]_7\(28),
      R => \^rst_n_0\
    );
\data_buf_reg[3][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(29),
      Q => \data_buf_reg[3]_7\(29),
      R => \^rst_n_0\
    );
\data_buf_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(2),
      Q => \data_buf_reg[3]_7\(2),
      R => \^rst_n_0\
    );
\data_buf_reg[3][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(30),
      Q => \data_buf_reg[3]_7\(30),
      R => \^rst_n_0\
    );
\data_buf_reg[3][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(31),
      Q => \data_buf_reg[3]_7\(31),
      R => \^rst_n_0\
    );
\data_buf_reg[3][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(32),
      Q => \data_buf_reg[3]_7\(32),
      R => \^rst_n_0\
    );
\data_buf_reg[3][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(33),
      Q => \data_buf_reg[3]_7\(33),
      R => \^rst_n_0\
    );
\data_buf_reg[3][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(34),
      Q => \data_buf_reg[3]_7\(34),
      R => \^rst_n_0\
    );
\data_buf_reg[3][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(35),
      Q => \data_buf_reg[3]_7\(35),
      R => \^rst_n_0\
    );
\data_buf_reg[3][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(36),
      Q => \data_buf_reg[3]_7\(36),
      R => \^rst_n_0\
    );
\data_buf_reg[3][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(37),
      Q => \data_buf_reg[3]_7\(37),
      R => \^rst_n_0\
    );
\data_buf_reg[3][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(38),
      Q => \data_buf_reg[3]_7\(38),
      R => \^rst_n_0\
    );
\data_buf_reg[3][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(39),
      Q => \data_buf_reg[3]_7\(39),
      R => \^rst_n_0\
    );
\data_buf_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(3),
      Q => \data_buf_reg[3]_7\(3),
      R => \^rst_n_0\
    );
\data_buf_reg[3][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(40),
      Q => \data_buf_reg[3]_7\(40),
      R => \^rst_n_0\
    );
\data_buf_reg[3][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(41),
      Q => \data_buf_reg[3]_7\(41),
      R => \^rst_n_0\
    );
\data_buf_reg[3][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(42),
      Q => \data_buf_reg[3]_7\(42),
      R => \^rst_n_0\
    );
\data_buf_reg[3][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(43),
      Q => \data_buf_reg[3]_7\(43),
      R => \^rst_n_0\
    );
\data_buf_reg[3][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(44),
      Q => \data_buf_reg[3]_7\(44),
      R => \^rst_n_0\
    );
\data_buf_reg[3][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(45),
      Q => \data_buf_reg[3]_7\(45),
      R => \^rst_n_0\
    );
\data_buf_reg[3][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(46),
      Q => \data_buf_reg[3]_7\(46),
      R => \^rst_n_0\
    );
\data_buf_reg[3][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(47),
      Q => \data_buf_reg[3]_7\(47),
      R => \^rst_n_0\
    );
\data_buf_reg[3][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(48),
      Q => \data_buf_reg[3]_7\(48),
      R => \^rst_n_0\
    );
\data_buf_reg[3][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(49),
      Q => \data_buf_reg[3]_7\(49),
      R => \^rst_n_0\
    );
\data_buf_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(4),
      Q => \data_buf_reg[3]_7\(4),
      R => \^rst_n_0\
    );
\data_buf_reg[3][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(50),
      Q => \data_buf_reg[3]_7\(50),
      R => \^rst_n_0\
    );
\data_buf_reg[3][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(51),
      Q => \data_buf_reg[3]_7\(51),
      R => \^rst_n_0\
    );
\data_buf_reg[3][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(52),
      Q => \data_buf_reg[3]_7\(52),
      R => \^rst_n_0\
    );
\data_buf_reg[3][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(53),
      Q => \data_buf_reg[3]_7\(53),
      R => \^rst_n_0\
    );
\data_buf_reg[3][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(54),
      Q => \data_buf_reg[3]_7\(54),
      R => \^rst_n_0\
    );
\data_buf_reg[3][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(55),
      Q => \data_buf_reg[3]_7\(55),
      R => \^rst_n_0\
    );
\data_buf_reg[3][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(56),
      Q => \data_buf_reg[3]_7\(56),
      R => \^rst_n_0\
    );
\data_buf_reg[3][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(57),
      Q => \data_buf_reg[3]_7\(57),
      R => \^rst_n_0\
    );
\data_buf_reg[3][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(58),
      Q => \data_buf_reg[3]_7\(58),
      R => \^rst_n_0\
    );
\data_buf_reg[3][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(59),
      Q => \data_buf_reg[3]_7\(59),
      R => \^rst_n_0\
    );
\data_buf_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(5),
      Q => \data_buf_reg[3]_7\(5),
      R => \^rst_n_0\
    );
\data_buf_reg[3][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(60),
      Q => \data_buf_reg[3]_7\(60),
      R => \^rst_n_0\
    );
\data_buf_reg[3][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(61),
      Q => \data_buf_reg[3]_7\(61),
      R => \^rst_n_0\
    );
\data_buf_reg[3][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(62),
      Q => \data_buf_reg[3]_7\(62),
      R => \^rst_n_0\
    );
\data_buf_reg[3][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(63),
      Q => \data_buf_reg[3]_7\(63),
      R => \^rst_n_0\
    );
\data_buf_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(6),
      Q => \data_buf_reg[3]_7\(6),
      R => \^rst_n_0\
    );
\data_buf_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(7),
      Q => \data_buf_reg[3]_7\(7),
      R => \^rst_n_0\
    );
\data_buf_reg[3][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(8),
      Q => \data_buf_reg[3]_7\(8),
      R => \^rst_n_0\
    );
\data_buf_reg[3][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(9),
      Q => \data_buf_reg[3]_7\(9),
      R => \^rst_n_0\
    );
\data_out_r[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(0),
      I1 => \data_buf_reg[1]_5\(0),
      I2 => \data_buf_reg[3]_7\(0),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(0),
      O => data_head(0)
    );
\data_out_r[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(10),
      I1 => \data_buf_reg[1]_5\(10),
      I2 => \data_buf_reg[3]_7\(10),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(10),
      O => data_head(10)
    );
\data_out_r[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(11),
      I1 => \data_buf_reg[2]_6\(11),
      I2 => \data_buf_reg[1]_5\(11),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(11),
      O => data_head(11)
    );
\data_out_r[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(12),
      I1 => \data_buf_reg[1]_5\(12),
      I2 => \data_buf_reg[3]_7\(12),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(12),
      O => data_head(12)
    );
\data_out_r[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(13),
      I1 => \data_buf_reg[2]_6\(13),
      I2 => \data_buf_reg[1]_5\(13),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(13),
      O => data_head(13)
    );
\data_out_r[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(14),
      I1 => \data_buf_reg[2]_6\(14),
      I2 => \data_buf_reg[0]_4\(14),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(14),
      O => data_head(14)
    );
\data_out_r[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(15),
      I1 => \data_buf_reg[2]_6\(15),
      I2 => \data_buf_reg[1]_5\(15),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(15),
      O => data_head(15)
    );
\data_out_r[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(16),
      I1 => \data_buf_reg[1]_5\(16),
      I2 => \data_buf_reg[3]_7\(16),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(16),
      O => data_head(16)
    );
\data_out_r[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(17),
      I1 => \data_buf_reg[2]_6\(17),
      I2 => \data_buf_reg[1]_5\(17),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(17),
      O => data_head(17)
    );
\data_out_r[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(18),
      I1 => \data_buf_reg[1]_5\(18),
      I2 => \data_buf_reg[3]_7\(18),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(18),
      O => data_head(18)
    );
\data_out_r[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(19),
      I1 => \data_buf_reg[2]_6\(19),
      I2 => \data_buf_reg[1]_5\(19),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(19),
      O => data_head(19)
    );
\data_out_r[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(1),
      I1 => \data_buf_reg[2]_6\(1),
      I2 => \data_buf_reg[1]_5\(1),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(1),
      O => data_head(1)
    );
\data_out_r[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(20),
      I1 => \data_buf_reg[1]_5\(20),
      I2 => \data_buf_reg[3]_7\(20),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(20),
      O => data_head(20)
    );
\data_out_r[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(21),
      I1 => \data_buf_reg[2]_6\(21),
      I2 => \data_buf_reg[1]_5\(21),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(21),
      O => data_head(21)
    );
\data_out_r[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(22),
      I1 => \data_buf_reg[2]_6\(22),
      I2 => \data_buf_reg[0]_4\(22),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(22),
      O => data_head(22)
    );
\data_out_r[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(23),
      I1 => \data_buf_reg[2]_6\(23),
      I2 => \data_buf_reg[1]_5\(23),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(23),
      O => data_head(23)
    );
\data_out_r[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(24),
      I1 => \data_buf_reg[1]_5\(24),
      I2 => \data_buf_reg[3]_7\(24),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(24),
      O => data_head(24)
    );
\data_out_r[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(25),
      I1 => \data_buf_reg[2]_6\(25),
      I2 => \data_buf_reg[1]_5\(25),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(25),
      O => data_head(25)
    );
\data_out_r[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(26),
      I1 => \data_buf_reg[1]_5\(26),
      I2 => \data_buf_reg[3]_7\(26),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(26),
      O => data_head(26)
    );
\data_out_r[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(27),
      I1 => \data_buf_reg[2]_6\(27),
      I2 => \data_buf_reg[1]_5\(27),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(27),
      O => data_head(27)
    );
\data_out_r[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(28),
      I1 => \data_buf_reg[1]_5\(28),
      I2 => \data_buf_reg[3]_7\(28),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(28),
      O => data_head(28)
    );
\data_out_r[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(29),
      I1 => \data_buf_reg[2]_6\(29),
      I2 => \data_buf_reg[1]_5\(29),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(29),
      O => data_head(29)
    );
\data_out_r[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(2),
      I1 => \data_buf_reg[1]_5\(2),
      I2 => \data_buf_reg[3]_7\(2),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(2),
      O => data_head(2)
    );
\data_out_r[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(30),
      I1 => \data_buf_reg[2]_6\(30),
      I2 => \data_buf_reg[0]_4\(30),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(30),
      O => data_head(30)
    );
\data_out_r[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(31),
      I1 => \data_buf_reg[2]_6\(31),
      I2 => \data_buf_reg[1]_5\(31),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(31),
      O => data_head(31)
    );
\data_out_r[32]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(32),
      I1 => \data_buf_reg[1]_5\(32),
      I2 => \data_buf_reg[3]_7\(32),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(32),
      O => data_head(32)
    );
\data_out_r[33]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(33),
      I1 => \data_buf_reg[2]_6\(33),
      I2 => \data_buf_reg[1]_5\(33),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(33),
      O => data_head(33)
    );
\data_out_r[34]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(34),
      I1 => \data_buf_reg[1]_5\(34),
      I2 => \data_buf_reg[3]_7\(34),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(34),
      O => data_head(34)
    );
\data_out_r[35]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(35),
      I1 => \data_buf_reg[2]_6\(35),
      I2 => \data_buf_reg[1]_5\(35),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(35),
      O => data_head(35)
    );
\data_out_r[36]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(36),
      I1 => \data_buf_reg[1]_5\(36),
      I2 => \data_buf_reg[3]_7\(36),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(36),
      O => data_head(36)
    );
\data_out_r[37]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(37),
      I1 => \data_buf_reg[2]_6\(37),
      I2 => \data_buf_reg[1]_5\(37),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(37),
      O => data_head(37)
    );
\data_out_r[38]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(38),
      I1 => \data_buf_reg[2]_6\(38),
      I2 => \data_buf_reg[0]_4\(38),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(38),
      O => data_head(38)
    );
\data_out_r[39]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(39),
      I1 => \data_buf_reg[2]_6\(39),
      I2 => \data_buf_reg[1]_5\(39),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(39),
      O => data_head(39)
    );
\data_out_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(3),
      I1 => \data_buf_reg[2]_6\(3),
      I2 => \data_buf_reg[1]_5\(3),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(3),
      O => data_head(3)
    );
\data_out_r[40]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(40),
      I1 => \data_buf_reg[1]_5\(40),
      I2 => \data_buf_reg[3]_7\(40),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(40),
      O => data_head(40)
    );
\data_out_r[41]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(41),
      I1 => \data_buf_reg[2]_6\(41),
      I2 => \data_buf_reg[1]_5\(41),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(41),
      O => data_head(41)
    );
\data_out_r[42]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(42),
      I1 => \data_buf_reg[1]_5\(42),
      I2 => \data_buf_reg[3]_7\(42),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(42),
      O => data_head(42)
    );
\data_out_r[43]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(43),
      I1 => \data_buf_reg[2]_6\(43),
      I2 => \data_buf_reg[1]_5\(43),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(43),
      O => data_head(43)
    );
\data_out_r[44]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(44),
      I1 => \data_buf_reg[1]_5\(44),
      I2 => \data_buf_reg[3]_7\(44),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(44),
      O => data_head(44)
    );
\data_out_r[45]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(45),
      I1 => \data_buf_reg[2]_6\(45),
      I2 => \data_buf_reg[1]_5\(45),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(45),
      O => data_head(45)
    );
\data_out_r[46]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(46),
      I1 => \data_buf_reg[2]_6\(46),
      I2 => \data_buf_reg[0]_4\(46),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(46),
      O => data_head(46)
    );
\data_out_r[47]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(47),
      I1 => \data_buf_reg[2]_6\(47),
      I2 => \data_buf_reg[1]_5\(47),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(47),
      O => data_head(47)
    );
\data_out_r[48]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(48),
      I1 => \data_buf_reg[1]_5\(48),
      I2 => \data_buf_reg[3]_7\(48),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(48),
      O => data_head(48)
    );
\data_out_r[49]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(49),
      I1 => \data_buf_reg[2]_6\(49),
      I2 => \data_buf_reg[1]_5\(49),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(49),
      O => data_head(49)
    );
\data_out_r[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(4),
      I1 => \data_buf_reg[1]_5\(4),
      I2 => \data_buf_reg[3]_7\(4),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(4),
      O => data_head(4)
    );
\data_out_r[50]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(50),
      I1 => \data_buf_reg[1]_5\(50),
      I2 => \data_buf_reg[3]_7\(50),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(50),
      O => data_head(50)
    );
\data_out_r[51]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(51),
      I1 => \data_buf_reg[2]_6\(51),
      I2 => \data_buf_reg[1]_5\(51),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(51),
      O => data_head(51)
    );
\data_out_r[52]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(52),
      I1 => \data_buf_reg[1]_5\(52),
      I2 => \data_buf_reg[3]_7\(52),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(52),
      O => data_head(52)
    );
\data_out_r[53]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(53),
      I1 => \data_buf_reg[2]_6\(53),
      I2 => \data_buf_reg[1]_5\(53),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(53),
      O => data_head(53)
    );
\data_out_r[54]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(54),
      I1 => \data_buf_reg[2]_6\(54),
      I2 => \data_buf_reg[0]_4\(54),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(54),
      O => data_head(54)
    );
\data_out_r[55]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(55),
      I1 => \data_buf_reg[2]_6\(55),
      I2 => \data_buf_reg[1]_5\(55),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(55),
      O => data_head(55)
    );
\data_out_r[56]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(56),
      I1 => \data_buf_reg[1]_5\(56),
      I2 => \data_buf_reg[3]_7\(56),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(56),
      O => data_head(56)
    );
\data_out_r[57]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(57),
      I1 => \data_buf_reg[2]_6\(57),
      I2 => \data_buf_reg[1]_5\(57),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(57),
      O => data_head(57)
    );
\data_out_r[58]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(58),
      I1 => \data_buf_reg[1]_5\(58),
      I2 => \data_buf_reg[3]_7\(58),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(58),
      O => data_head(58)
    );
\data_out_r[59]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(59),
      I1 => \data_buf_reg[2]_6\(59),
      I2 => \data_buf_reg[1]_5\(59),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(59),
      O => data_head(59)
    );
\data_out_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(5),
      I1 => \data_buf_reg[2]_6\(5),
      I2 => \data_buf_reg[1]_5\(5),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(5),
      O => data_head(5)
    );
\data_out_r[60]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(60),
      I1 => \data_buf_reg[1]_5\(60),
      I2 => \data_buf_reg[3]_7\(60),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(60),
      O => data_head(60)
    );
\data_out_r[61]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(61),
      I1 => \data_buf_reg[2]_6\(61),
      I2 => \data_buf_reg[1]_5\(61),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(61),
      O => data_head(61)
    );
\data_out_r[62]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(62),
      I1 => \data_buf_reg[2]_6\(62),
      I2 => \data_buf_reg[0]_4\(62),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(62),
      O => data_head(62)
    );
\data_out_r[63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \data_buf_reg[0]_4\(63),
      I1 => data_rd_ptr(1),
      I2 => data_rd_ptr(0),
      I3 => \data_buf_reg[1]_5\(63),
      I4 => \data_buf_reg[2]_6\(63),
      I5 => \data_buf_reg[3]_7\(63),
      O => data_head(63)
    );
\data_out_r[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCFFF0AACC00F0"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(6),
      I1 => \data_buf_reg[2]_6\(6),
      I2 => \data_buf_reg[0]_4\(6),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[1]_5\(6),
      O => data_head(6)
    );
\data_out_r[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(7),
      I1 => \data_buf_reg[2]_6\(7),
      I2 => \data_buf_reg[1]_5\(7),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(7),
      O => data_head(7)
    );
\data_out_r[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AACCFFF0AACC00"
    )
        port map (
      I0 => \data_buf_reg[2]_6\(8),
      I1 => \data_buf_reg[1]_5\(8),
      I2 => \data_buf_reg[3]_7\(8),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(8),
      O => data_head(8)
    );
\data_out_r[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACCF0FFAACCF000"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(9),
      I1 => \data_buf_reg[2]_6\(9),
      I2 => \data_buf_reg[1]_5\(9),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(9),
      O => data_head(9)
    );
\data_out_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(0),
      Q => \data_out_r_reg[63]_0\(0),
      R => \^rst_n_0\
    );
\data_out_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(10),
      Q => \data_out_r_reg[63]_0\(10),
      R => \^rst_n_0\
    );
\data_out_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(11),
      Q => \data_out_r_reg[63]_0\(11),
      R => \^rst_n_0\
    );
\data_out_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(12),
      Q => \data_out_r_reg[63]_0\(12),
      R => \^rst_n_0\
    );
\data_out_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(13),
      Q => \data_out_r_reg[63]_0\(13),
      R => \^rst_n_0\
    );
\data_out_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(14),
      Q => \data_out_r_reg[63]_0\(14),
      R => \^rst_n_0\
    );
\data_out_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(15),
      Q => \data_out_r_reg[63]_0\(15),
      R => \^rst_n_0\
    );
\data_out_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(16),
      Q => \data_out_r_reg[63]_0\(16),
      R => \^rst_n_0\
    );
\data_out_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(17),
      Q => \data_out_r_reg[63]_0\(17),
      R => \^rst_n_0\
    );
\data_out_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(18),
      Q => \data_out_r_reg[63]_0\(18),
      R => \^rst_n_0\
    );
\data_out_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(19),
      Q => \data_out_r_reg[63]_0\(19),
      R => \^rst_n_0\
    );
\data_out_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(1),
      Q => \data_out_r_reg[63]_0\(1),
      R => \^rst_n_0\
    );
\data_out_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(20),
      Q => \data_out_r_reg[63]_0\(20),
      R => \^rst_n_0\
    );
\data_out_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(21),
      Q => \data_out_r_reg[63]_0\(21),
      R => \^rst_n_0\
    );
\data_out_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(22),
      Q => \data_out_r_reg[63]_0\(22),
      R => \^rst_n_0\
    );
\data_out_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(23),
      Q => \data_out_r_reg[63]_0\(23),
      R => \^rst_n_0\
    );
\data_out_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(24),
      Q => \data_out_r_reg[63]_0\(24),
      R => \^rst_n_0\
    );
\data_out_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(25),
      Q => \data_out_r_reg[63]_0\(25),
      R => \^rst_n_0\
    );
\data_out_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(26),
      Q => \data_out_r_reg[63]_0\(26),
      R => \^rst_n_0\
    );
\data_out_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(27),
      Q => \data_out_r_reg[63]_0\(27),
      R => \^rst_n_0\
    );
\data_out_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(28),
      Q => \data_out_r_reg[63]_0\(28),
      R => \^rst_n_0\
    );
\data_out_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(29),
      Q => \data_out_r_reg[63]_0\(29),
      R => \^rst_n_0\
    );
\data_out_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(2),
      Q => \data_out_r_reg[63]_0\(2),
      R => \^rst_n_0\
    );
\data_out_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(30),
      Q => \data_out_r_reg[63]_0\(30),
      R => \^rst_n_0\
    );
\data_out_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(31),
      Q => \data_out_r_reg[63]_0\(31),
      R => \^rst_n_0\
    );
\data_out_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(32),
      Q => \data_out_r_reg[63]_0\(32),
      R => \^rst_n_0\
    );
\data_out_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(33),
      Q => \data_out_r_reg[63]_0\(33),
      R => \^rst_n_0\
    );
\data_out_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(34),
      Q => \data_out_r_reg[63]_0\(34),
      R => \^rst_n_0\
    );
\data_out_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(35),
      Q => \data_out_r_reg[63]_0\(35),
      R => \^rst_n_0\
    );
\data_out_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(36),
      Q => \data_out_r_reg[63]_0\(36),
      R => \^rst_n_0\
    );
\data_out_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(37),
      Q => \data_out_r_reg[63]_0\(37),
      R => \^rst_n_0\
    );
\data_out_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(38),
      Q => \data_out_r_reg[63]_0\(38),
      R => \^rst_n_0\
    );
\data_out_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(39),
      Q => \data_out_r_reg[63]_0\(39),
      R => \^rst_n_0\
    );
\data_out_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(3),
      Q => \data_out_r_reg[63]_0\(3),
      R => \^rst_n_0\
    );
\data_out_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(40),
      Q => \data_out_r_reg[63]_0\(40),
      R => \^rst_n_0\
    );
\data_out_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(41),
      Q => \data_out_r_reg[63]_0\(41),
      R => \^rst_n_0\
    );
\data_out_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(42),
      Q => \data_out_r_reg[63]_0\(42),
      R => \^rst_n_0\
    );
\data_out_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(43),
      Q => \data_out_r_reg[63]_0\(43),
      R => \^rst_n_0\
    );
\data_out_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(44),
      Q => \data_out_r_reg[63]_0\(44),
      R => \^rst_n_0\
    );
\data_out_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(45),
      Q => \data_out_r_reg[63]_0\(45),
      R => \^rst_n_0\
    );
\data_out_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(46),
      Q => \data_out_r_reg[63]_0\(46),
      R => \^rst_n_0\
    );
\data_out_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(47),
      Q => \data_out_r_reg[63]_0\(47),
      R => \^rst_n_0\
    );
\data_out_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(48),
      Q => \data_out_r_reg[63]_0\(48),
      R => \^rst_n_0\
    );
\data_out_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(49),
      Q => \data_out_r_reg[63]_0\(49),
      R => \^rst_n_0\
    );
\data_out_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(4),
      Q => \data_out_r_reg[63]_0\(4),
      R => \^rst_n_0\
    );
\data_out_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(50),
      Q => \data_out_r_reg[63]_0\(50),
      R => \^rst_n_0\
    );
\data_out_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(51),
      Q => \data_out_r_reg[63]_0\(51),
      R => \^rst_n_0\
    );
\data_out_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(52),
      Q => \data_out_r_reg[63]_0\(52),
      R => \^rst_n_0\
    );
\data_out_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(53),
      Q => \data_out_r_reg[63]_0\(53),
      R => \^rst_n_0\
    );
\data_out_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(54),
      Q => \data_out_r_reg[63]_0\(54),
      R => \^rst_n_0\
    );
\data_out_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(55),
      Q => \data_out_r_reg[63]_0\(55),
      R => \^rst_n_0\
    );
\data_out_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(56),
      Q => \data_out_r_reg[63]_0\(56),
      R => \^rst_n_0\
    );
\data_out_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(57),
      Q => \data_out_r_reg[63]_0\(57),
      R => \^rst_n_0\
    );
\data_out_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(58),
      Q => \data_out_r_reg[63]_0\(58),
      R => \^rst_n_0\
    );
\data_out_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(59),
      Q => \data_out_r_reg[63]_0\(59),
      R => \^rst_n_0\
    );
\data_out_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(5),
      Q => \data_out_r_reg[63]_0\(5),
      R => \^rst_n_0\
    );
\data_out_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(60),
      Q => \data_out_r_reg[63]_0\(60),
      R => \^rst_n_0\
    );
\data_out_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(61),
      Q => \data_out_r_reg[63]_0\(61),
      R => \^rst_n_0\
    );
\data_out_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(62),
      Q => \data_out_r_reg[63]_0\(62),
      R => \^rst_n_0\
    );
\data_out_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(63),
      Q => \data_out_r_reg[63]_0\(63),
      R => \^rst_n_0\
    );
\data_out_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(6),
      Q => \data_out_r_reg[63]_0\(6),
      R => \^rst_n_0\
    );
\data_out_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(7),
      Q => \data_out_r_reg[63]_0\(7),
      R => \^rst_n_0\
    );
\data_out_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(8),
      Q => \data_out_r_reg[63]_0\(8),
      R => \^rst_n_0\
    );
\data_out_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => data_head(9),
      Q => \data_out_r_reg[63]_0\(9),
      R => \^rst_n_0\
    );
\data_rd_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_rd_ptr(0),
      O => \data_rd_ptr[0]_i_1_n_0\
    );
\data_rd_ptr[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FEFF"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => \data_rd_ptr[1]_i_3_n_0\,
      I4 => \data_rd_ptr[1]_i_4_n_0\,
      O => p_0_in(0)
    );
\data_rd_ptr[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_rd_ptr(1),
      I1 => data_rd_ptr(0),
      O => \data_rd_ptr[1]_i_2_n_0\
    );
\data_rd_ptr[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F5533000F5533FF"
    )
        port map (
      I0 => \first_buf_reg_n_0_[2]\,
      I1 => \first_buf_reg_n_0_[1]\,
      I2 => \first_buf_reg_n_0_[3]\,
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \first_buf_reg_n_0_[0]\,
      O => \data_rd_ptr[1]_i_3_n_0\
    );
\data_rd_ptr[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0101FF0101010101"
    )
        port map (
      I0 => data_buf_count(1),
      I1 => data_buf_count(0),
      I2 => data_buf_count(2),
      I3 => diff_valid_r,
      I4 => \diff_r[63]_i_2_n_0\,
      I5 => lorenzo_diff_valid,
      O => \data_rd_ptr[1]_i_4_n_0\
    );
\data_rd_ptr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => \data_rd_ptr[0]_i_1_n_0\,
      Q => data_rd_ptr(0),
      R => \^rst_n_0\
    );
\data_rd_ptr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => \data_rd_ptr[1]_i_2_n_0\,
      Q => data_rd_ptr(1),
      R => \^rst_n_0\
    );
\data_wr_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_wr_ptr(0),
      O => \data_wr_ptr[0]_i_1_n_0\
    );
\data_wr_ptr[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A8AA"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => data_buf_count(1),
      I2 => data_buf_count(0),
      I3 => data_buf_count(2),
      O => p_0_in(1)
    );
\data_wr_ptr[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_wr_ptr(0),
      I1 => data_wr_ptr(1),
      O => \data_wr_ptr[1]_i_2_n_0\
    );
\data_wr_ptr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(1),
      D => \data_wr_ptr[0]_i_1_n_0\,
      Q => data_wr_ptr(0),
      R => \^rst_n_0\
    );
\data_wr_ptr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(1),
      D => \data_wr_ptr[1]_i_2_n_0\,
      Q => data_wr_ptr(1),
      R => \^rst_n_0\
    );
diff_r0_carry: unisim.vcomponents.CARRY8
     port map (
      CI => '1',
      CI_TOP => '0',
      CO(7) => diff_r0_carry_n_0,
      CO(6) => diff_r0_carry_n_1,
      CO(5) => diff_r0_carry_n_2,
      CO(4) => diff_r0_carry_n_3,
      CO(3) => diff_r0_carry_n_4,
      CO(2) => diff_r0_carry_n_5,
      CO(1) => diff_r0_carry_n_6,
      CO(0) => diff_r0_carry_n_7,
      DI(7 downto 0) => data_head(7 downto 0),
      O(7 downto 0) => diff_r0(7 downto 0),
      S(7) => diff_r0_carry_i_1_n_0,
      S(6) => diff_r0_carry_i_2_n_0,
      S(5) => diff_r0_carry_i_3_n_0,
      S(4) => diff_r0_carry_i_4_n_0,
      S(3) => diff_r0_carry_i_5_n_0,
      S(2) => diff_r0_carry_i_6_n_0,
      S(1) => diff_r0_carry_i_7_n_0,
      S(0) => diff_r0_carry_i_8_n_0
    );
\diff_r0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => diff_r0_carry_n_0,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__0_n_0\,
      CO(6) => \diff_r0_carry__0_n_1\,
      CO(5) => \diff_r0_carry__0_n_2\,
      CO(4) => \diff_r0_carry__0_n_3\,
      CO(3) => \diff_r0_carry__0_n_4\,
      CO(2) => \diff_r0_carry__0_n_5\,
      CO(1) => \diff_r0_carry__0_n_6\,
      CO(0) => \diff_r0_carry__0_n_7\,
      DI(7 downto 0) => data_head(15 downto 8),
      O(7 downto 0) => diff_r0(15 downto 8),
      S(7) => \diff_r0_carry__0_i_1_n_0\,
      S(6) => \diff_r0_carry__0_i_2_n_0\,
      S(5) => \diff_r0_carry__0_i_3_n_0\,
      S(4) => \diff_r0_carry__0_i_4_n_0\,
      S(3) => \diff_r0_carry__0_i_5_n_0\,
      S(2) => \diff_r0_carry__0_i_6_n_0\,
      S(1) => \diff_r0_carry__0_i_7_n_0\,
      S(0) => \diff_r0_carry__0_i_8_n_0\
    );
\diff_r0_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(15),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_9_n_0\,
      O => \diff_r0_carry__0_i_1_n_0\
    );
\diff_r0_carry__0_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(14),
      I1 => \recon_buf_reg[2]_2\(14),
      I2 => \recon_buf_reg[0]_0\(14),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(14),
      O => \diff_r0_carry__0_i_10_n_0\
    );
\diff_r0_carry__0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(13),
      I1 => \recon_buf_reg[2]_2\(13),
      I2 => \recon_buf_reg[1]_1\(13),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(13),
      O => \diff_r0_carry__0_i_11_n_0\
    );
\diff_r0_carry__0_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(12),
      I1 => \recon_buf_reg[0]_0\(12),
      I2 => \recon_buf_reg[3]_3\(12),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(12),
      O => \diff_r0_carry__0_i_12_n_0\
    );
\diff_r0_carry__0_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(11),
      I1 => \recon_buf_reg[2]_2\(11),
      I2 => \recon_buf_reg[0]_0\(11),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(11),
      O => \diff_r0_carry__0_i_13_n_0\
    );
\diff_r0_carry__0_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(10),
      I1 => \recon_buf_reg[2]_2\(10),
      I2 => \recon_buf_reg[0]_0\(10),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(10),
      O => \diff_r0_carry__0_i_14_n_0\
    );
\diff_r0_carry__0_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(9),
      I1 => \recon_buf_reg[2]_2\(9),
      I2 => \recon_buf_reg[0]_0\(9),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(9),
      O => \diff_r0_carry__0_i_15_n_0\
    );
\diff_r0_carry__0_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(8),
      I1 => \recon_buf_reg[2]_2\(8),
      I2 => \recon_buf_reg[1]_1\(8),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(8),
      O => \diff_r0_carry__0_i_16_n_0\
    );
\diff_r0_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(14),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_10_n_0\,
      O => \diff_r0_carry__0_i_2_n_0\
    );
\diff_r0_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(13),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_11_n_0\,
      O => \diff_r0_carry__0_i_3_n_0\
    );
\diff_r0_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(12),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_12_n_0\,
      O => \diff_r0_carry__0_i_4_n_0\
    );
\diff_r0_carry__0_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(11),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_13_n_0\,
      O => \diff_r0_carry__0_i_5_n_0\
    );
\diff_r0_carry__0_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(10),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_14_n_0\,
      O => \diff_r0_carry__0_i_6_n_0\
    );
\diff_r0_carry__0_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(9),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_15_n_0\,
      O => \diff_r0_carry__0_i_7_n_0\
    );
\diff_r0_carry__0_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(8),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__0_i_16_n_0\,
      O => \diff_r0_carry__0_i_8_n_0\
    );
\diff_r0_carry__0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(15),
      I1 => \recon_buf_reg[1]_1\(15),
      I2 => \recon_buf_reg[3]_3\(15),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(15),
      O => \diff_r0_carry__0_i_9_n_0\
    );
\diff_r0_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__1_n_0\,
      CO(6) => \diff_r0_carry__1_n_1\,
      CO(5) => \diff_r0_carry__1_n_2\,
      CO(4) => \diff_r0_carry__1_n_3\,
      CO(3) => \diff_r0_carry__1_n_4\,
      CO(2) => \diff_r0_carry__1_n_5\,
      CO(1) => \diff_r0_carry__1_n_6\,
      CO(0) => \diff_r0_carry__1_n_7\,
      DI(7 downto 0) => data_head(23 downto 16),
      O(7 downto 0) => diff_r0(23 downto 16),
      S(7) => \diff_r0_carry__1_i_1_n_0\,
      S(6) => \diff_r0_carry__1_i_2_n_0\,
      S(5) => \diff_r0_carry__1_i_3_n_0\,
      S(4) => \diff_r0_carry__1_i_4_n_0\,
      S(3) => \diff_r0_carry__1_i_5_n_0\,
      S(2) => \diff_r0_carry__1_i_6_n_0\,
      S(1) => \diff_r0_carry__1_i_7_n_0\,
      S(0) => \diff_r0_carry__1_i_8_n_0\
    );
\diff_r0_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(23),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_9_n_0\,
      O => \diff_r0_carry__1_i_1_n_0\
    );
\diff_r0_carry__1_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(22),
      I1 => \recon_buf_reg[2]_2\(22),
      I2 => \recon_buf_reg[0]_0\(22),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(22),
      O => \diff_r0_carry__1_i_10_n_0\
    );
\diff_r0_carry__1_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(21),
      I1 => \recon_buf_reg[2]_2\(21),
      I2 => \recon_buf_reg[1]_1\(21),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(21),
      O => \diff_r0_carry__1_i_11_n_0\
    );
\diff_r0_carry__1_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(20),
      I1 => \recon_buf_reg[0]_0\(20),
      I2 => \recon_buf_reg[3]_3\(20),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(20),
      O => \diff_r0_carry__1_i_12_n_0\
    );
\diff_r0_carry__1_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(19),
      I1 => \recon_buf_reg[2]_2\(19),
      I2 => \recon_buf_reg[0]_0\(19),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(19),
      O => \diff_r0_carry__1_i_13_n_0\
    );
\diff_r0_carry__1_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(18),
      I1 => \recon_buf_reg[2]_2\(18),
      I2 => \recon_buf_reg[0]_0\(18),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(18),
      O => \diff_r0_carry__1_i_14_n_0\
    );
\diff_r0_carry__1_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(17),
      I1 => \recon_buf_reg[2]_2\(17),
      I2 => \recon_buf_reg[0]_0\(17),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(17),
      O => \diff_r0_carry__1_i_15_n_0\
    );
\diff_r0_carry__1_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(16),
      I1 => \recon_buf_reg[2]_2\(16),
      I2 => \recon_buf_reg[1]_1\(16),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(16),
      O => \diff_r0_carry__1_i_16_n_0\
    );
\diff_r0_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(22),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_10_n_0\,
      O => \diff_r0_carry__1_i_2_n_0\
    );
\diff_r0_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(21),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_11_n_0\,
      O => \diff_r0_carry__1_i_3_n_0\
    );
\diff_r0_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(20),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_12_n_0\,
      O => \diff_r0_carry__1_i_4_n_0\
    );
\diff_r0_carry__1_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(19),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_13_n_0\,
      O => \diff_r0_carry__1_i_5_n_0\
    );
\diff_r0_carry__1_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(18),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_14_n_0\,
      O => \diff_r0_carry__1_i_6_n_0\
    );
\diff_r0_carry__1_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(17),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_15_n_0\,
      O => \diff_r0_carry__1_i_7_n_0\
    );
\diff_r0_carry__1_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(16),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__1_i_16_n_0\,
      O => \diff_r0_carry__1_i_8_n_0\
    );
\diff_r0_carry__1_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(23),
      I1 => \recon_buf_reg[1]_1\(23),
      I2 => \recon_buf_reg[3]_3\(23),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(23),
      O => \diff_r0_carry__1_i_9_n_0\
    );
\diff_r0_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__1_n_0\,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__2_n_0\,
      CO(6) => \diff_r0_carry__2_n_1\,
      CO(5) => \diff_r0_carry__2_n_2\,
      CO(4) => \diff_r0_carry__2_n_3\,
      CO(3) => \diff_r0_carry__2_n_4\,
      CO(2) => \diff_r0_carry__2_n_5\,
      CO(1) => \diff_r0_carry__2_n_6\,
      CO(0) => \diff_r0_carry__2_n_7\,
      DI(7 downto 0) => data_head(31 downto 24),
      O(7 downto 0) => diff_r0(31 downto 24),
      S(7) => \diff_r0_carry__2_i_1_n_0\,
      S(6) => \diff_r0_carry__2_i_2_n_0\,
      S(5) => \diff_r0_carry__2_i_3_n_0\,
      S(4) => \diff_r0_carry__2_i_4_n_0\,
      S(3) => \diff_r0_carry__2_i_5_n_0\,
      S(2) => \diff_r0_carry__2_i_6_n_0\,
      S(1) => \diff_r0_carry__2_i_7_n_0\,
      S(0) => \diff_r0_carry__2_i_8_n_0\
    );
\diff_r0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(31),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_9_n_0\,
      O => \diff_r0_carry__2_i_1_n_0\
    );
\diff_r0_carry__2_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(30),
      I1 => \recon_buf_reg[2]_2\(30),
      I2 => \recon_buf_reg[0]_0\(30),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(30),
      O => \diff_r0_carry__2_i_10_n_0\
    );
\diff_r0_carry__2_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(29),
      I1 => \recon_buf_reg[2]_2\(29),
      I2 => \recon_buf_reg[1]_1\(29),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(29),
      O => \diff_r0_carry__2_i_11_n_0\
    );
\diff_r0_carry__2_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(28),
      I1 => \recon_buf_reg[0]_0\(28),
      I2 => \recon_buf_reg[3]_3\(28),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(28),
      O => \diff_r0_carry__2_i_12_n_0\
    );
\diff_r0_carry__2_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(27),
      I1 => \recon_buf_reg[2]_2\(27),
      I2 => \recon_buf_reg[0]_0\(27),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(27),
      O => \diff_r0_carry__2_i_13_n_0\
    );
\diff_r0_carry__2_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(26),
      I1 => \recon_buf_reg[2]_2\(26),
      I2 => \recon_buf_reg[0]_0\(26),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(26),
      O => \diff_r0_carry__2_i_14_n_0\
    );
\diff_r0_carry__2_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(25),
      I1 => \recon_buf_reg[2]_2\(25),
      I2 => \recon_buf_reg[0]_0\(25),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(25),
      O => \diff_r0_carry__2_i_15_n_0\
    );
\diff_r0_carry__2_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(24),
      I1 => \recon_buf_reg[2]_2\(24),
      I2 => \recon_buf_reg[1]_1\(24),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(24),
      O => \diff_r0_carry__2_i_16_n_0\
    );
\diff_r0_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(30),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_10_n_0\,
      O => \diff_r0_carry__2_i_2_n_0\
    );
\diff_r0_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(29),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_11_n_0\,
      O => \diff_r0_carry__2_i_3_n_0\
    );
\diff_r0_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(28),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_12_n_0\,
      O => \diff_r0_carry__2_i_4_n_0\
    );
\diff_r0_carry__2_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(27),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_13_n_0\,
      O => \diff_r0_carry__2_i_5_n_0\
    );
\diff_r0_carry__2_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(26),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_14_n_0\,
      O => \diff_r0_carry__2_i_6_n_0\
    );
\diff_r0_carry__2_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(25),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_15_n_0\,
      O => \diff_r0_carry__2_i_7_n_0\
    );
\diff_r0_carry__2_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(24),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__2_i_16_n_0\,
      O => \diff_r0_carry__2_i_8_n_0\
    );
\diff_r0_carry__2_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(31),
      I1 => \recon_buf_reg[1]_1\(31),
      I2 => \recon_buf_reg[3]_3\(31),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(31),
      O => \diff_r0_carry__2_i_9_n_0\
    );
\diff_r0_carry__3\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__2_n_0\,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__3_n_0\,
      CO(6) => \diff_r0_carry__3_n_1\,
      CO(5) => \diff_r0_carry__3_n_2\,
      CO(4) => \diff_r0_carry__3_n_3\,
      CO(3) => \diff_r0_carry__3_n_4\,
      CO(2) => \diff_r0_carry__3_n_5\,
      CO(1) => \diff_r0_carry__3_n_6\,
      CO(0) => \diff_r0_carry__3_n_7\,
      DI(7 downto 0) => data_head(39 downto 32),
      O(7 downto 0) => diff_r0(39 downto 32),
      S(7) => \diff_r0_carry__3_i_1_n_0\,
      S(6) => \diff_r0_carry__3_i_2_n_0\,
      S(5) => \diff_r0_carry__3_i_3_n_0\,
      S(4) => \diff_r0_carry__3_i_4_n_0\,
      S(3) => \diff_r0_carry__3_i_5_n_0\,
      S(2) => \diff_r0_carry__3_i_6_n_0\,
      S(1) => \diff_r0_carry__3_i_7_n_0\,
      S(0) => \diff_r0_carry__3_i_8_n_0\
    );
\diff_r0_carry__3_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(39),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_9_n_0\,
      O => \diff_r0_carry__3_i_1_n_0\
    );
\diff_r0_carry__3_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(38),
      I1 => \recon_buf_reg[2]_2\(38),
      I2 => \recon_buf_reg[0]_0\(38),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(38),
      O => \diff_r0_carry__3_i_10_n_0\
    );
\diff_r0_carry__3_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(37),
      I1 => \recon_buf_reg[2]_2\(37),
      I2 => \recon_buf_reg[1]_1\(37),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(37),
      O => \diff_r0_carry__3_i_11_n_0\
    );
\diff_r0_carry__3_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(36),
      I1 => \recon_buf_reg[0]_0\(36),
      I2 => \recon_buf_reg[3]_3\(36),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(36),
      O => \diff_r0_carry__3_i_12_n_0\
    );
\diff_r0_carry__3_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(35),
      I1 => \recon_buf_reg[2]_2\(35),
      I2 => \recon_buf_reg[0]_0\(35),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(35),
      O => \diff_r0_carry__3_i_13_n_0\
    );
\diff_r0_carry__3_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(34),
      I1 => \recon_buf_reg[2]_2\(34),
      I2 => \recon_buf_reg[0]_0\(34),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(34),
      O => \diff_r0_carry__3_i_14_n_0\
    );
\diff_r0_carry__3_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(33),
      I1 => \recon_buf_reg[2]_2\(33),
      I2 => \recon_buf_reg[0]_0\(33),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(33),
      O => \diff_r0_carry__3_i_15_n_0\
    );
\diff_r0_carry__3_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(32),
      I1 => \recon_buf_reg[2]_2\(32),
      I2 => \recon_buf_reg[1]_1\(32),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(32),
      O => \diff_r0_carry__3_i_16_n_0\
    );
\diff_r0_carry__3_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(38),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_10_n_0\,
      O => \diff_r0_carry__3_i_2_n_0\
    );
\diff_r0_carry__3_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(37),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_11_n_0\,
      O => \diff_r0_carry__3_i_3_n_0\
    );
\diff_r0_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(36),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_12_n_0\,
      O => \diff_r0_carry__3_i_4_n_0\
    );
\diff_r0_carry__3_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(35),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_13_n_0\,
      O => \diff_r0_carry__3_i_5_n_0\
    );
\diff_r0_carry__3_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(34),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_14_n_0\,
      O => \diff_r0_carry__3_i_6_n_0\
    );
\diff_r0_carry__3_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(33),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_15_n_0\,
      O => \diff_r0_carry__3_i_7_n_0\
    );
\diff_r0_carry__3_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(32),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__3_i_16_n_0\,
      O => \diff_r0_carry__3_i_8_n_0\
    );
\diff_r0_carry__3_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(39),
      I1 => \recon_buf_reg[1]_1\(39),
      I2 => \recon_buf_reg[3]_3\(39),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(39),
      O => \diff_r0_carry__3_i_9_n_0\
    );
\diff_r0_carry__4\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__3_n_0\,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__4_n_0\,
      CO(6) => \diff_r0_carry__4_n_1\,
      CO(5) => \diff_r0_carry__4_n_2\,
      CO(4) => \diff_r0_carry__4_n_3\,
      CO(3) => \diff_r0_carry__4_n_4\,
      CO(2) => \diff_r0_carry__4_n_5\,
      CO(1) => \diff_r0_carry__4_n_6\,
      CO(0) => \diff_r0_carry__4_n_7\,
      DI(7 downto 0) => data_head(47 downto 40),
      O(7 downto 0) => diff_r0(47 downto 40),
      S(7) => \diff_r0_carry__4_i_1_n_0\,
      S(6) => \diff_r0_carry__4_i_2_n_0\,
      S(5) => \diff_r0_carry__4_i_3_n_0\,
      S(4) => \diff_r0_carry__4_i_4_n_0\,
      S(3) => \diff_r0_carry__4_i_5_n_0\,
      S(2) => \diff_r0_carry__4_i_6_n_0\,
      S(1) => \diff_r0_carry__4_i_7_n_0\,
      S(0) => \diff_r0_carry__4_i_8_n_0\
    );
\diff_r0_carry__4_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(47),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_9_n_0\,
      O => \diff_r0_carry__4_i_1_n_0\
    );
\diff_r0_carry__4_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(46),
      I1 => \recon_buf_reg[2]_2\(46),
      I2 => \recon_buf_reg[0]_0\(46),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(46),
      O => \diff_r0_carry__4_i_10_n_0\
    );
\diff_r0_carry__4_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(45),
      I1 => \recon_buf_reg[2]_2\(45),
      I2 => \recon_buf_reg[1]_1\(45),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(45),
      O => \diff_r0_carry__4_i_11_n_0\
    );
\diff_r0_carry__4_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(44),
      I1 => \recon_buf_reg[0]_0\(44),
      I2 => \recon_buf_reg[3]_3\(44),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(44),
      O => \diff_r0_carry__4_i_12_n_0\
    );
\diff_r0_carry__4_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(43),
      I1 => \recon_buf_reg[2]_2\(43),
      I2 => \recon_buf_reg[0]_0\(43),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(43),
      O => \diff_r0_carry__4_i_13_n_0\
    );
\diff_r0_carry__4_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(42),
      I1 => \recon_buf_reg[2]_2\(42),
      I2 => \recon_buf_reg[0]_0\(42),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(42),
      O => \diff_r0_carry__4_i_14_n_0\
    );
\diff_r0_carry__4_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(41),
      I1 => \recon_buf_reg[2]_2\(41),
      I2 => \recon_buf_reg[0]_0\(41),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(41),
      O => \diff_r0_carry__4_i_15_n_0\
    );
\diff_r0_carry__4_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(40),
      I1 => \recon_buf_reg[2]_2\(40),
      I2 => \recon_buf_reg[1]_1\(40),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(40),
      O => \diff_r0_carry__4_i_16_n_0\
    );
\diff_r0_carry__4_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(46),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_10_n_0\,
      O => \diff_r0_carry__4_i_2_n_0\
    );
\diff_r0_carry__4_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(45),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_11_n_0\,
      O => \diff_r0_carry__4_i_3_n_0\
    );
\diff_r0_carry__4_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(44),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_12_n_0\,
      O => \diff_r0_carry__4_i_4_n_0\
    );
\diff_r0_carry__4_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(43),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_13_n_0\,
      O => \diff_r0_carry__4_i_5_n_0\
    );
\diff_r0_carry__4_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(42),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_14_n_0\,
      O => \diff_r0_carry__4_i_6_n_0\
    );
\diff_r0_carry__4_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(41),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_15_n_0\,
      O => \diff_r0_carry__4_i_7_n_0\
    );
\diff_r0_carry__4_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(40),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__4_i_16_n_0\,
      O => \diff_r0_carry__4_i_8_n_0\
    );
\diff_r0_carry__4_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(47),
      I1 => \recon_buf_reg[1]_1\(47),
      I2 => \recon_buf_reg[3]_3\(47),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(47),
      O => \diff_r0_carry__4_i_9_n_0\
    );
\diff_r0_carry__5\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__4_n_0\,
      CI_TOP => '0',
      CO(7) => \diff_r0_carry__5_n_0\,
      CO(6) => \diff_r0_carry__5_n_1\,
      CO(5) => \diff_r0_carry__5_n_2\,
      CO(4) => \diff_r0_carry__5_n_3\,
      CO(3) => \diff_r0_carry__5_n_4\,
      CO(2) => \diff_r0_carry__5_n_5\,
      CO(1) => \diff_r0_carry__5_n_6\,
      CO(0) => \diff_r0_carry__5_n_7\,
      DI(7 downto 0) => data_head(55 downto 48),
      O(7 downto 0) => diff_r0(55 downto 48),
      S(7) => \diff_r0_carry__5_i_1_n_0\,
      S(6) => \diff_r0_carry__5_i_2_n_0\,
      S(5) => \diff_r0_carry__5_i_3_n_0\,
      S(4) => \diff_r0_carry__5_i_4_n_0\,
      S(3) => \diff_r0_carry__5_i_5_n_0\,
      S(2) => \diff_r0_carry__5_i_6_n_0\,
      S(1) => \diff_r0_carry__5_i_7_n_0\,
      S(0) => \diff_r0_carry__5_i_8_n_0\
    );
\diff_r0_carry__5_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(55),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_9_n_0\,
      O => \diff_r0_carry__5_i_1_n_0\
    );
\diff_r0_carry__5_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(54),
      I1 => \recon_buf_reg[2]_2\(54),
      I2 => \recon_buf_reg[0]_0\(54),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(54),
      O => \diff_r0_carry__5_i_10_n_0\
    );
\diff_r0_carry__5_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(53),
      I1 => \recon_buf_reg[2]_2\(53),
      I2 => \recon_buf_reg[1]_1\(53),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(53),
      O => \diff_r0_carry__5_i_11_n_0\
    );
\diff_r0_carry__5_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(52),
      I1 => \recon_buf_reg[0]_0\(52),
      I2 => \recon_buf_reg[3]_3\(52),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(52),
      O => \diff_r0_carry__5_i_12_n_0\
    );
\diff_r0_carry__5_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(51),
      I1 => \recon_buf_reg[2]_2\(51),
      I2 => \recon_buf_reg[0]_0\(51),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(51),
      O => \diff_r0_carry__5_i_13_n_0\
    );
\diff_r0_carry__5_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(50),
      I1 => \recon_buf_reg[2]_2\(50),
      I2 => \recon_buf_reg[0]_0\(50),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(50),
      O => \diff_r0_carry__5_i_14_n_0\
    );
\diff_r0_carry__5_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(49),
      I1 => \recon_buf_reg[2]_2\(49),
      I2 => \recon_buf_reg[0]_0\(49),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(49),
      O => \diff_r0_carry__5_i_15_n_0\
    );
\diff_r0_carry__5_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(48),
      I1 => \recon_buf_reg[2]_2\(48),
      I2 => \recon_buf_reg[1]_1\(48),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(48),
      O => \diff_r0_carry__5_i_16_n_0\
    );
\diff_r0_carry__5_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(54),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_10_n_0\,
      O => \diff_r0_carry__5_i_2_n_0\
    );
\diff_r0_carry__5_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(53),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_11_n_0\,
      O => \diff_r0_carry__5_i_3_n_0\
    );
\diff_r0_carry__5_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(52),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_12_n_0\,
      O => \diff_r0_carry__5_i_4_n_0\
    );
\diff_r0_carry__5_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(51),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_13_n_0\,
      O => \diff_r0_carry__5_i_5_n_0\
    );
\diff_r0_carry__5_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(50),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_14_n_0\,
      O => \diff_r0_carry__5_i_6_n_0\
    );
\diff_r0_carry__5_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(49),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_15_n_0\,
      O => \diff_r0_carry__5_i_7_n_0\
    );
\diff_r0_carry__5_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(48),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__5_i_16_n_0\,
      O => \diff_r0_carry__5_i_8_n_0\
    );
\diff_r0_carry__5_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(55),
      I1 => \recon_buf_reg[1]_1\(55),
      I2 => \recon_buf_reg[3]_3\(55),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(55),
      O => \diff_r0_carry__5_i_9_n_0\
    );
\diff_r0_carry__6\: unisim.vcomponents.CARRY8
     port map (
      CI => \diff_r0_carry__5_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_diff_r0_carry__6_CO_UNCONNECTED\(7),
      CO(6) => \diff_r0_carry__6_n_1\,
      CO(5) => \diff_r0_carry__6_n_2\,
      CO(4) => \diff_r0_carry__6_n_3\,
      CO(3) => \diff_r0_carry__6_n_4\,
      CO(2) => \diff_r0_carry__6_n_5\,
      CO(1) => \diff_r0_carry__6_n_6\,
      CO(0) => \diff_r0_carry__6_n_7\,
      DI(7) => '0',
      DI(6 downto 0) => data_head(62 downto 56),
      O(7 downto 0) => diff_r0(63 downto 56),
      S(7) => \diff_r0_carry__6_i_1_n_0\,
      S(6) => \diff_r0_carry__6_i_2_n_0\,
      S(5) => \diff_r0_carry__6_i_3_n_0\,
      S(4) => \diff_r0_carry__6_i_4_n_0\,
      S(3) => \diff_r0_carry__6_i_5_n_0\,
      S(2) => \diff_r0_carry__6_i_6_n_0\,
      S(1) => \diff_r0_carry__6_i_7_n_0\,
      S(0) => \diff_r0_carry__6_i_8_n_0\
    );
\diff_r0_carry__6_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => recon_head(63),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_9_n_0\,
      O => \diff_r0_carry__6_i_1_n_0\
    );
\diff_r0_carry__6_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(62),
      I1 => \recon_buf_reg[2]_2\(62),
      I2 => \recon_buf_reg[0]_0\(62),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(62),
      O => \diff_r0_carry__6_i_10_n_0\
    );
\diff_r0_carry__6_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(61),
      I1 => \recon_buf_reg[2]_2\(61),
      I2 => \recon_buf_reg[1]_1\(61),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(61),
      O => \diff_r0_carry__6_i_11_n_0\
    );
\diff_r0_carry__6_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(60),
      I1 => \recon_buf_reg[0]_0\(60),
      I2 => \recon_buf_reg[3]_3\(60),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(60),
      O => \diff_r0_carry__6_i_12_n_0\
    );
\diff_r0_carry__6_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(59),
      I1 => \recon_buf_reg[2]_2\(59),
      I2 => \recon_buf_reg[0]_0\(59),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(59),
      O => \diff_r0_carry__6_i_13_n_0\
    );
\diff_r0_carry__6_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(58),
      I1 => \recon_buf_reg[2]_2\(58),
      I2 => \recon_buf_reg[0]_0\(58),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(58),
      O => \diff_r0_carry__6_i_14_n_0\
    );
\diff_r0_carry__6_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(57),
      I1 => \recon_buf_reg[2]_2\(57),
      I2 => \recon_buf_reg[0]_0\(57),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(57),
      O => \diff_r0_carry__6_i_15_n_0\
    );
\diff_r0_carry__6_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(56),
      I1 => \recon_buf_reg[2]_2\(56),
      I2 => \recon_buf_reg[1]_1\(56),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(56),
      O => \diff_r0_carry__6_i_16_n_0\
    );
\diff_r0_carry__6_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(62),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_10_n_0\,
      O => \diff_r0_carry__6_i_2_n_0\
    );
\diff_r0_carry__6_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(61),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_11_n_0\,
      O => \diff_r0_carry__6_i_3_n_0\
    );
\diff_r0_carry__6_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(60),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_12_n_0\,
      O => \diff_r0_carry__6_i_4_n_0\
    );
\diff_r0_carry__6_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(59),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_13_n_0\,
      O => \diff_r0_carry__6_i_5_n_0\
    );
\diff_r0_carry__6_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(58),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_14_n_0\,
      O => \diff_r0_carry__6_i_6_n_0\
    );
\diff_r0_carry__6_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(57),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_15_n_0\,
      O => \diff_r0_carry__6_i_7_n_0\
    );
\diff_r0_carry__6_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(56),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => \diff_r0_carry__6_i_16_n_0\,
      O => \diff_r0_carry__6_i_8_n_0\
    );
\diff_r0_carry__6_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \data_buf_reg[3]_7\(63),
      I1 => \data_buf_reg[2]_6\(63),
      I2 => \data_buf_reg[1]_5\(63),
      I3 => data_rd_ptr(0),
      I4 => data_rd_ptr(1),
      I5 => \data_buf_reg[0]_4\(63),
      O => \diff_r0_carry__6_i_9_n_0\
    );
diff_r0_carry_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(7),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_9_n_0,
      O => diff_r0_carry_i_1_n_0
    );
diff_r0_carry_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(6),
      I1 => \recon_buf_reg[2]_2\(6),
      I2 => \recon_buf_reg[0]_0\(6),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(6),
      O => diff_r0_carry_i_10_n_0
    );
diff_r0_carry_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(5),
      I1 => \recon_buf_reg[2]_2\(5),
      I2 => \recon_buf_reg[1]_1\(5),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(5),
      O => diff_r0_carry_i_11_n_0
    );
diff_r0_carry_i_12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0055330FFF5533"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(4),
      I1 => \recon_buf_reg[0]_0\(4),
      I2 => \recon_buf_reg[3]_3\(4),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(4),
      O => diff_r0_carry_i_12_n_0
    );
diff_r0_carry_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(3),
      I1 => \recon_buf_reg[2]_2\(3),
      I2 => \recon_buf_reg[0]_0\(3),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(3),
      O => diff_r0_carry_i_13_n_0
    );
diff_r0_carry_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(2),
      I1 => \recon_buf_reg[2]_2\(2),
      I2 => \recon_buf_reg[0]_0\(2),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(2),
      O => diff_r0_carry_i_14_n_0
    );
diff_r0_carry_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5500330F55FF330F"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(1),
      I1 => \recon_buf_reg[2]_2\(1),
      I2 => \recon_buf_reg[0]_0\(1),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[1]_1\(1),
      O => diff_r0_carry_i_15_n_0
    );
diff_r0_carry_i_16: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55330F0055330FFF"
    )
        port map (
      I0 => \recon_buf_reg[3]_3\(0),
      I1 => \recon_buf_reg[2]_2\(0),
      I2 => \recon_buf_reg[1]_1\(0),
      I3 => recon_rd_ptr(0),
      I4 => recon_rd_ptr(1),
      I5 => \recon_buf_reg[0]_0\(0),
      O => diff_r0_carry_i_16_n_0
    );
diff_r0_carry_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(6),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_10_n_0,
      O => diff_r0_carry_i_2_n_0
    );
diff_r0_carry_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(5),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_11_n_0,
      O => diff_r0_carry_i_3_n_0
    );
diff_r0_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(4),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_12_n_0,
      O => diff_r0_carry_i_4_n_0
    );
diff_r0_carry_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(3),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_13_n_0,
      O => diff_r0_carry_i_5_n_0
    );
diff_r0_carry_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(2),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_14_n_0,
      O => diff_r0_carry_i_6_n_0
    );
diff_r0_carry_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(1),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_15_n_0,
      O => diff_r0_carry_i_7_n_0
    );
diff_r0_carry_i_8: unisim.vcomponents.LUT3
    generic map(
      INIT => X"59"
    )
        port map (
      I0 => data_head(0),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => diff_r0_carry_i_16_n_0,
      O => diff_r0_carry_i_8_n_0
    );
diff_r0_carry_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F3355000F3355FF"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(7),
      I1 => \recon_buf_reg[1]_1\(7),
      I2 => \recon_buf_reg[3]_3\(7),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(7),
      O => diff_r0_carry_i_9_n_0
    );
\diff_r[63]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => lorenzo_diff_valid,
      I1 => \diff_r[63]_i_2_n_0\,
      I2 => diff_valid_r,
      O => E(0)
    );
\diff_r[63]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FDFFFDFFFDFF"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => quant_diff_valid,
      I4 => diff_valid_r_reg,
      I5 => quant_code_valid,
      O => \diff_r[63]_i_2_n_0\
    );
\diff_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(0),
      Q => Q(0),
      R => \^rst_n_0\
    );
\diff_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(10),
      Q => Q(10),
      R => \^rst_n_0\
    );
\diff_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(11),
      Q => Q(11),
      R => \^rst_n_0\
    );
\diff_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(12),
      Q => Q(12),
      R => \^rst_n_0\
    );
\diff_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(13),
      Q => Q(13),
      R => \^rst_n_0\
    );
\diff_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(14),
      Q => Q(14),
      R => \^rst_n_0\
    );
\diff_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(15),
      Q => Q(15),
      R => \^rst_n_0\
    );
\diff_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(16),
      Q => Q(16),
      R => \^rst_n_0\
    );
\diff_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(17),
      Q => Q(17),
      R => \^rst_n_0\
    );
\diff_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(18),
      Q => Q(18),
      R => \^rst_n_0\
    );
\diff_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(19),
      Q => Q(19),
      R => \^rst_n_0\
    );
\diff_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(1),
      Q => Q(1),
      R => \^rst_n_0\
    );
\diff_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(20),
      Q => Q(20),
      R => \^rst_n_0\
    );
\diff_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(21),
      Q => Q(21),
      R => \^rst_n_0\
    );
\diff_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(22),
      Q => Q(22),
      R => \^rst_n_0\
    );
\diff_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(23),
      Q => Q(23),
      R => \^rst_n_0\
    );
\diff_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(24),
      Q => Q(24),
      R => \^rst_n_0\
    );
\diff_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(25),
      Q => Q(25),
      R => \^rst_n_0\
    );
\diff_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(26),
      Q => Q(26),
      R => \^rst_n_0\
    );
\diff_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(27),
      Q => Q(27),
      R => \^rst_n_0\
    );
\diff_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(28),
      Q => Q(28),
      R => \^rst_n_0\
    );
\diff_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(29),
      Q => Q(29),
      R => \^rst_n_0\
    );
\diff_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(2),
      Q => Q(2),
      R => \^rst_n_0\
    );
\diff_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(30),
      Q => Q(30),
      R => \^rst_n_0\
    );
\diff_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(31),
      Q => Q(31),
      R => \^rst_n_0\
    );
\diff_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(32),
      Q => Q(32),
      R => \^rst_n_0\
    );
\diff_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(33),
      Q => Q(33),
      R => \^rst_n_0\
    );
\diff_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(34),
      Q => Q(34),
      R => \^rst_n_0\
    );
\diff_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(35),
      Q => Q(35),
      R => \^rst_n_0\
    );
\diff_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(36),
      Q => Q(36),
      R => \^rst_n_0\
    );
\diff_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(37),
      Q => Q(37),
      R => \^rst_n_0\
    );
\diff_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(38),
      Q => Q(38),
      R => \^rst_n_0\
    );
\diff_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(39),
      Q => Q(39),
      R => \^rst_n_0\
    );
\diff_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(3),
      Q => Q(3),
      R => \^rst_n_0\
    );
\diff_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(40),
      Q => Q(40),
      R => \^rst_n_0\
    );
\diff_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(41),
      Q => Q(41),
      R => \^rst_n_0\
    );
\diff_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(42),
      Q => Q(42),
      R => \^rst_n_0\
    );
\diff_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(43),
      Q => Q(43),
      R => \^rst_n_0\
    );
\diff_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(44),
      Q => Q(44),
      R => \^rst_n_0\
    );
\diff_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(45),
      Q => Q(45),
      R => \^rst_n_0\
    );
\diff_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(46),
      Q => Q(46),
      R => \^rst_n_0\
    );
\diff_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(47),
      Q => Q(47),
      R => \^rst_n_0\
    );
\diff_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(48),
      Q => Q(48),
      R => \^rst_n_0\
    );
\diff_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(49),
      Q => Q(49),
      R => \^rst_n_0\
    );
\diff_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(4),
      Q => Q(4),
      R => \^rst_n_0\
    );
\diff_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(50),
      Q => Q(50),
      R => \^rst_n_0\
    );
\diff_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(51),
      Q => Q(51),
      R => \^rst_n_0\
    );
\diff_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(52),
      Q => Q(52),
      R => \^rst_n_0\
    );
\diff_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(53),
      Q => Q(53),
      R => \^rst_n_0\
    );
\diff_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(54),
      Q => Q(54),
      R => \^rst_n_0\
    );
\diff_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(55),
      Q => Q(55),
      R => \^rst_n_0\
    );
\diff_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(56),
      Q => Q(56),
      R => \^rst_n_0\
    );
\diff_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(57),
      Q => Q(57),
      R => \^rst_n_0\
    );
\diff_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(58),
      Q => Q(58),
      R => \^rst_n_0\
    );
\diff_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(59),
      Q => Q(59),
      R => \^rst_n_0\
    );
\diff_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(5),
      Q => Q(5),
      R => \^rst_n_0\
    );
\diff_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(60),
      Q => Q(60),
      R => \^rst_n_0\
    );
\diff_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(61),
      Q => Q(61),
      R => \^rst_n_0\
    );
\diff_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(62),
      Q => Q(62),
      R => \^rst_n_0\
    );
\diff_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(63),
      Q => Q(63),
      R => \^rst_n_0\
    );
\diff_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(6),
      Q => Q(6),
      R => \^rst_n_0\
    );
\diff_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(7),
      Q => Q(7),
      R => \^rst_n_0\
    );
\diff_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(8),
      Q => Q(8),
      R => \^rst_n_0\
    );
\diff_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => diff_r0(9),
      Q => Q(9),
      R => \^rst_n_0\
    );
diff_valid_r_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => lorenzo_diff_valid,
      I1 => \diff_r[63]_i_2_n_0\,
      I2 => diff_valid_r,
      O => o_valid_r_reg_0
    );
\first_buf_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf6_out,
      D => s_axis_tdata(64),
      Q => \first_buf_reg_n_0_[0]\,
      R => \^rst_n_0\
    );
\first_buf_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf4_out,
      D => s_axis_tdata(64),
      Q => \first_buf_reg_n_0_[1]\,
      R => \^rst_n_0\
    );
\first_buf_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf2_out,
      D => s_axis_tdata(64),
      Q => \first_buf_reg_n_0_[2]\,
      R => \^rst_n_0\
    );
\first_buf_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => first_buf,
      D => s_axis_tdata(64),
      Q => \first_buf_reg_n_0_[3]\,
      R => \^rst_n_0\
    );
o_valid_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BAAA"
    )
        port map (
      I0 => p_0_in(0),
      I1 => \diff_r[63]_i_2_n_0\,
      I2 => diff_valid_r,
      I3 => lorenzo_diff_valid,
      O => o_valid_r_i_1_n_0
    );
o_valid_r_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => o_valid_r_i_1_n_0,
      Q => lorenzo_diff_valid,
      R => \^rst_n_0\
    );
\pred_r[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(0),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(0),
      I4 => \recon_buf_reg[2]_2\(0),
      I5 => \recon_buf_reg[3]_3\(0),
      O => recon_head(0)
    );
\pred_r[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(10),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(10),
      I4 => \recon_buf_reg[2]_2\(10),
      I5 => \recon_buf_reg[3]_3\(10),
      O => recon_head(10)
    );
\pred_r[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(11),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(11),
      I4 => \recon_buf_reg[2]_2\(11),
      I5 => \recon_buf_reg[3]_3\(11),
      O => recon_head(11)
    );
\pred_r[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(12),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(12),
      I4 => \recon_buf_reg[0]_0\(12),
      I5 => \recon_buf_reg[2]_2\(12),
      O => recon_head(12)
    );
\pred_r[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(13),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(13),
      I4 => \recon_buf_reg[2]_2\(13),
      I5 => \recon_buf_reg[3]_3\(13),
      O => recon_head(13)
    );
\pred_r[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(14),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(14),
      I4 => \recon_buf_reg[2]_2\(14),
      I5 => \recon_buf_reg[3]_3\(14),
      O => recon_head(14)
    );
\pred_r[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(15),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(15),
      I4 => \recon_buf_reg[1]_1\(15),
      I5 => \recon_buf_reg[2]_2\(15),
      O => recon_head(15)
    );
\pred_r[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(16),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(16),
      I4 => \recon_buf_reg[2]_2\(16),
      I5 => \recon_buf_reg[3]_3\(16),
      O => recon_head(16)
    );
\pred_r[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(17),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(17),
      I4 => \recon_buf_reg[2]_2\(17),
      I5 => \recon_buf_reg[3]_3\(17),
      O => recon_head(17)
    );
\pred_r[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(18),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(18),
      I4 => \recon_buf_reg[2]_2\(18),
      I5 => \recon_buf_reg[3]_3\(18),
      O => recon_head(18)
    );
\pred_r[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(19),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(19),
      I4 => \recon_buf_reg[2]_2\(19),
      I5 => \recon_buf_reg[3]_3\(19),
      O => recon_head(19)
    );
\pred_r[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(1),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(1),
      I4 => \recon_buf_reg[2]_2\(1),
      I5 => \recon_buf_reg[3]_3\(1),
      O => recon_head(1)
    );
\pred_r[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(20),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(20),
      I4 => \recon_buf_reg[0]_0\(20),
      I5 => \recon_buf_reg[2]_2\(20),
      O => recon_head(20)
    );
\pred_r[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(21),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(21),
      I4 => \recon_buf_reg[2]_2\(21),
      I5 => \recon_buf_reg[3]_3\(21),
      O => recon_head(21)
    );
\pred_r[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(22),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(22),
      I4 => \recon_buf_reg[2]_2\(22),
      I5 => \recon_buf_reg[3]_3\(22),
      O => recon_head(22)
    );
\pred_r[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(23),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(23),
      I4 => \recon_buf_reg[1]_1\(23),
      I5 => \recon_buf_reg[2]_2\(23),
      O => recon_head(23)
    );
\pred_r[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(24),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(24),
      I4 => \recon_buf_reg[2]_2\(24),
      I5 => \recon_buf_reg[3]_3\(24),
      O => recon_head(24)
    );
\pred_r[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(25),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(25),
      I4 => \recon_buf_reg[2]_2\(25),
      I5 => \recon_buf_reg[3]_3\(25),
      O => recon_head(25)
    );
\pred_r[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(26),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(26),
      I4 => \recon_buf_reg[2]_2\(26),
      I5 => \recon_buf_reg[3]_3\(26),
      O => recon_head(26)
    );
\pred_r[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(27),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(27),
      I4 => \recon_buf_reg[2]_2\(27),
      I5 => \recon_buf_reg[3]_3\(27),
      O => recon_head(27)
    );
\pred_r[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(28),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(28),
      I4 => \recon_buf_reg[0]_0\(28),
      I5 => \recon_buf_reg[2]_2\(28),
      O => recon_head(28)
    );
\pred_r[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(29),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(29),
      I4 => \recon_buf_reg[2]_2\(29),
      I5 => \recon_buf_reg[3]_3\(29),
      O => recon_head(29)
    );
\pred_r[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(2),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(2),
      I4 => \recon_buf_reg[2]_2\(2),
      I5 => \recon_buf_reg[3]_3\(2),
      O => recon_head(2)
    );
\pred_r[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(30),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(30),
      I4 => \recon_buf_reg[2]_2\(30),
      I5 => \recon_buf_reg[3]_3\(30),
      O => recon_head(30)
    );
\pred_r[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(31),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(31),
      I4 => \recon_buf_reg[1]_1\(31),
      I5 => \recon_buf_reg[2]_2\(31),
      O => recon_head(31)
    );
\pred_r[32]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(32),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(32),
      I4 => \recon_buf_reg[2]_2\(32),
      I5 => \recon_buf_reg[3]_3\(32),
      O => recon_head(32)
    );
\pred_r[33]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(33),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(33),
      I4 => \recon_buf_reg[2]_2\(33),
      I5 => \recon_buf_reg[3]_3\(33),
      O => recon_head(33)
    );
\pred_r[34]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(34),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(34),
      I4 => \recon_buf_reg[2]_2\(34),
      I5 => \recon_buf_reg[3]_3\(34),
      O => recon_head(34)
    );
\pred_r[35]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(35),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(35),
      I4 => \recon_buf_reg[2]_2\(35),
      I5 => \recon_buf_reg[3]_3\(35),
      O => recon_head(35)
    );
\pred_r[36]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(36),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(36),
      I4 => \recon_buf_reg[0]_0\(36),
      I5 => \recon_buf_reg[2]_2\(36),
      O => recon_head(36)
    );
\pred_r[37]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(37),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(37),
      I4 => \recon_buf_reg[2]_2\(37),
      I5 => \recon_buf_reg[3]_3\(37),
      O => recon_head(37)
    );
\pred_r[38]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(38),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(38),
      I4 => \recon_buf_reg[2]_2\(38),
      I5 => \recon_buf_reg[3]_3\(38),
      O => recon_head(38)
    );
\pred_r[39]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(39),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(39),
      I4 => \recon_buf_reg[1]_1\(39),
      I5 => \recon_buf_reg[2]_2\(39),
      O => recon_head(39)
    );
\pred_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(3),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(3),
      I4 => \recon_buf_reg[2]_2\(3),
      I5 => \recon_buf_reg[3]_3\(3),
      O => recon_head(3)
    );
\pred_r[40]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(40),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(40),
      I4 => \recon_buf_reg[2]_2\(40),
      I5 => \recon_buf_reg[3]_3\(40),
      O => recon_head(40)
    );
\pred_r[41]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(41),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(41),
      I4 => \recon_buf_reg[2]_2\(41),
      I5 => \recon_buf_reg[3]_3\(41),
      O => recon_head(41)
    );
\pred_r[42]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(42),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(42),
      I4 => \recon_buf_reg[2]_2\(42),
      I5 => \recon_buf_reg[3]_3\(42),
      O => recon_head(42)
    );
\pred_r[43]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(43),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(43),
      I4 => \recon_buf_reg[2]_2\(43),
      I5 => \recon_buf_reg[3]_3\(43),
      O => recon_head(43)
    );
\pred_r[44]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(44),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(44),
      I4 => \recon_buf_reg[0]_0\(44),
      I5 => \recon_buf_reg[2]_2\(44),
      O => recon_head(44)
    );
\pred_r[45]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(45),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(45),
      I4 => \recon_buf_reg[2]_2\(45),
      I5 => \recon_buf_reg[3]_3\(45),
      O => recon_head(45)
    );
\pred_r[46]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(46),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(46),
      I4 => \recon_buf_reg[2]_2\(46),
      I5 => \recon_buf_reg[3]_3\(46),
      O => recon_head(46)
    );
\pred_r[47]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(47),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(47),
      I4 => \recon_buf_reg[1]_1\(47),
      I5 => \recon_buf_reg[2]_2\(47),
      O => recon_head(47)
    );
\pred_r[48]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(48),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(48),
      I4 => \recon_buf_reg[2]_2\(48),
      I5 => \recon_buf_reg[3]_3\(48),
      O => recon_head(48)
    );
\pred_r[49]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(49),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(49),
      I4 => \recon_buf_reg[2]_2\(49),
      I5 => \recon_buf_reg[3]_3\(49),
      O => recon_head(49)
    );
\pred_r[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(4),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(4),
      I4 => \recon_buf_reg[0]_0\(4),
      I5 => \recon_buf_reg[2]_2\(4),
      O => recon_head(4)
    );
\pred_r[50]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(50),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(50),
      I4 => \recon_buf_reg[2]_2\(50),
      I5 => \recon_buf_reg[3]_3\(50),
      O => recon_head(50)
    );
\pred_r[51]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(51),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(51),
      I4 => \recon_buf_reg[2]_2\(51),
      I5 => \recon_buf_reg[3]_3\(51),
      O => recon_head(51)
    );
\pred_r[52]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(52),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(52),
      I4 => \recon_buf_reg[0]_0\(52),
      I5 => \recon_buf_reg[2]_2\(52),
      O => recon_head(52)
    );
\pred_r[53]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(53),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(53),
      I4 => \recon_buf_reg[2]_2\(53),
      I5 => \recon_buf_reg[3]_3\(53),
      O => recon_head(53)
    );
\pred_r[54]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(54),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(54),
      I4 => \recon_buf_reg[2]_2\(54),
      I5 => \recon_buf_reg[3]_3\(54),
      O => recon_head(54)
    );
\pred_r[55]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(55),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(55),
      I4 => \recon_buf_reg[1]_1\(55),
      I5 => \recon_buf_reg[2]_2\(55),
      O => recon_head(55)
    );
\pred_r[56]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(56),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(56),
      I4 => \recon_buf_reg[2]_2\(56),
      I5 => \recon_buf_reg[3]_3\(56),
      O => recon_head(56)
    );
\pred_r[57]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(57),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(57),
      I4 => \recon_buf_reg[2]_2\(57),
      I5 => \recon_buf_reg[3]_3\(57),
      O => recon_head(57)
    );
\pred_r[58]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(58),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(58),
      I4 => \recon_buf_reg[2]_2\(58),
      I5 => \recon_buf_reg[3]_3\(58),
      O => recon_head(58)
    );
\pred_r[59]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(59),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(59),
      I4 => \recon_buf_reg[2]_2\(59),
      I5 => \recon_buf_reg[3]_3\(59),
      O => recon_head(59)
    );
\pred_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(5),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(5),
      I4 => \recon_buf_reg[2]_2\(5),
      I5 => \recon_buf_reg[3]_3\(5),
      O => recon_head(5)
    );
\pred_r[60]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB3BF838CB0BC808"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(60),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(60),
      I4 => \recon_buf_reg[0]_0\(60),
      I5 => \recon_buf_reg[2]_2\(60),
      O => recon_head(60)
    );
\pred_r[61]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(61),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(61),
      I4 => \recon_buf_reg[2]_2\(61),
      I5 => \recon_buf_reg[3]_3\(61),
      O => recon_head(61)
    );
\pred_r[62]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(62),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(62),
      I4 => \recon_buf_reg[2]_2\(62),
      I5 => \recon_buf_reg[3]_3\(62),
      O => recon_head(62)
    );
\pred_r[63]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \data_rd_ptr[1]_i_4_n_0\,
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      I2 => rst_n,
      O => \pred_r[63]_i_1_n_0\
    );
\pred_r[63]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0CCAAFFF0CCAA00"
    )
        port map (
      I0 => \recon_buf_reg[2]_2\(63),
      I1 => \recon_buf_reg[1]_1\(63),
      I2 => \recon_buf_reg[3]_3\(63),
      I3 => recon_rd_ptr(1),
      I4 => recon_rd_ptr(0),
      I5 => \recon_buf_reg[0]_0\(63),
      O => recon_head(63)
    );
\pred_r[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(6),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(6),
      I4 => \recon_buf_reg[2]_2\(6),
      I5 => \recon_buf_reg[3]_3\(6),
      O => recon_head(6)
    );
\pred_r[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE3EF232CE0EC202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(7),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[3]_3\(7),
      I4 => \recon_buf_reg[1]_1\(7),
      I5 => \recon_buf_reg[2]_2\(7),
      O => recon_head(7)
    );
\pred_r[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FECEF2C23E0E3202"
    )
        port map (
      I0 => \recon_buf_reg[0]_0\(8),
      I1 => recon_rd_ptr(1),
      I2 => recon_rd_ptr(0),
      I3 => \recon_buf_reg[1]_1\(8),
      I4 => \recon_buf_reg[2]_2\(8),
      I5 => \recon_buf_reg[3]_3\(8),
      O => recon_head(8)
    );
\pred_r[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBF8CBC83B380B08"
    )
        port map (
      I0 => \recon_buf_reg[1]_1\(9),
      I1 => recon_rd_ptr(0),
      I2 => recon_rd_ptr(1),
      I3 => \recon_buf_reg[0]_0\(9),
      I4 => \recon_buf_reg[2]_2\(9),
      I5 => \recon_buf_reg[3]_3\(9),
      O => recon_head(9)
    );
\pred_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(0),
      Q => \pred_r_reg[63]_0\(0),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(10),
      Q => \pred_r_reg[63]_0\(10),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(11),
      Q => \pred_r_reg[63]_0\(11),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(12),
      Q => \pred_r_reg[63]_0\(12),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(13),
      Q => \pred_r_reg[63]_0\(13),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(14),
      Q => \pred_r_reg[63]_0\(14),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(15),
      Q => \pred_r_reg[63]_0\(15),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(16),
      Q => \pred_r_reg[63]_0\(16),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(17),
      Q => \pred_r_reg[63]_0\(17),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(18),
      Q => \pred_r_reg[63]_0\(18),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(19),
      Q => \pred_r_reg[63]_0\(19),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(1),
      Q => \pred_r_reg[63]_0\(1),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(20),
      Q => \pred_r_reg[63]_0\(20),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(21),
      Q => \pred_r_reg[63]_0\(21),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(22),
      Q => \pred_r_reg[63]_0\(22),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(23),
      Q => \pred_r_reg[63]_0\(23),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(24),
      Q => \pred_r_reg[63]_0\(24),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(25),
      Q => \pred_r_reg[63]_0\(25),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(26),
      Q => \pred_r_reg[63]_0\(26),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(27),
      Q => \pred_r_reg[63]_0\(27),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(28),
      Q => \pred_r_reg[63]_0\(28),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(29),
      Q => \pred_r_reg[63]_0\(29),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(2),
      Q => \pred_r_reg[63]_0\(2),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(30),
      Q => \pred_r_reg[63]_0\(30),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(31),
      Q => \pred_r_reg[63]_0\(31),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(32),
      Q => \pred_r_reg[63]_0\(32),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(33),
      Q => \pred_r_reg[63]_0\(33),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(34),
      Q => \pred_r_reg[63]_0\(34),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(35),
      Q => \pred_r_reg[63]_0\(35),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(36),
      Q => \pred_r_reg[63]_0\(36),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(37),
      Q => \pred_r_reg[63]_0\(37),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(38),
      Q => \pred_r_reg[63]_0\(38),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(39),
      Q => \pred_r_reg[63]_0\(39),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(3),
      Q => \pred_r_reg[63]_0\(3),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(40),
      Q => \pred_r_reg[63]_0\(40),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(41),
      Q => \pred_r_reg[63]_0\(41),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(42),
      Q => \pred_r_reg[63]_0\(42),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(43),
      Q => \pred_r_reg[63]_0\(43),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(44),
      Q => \pred_r_reg[63]_0\(44),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(45),
      Q => \pred_r_reg[63]_0\(45),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(46),
      Q => \pred_r_reg[63]_0\(46),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(47),
      Q => \pred_r_reg[63]_0\(47),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(48),
      Q => \pred_r_reg[63]_0\(48),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(49),
      Q => \pred_r_reg[63]_0\(49),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(4),
      Q => \pred_r_reg[63]_0\(4),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(50),
      Q => \pred_r_reg[63]_0\(50),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(51),
      Q => \pred_r_reg[63]_0\(51),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(52),
      Q => \pred_r_reg[63]_0\(52),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(53),
      Q => \pred_r_reg[63]_0\(53),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(54),
      Q => \pred_r_reg[63]_0\(54),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(55),
      Q => \pred_r_reg[63]_0\(55),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(56),
      Q => \pred_r_reg[63]_0\(56),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(57),
      Q => \pred_r_reg[63]_0\(57),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(58),
      Q => \pred_r_reg[63]_0\(58),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(59),
      Q => \pred_r_reg[63]_0\(59),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(5),
      Q => \pred_r_reg[63]_0\(5),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(60),
      Q => \pred_r_reg[63]_0\(60),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(61),
      Q => \pred_r_reg[63]_0\(61),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(62),
      Q => \pred_r_reg[63]_0\(62),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(63),
      Q => \pred_r_reg[63]_0\(63),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(6),
      Q => \pred_r_reg[63]_0\(6),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(7),
      Q => \pred_r_reg[63]_0\(7),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(8),
      Q => \pred_r_reg[63]_0\(8),
      R => \pred_r[63]_i_1_n_0\
    );
\pred_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in(0),
      D => recon_head(9),
      Q => \pred_r_reg[63]_0\(9),
      R => \pred_r[63]_i_1_n_0\
    );
quant_valid_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAAAAA"
    )
        port map (
      I0 => quant_valid_r_reg(0),
      I1 => recon_buf_count(1),
      I2 => recon_buf_count(0),
      I3 => recon_buf_count(2),
      I4 => quant_diff_valid,
      O => \recon_buf_count_reg[1]_0\
    );
\recon_buf[0][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000000FD00"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => quant_diff_valid,
      I4 => recon_wr_ptr(1),
      I5 => recon_wr_ptr(0),
      O => \recon_buf[0][63]_i_1_n_0\
    );
\recon_buf[1][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440444400000000"
    )
        port map (
      I0 => recon_wr_ptr(1),
      I1 => quant_diff_valid,
      I2 => recon_buf_count(1),
      I3 => recon_buf_count(0),
      I4 => recon_buf_count(2),
      I5 => recon_wr_ptr(0),
      O => \recon_buf[1][63]_i_1_n_0\
    );
\recon_buf[2][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FD000000"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => quant_diff_valid,
      I4 => recon_wr_ptr(1),
      I5 => recon_wr_ptr(0),
      O => \recon_buf[2][63]_i_1_n_0\
    );
\recon_buf[3][63]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880888800000000"
    )
        port map (
      I0 => recon_wr_ptr(1),
      I1 => quant_diff_valid,
      I2 => recon_buf_count(1),
      I3 => recon_buf_count(0),
      I4 => recon_buf_count(2),
      I5 => recon_wr_ptr(0),
      O => recon_buf
    );
\recon_buf_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_buf_count(0),
      O => \recon_buf_count[0]_i_1_n_0\
    );
\recon_buf_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3CCB"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => quant_diff_valid,
      I2 => recon_buf_count(0),
      I3 => recon_buf_count(1),
      O => \recon_buf_count[1]_i_1_n_0\
    );
\recon_buf_count[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"02FFFD00FD00FD00"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => quant_diff_valid,
      I4 => \data_rd_ptr[1]_i_3_n_0\,
      I5 => p_0_in(0),
      O => \recon_buf_count[2]_i_1_n_0\
    );
\recon_buf_count[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"68A9"
    )
        port map (
      I0 => recon_buf_count(2),
      I1 => recon_buf_count(0),
      I2 => recon_buf_count(1),
      I3 => quant_diff_valid,
      O => \recon_buf_count[2]_i_2_n_0\
    );
\recon_buf_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf_count[2]_i_1_n_0\,
      D => \recon_buf_count[0]_i_1_n_0\,
      Q => recon_buf_count(0),
      R => \^rst_n_0\
    );
\recon_buf_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf_count[2]_i_1_n_0\,
      D => \recon_buf_count[1]_i_1_n_0\,
      Q => recon_buf_count(1),
      R => \^rst_n_0\
    );
\recon_buf_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf_count[2]_i_1_n_0\,
      D => \recon_buf_count[2]_i_2_n_0\,
      Q => recon_buf_count(2),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(0),
      Q => \recon_buf_reg[0]_0\(0),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(10),
      Q => \recon_buf_reg[0]_0\(10),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(11),
      Q => \recon_buf_reg[0]_0\(11),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(12),
      Q => \recon_buf_reg[0]_0\(12),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(13),
      Q => \recon_buf_reg[0]_0\(13),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(14),
      Q => \recon_buf_reg[0]_0\(14),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(15),
      Q => \recon_buf_reg[0]_0\(15),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(16),
      Q => \recon_buf_reg[0]_0\(16),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(17),
      Q => \recon_buf_reg[0]_0\(17),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(18),
      Q => \recon_buf_reg[0]_0\(18),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(19),
      Q => \recon_buf_reg[0]_0\(19),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(1),
      Q => \recon_buf_reg[0]_0\(1),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(20),
      Q => \recon_buf_reg[0]_0\(20),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(21),
      Q => \recon_buf_reg[0]_0\(21),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(22),
      Q => \recon_buf_reg[0]_0\(22),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(23),
      Q => \recon_buf_reg[0]_0\(23),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(24),
      Q => \recon_buf_reg[0]_0\(24),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(25),
      Q => \recon_buf_reg[0]_0\(25),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(26),
      Q => \recon_buf_reg[0]_0\(26),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(27),
      Q => \recon_buf_reg[0]_0\(27),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(28),
      Q => \recon_buf_reg[0]_0\(28),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(29),
      Q => \recon_buf_reg[0]_0\(29),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(2),
      Q => \recon_buf_reg[0]_0\(2),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(30),
      Q => \recon_buf_reg[0]_0\(30),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(31),
      Q => \recon_buf_reg[0]_0\(31),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(32),
      Q => \recon_buf_reg[0]_0\(32),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(33),
      Q => \recon_buf_reg[0]_0\(33),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(34),
      Q => \recon_buf_reg[0]_0\(34),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(35),
      Q => \recon_buf_reg[0]_0\(35),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(36),
      Q => \recon_buf_reg[0]_0\(36),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(37),
      Q => \recon_buf_reg[0]_0\(37),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(38),
      Q => \recon_buf_reg[0]_0\(38),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(39),
      Q => \recon_buf_reg[0]_0\(39),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(3),
      Q => \recon_buf_reg[0]_0\(3),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(40),
      Q => \recon_buf_reg[0]_0\(40),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(41),
      Q => \recon_buf_reg[0]_0\(41),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(42),
      Q => \recon_buf_reg[0]_0\(42),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(43),
      Q => \recon_buf_reg[0]_0\(43),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(44),
      Q => \recon_buf_reg[0]_0\(44),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(45),
      Q => \recon_buf_reg[0]_0\(45),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(46),
      Q => \recon_buf_reg[0]_0\(46),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(47),
      Q => \recon_buf_reg[0]_0\(47),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(48),
      Q => \recon_buf_reg[0]_0\(48),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(49),
      Q => \recon_buf_reg[0]_0\(49),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(4),
      Q => \recon_buf_reg[0]_0\(4),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(50),
      Q => \recon_buf_reg[0]_0\(50),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(51),
      Q => \recon_buf_reg[0]_0\(51),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(52),
      Q => \recon_buf_reg[0]_0\(52),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(53),
      Q => \recon_buf_reg[0]_0\(53),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(54),
      Q => \recon_buf_reg[0]_0\(54),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(55),
      Q => \recon_buf_reg[0]_0\(55),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(56),
      Q => \recon_buf_reg[0]_0\(56),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(57),
      Q => \recon_buf_reg[0]_0\(57),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(58),
      Q => \recon_buf_reg[0]_0\(58),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(59),
      Q => \recon_buf_reg[0]_0\(59),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(5),
      Q => \recon_buf_reg[0]_0\(5),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(60),
      Q => \recon_buf_reg[0]_0\(60),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(61),
      Q => \recon_buf_reg[0]_0\(61),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(62),
      Q => \recon_buf_reg[0]_0\(62),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(63),
      Q => \recon_buf_reg[0]_0\(63),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(6),
      Q => \recon_buf_reg[0]_0\(6),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(7),
      Q => \recon_buf_reg[0]_0\(7),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(8),
      Q => \recon_buf_reg[0]_0\(8),
      R => \^rst_n_0\
    );
\recon_buf_reg[0][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[0][63]_i_1_n_0\,
      D => D(9),
      Q => \recon_buf_reg[0]_0\(9),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(0),
      Q => \recon_buf_reg[1]_1\(0),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(10),
      Q => \recon_buf_reg[1]_1\(10),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(11),
      Q => \recon_buf_reg[1]_1\(11),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(12),
      Q => \recon_buf_reg[1]_1\(12),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(13),
      Q => \recon_buf_reg[1]_1\(13),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(14),
      Q => \recon_buf_reg[1]_1\(14),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(15),
      Q => \recon_buf_reg[1]_1\(15),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(16),
      Q => \recon_buf_reg[1]_1\(16),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(17),
      Q => \recon_buf_reg[1]_1\(17),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(18),
      Q => \recon_buf_reg[1]_1\(18),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(19),
      Q => \recon_buf_reg[1]_1\(19),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(1),
      Q => \recon_buf_reg[1]_1\(1),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(20),
      Q => \recon_buf_reg[1]_1\(20),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(21),
      Q => \recon_buf_reg[1]_1\(21),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(22),
      Q => \recon_buf_reg[1]_1\(22),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(23),
      Q => \recon_buf_reg[1]_1\(23),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(24),
      Q => \recon_buf_reg[1]_1\(24),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(25),
      Q => \recon_buf_reg[1]_1\(25),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(26),
      Q => \recon_buf_reg[1]_1\(26),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(27),
      Q => \recon_buf_reg[1]_1\(27),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(28),
      Q => \recon_buf_reg[1]_1\(28),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(29),
      Q => \recon_buf_reg[1]_1\(29),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(2),
      Q => \recon_buf_reg[1]_1\(2),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(30),
      Q => \recon_buf_reg[1]_1\(30),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(31),
      Q => \recon_buf_reg[1]_1\(31),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(32),
      Q => \recon_buf_reg[1]_1\(32),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(33),
      Q => \recon_buf_reg[1]_1\(33),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(34),
      Q => \recon_buf_reg[1]_1\(34),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(35),
      Q => \recon_buf_reg[1]_1\(35),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(36),
      Q => \recon_buf_reg[1]_1\(36),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(37),
      Q => \recon_buf_reg[1]_1\(37),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(38),
      Q => \recon_buf_reg[1]_1\(38),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(39),
      Q => \recon_buf_reg[1]_1\(39),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(3),
      Q => \recon_buf_reg[1]_1\(3),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(40),
      Q => \recon_buf_reg[1]_1\(40),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(41),
      Q => \recon_buf_reg[1]_1\(41),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(42),
      Q => \recon_buf_reg[1]_1\(42),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(43),
      Q => \recon_buf_reg[1]_1\(43),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(44),
      Q => \recon_buf_reg[1]_1\(44),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(45),
      Q => \recon_buf_reg[1]_1\(45),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(46),
      Q => \recon_buf_reg[1]_1\(46),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(47),
      Q => \recon_buf_reg[1]_1\(47),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(48),
      Q => \recon_buf_reg[1]_1\(48),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(49),
      Q => \recon_buf_reg[1]_1\(49),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(4),
      Q => \recon_buf_reg[1]_1\(4),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(50),
      Q => \recon_buf_reg[1]_1\(50),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(51),
      Q => \recon_buf_reg[1]_1\(51),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(52),
      Q => \recon_buf_reg[1]_1\(52),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(53),
      Q => \recon_buf_reg[1]_1\(53),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(54),
      Q => \recon_buf_reg[1]_1\(54),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(55),
      Q => \recon_buf_reg[1]_1\(55),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(56),
      Q => \recon_buf_reg[1]_1\(56),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(57),
      Q => \recon_buf_reg[1]_1\(57),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(58),
      Q => \recon_buf_reg[1]_1\(58),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(59),
      Q => \recon_buf_reg[1]_1\(59),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(5),
      Q => \recon_buf_reg[1]_1\(5),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(60),
      Q => \recon_buf_reg[1]_1\(60),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(61),
      Q => \recon_buf_reg[1]_1\(61),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(62),
      Q => \recon_buf_reg[1]_1\(62),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(63),
      Q => \recon_buf_reg[1]_1\(63),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(6),
      Q => \recon_buf_reg[1]_1\(6),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(7),
      Q => \recon_buf_reg[1]_1\(7),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(8),
      Q => \recon_buf_reg[1]_1\(8),
      R => \^rst_n_0\
    );
\recon_buf_reg[1][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[1][63]_i_1_n_0\,
      D => D(9),
      Q => \recon_buf_reg[1]_1\(9),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(0),
      Q => \recon_buf_reg[2]_2\(0),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(10),
      Q => \recon_buf_reg[2]_2\(10),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(11),
      Q => \recon_buf_reg[2]_2\(11),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(12),
      Q => \recon_buf_reg[2]_2\(12),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(13),
      Q => \recon_buf_reg[2]_2\(13),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(14),
      Q => \recon_buf_reg[2]_2\(14),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(15),
      Q => \recon_buf_reg[2]_2\(15),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(16),
      Q => \recon_buf_reg[2]_2\(16),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(17),
      Q => \recon_buf_reg[2]_2\(17),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(18),
      Q => \recon_buf_reg[2]_2\(18),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(19),
      Q => \recon_buf_reg[2]_2\(19),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(1),
      Q => \recon_buf_reg[2]_2\(1),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(20),
      Q => \recon_buf_reg[2]_2\(20),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(21),
      Q => \recon_buf_reg[2]_2\(21),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(22),
      Q => \recon_buf_reg[2]_2\(22),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(23),
      Q => \recon_buf_reg[2]_2\(23),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(24),
      Q => \recon_buf_reg[2]_2\(24),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(25),
      Q => \recon_buf_reg[2]_2\(25),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(26),
      Q => \recon_buf_reg[2]_2\(26),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(27),
      Q => \recon_buf_reg[2]_2\(27),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(28),
      Q => \recon_buf_reg[2]_2\(28),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(29),
      Q => \recon_buf_reg[2]_2\(29),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(2),
      Q => \recon_buf_reg[2]_2\(2),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(30),
      Q => \recon_buf_reg[2]_2\(30),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(31),
      Q => \recon_buf_reg[2]_2\(31),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(32),
      Q => \recon_buf_reg[2]_2\(32),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(33),
      Q => \recon_buf_reg[2]_2\(33),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(34),
      Q => \recon_buf_reg[2]_2\(34),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(35),
      Q => \recon_buf_reg[2]_2\(35),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(36),
      Q => \recon_buf_reg[2]_2\(36),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(37),
      Q => \recon_buf_reg[2]_2\(37),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(38),
      Q => \recon_buf_reg[2]_2\(38),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(39),
      Q => \recon_buf_reg[2]_2\(39),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(3),
      Q => \recon_buf_reg[2]_2\(3),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(40),
      Q => \recon_buf_reg[2]_2\(40),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(41),
      Q => \recon_buf_reg[2]_2\(41),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(42),
      Q => \recon_buf_reg[2]_2\(42),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(43),
      Q => \recon_buf_reg[2]_2\(43),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(44),
      Q => \recon_buf_reg[2]_2\(44),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(45),
      Q => \recon_buf_reg[2]_2\(45),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(46),
      Q => \recon_buf_reg[2]_2\(46),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(47),
      Q => \recon_buf_reg[2]_2\(47),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(48),
      Q => \recon_buf_reg[2]_2\(48),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(49),
      Q => \recon_buf_reg[2]_2\(49),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(4),
      Q => \recon_buf_reg[2]_2\(4),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(50),
      Q => \recon_buf_reg[2]_2\(50),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(51),
      Q => \recon_buf_reg[2]_2\(51),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(52),
      Q => \recon_buf_reg[2]_2\(52),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(53),
      Q => \recon_buf_reg[2]_2\(53),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(54),
      Q => \recon_buf_reg[2]_2\(54),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(55),
      Q => \recon_buf_reg[2]_2\(55),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(56),
      Q => \recon_buf_reg[2]_2\(56),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(57),
      Q => \recon_buf_reg[2]_2\(57),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(58),
      Q => \recon_buf_reg[2]_2\(58),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(59),
      Q => \recon_buf_reg[2]_2\(59),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(5),
      Q => \recon_buf_reg[2]_2\(5),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(60),
      Q => \recon_buf_reg[2]_2\(60),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(61),
      Q => \recon_buf_reg[2]_2\(61),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(62),
      Q => \recon_buf_reg[2]_2\(62),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(63),
      Q => \recon_buf_reg[2]_2\(63),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(6),
      Q => \recon_buf_reg[2]_2\(6),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(7),
      Q => \recon_buf_reg[2]_2\(7),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(8),
      Q => \recon_buf_reg[2]_2\(8),
      R => \^rst_n_0\
    );
\recon_buf_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_buf[2][63]_i_1_n_0\,
      D => D(9),
      Q => \recon_buf_reg[2]_2\(9),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(0),
      Q => \recon_buf_reg[3]_3\(0),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(10),
      Q => \recon_buf_reg[3]_3\(10),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(11),
      Q => \recon_buf_reg[3]_3\(11),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(12),
      Q => \recon_buf_reg[3]_3\(12),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(13),
      Q => \recon_buf_reg[3]_3\(13),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(14),
      Q => \recon_buf_reg[3]_3\(14),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(15),
      Q => \recon_buf_reg[3]_3\(15),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(16),
      Q => \recon_buf_reg[3]_3\(16),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(17),
      Q => \recon_buf_reg[3]_3\(17),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(18),
      Q => \recon_buf_reg[3]_3\(18),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(19),
      Q => \recon_buf_reg[3]_3\(19),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(1),
      Q => \recon_buf_reg[3]_3\(1),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(20),
      Q => \recon_buf_reg[3]_3\(20),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(21),
      Q => \recon_buf_reg[3]_3\(21),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(22),
      Q => \recon_buf_reg[3]_3\(22),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(23),
      Q => \recon_buf_reg[3]_3\(23),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(24),
      Q => \recon_buf_reg[3]_3\(24),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(25),
      Q => \recon_buf_reg[3]_3\(25),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(26),
      Q => \recon_buf_reg[3]_3\(26),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(27),
      Q => \recon_buf_reg[3]_3\(27),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(28),
      Q => \recon_buf_reg[3]_3\(28),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(29),
      Q => \recon_buf_reg[3]_3\(29),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(2),
      Q => \recon_buf_reg[3]_3\(2),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(30),
      Q => \recon_buf_reg[3]_3\(30),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(31),
      Q => \recon_buf_reg[3]_3\(31),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(32),
      Q => \recon_buf_reg[3]_3\(32),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(33),
      Q => \recon_buf_reg[3]_3\(33),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(34),
      Q => \recon_buf_reg[3]_3\(34),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(35),
      Q => \recon_buf_reg[3]_3\(35),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(36),
      Q => \recon_buf_reg[3]_3\(36),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(37),
      Q => \recon_buf_reg[3]_3\(37),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(38),
      Q => \recon_buf_reg[3]_3\(38),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(39),
      Q => \recon_buf_reg[3]_3\(39),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(3),
      Q => \recon_buf_reg[3]_3\(3),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(40),
      Q => \recon_buf_reg[3]_3\(40),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(41),
      Q => \recon_buf_reg[3]_3\(41),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(42),
      Q => \recon_buf_reg[3]_3\(42),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(43),
      Q => \recon_buf_reg[3]_3\(43),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(44),
      Q => \recon_buf_reg[3]_3\(44),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(45),
      Q => \recon_buf_reg[3]_3\(45),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(46),
      Q => \recon_buf_reg[3]_3\(46),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(47),
      Q => \recon_buf_reg[3]_3\(47),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(48),
      Q => \recon_buf_reg[3]_3\(48),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(49),
      Q => \recon_buf_reg[3]_3\(49),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(4),
      Q => \recon_buf_reg[3]_3\(4),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(50),
      Q => \recon_buf_reg[3]_3\(50),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(51),
      Q => \recon_buf_reg[3]_3\(51),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(52),
      Q => \recon_buf_reg[3]_3\(52),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(53),
      Q => \recon_buf_reg[3]_3\(53),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(54),
      Q => \recon_buf_reg[3]_3\(54),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(55),
      Q => \recon_buf_reg[3]_3\(55),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(56),
      Q => \recon_buf_reg[3]_3\(56),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(57),
      Q => \recon_buf_reg[3]_3\(57),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(58),
      Q => \recon_buf_reg[3]_3\(58),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(59),
      Q => \recon_buf_reg[3]_3\(59),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(5),
      Q => \recon_buf_reg[3]_3\(5),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(60),
      Q => \recon_buf_reg[3]_3\(60),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(61),
      Q => \recon_buf_reg[3]_3\(61),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(62),
      Q => \recon_buf_reg[3]_3\(62),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(63),
      Q => \recon_buf_reg[3]_3\(63),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(6),
      Q => \recon_buf_reg[3]_3\(6),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(7),
      Q => \recon_buf_reg[3]_3\(7),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(8),
      Q => \recon_buf_reg[3]_3\(8),
      R => \^rst_n_0\
    );
\recon_buf_reg[3][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_buf,
      D => D(9),
      Q => \recon_buf_reg[3]_3\(9),
      R => \^rst_n_0\
    );
\recon_rd_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_rd_ptr(0),
      O => \recon_rd_ptr[0]_i_1_n_0\
    );
\recon_rd_ptr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_0_in(0),
      I1 => \data_rd_ptr[1]_i_3_n_0\,
      O => \recon_rd_ptr[1]_i_1_n_0\
    );
\recon_rd_ptr[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => recon_rd_ptr(0),
      I1 => recon_rd_ptr(1),
      O => \recon_rd_ptr[1]_i_2_n_0\
    );
\recon_rd_ptr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_rd_ptr[1]_i_1_n_0\,
      D => \recon_rd_ptr[0]_i_1_n_0\,
      Q => recon_rd_ptr(0),
      R => \^rst_n_0\
    );
\recon_rd_ptr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \recon_rd_ptr[1]_i_1_n_0\,
      D => \recon_rd_ptr[1]_i_2_n_0\,
      Q => recon_rd_ptr(1),
      R => \^rst_n_0\
    );
\recon_wr_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_wr_ptr(0),
      O => \recon_wr_ptr[0]_i_1_n_0\
    );
\recon_wr_ptr[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A8AA"
    )
        port map (
      I0 => quant_diff_valid,
      I1 => recon_buf_count(1),
      I2 => recon_buf_count(0),
      I3 => recon_buf_count(2),
      O => recon_accept
    );
\recon_wr_ptr[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => recon_wr_ptr(0),
      I1 => recon_wr_ptr(1),
      O => \recon_wr_ptr[1]_i_2_n_0\
    );
\recon_wr_ptr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_accept,
      D => \recon_wr_ptr[0]_i_1_n_0\,
      Q => recon_wr_ptr(0),
      R => \^rst_n_0\
    );
\recon_wr_ptr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => recon_accept,
      D => \recon_wr_ptr[1]_i_2_n_0\,
      Q => recon_wr_ptr(1),
      R => \^rst_n_0\
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => data_buf_count(1),
      I1 => data_buf_count(0),
      I2 => data_buf_count(2),
      O => s_axis_tready
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_sz_quantize is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    quant_diff_valid : out STD_LOGIC;
    quant_code_valid : out STD_LOGIC;
    diff_valid_r : out STD_LOGIC;
    \data_out_r_reg[63]_0\ : out STD_LOGIC_VECTOR ( 63 downto 0 );
    D : out STD_LOGIC_VECTOR ( 63 downto 0 );
    is_quantizable_r_reg_0 : out STD_LOGIC_VECTOR ( 9 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    quant_valid_r_reg_0 : in STD_LOGIC;
    diff_valid_r_reg_0 : in STD_LOGIC;
    code_valid_r_reg_0 : in STD_LOGIC;
    lut_valid_r : in STD_LOGIC;
    \code_bullet_r_reg[9]_0\ : in STD_LOGIC;
    outlier_valid01_out : in STD_LOGIC;
    \diff_r_reg[63]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \diff_r_reg[63]_1\ : in STD_LOGIC_VECTOR ( 63 downto 0 );
    \pred_r_reg[63]_0\ : in STD_LOGIC_VECTOR ( 63 downto 0 );
    \data_r_reg[63]_0\ : in STD_LOGIC_VECTOR ( 63 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_sz_quantize : entity is "sz_quantize";
end sz_design_sz_encoder_0_0_sz_quantize;

architecture STRUCTURE of sz_design_sz_encoder_0_0_sz_quantize is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal abs_diff0 : STD_LOGIC_VECTOR ( 63 downto 49 );
  signal abs_recon_error : STD_LOGIC_VECTOR ( 63 to 63 );
  signal abs_recon_error0 : STD_LOGIC_VECTOR ( 63 downto 1 );
  signal capacity_ok : STD_LOGIC;
  signal capacity_ok_carry_i_10_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_11_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_12_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_1_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_2_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_3_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_4_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_5_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_6_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_7_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_8_n_0 : STD_LOGIC;
  signal capacity_ok_carry_i_9_n_0 : STD_LOGIC;
  signal capacity_ok_carry_n_6 : STD_LOGIC;
  signal capacity_ok_carry_n_7 : STD_LOGIC;
  signal code_bullet_comb : STD_LOGIC_VECTOR ( 9 to 9 );
  signal \code_bullet_r[1]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[2]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[2]_i_3_n_0\ : STD_LOGIC;
  signal \code_bullet_r[3]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[4]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[4]_i_3_n_0\ : STD_LOGIC;
  signal \code_bullet_r[5]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[5]_i_3_n_0\ : STD_LOGIC;
  signal \code_bullet_r[6]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[7]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[7]_i_3_n_0\ : STD_LOGIC;
  signal \code_bullet_r[8]_i_2_n_0\ : STD_LOGIC;
  signal \code_bullet_r[9]_i_4_n_0\ : STD_LOGIC;
  signal \code_bullet_r[9]_i_5_n_0\ : STD_LOGIC;
  signal code_valid_r_i_1_n_0 : STD_LOGIC;
  signal data_r : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal diff_r : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \^diff_valid_r\ : STD_LOGIC;
  signal is_quantizable_comb : STD_LOGIC;
  signal overbound_ok : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_10_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_12_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_13_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_14_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_15_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_16_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_17_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_18_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_19_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_20_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_21_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_22_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_23_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_24_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_25_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_26_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__0_i_9_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__0_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_10_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_11_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_15_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_16_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_17_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_18_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_19_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_20_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_21_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_22_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_23_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_24_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_25_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_26_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_27_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_1\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__1_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_13_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_14_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_15_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_16_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__2_i_9_n_7\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_2\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_3\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_4\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_5\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_6\ : STD_LOGIC;
  signal \overbound_ok_carry__2_n_7\ : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_1 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_2 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_3 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_4 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_5 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_6 : STD_LOGIC;
  signal overbound_ok_carry_i_10_n_7 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_1 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_2 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_3 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_4 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_5 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_6 : STD_LOGIC;
  signal overbound_ok_carry_i_11_n_7 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_1 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_2 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_3 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_4 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_5 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_6 : STD_LOGIC;
  signal overbound_ok_carry_i_12_n_7 : STD_LOGIC;
  signal overbound_ok_carry_i_13_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_14_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_15_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_16_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_17_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_18_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_19_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_1_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_20_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_21_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_22_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_23_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_24_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_25_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_26_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_27_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_28_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_29_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_2_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_30_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_31_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_32_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_33_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_34_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_35_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_36_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_3_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_4_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_5_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_6_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_7_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_8_n_0 : STD_LOGIC;
  signal overbound_ok_carry_i_9_n_0 : STD_LOGIC;
  signal overbound_ok_carry_n_0 : STD_LOGIC;
  signal overbound_ok_carry_n_1 : STD_LOGIC;
  signal overbound_ok_carry_n_2 : STD_LOGIC;
  signal overbound_ok_carry_n_3 : STD_LOGIC;
  signal overbound_ok_carry_n_4 : STD_LOGIC;
  signal overbound_ok_carry_n_5 : STD_LOGIC;
  signal overbound_ok_carry_n_6 : STD_LOGIC;
  signal overbound_ok_carry_n_7 : STD_LOGIC;
  signal pred_r : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal quant_code : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \^quant_code_valid\ : STD_LOGIC;
  signal quant_data_out : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal quant_diff_comb : STD_LOGIC_VECTOR ( 63 downto 50 );
  signal quant_diff_feedback0 : STD_LOGIC_VECTOR ( 63 downto 50 );
  signal \quant_diff_r[60]_i_2_n_0\ : STD_LOGIC;
  signal \quant_diff_r[62]_i_2_n_0\ : STD_LOGIC;
  signal \quant_diff_r[62]_i_3_n_0\ : STD_LOGIC;
  signal \quant_diff_r[63]_i_2_n_0\ : STD_LOGIC;
  signal \quant_diff_r[63]_i_3_n_0\ : STD_LOGIC;
  signal quant_diff_raw : STD_LOGIC_VECTOR ( 63 downto 59 );
  signal \^quant_diff_valid\ : STD_LOGIC;
  signal quant_is_quantizable_fb : STD_LOGIC;
  signal quant_pred_out : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \recon_buf[0][57]_i_10_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_3_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_4_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_5_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_6_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_7_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_8_n_0\ : STD_LOGIC;
  signal \recon_buf[0][57]_i_9_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_4_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_5_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_6_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_7_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_8_n_0\ : STD_LOGIC;
  signal \recon_buf[0][63]_i_9_n_0\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_0\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_1\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_2\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_3\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_4\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_5\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_6\ : STD_LOGIC;
  signal \recon_buf_reg[0][57]_i_2_n_7\ : STD_LOGIC;
  signal \recon_buf_reg[0][63]_i_3_n_3\ : STD_LOGIC;
  signal \recon_buf_reg[0][63]_i_3_n_4\ : STD_LOGIC;
  signal \recon_buf_reg[0][63]_i_3_n_5\ : STD_LOGIC;
  signal \recon_buf_reg[0][63]_i_3_n_6\ : STD_LOGIC;
  signal \recon_buf_reg[0][63]_i_3_n_7\ : STD_LOGIC;
  signal recon_error : STD_LOGIC_VECTOR ( 63 downto 1 );
  signal \recon_error__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__0_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__1_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__2_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__3_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__4_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__5_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry__6_n_7\ : STD_LOGIC;
  signal \recon_error__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_4_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_5_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_6_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_7_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_8_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_i_9_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_n_0\ : STD_LOGIC;
  signal \recon_error__0_carry_n_1\ : STD_LOGIC;
  signal \recon_error__0_carry_n_2\ : STD_LOGIC;
  signal \recon_error__0_carry_n_3\ : STD_LOGIC;
  signal \recon_error__0_carry_n_4\ : STD_LOGIC;
  signal \recon_error__0_carry_n_5\ : STD_LOGIC;
  signal \recon_error__0_carry_n_6\ : STD_LOGIC;
  signal \recon_error__0_carry_n_7\ : STD_LOGIC;
  signal \recon_error_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_n_0\ : STD_LOGIC;
  signal \recon_error_carry__0_n_1\ : STD_LOGIC;
  signal \recon_error_carry__0_n_2\ : STD_LOGIC;
  signal \recon_error_carry__0_n_3\ : STD_LOGIC;
  signal \recon_error_carry__0_n_4\ : STD_LOGIC;
  signal \recon_error_carry__0_n_5\ : STD_LOGIC;
  signal \recon_error_carry__0_n_6\ : STD_LOGIC;
  signal \recon_error_carry__0_n_7\ : STD_LOGIC;
  signal \recon_error_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__1_n_1\ : STD_LOGIC;
  signal \recon_error_carry__1_n_2\ : STD_LOGIC;
  signal \recon_error_carry__1_n_3\ : STD_LOGIC;
  signal \recon_error_carry__1_n_4\ : STD_LOGIC;
  signal \recon_error_carry__1_n_5\ : STD_LOGIC;
  signal \recon_error_carry__1_n_6\ : STD_LOGIC;
  signal \recon_error_carry__1_n_7\ : STD_LOGIC;
  signal \recon_error_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__2_n_1\ : STD_LOGIC;
  signal \recon_error_carry__2_n_2\ : STD_LOGIC;
  signal \recon_error_carry__2_n_3\ : STD_LOGIC;
  signal \recon_error_carry__2_n_4\ : STD_LOGIC;
  signal \recon_error_carry__2_n_5\ : STD_LOGIC;
  signal \recon_error_carry__2_n_6\ : STD_LOGIC;
  signal \recon_error_carry__2_n_7\ : STD_LOGIC;
  signal \recon_error_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__3_n_1\ : STD_LOGIC;
  signal \recon_error_carry__3_n_2\ : STD_LOGIC;
  signal \recon_error_carry__3_n_3\ : STD_LOGIC;
  signal \recon_error_carry__3_n_4\ : STD_LOGIC;
  signal \recon_error_carry__3_n_5\ : STD_LOGIC;
  signal \recon_error_carry__3_n_6\ : STD_LOGIC;
  signal \recon_error_carry__3_n_7\ : STD_LOGIC;
  signal \recon_error_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__4_n_1\ : STD_LOGIC;
  signal \recon_error_carry__4_n_2\ : STD_LOGIC;
  signal \recon_error_carry__4_n_3\ : STD_LOGIC;
  signal \recon_error_carry__4_n_4\ : STD_LOGIC;
  signal \recon_error_carry__4_n_5\ : STD_LOGIC;
  signal \recon_error_carry__4_n_6\ : STD_LOGIC;
  signal \recon_error_carry__4_n_7\ : STD_LOGIC;
  signal \recon_error_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_i_9_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__5_n_1\ : STD_LOGIC;
  signal \recon_error_carry__5_n_2\ : STD_LOGIC;
  signal \recon_error_carry__5_n_3\ : STD_LOGIC;
  signal \recon_error_carry__5_n_4\ : STD_LOGIC;
  signal \recon_error_carry__5_n_5\ : STD_LOGIC;
  signal \recon_error_carry__5_n_6\ : STD_LOGIC;
  signal \recon_error_carry__5_n_7\ : STD_LOGIC;
  signal \recon_error_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \recon_error_carry__6_n_2\ : STD_LOGIC;
  signal \recon_error_carry__6_n_3\ : STD_LOGIC;
  signal \recon_error_carry__6_n_4\ : STD_LOGIC;
  signal \recon_error_carry__6_n_5\ : STD_LOGIC;
  signal \recon_error_carry__6_n_6\ : STD_LOGIC;
  signal \recon_error_carry__6_n_7\ : STD_LOGIC;
  signal recon_error_carry_i_1_n_0 : STD_LOGIC;
  signal recon_error_carry_i_2_n_0 : STD_LOGIC;
  signal recon_error_carry_i_3_n_0 : STD_LOGIC;
  signal recon_error_carry_i_4_n_0 : STD_LOGIC;
  signal recon_error_carry_i_5_n_0 : STD_LOGIC;
  signal recon_error_carry_i_6_n_0 : STD_LOGIC;
  signal recon_error_carry_i_7_n_0 : STD_LOGIC;
  signal recon_error_carry_i_8_n_0 : STD_LOGIC;
  signal recon_error_carry_n_0 : STD_LOGIC;
  signal recon_error_carry_n_1 : STD_LOGIC;
  signal recon_error_carry_n_2 : STD_LOGIC;
  signal recon_error_carry_n_3 : STD_LOGIC;
  signal recon_error_carry_n_4 : STD_LOGIC;
  signal recon_error_carry_n_5 : STD_LOGIC;
  signal recon_error_carry_n_6 : STD_LOGIC;
  signal recon_error_carry_n_7 : STD_LOGIC;
  signal NLW_capacity_ok_carry_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 3 );
  signal NLW_capacity_ok_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_overbound_ok_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_overbound_ok_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_overbound_ok_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_overbound_ok_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_overbound_ok_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_overbound_ok_carry__2_i_9_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_overbound_ok_carry__2_i_9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_recon_buf_reg[0][63]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 5 );
  signal \NLW_recon_buf_reg[0][63]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_recon_error__0_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \NLW_recon_error__0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_recon_error__0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_recon_error__0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_recon_error__0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_recon_error__0_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_recon_error__0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_recon_error__0_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal NLW_recon_error_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_recon_error_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_recon_error_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of capacity_ok_carry : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of capacity_ok_carry_i_10 : label is "soft_lutpair109";
  attribute SOFT_HLUTNM of capacity_ok_carry_i_6 : label is "soft_lutpair115";
  attribute SOFT_HLUTNM of capacity_ok_carry_i_7 : label is "soft_lutpair109";
  attribute SOFT_HLUTNM of capacity_ok_carry_i_8 : label is "soft_lutpair111";
  attribute SOFT_HLUTNM of capacity_ok_carry_i_9 : label is "soft_lutpair114";
  attribute SOFT_HLUTNM of \code_bullet_r[0]_i_1\ : label is "soft_lutpair113";
  attribute SOFT_HLUTNM of \code_bullet_r[1]_i_2\ : label is "soft_lutpair113";
  attribute SOFT_HLUTNM of \code_bullet_r[2]_i_2\ : label is "soft_lutpair108";
  attribute SOFT_HLUTNM of \code_bullet_r[3]_i_2\ : label is "soft_lutpair112";
  attribute SOFT_HLUTNM of \code_bullet_r[4]_i_2\ : label is "soft_lutpair108";
  attribute SOFT_HLUTNM of \code_bullet_r[4]_i_3\ : label is "soft_lutpair112";
  attribute SOFT_HLUTNM of \code_bullet_r[6]_i_2\ : label is "soft_lutpair116";
  attribute SOFT_HLUTNM of \code_bullet_r[7]_i_3\ : label is "soft_lutpair116";
  attribute SOFT_HLUTNM of \code_bullet_r[8]_i_2\ : label is "soft_lutpair110";
  attribute SOFT_HLUTNM of \code_bullet_r[9]_i_4\ : label is "soft_lutpair107";
  attribute SOFT_HLUTNM of \code_bullet_r[9]_i_5\ : label is "soft_lutpair110";
  attribute SOFT_HLUTNM of data_reg_i_1 : label is "soft_lutpair125";
  attribute SOFT_HLUTNM of data_reg_i_10 : label is "soft_lutpair117";
  attribute SOFT_HLUTNM of data_reg_i_2 : label is "soft_lutpair128";
  attribute SOFT_HLUTNM of data_reg_i_3 : label is "soft_lutpair127";
  attribute SOFT_HLUTNM of data_reg_i_4 : label is "soft_lutpair120";
  attribute SOFT_HLUTNM of data_reg_i_5 : label is "soft_lutpair124";
  attribute SOFT_HLUTNM of data_reg_i_6 : label is "soft_lutpair123";
  attribute SOFT_HLUTNM of data_reg_i_7 : label is "soft_lutpair122";
  attribute SOFT_HLUTNM of data_reg_i_8 : label is "soft_lutpair126";
  attribute SOFT_HLUTNM of data_reg_i_9 : label is "soft_lutpair121";
  attribute SOFT_HLUTNM of \outlier_value[0]_i_1\ : label is "soft_lutpair185";
  attribute SOFT_HLUTNM of \outlier_value[10]_i_1\ : label is "soft_lutpair180";
  attribute SOFT_HLUTNM of \outlier_value[11]_i_1\ : label is "soft_lutpair180";
  attribute SOFT_HLUTNM of \outlier_value[12]_i_1\ : label is "soft_lutpair179";
  attribute SOFT_HLUTNM of \outlier_value[13]_i_1\ : label is "soft_lutpair179";
  attribute SOFT_HLUTNM of \outlier_value[14]_i_1\ : label is "soft_lutpair178";
  attribute SOFT_HLUTNM of \outlier_value[15]_i_1\ : label is "soft_lutpair178";
  attribute SOFT_HLUTNM of \outlier_value[16]_i_1\ : label is "soft_lutpair177";
  attribute SOFT_HLUTNM of \outlier_value[17]_i_1\ : label is "soft_lutpair177";
  attribute SOFT_HLUTNM of \outlier_value[18]_i_1\ : label is "soft_lutpair176";
  attribute SOFT_HLUTNM of \outlier_value[19]_i_1\ : label is "soft_lutpair176";
  attribute SOFT_HLUTNM of \outlier_value[1]_i_1\ : label is "soft_lutpair185";
  attribute SOFT_HLUTNM of \outlier_value[20]_i_1\ : label is "soft_lutpair175";
  attribute SOFT_HLUTNM of \outlier_value[21]_i_1\ : label is "soft_lutpair175";
  attribute SOFT_HLUTNM of \outlier_value[22]_i_1\ : label is "soft_lutpair174";
  attribute SOFT_HLUTNM of \outlier_value[23]_i_1\ : label is "soft_lutpair174";
  attribute SOFT_HLUTNM of \outlier_value[24]_i_1\ : label is "soft_lutpair173";
  attribute SOFT_HLUTNM of \outlier_value[25]_i_1\ : label is "soft_lutpair173";
  attribute SOFT_HLUTNM of \outlier_value[26]_i_1\ : label is "soft_lutpair172";
  attribute SOFT_HLUTNM of \outlier_value[27]_i_1\ : label is "soft_lutpair172";
  attribute SOFT_HLUTNM of \outlier_value[28]_i_1\ : label is "soft_lutpair171";
  attribute SOFT_HLUTNM of \outlier_value[29]_i_1\ : label is "soft_lutpair171";
  attribute SOFT_HLUTNM of \outlier_value[2]_i_1\ : label is "soft_lutpair184";
  attribute SOFT_HLUTNM of \outlier_value[30]_i_1\ : label is "soft_lutpair170";
  attribute SOFT_HLUTNM of \outlier_value[31]_i_1\ : label is "soft_lutpair170";
  attribute SOFT_HLUTNM of \outlier_value[32]_i_1\ : label is "soft_lutpair169";
  attribute SOFT_HLUTNM of \outlier_value[33]_i_1\ : label is "soft_lutpair169";
  attribute SOFT_HLUTNM of \outlier_value[34]_i_1\ : label is "soft_lutpair168";
  attribute SOFT_HLUTNM of \outlier_value[35]_i_1\ : label is "soft_lutpair168";
  attribute SOFT_HLUTNM of \outlier_value[36]_i_1\ : label is "soft_lutpair167";
  attribute SOFT_HLUTNM of \outlier_value[37]_i_1\ : label is "soft_lutpair167";
  attribute SOFT_HLUTNM of \outlier_value[38]_i_1\ : label is "soft_lutpair166";
  attribute SOFT_HLUTNM of \outlier_value[39]_i_1\ : label is "soft_lutpair166";
  attribute SOFT_HLUTNM of \outlier_value[3]_i_1\ : label is "soft_lutpair184";
  attribute SOFT_HLUTNM of \outlier_value[40]_i_1\ : label is "soft_lutpair165";
  attribute SOFT_HLUTNM of \outlier_value[41]_i_1\ : label is "soft_lutpair165";
  attribute SOFT_HLUTNM of \outlier_value[42]_i_1\ : label is "soft_lutpair164";
  attribute SOFT_HLUTNM of \outlier_value[43]_i_1\ : label is "soft_lutpair164";
  attribute SOFT_HLUTNM of \outlier_value[44]_i_1\ : label is "soft_lutpair163";
  attribute SOFT_HLUTNM of \outlier_value[45]_i_1\ : label is "soft_lutpair163";
  attribute SOFT_HLUTNM of \outlier_value[46]_i_1\ : label is "soft_lutpair162";
  attribute SOFT_HLUTNM of \outlier_value[47]_i_1\ : label is "soft_lutpair162";
  attribute SOFT_HLUTNM of \outlier_value[48]_i_1\ : label is "soft_lutpair161";
  attribute SOFT_HLUTNM of \outlier_value[49]_i_1\ : label is "soft_lutpair161";
  attribute SOFT_HLUTNM of \outlier_value[4]_i_1\ : label is "soft_lutpair183";
  attribute SOFT_HLUTNM of \outlier_value[50]_i_1\ : label is "soft_lutpair160";
  attribute SOFT_HLUTNM of \outlier_value[51]_i_1\ : label is "soft_lutpair160";
  attribute SOFT_HLUTNM of \outlier_value[52]_i_1\ : label is "soft_lutpair159";
  attribute SOFT_HLUTNM of \outlier_value[53]_i_1\ : label is "soft_lutpair159";
  attribute SOFT_HLUTNM of \outlier_value[54]_i_1\ : label is "soft_lutpair158";
  attribute SOFT_HLUTNM of \outlier_value[55]_i_1\ : label is "soft_lutpair158";
  attribute SOFT_HLUTNM of \outlier_value[56]_i_1\ : label is "soft_lutpair157";
  attribute SOFT_HLUTNM of \outlier_value[57]_i_1\ : label is "soft_lutpair157";
  attribute SOFT_HLUTNM of \outlier_value[58]_i_1\ : label is "soft_lutpair156";
  attribute SOFT_HLUTNM of \outlier_value[59]_i_1\ : label is "soft_lutpair156";
  attribute SOFT_HLUTNM of \outlier_value[5]_i_1\ : label is "soft_lutpair183";
  attribute SOFT_HLUTNM of \outlier_value[60]_i_1\ : label is "soft_lutpair155";
  attribute SOFT_HLUTNM of \outlier_value[61]_i_1\ : label is "soft_lutpair155";
  attribute SOFT_HLUTNM of \outlier_value[62]_i_1\ : label is "soft_lutpair154";
  attribute SOFT_HLUTNM of \outlier_value[63]_i_1\ : label is "soft_lutpair154";
  attribute SOFT_HLUTNM of \outlier_value[6]_i_1\ : label is "soft_lutpair182";
  attribute SOFT_HLUTNM of \outlier_value[7]_i_1\ : label is "soft_lutpair182";
  attribute SOFT_HLUTNM of \outlier_value[8]_i_1\ : label is "soft_lutpair181";
  attribute SOFT_HLUTNM of \outlier_value[9]_i_1\ : label is "soft_lutpair181";
  attribute COMPARATOR_THRESHOLD of overbound_ok_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \overbound_ok_carry__0\ : label is 11;
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \overbound_ok_carry__0_i_10\ : label is 35;
  attribute ADDER_THRESHOLD of \overbound_ok_carry__0_i_9\ : label is 35;
  attribute COMPARATOR_THRESHOLD of \overbound_ok_carry__1\ : label is 11;
  attribute ADDER_THRESHOLD of \overbound_ok_carry__1_i_10\ : label is 35;
  attribute ADDER_THRESHOLD of \overbound_ok_carry__1_i_11\ : label is 35;
  attribute COMPARATOR_THRESHOLD of \overbound_ok_carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of \overbound_ok_carry__2_i_9\ : label is 35;
  attribute ADDER_THRESHOLD of overbound_ok_carry_i_10 : label is 35;
  attribute ADDER_THRESHOLD of overbound_ok_carry_i_11 : label is 35;
  attribute ADDER_THRESHOLD of overbound_ok_carry_i_12 : label is 35;
  attribute SOFT_HLUTNM of \quant_diff_r[62]_i_2\ : label is "soft_lutpair107";
  attribute SOFT_HLUTNM of \quant_diff_r[62]_i_3\ : label is "soft_lutpair114";
  attribute SOFT_HLUTNM of \quant_diff_r[63]_i_1\ : label is "soft_lutpair111";
  attribute SOFT_HLUTNM of \quant_diff_r[63]_i_2\ : label is "soft_lutpair115";
  attribute SOFT_HLUTNM of \recon_buf[0][0]_i_1\ : label is "soft_lutpair153";
  attribute SOFT_HLUTNM of \recon_buf[0][10]_i_1\ : label is "soft_lutpair148";
  attribute SOFT_HLUTNM of \recon_buf[0][11]_i_1\ : label is "soft_lutpair148";
  attribute SOFT_HLUTNM of \recon_buf[0][12]_i_1\ : label is "soft_lutpair147";
  attribute SOFT_HLUTNM of \recon_buf[0][13]_i_1\ : label is "soft_lutpair147";
  attribute SOFT_HLUTNM of \recon_buf[0][14]_i_1\ : label is "soft_lutpair146";
  attribute SOFT_HLUTNM of \recon_buf[0][15]_i_1\ : label is "soft_lutpair146";
  attribute SOFT_HLUTNM of \recon_buf[0][16]_i_1\ : label is "soft_lutpair145";
  attribute SOFT_HLUTNM of \recon_buf[0][17]_i_1\ : label is "soft_lutpair145";
  attribute SOFT_HLUTNM of \recon_buf[0][18]_i_1\ : label is "soft_lutpair144";
  attribute SOFT_HLUTNM of \recon_buf[0][19]_i_1\ : label is "soft_lutpair144";
  attribute SOFT_HLUTNM of \recon_buf[0][1]_i_1\ : label is "soft_lutpair153";
  attribute SOFT_HLUTNM of \recon_buf[0][20]_i_1\ : label is "soft_lutpair143";
  attribute SOFT_HLUTNM of \recon_buf[0][21]_i_1\ : label is "soft_lutpair143";
  attribute SOFT_HLUTNM of \recon_buf[0][22]_i_1\ : label is "soft_lutpair142";
  attribute SOFT_HLUTNM of \recon_buf[0][23]_i_1\ : label is "soft_lutpair142";
  attribute SOFT_HLUTNM of \recon_buf[0][24]_i_1\ : label is "soft_lutpair141";
  attribute SOFT_HLUTNM of \recon_buf[0][25]_i_1\ : label is "soft_lutpair141";
  attribute SOFT_HLUTNM of \recon_buf[0][26]_i_1\ : label is "soft_lutpair140";
  attribute SOFT_HLUTNM of \recon_buf[0][27]_i_1\ : label is "soft_lutpair140";
  attribute SOFT_HLUTNM of \recon_buf[0][28]_i_1\ : label is "soft_lutpair139";
  attribute SOFT_HLUTNM of \recon_buf[0][29]_i_1\ : label is "soft_lutpair139";
  attribute SOFT_HLUTNM of \recon_buf[0][2]_i_1\ : label is "soft_lutpair152";
  attribute SOFT_HLUTNM of \recon_buf[0][30]_i_1\ : label is "soft_lutpair138";
  attribute SOFT_HLUTNM of \recon_buf[0][31]_i_1\ : label is "soft_lutpair138";
  attribute SOFT_HLUTNM of \recon_buf[0][32]_i_1\ : label is "soft_lutpair137";
  attribute SOFT_HLUTNM of \recon_buf[0][33]_i_1\ : label is "soft_lutpair137";
  attribute SOFT_HLUTNM of \recon_buf[0][34]_i_1\ : label is "soft_lutpair136";
  attribute SOFT_HLUTNM of \recon_buf[0][35]_i_1\ : label is "soft_lutpair136";
  attribute SOFT_HLUTNM of \recon_buf[0][36]_i_1\ : label is "soft_lutpair135";
  attribute SOFT_HLUTNM of \recon_buf[0][37]_i_1\ : label is "soft_lutpair135";
  attribute SOFT_HLUTNM of \recon_buf[0][38]_i_1\ : label is "soft_lutpair134";
  attribute SOFT_HLUTNM of \recon_buf[0][39]_i_1\ : label is "soft_lutpair134";
  attribute SOFT_HLUTNM of \recon_buf[0][3]_i_1\ : label is "soft_lutpair152";
  attribute SOFT_HLUTNM of \recon_buf[0][40]_i_1\ : label is "soft_lutpair133";
  attribute SOFT_HLUTNM of \recon_buf[0][41]_i_1\ : label is "soft_lutpair133";
  attribute SOFT_HLUTNM of \recon_buf[0][42]_i_1\ : label is "soft_lutpair132";
  attribute SOFT_HLUTNM of \recon_buf[0][43]_i_1\ : label is "soft_lutpair132";
  attribute SOFT_HLUTNM of \recon_buf[0][44]_i_1\ : label is "soft_lutpair131";
  attribute SOFT_HLUTNM of \recon_buf[0][45]_i_1\ : label is "soft_lutpair131";
  attribute SOFT_HLUTNM of \recon_buf[0][46]_i_1\ : label is "soft_lutpair130";
  attribute SOFT_HLUTNM of \recon_buf[0][47]_i_1\ : label is "soft_lutpair130";
  attribute SOFT_HLUTNM of \recon_buf[0][48]_i_1\ : label is "soft_lutpair129";
  attribute SOFT_HLUTNM of \recon_buf[0][49]_i_1\ : label is "soft_lutpair129";
  attribute SOFT_HLUTNM of \recon_buf[0][4]_i_1\ : label is "soft_lutpair151";
  attribute SOFT_HLUTNM of \recon_buf[0][50]_i_1\ : label is "soft_lutpair128";
  attribute SOFT_HLUTNM of \recon_buf[0][51]_i_1\ : label is "soft_lutpair127";
  attribute SOFT_HLUTNM of \recon_buf[0][52]_i_1\ : label is "soft_lutpair126";
  attribute SOFT_HLUTNM of \recon_buf[0][53]_i_1\ : label is "soft_lutpair125";
  attribute SOFT_HLUTNM of \recon_buf[0][54]_i_1\ : label is "soft_lutpair124";
  attribute SOFT_HLUTNM of \recon_buf[0][55]_i_1\ : label is "soft_lutpair122";
  attribute SOFT_HLUTNM of \recon_buf[0][56]_i_1\ : label is "soft_lutpair123";
  attribute SOFT_HLUTNM of \recon_buf[0][57]_i_1\ : label is "soft_lutpair121";
  attribute SOFT_HLUTNM of \recon_buf[0][58]_i_1\ : label is "soft_lutpair120";
  attribute SOFT_HLUTNM of \recon_buf[0][59]_i_1\ : label is "soft_lutpair119";
  attribute SOFT_HLUTNM of \recon_buf[0][5]_i_1\ : label is "soft_lutpair151";
  attribute SOFT_HLUTNM of \recon_buf[0][60]_i_1\ : label is "soft_lutpair119";
  attribute SOFT_HLUTNM of \recon_buf[0][61]_i_1\ : label is "soft_lutpair118";
  attribute SOFT_HLUTNM of \recon_buf[0][62]_i_1\ : label is "soft_lutpair118";
  attribute SOFT_HLUTNM of \recon_buf[0][63]_i_2\ : label is "soft_lutpair117";
  attribute SOFT_HLUTNM of \recon_buf[0][6]_i_1\ : label is "soft_lutpair150";
  attribute SOFT_HLUTNM of \recon_buf[0][7]_i_1\ : label is "soft_lutpair150";
  attribute SOFT_HLUTNM of \recon_buf[0][8]_i_1\ : label is "soft_lutpair149";
  attribute SOFT_HLUTNM of \recon_buf[0][9]_i_1\ : label is "soft_lutpair149";
  attribute ADDER_THRESHOLD of \recon_buf_reg[0][57]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_buf_reg[0][63]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error__0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of recon_error_carry : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \recon_error_carry__6\ : label is 35;
begin
  E(0) <= \^e\(0);
  diff_valid_r <= \^diff_valid_r\;
  quant_code_valid <= \^quant_code_valid\;
  quant_diff_valid <= \^quant_diff_valid\;
capacity_ok_carry: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7 downto 3) => NLW_capacity_ok_carry_CO_UNCONNECTED(7 downto 3),
      CO(2) => capacity_ok,
      CO(1) => capacity_ok_carry_n_6,
      CO(0) => capacity_ok_carry_n_7,
      DI(7 downto 1) => B"0000000",
      DI(0) => capacity_ok_carry_i_1_n_0,
      O(7 downto 0) => NLW_capacity_ok_carry_O_UNCONNECTED(7 downto 0),
      S(7 downto 3) => B"00000",
      S(2) => capacity_ok_carry_i_2_n_0,
      S(1) => capacity_ok_carry_i_3_n_0,
      S(0) => capacity_ok_carry_i_4_n_0
    );
capacity_ok_carry_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF1080"
    )
        port map (
      I0 => abs_diff0(59),
      I1 => abs_diff0(60),
      I2 => diff_r(63),
      I3 => capacity_ok_carry_i_5_n_0,
      I4 => capacity_ok_carry_i_6_n_0,
      O => capacity_ok_carry_i_1_n_0
    );
capacity_ok_carry_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F7"
    )
        port map (
      I0 => abs_diff0(60),
      I1 => abs_diff0(59),
      I2 => capacity_ok_carry_i_5_n_0,
      O => capacity_ok_carry_i_10_n_0
    );
capacity_ok_carry_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => diff_r(58),
      I1 => diff_r(56),
      I2 => \code_bullet_r[5]_i_3_n_0\,
      I3 => diff_r(55),
      I4 => diff_r(57),
      I5 => diff_r(59),
      O => capacity_ok_carry_i_11_n_0
    );
capacity_ok_carry_i_12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => abs_diff0(55),
      I1 => abs_diff0(56),
      I2 => abs_diff0(57),
      I3 => abs_diff0(58),
      I4 => abs_diff0(54),
      I5 => abs_diff0(53),
      O => capacity_ok_carry_i_12_n_0
    );
capacity_ok_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4F4F404F4F4F4F4F"
    )
        port map (
      I0 => abs_diff0(63),
      I1 => capacity_ok_carry_i_7_n_0,
      I2 => diff_r(63),
      I3 => diff_r(61),
      I4 => \quant_diff_r[63]_i_2_n_0\,
      I5 => diff_r(62),
      O => capacity_ok_carry_i_2_n_0
    );
capacity_ok_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEFEEEEFEEEEEEE"
    )
        port map (
      I0 => capacity_ok_carry_i_8_n_0,
      I1 => capacity_ok_carry_i_9_n_0,
      I2 => abs_diff0(61),
      I3 => abs_diff0(62),
      I4 => diff_r(63),
      I5 => capacity_ok_carry_i_10_n_0,
      O => capacity_ok_carry_i_3_n_0
    );
capacity_ok_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0000F44444444"
    )
        port map (
      I0 => diff_r(60),
      I1 => capacity_ok_carry_i_11_n_0,
      I2 => capacity_ok_carry_i_5_n_0,
      I3 => abs_diff0(60),
      I4 => abs_diff0(59),
      I5 => diff_r(63),
      O => capacity_ok_carry_i_4_n_0
    );
capacity_ok_carry_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFFFFF"
    )
        port map (
      I0 => capacity_ok_carry_i_12_n_0,
      I1 => abs_diff0(49),
      I2 => abs_diff0(50),
      I3 => abs_diff0(51),
      I4 => abs_diff0(52),
      O => capacity_ok_carry_i_5_n_0
    );
capacity_ok_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0410"
    )
        port map (
      I0 => diff_r(63),
      I1 => diff_r(59),
      I2 => \code_bullet_r[9]_i_5_n_0\,
      I3 => diff_r(60),
      O => capacity_ok_carry_i_6_n_0
    );
capacity_ok_carry_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => abs_diff0(62),
      I1 => abs_diff0(61),
      I2 => capacity_ok_carry_i_5_n_0,
      I3 => abs_diff0(59),
      I4 => abs_diff0(60),
      O => capacity_ok_carry_i_7_n_0
    );
capacity_ok_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0020"
    )
        port map (
      I0 => diff_r(62),
      I1 => \quant_diff_r[63]_i_2_n_0\,
      I2 => diff_r(61),
      I3 => diff_r(63),
      O => capacity_ok_carry_i_8_n_0
    );
capacity_ok_carry_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => diff_r(63),
      I1 => diff_r(61),
      I2 => diff_r(62),
      I3 => \quant_diff_r[63]_i_2_n_0\,
      O => capacity_ok_carry_i_9_n_0
    );
\code_bullet_r[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55AA3C3C"
    )
        port map (
      I0 => abs_diff0(50),
      I1 => diff_r(49),
      I2 => diff_r(50),
      I3 => abs_diff0(49),
      I4 => diff_r(63),
      O => quant_diff_comb(50)
    );
\code_bullet_r[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => abs_diff0(50),
      I1 => abs_diff0(49),
      I2 => diff_r(63),
      I3 => abs_diff0(51),
      I4 => \code_bullet_r[1]_i_2_n_0\,
      I5 => diff_r(51),
      O => quant_diff_comb(51)
    );
\code_bullet_r[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => diff_r(49),
      I1 => diff_r(50),
      O => \code_bullet_r[1]_i_2_n_0\
    );
\code_bullet_r[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48487B"
    )
        port map (
      I0 => \code_bullet_r[2]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(52),
      I3 => \code_bullet_r[2]_i_3_n_0\,
      I4 => diff_r(52),
      O => quant_diff_comb(52)
    );
\code_bullet_r[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => abs_diff0(49),
      I1 => abs_diff0(50),
      I2 => abs_diff0(51),
      O => \code_bullet_r[2]_i_2_n_0\
    );
\code_bullet_r[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => diff_r(50),
      I1 => diff_r(49),
      I2 => diff_r(51),
      O => \code_bullet_r[2]_i_3_n_0\
    );
\code_bullet_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => \code_bullet_r[2]_i_2_n_0\,
      I1 => abs_diff0(52),
      I2 => diff_r(63),
      I3 => abs_diff0(53),
      I4 => \code_bullet_r[3]_i_2_n_0\,
      I5 => diff_r(53),
      O => quant_diff_comb(53)
    );
\code_bullet_r[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => diff_r(51),
      I1 => diff_r(49),
      I2 => diff_r(50),
      I3 => diff_r(52),
      O => \code_bullet_r[3]_i_2_n_0\
    );
\code_bullet_r[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48487B"
    )
        port map (
      I0 => \code_bullet_r[4]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(54),
      I3 => \code_bullet_r[4]_i_3_n_0\,
      I4 => diff_r(54),
      O => quant_diff_comb(54)
    );
\code_bullet_r[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => abs_diff0(49),
      I1 => abs_diff0(50),
      I2 => abs_diff0(51),
      I3 => abs_diff0(52),
      I4 => abs_diff0(53),
      O => \code_bullet_r[4]_i_2_n_0\
    );
\code_bullet_r[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => diff_r(52),
      I1 => diff_r(50),
      I2 => diff_r(49),
      I3 => diff_r(51),
      I4 => diff_r(53),
      O => \code_bullet_r[4]_i_3_n_0\
    );
\code_bullet_r[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48487B"
    )
        port map (
      I0 => \code_bullet_r[5]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(55),
      I3 => \code_bullet_r[5]_i_3_n_0\,
      I4 => diff_r(55),
      O => quant_diff_comb(55)
    );
\code_bullet_r[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => abs_diff0(53),
      I1 => abs_diff0(52),
      I2 => abs_diff0(51),
      I3 => abs_diff0(50),
      I4 => abs_diff0(49),
      I5 => abs_diff0(54),
      O => \code_bullet_r[5]_i_2_n_0\
    );
\code_bullet_r[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => diff_r(53),
      I1 => diff_r(51),
      I2 => diff_r(49),
      I3 => diff_r(50),
      I4 => diff_r(52),
      I5 => diff_r(54),
      O => \code_bullet_r[5]_i_3_n_0\
    );
\code_bullet_r[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => \code_bullet_r[5]_i_2_n_0\,
      I1 => abs_diff0(55),
      I2 => diff_r(63),
      I3 => abs_diff0(56),
      I4 => \code_bullet_r[6]_i_2_n_0\,
      I5 => diff_r(56),
      O => quant_diff_comb(56)
    );
\code_bullet_r[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \code_bullet_r[5]_i_3_n_0\,
      I1 => diff_r(55),
      O => \code_bullet_r[6]_i_2_n_0\
    );
\code_bullet_r[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48487B"
    )
        port map (
      I0 => \code_bullet_r[7]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(57),
      I3 => \code_bullet_r[7]_i_3_n_0\,
      I4 => diff_r(57),
      O => quant_diff_comb(57)
    );
\code_bullet_r[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => abs_diff0(55),
      I1 => abs_diff0(53),
      I2 => abs_diff0(52),
      I3 => \code_bullet_r[2]_i_2_n_0\,
      I4 => abs_diff0(54),
      I5 => abs_diff0(56),
      O => \code_bullet_r[7]_i_2_n_0\
    );
\code_bullet_r[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => diff_r(55),
      I1 => \code_bullet_r[5]_i_3_n_0\,
      I2 => diff_r(56),
      O => \code_bullet_r[7]_i_3_n_0\
    );
\code_bullet_r[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => \code_bullet_r[7]_i_2_n_0\,
      I1 => abs_diff0(57),
      I2 => diff_r(63),
      I3 => abs_diff0(58),
      I4 => \code_bullet_r[8]_i_2_n_0\,
      I5 => diff_r(58),
      O => quant_diff_comb(58)
    );
\code_bullet_r[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFFF"
    )
        port map (
      I0 => diff_r(56),
      I1 => \code_bullet_r[5]_i_3_n_0\,
      I2 => diff_r(55),
      I3 => diff_r(57),
      O => \code_bullet_r[8]_i_2_n_0\
    );
\code_bullet_r[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000A2AAA2AAA2AA"
    )
        port map (
      I0 => \^diff_valid_r\,
      I1 => \^quant_code_valid\,
      I2 => code_valid_r_reg_0,
      I3 => lut_valid_r,
      I4 => \^quant_diff_valid\,
      I5 => \code_bullet_r_reg[9]_0\,
      O => \^e\(0)
    );
\code_bullet_r[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA3C553C"
    )
        port map (
      I0 => \code_bullet_r[9]_i_4_n_0\,
      I1 => diff_r(59),
      I2 => \code_bullet_r[9]_i_5_n_0\,
      I3 => diff_r(63),
      I4 => abs_diff0(59),
      O => code_bullet_comb(9)
    );
\code_bullet_r[9]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \code_bullet_r[7]_i_2_n_0\,
      I1 => abs_diff0(57),
      I2 => abs_diff0(58),
      O => \code_bullet_r[9]_i_4_n_0\
    );
\code_bullet_r[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => diff_r(57),
      I1 => diff_r(55),
      I2 => \code_bullet_r[5]_i_3_n_0\,
      I3 => diff_r(56),
      I4 => diff_r(58),
      O => \code_bullet_r[9]_i_5_n_0\
    );
\code_bullet_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(50),
      Q => quant_code(0),
      R => SR(0)
    );
\code_bullet_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(51),
      Q => quant_code(1),
      R => SR(0)
    );
\code_bullet_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(52),
      Q => quant_code(2),
      R => SR(0)
    );
\code_bullet_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(53),
      Q => quant_code(3),
      R => SR(0)
    );
\code_bullet_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(54),
      Q => quant_code(4),
      R => SR(0)
    );
\code_bullet_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(55),
      Q => quant_code(5),
      R => SR(0)
    );
\code_bullet_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(56),
      Q => quant_code(6),
      R => SR(0)
    );
\code_bullet_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(57),
      Q => quant_code(7),
      R => SR(0)
    );
\code_bullet_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(58),
      Q => quant_code(8),
      R => SR(0)
    );
\code_bullet_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => code_bullet_comb(9),
      Q => quant_code(9),
      R => SR(0)
    );
code_valid_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BAAA"
    )
        port map (
      I0 => \^e\(0),
      I1 => code_valid_r_reg_0,
      I2 => lut_valid_r,
      I3 => \^quant_code_valid\,
      O => code_valid_r_i_1_n_0
    );
code_valid_r_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => code_valid_r_i_1_n_0,
      Q => \^quant_code_valid\,
      R => SR(0)
    );
\data_out_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(0),
      Q => quant_data_out(0),
      R => SR(0)
    );
\data_out_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(10),
      Q => quant_data_out(10),
      R => SR(0)
    );
\data_out_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(11),
      Q => quant_data_out(11),
      R => SR(0)
    );
\data_out_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(12),
      Q => quant_data_out(12),
      R => SR(0)
    );
\data_out_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(13),
      Q => quant_data_out(13),
      R => SR(0)
    );
\data_out_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(14),
      Q => quant_data_out(14),
      R => SR(0)
    );
\data_out_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(15),
      Q => quant_data_out(15),
      R => SR(0)
    );
\data_out_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(16),
      Q => quant_data_out(16),
      R => SR(0)
    );
\data_out_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(17),
      Q => quant_data_out(17),
      R => SR(0)
    );
\data_out_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(18),
      Q => quant_data_out(18),
      R => SR(0)
    );
\data_out_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(19),
      Q => quant_data_out(19),
      R => SR(0)
    );
\data_out_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(1),
      Q => quant_data_out(1),
      R => SR(0)
    );
\data_out_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(20),
      Q => quant_data_out(20),
      R => SR(0)
    );
\data_out_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(21),
      Q => quant_data_out(21),
      R => SR(0)
    );
\data_out_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(22),
      Q => quant_data_out(22),
      R => SR(0)
    );
\data_out_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(23),
      Q => quant_data_out(23),
      R => SR(0)
    );
\data_out_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(24),
      Q => quant_data_out(24),
      R => SR(0)
    );
\data_out_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(25),
      Q => quant_data_out(25),
      R => SR(0)
    );
\data_out_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(26),
      Q => quant_data_out(26),
      R => SR(0)
    );
\data_out_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(27),
      Q => quant_data_out(27),
      R => SR(0)
    );
\data_out_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(28),
      Q => quant_data_out(28),
      R => SR(0)
    );
\data_out_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(29),
      Q => quant_data_out(29),
      R => SR(0)
    );
\data_out_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(2),
      Q => quant_data_out(2),
      R => SR(0)
    );
\data_out_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(30),
      Q => quant_data_out(30),
      R => SR(0)
    );
\data_out_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(31),
      Q => quant_data_out(31),
      R => SR(0)
    );
\data_out_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(32),
      Q => quant_data_out(32),
      R => SR(0)
    );
\data_out_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(33),
      Q => quant_data_out(33),
      R => SR(0)
    );
\data_out_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(34),
      Q => quant_data_out(34),
      R => SR(0)
    );
\data_out_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(35),
      Q => quant_data_out(35),
      R => SR(0)
    );
\data_out_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(36),
      Q => quant_data_out(36),
      R => SR(0)
    );
\data_out_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(37),
      Q => quant_data_out(37),
      R => SR(0)
    );
\data_out_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(38),
      Q => quant_data_out(38),
      R => SR(0)
    );
\data_out_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(39),
      Q => quant_data_out(39),
      R => SR(0)
    );
\data_out_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(3),
      Q => quant_data_out(3),
      R => SR(0)
    );
\data_out_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(40),
      Q => quant_data_out(40),
      R => SR(0)
    );
\data_out_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(41),
      Q => quant_data_out(41),
      R => SR(0)
    );
\data_out_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(42),
      Q => quant_data_out(42),
      R => SR(0)
    );
\data_out_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(43),
      Q => quant_data_out(43),
      R => SR(0)
    );
\data_out_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(44),
      Q => quant_data_out(44),
      R => SR(0)
    );
\data_out_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(45),
      Q => quant_data_out(45),
      R => SR(0)
    );
\data_out_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(46),
      Q => quant_data_out(46),
      R => SR(0)
    );
\data_out_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(47),
      Q => quant_data_out(47),
      R => SR(0)
    );
\data_out_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(48),
      Q => quant_data_out(48),
      R => SR(0)
    );
\data_out_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(49),
      Q => quant_data_out(49),
      R => SR(0)
    );
\data_out_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(4),
      Q => quant_data_out(4),
      R => SR(0)
    );
\data_out_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(50),
      Q => quant_data_out(50),
      R => SR(0)
    );
\data_out_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(51),
      Q => quant_data_out(51),
      R => SR(0)
    );
\data_out_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(52),
      Q => quant_data_out(52),
      R => SR(0)
    );
\data_out_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(53),
      Q => quant_data_out(53),
      R => SR(0)
    );
\data_out_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(54),
      Q => quant_data_out(54),
      R => SR(0)
    );
\data_out_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(55),
      Q => quant_data_out(55),
      R => SR(0)
    );
\data_out_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(56),
      Q => quant_data_out(56),
      R => SR(0)
    );
\data_out_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(57),
      Q => quant_data_out(57),
      R => SR(0)
    );
\data_out_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(58),
      Q => quant_data_out(58),
      R => SR(0)
    );
\data_out_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(59),
      Q => quant_data_out(59),
      R => SR(0)
    );
\data_out_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(5),
      Q => quant_data_out(5),
      R => SR(0)
    );
\data_out_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(60),
      Q => quant_data_out(60),
      R => SR(0)
    );
\data_out_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(61),
      Q => quant_data_out(61),
      R => SR(0)
    );
\data_out_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(62),
      Q => quant_data_out(62),
      R => SR(0)
    );
\data_out_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(63),
      Q => quant_data_out(63),
      R => SR(0)
    );
\data_out_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(6),
      Q => quant_data_out(6),
      R => SR(0)
    );
\data_out_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(7),
      Q => quant_data_out(7),
      R => SR(0)
    );
\data_out_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(8),
      Q => quant_data_out(8),
      R => SR(0)
    );
\data_out_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => data_r(9),
      Q => quant_data_out(9),
      R => SR(0)
    );
\data_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(0),
      Q => data_r(0),
      R => SR(0)
    );
\data_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(10),
      Q => data_r(10),
      R => SR(0)
    );
\data_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(11),
      Q => data_r(11),
      R => SR(0)
    );
\data_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(12),
      Q => data_r(12),
      R => SR(0)
    );
\data_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(13),
      Q => data_r(13),
      R => SR(0)
    );
\data_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(14),
      Q => data_r(14),
      R => SR(0)
    );
\data_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(15),
      Q => data_r(15),
      R => SR(0)
    );
\data_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(16),
      Q => data_r(16),
      R => SR(0)
    );
\data_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(17),
      Q => data_r(17),
      R => SR(0)
    );
\data_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(18),
      Q => data_r(18),
      R => SR(0)
    );
\data_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(19),
      Q => data_r(19),
      R => SR(0)
    );
\data_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(1),
      Q => data_r(1),
      R => SR(0)
    );
\data_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(20),
      Q => data_r(20),
      R => SR(0)
    );
\data_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(21),
      Q => data_r(21),
      R => SR(0)
    );
\data_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(22),
      Q => data_r(22),
      R => SR(0)
    );
\data_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(23),
      Q => data_r(23),
      R => SR(0)
    );
\data_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(24),
      Q => data_r(24),
      R => SR(0)
    );
\data_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(25),
      Q => data_r(25),
      R => SR(0)
    );
\data_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(26),
      Q => data_r(26),
      R => SR(0)
    );
\data_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(27),
      Q => data_r(27),
      R => SR(0)
    );
\data_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(28),
      Q => data_r(28),
      R => SR(0)
    );
\data_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(29),
      Q => data_r(29),
      R => SR(0)
    );
\data_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(2),
      Q => data_r(2),
      R => SR(0)
    );
\data_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(30),
      Q => data_r(30),
      R => SR(0)
    );
\data_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(31),
      Q => data_r(31),
      R => SR(0)
    );
\data_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(32),
      Q => data_r(32),
      R => SR(0)
    );
\data_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(33),
      Q => data_r(33),
      R => SR(0)
    );
\data_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(34),
      Q => data_r(34),
      R => SR(0)
    );
\data_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(35),
      Q => data_r(35),
      R => SR(0)
    );
\data_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(36),
      Q => data_r(36),
      R => SR(0)
    );
\data_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(37),
      Q => data_r(37),
      R => SR(0)
    );
\data_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(38),
      Q => data_r(38),
      R => SR(0)
    );
\data_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(39),
      Q => data_r(39),
      R => SR(0)
    );
\data_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(3),
      Q => data_r(3),
      R => SR(0)
    );
\data_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(40),
      Q => data_r(40),
      R => SR(0)
    );
\data_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(41),
      Q => data_r(41),
      R => SR(0)
    );
\data_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(42),
      Q => data_r(42),
      R => SR(0)
    );
\data_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(43),
      Q => data_r(43),
      R => SR(0)
    );
\data_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(44),
      Q => data_r(44),
      R => SR(0)
    );
\data_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(45),
      Q => data_r(45),
      R => SR(0)
    );
\data_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(46),
      Q => data_r(46),
      R => SR(0)
    );
\data_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(47),
      Q => data_r(47),
      R => SR(0)
    );
\data_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(48),
      Q => data_r(48),
      R => SR(0)
    );
\data_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(49),
      Q => data_r(49),
      R => SR(0)
    );
\data_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(4),
      Q => data_r(4),
      R => SR(0)
    );
\data_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(50),
      Q => data_r(50),
      R => SR(0)
    );
\data_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(51),
      Q => data_r(51),
      R => SR(0)
    );
\data_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(52),
      Q => data_r(52),
      R => SR(0)
    );
\data_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(53),
      Q => data_r(53),
      R => SR(0)
    );
\data_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(54),
      Q => data_r(54),
      R => SR(0)
    );
\data_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(55),
      Q => data_r(55),
      R => SR(0)
    );
\data_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(56),
      Q => data_r(56),
      R => SR(0)
    );
\data_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(57),
      Q => data_r(57),
      R => SR(0)
    );
\data_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(58),
      Q => data_r(58),
      R => SR(0)
    );
\data_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(59),
      Q => data_r(59),
      R => SR(0)
    );
\data_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(5),
      Q => data_r(5),
      R => SR(0)
    );
\data_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(60),
      Q => data_r(60),
      R => SR(0)
    );
\data_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(61),
      Q => data_r(61),
      R => SR(0)
    );
\data_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(62),
      Q => data_r(62),
      R => SR(0)
    );
\data_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(63),
      Q => data_r(63),
      R => SR(0)
    );
\data_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(6),
      Q => data_r(6),
      R => SR(0)
    );
\data_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(7),
      Q => data_r(7),
      R => SR(0)
    );
\data_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(8),
      Q => data_r(8),
      R => SR(0)
    );
\data_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \data_r_reg[63]_0\(9),
      Q => data_r(9),
      R => SR(0)
    );
data_reg_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(9),
      O => is_quantizable_r_reg_0(9)
    );
data_reg_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(0),
      O => is_quantizable_r_reg_0(0)
    );
data_reg_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(8),
      O => is_quantizable_r_reg_0(8)
    );
data_reg_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(7),
      O => is_quantizable_r_reg_0(7)
    );
data_reg_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(6),
      O => is_quantizable_r_reg_0(6)
    );
data_reg_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(5),
      O => is_quantizable_r_reg_0(5)
    );
data_reg_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(4),
      O => is_quantizable_r_reg_0(4)
    );
data_reg_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(3),
      O => is_quantizable_r_reg_0(3)
    );
data_reg_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(2),
      O => is_quantizable_r_reg_0(2)
    );
data_reg_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_is_quantizable_fb,
      I1 => quant_code(1),
      O => is_quantizable_r_reg_0(1)
    );
\diff_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(0),
      Q => diff_r(0),
      R => SR(0)
    );
\diff_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(10),
      Q => diff_r(10),
      R => SR(0)
    );
\diff_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(11),
      Q => diff_r(11),
      R => SR(0)
    );
\diff_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(12),
      Q => diff_r(12),
      R => SR(0)
    );
\diff_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(13),
      Q => diff_r(13),
      R => SR(0)
    );
\diff_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(14),
      Q => diff_r(14),
      R => SR(0)
    );
\diff_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(15),
      Q => diff_r(15),
      R => SR(0)
    );
\diff_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(16),
      Q => diff_r(16),
      R => SR(0)
    );
\diff_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(17),
      Q => diff_r(17),
      R => SR(0)
    );
\diff_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(18),
      Q => diff_r(18),
      R => SR(0)
    );
\diff_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(19),
      Q => diff_r(19),
      R => SR(0)
    );
\diff_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(1),
      Q => diff_r(1),
      R => SR(0)
    );
\diff_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(20),
      Q => diff_r(20),
      R => SR(0)
    );
\diff_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(21),
      Q => diff_r(21),
      R => SR(0)
    );
\diff_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(22),
      Q => diff_r(22),
      R => SR(0)
    );
\diff_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(23),
      Q => diff_r(23),
      R => SR(0)
    );
\diff_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(24),
      Q => diff_r(24),
      R => SR(0)
    );
\diff_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(25),
      Q => diff_r(25),
      R => SR(0)
    );
\diff_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(26),
      Q => diff_r(26),
      R => SR(0)
    );
\diff_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(27),
      Q => diff_r(27),
      R => SR(0)
    );
\diff_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(28),
      Q => diff_r(28),
      R => SR(0)
    );
\diff_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(29),
      Q => diff_r(29),
      R => SR(0)
    );
\diff_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(2),
      Q => diff_r(2),
      R => SR(0)
    );
\diff_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(30),
      Q => diff_r(30),
      R => SR(0)
    );
\diff_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(31),
      Q => diff_r(31),
      R => SR(0)
    );
\diff_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(32),
      Q => diff_r(32),
      R => SR(0)
    );
\diff_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(33),
      Q => diff_r(33),
      R => SR(0)
    );
\diff_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(34),
      Q => diff_r(34),
      R => SR(0)
    );
\diff_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(35),
      Q => diff_r(35),
      R => SR(0)
    );
\diff_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(36),
      Q => diff_r(36),
      R => SR(0)
    );
\diff_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(37),
      Q => diff_r(37),
      R => SR(0)
    );
\diff_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(38),
      Q => diff_r(38),
      R => SR(0)
    );
\diff_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(39),
      Q => diff_r(39),
      R => SR(0)
    );
\diff_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(3),
      Q => diff_r(3),
      R => SR(0)
    );
\diff_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(40),
      Q => diff_r(40),
      R => SR(0)
    );
\diff_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(41),
      Q => diff_r(41),
      R => SR(0)
    );
\diff_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(42),
      Q => diff_r(42),
      R => SR(0)
    );
\diff_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(43),
      Q => diff_r(43),
      R => SR(0)
    );
\diff_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(44),
      Q => diff_r(44),
      R => SR(0)
    );
\diff_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(45),
      Q => diff_r(45),
      R => SR(0)
    );
\diff_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(46),
      Q => diff_r(46),
      R => SR(0)
    );
\diff_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(47),
      Q => diff_r(47),
      R => SR(0)
    );
\diff_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(48),
      Q => diff_r(48),
      R => SR(0)
    );
\diff_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(49),
      Q => diff_r(49),
      R => SR(0)
    );
\diff_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(4),
      Q => diff_r(4),
      R => SR(0)
    );
\diff_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(50),
      Q => diff_r(50),
      R => SR(0)
    );
\diff_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(51),
      Q => diff_r(51),
      R => SR(0)
    );
\diff_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(52),
      Q => diff_r(52),
      R => SR(0)
    );
\diff_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(53),
      Q => diff_r(53),
      R => SR(0)
    );
\diff_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(54),
      Q => diff_r(54),
      R => SR(0)
    );
\diff_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(55),
      Q => diff_r(55),
      R => SR(0)
    );
\diff_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(56),
      Q => diff_r(56),
      R => SR(0)
    );
\diff_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(57),
      Q => diff_r(57),
      R => SR(0)
    );
\diff_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(58),
      Q => diff_r(58),
      R => SR(0)
    );
\diff_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(59),
      Q => diff_r(59),
      R => SR(0)
    );
\diff_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(5),
      Q => diff_r(5),
      R => SR(0)
    );
\diff_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(60),
      Q => diff_r(60),
      R => SR(0)
    );
\diff_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(61),
      Q => diff_r(61),
      R => SR(0)
    );
\diff_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(62),
      Q => diff_r(62),
      R => SR(0)
    );
\diff_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(63),
      Q => diff_r(63),
      R => SR(0)
    );
\diff_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(6),
      Q => diff_r(6),
      R => SR(0)
    );
\diff_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(7),
      Q => diff_r(7),
      R => SR(0)
    );
\diff_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(8),
      Q => diff_r(8),
      R => SR(0)
    );
\diff_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \diff_r_reg[63]_1\(9),
      Q => diff_r(9),
      R => SR(0)
    );
diff_valid_r_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => diff_valid_r_reg_0,
      Q => \^diff_valid_r\,
      R => SR(0)
    );
is_quantizable_r_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => capacity_ok,
      I1 => overbound_ok,
      O => is_quantizable_comb
    );
is_quantizable_r_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => is_quantizable_comb,
      Q => quant_is_quantizable_fb,
      R => SR(0)
    );
\outlier_value[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(0),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(0)
    );
\outlier_value[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(10),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(10)
    );
\outlier_value[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(11),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(11)
    );
\outlier_value[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(12),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(12)
    );
\outlier_value[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(13),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(13)
    );
\outlier_value[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(14),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(14)
    );
\outlier_value[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(15),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(15)
    );
\outlier_value[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(16),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(16)
    );
\outlier_value[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(17),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(17)
    );
\outlier_value[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(18),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(18)
    );
\outlier_value[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(19),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(19)
    );
\outlier_value[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(1),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(1)
    );
\outlier_value[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(20),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(20)
    );
\outlier_value[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(21),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(21)
    );
\outlier_value[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(22),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(22)
    );
\outlier_value[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(23),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(23)
    );
\outlier_value[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(24),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(24)
    );
\outlier_value[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(25),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(25)
    );
\outlier_value[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(26),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(26)
    );
\outlier_value[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(27),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(27)
    );
\outlier_value[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(28),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(28)
    );
\outlier_value[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(29),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(29)
    );
\outlier_value[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(2),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(2)
    );
\outlier_value[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(30),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(30)
    );
\outlier_value[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(31),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(31)
    );
\outlier_value[32]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(32),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(32)
    );
\outlier_value[33]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(33),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(33)
    );
\outlier_value[34]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(34),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(34)
    );
\outlier_value[35]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(35),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(35)
    );
\outlier_value[36]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(36),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(36)
    );
\outlier_value[37]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(37),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(37)
    );
\outlier_value[38]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(38),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(38)
    );
\outlier_value[39]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(39),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(39)
    );
\outlier_value[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(3),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(3)
    );
\outlier_value[40]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(40),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(40)
    );
\outlier_value[41]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(41),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(41)
    );
\outlier_value[42]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(42),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(42)
    );
\outlier_value[43]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(43),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(43)
    );
\outlier_value[44]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(44),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(44)
    );
\outlier_value[45]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(45),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(45)
    );
\outlier_value[46]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(46),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(46)
    );
\outlier_value[47]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(47),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(47)
    );
\outlier_value[48]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(48),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(48)
    );
\outlier_value[49]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(49),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(49)
    );
\outlier_value[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(4),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(4)
    );
\outlier_value[50]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(50),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(50)
    );
\outlier_value[51]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(51),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(51)
    );
\outlier_value[52]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(52),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(52)
    );
\outlier_value[53]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(53),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(53)
    );
\outlier_value[54]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(54),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(54)
    );
\outlier_value[55]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(55),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(55)
    );
\outlier_value[56]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(56),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(56)
    );
\outlier_value[57]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(57),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(57)
    );
\outlier_value[58]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(58),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(58)
    );
\outlier_value[59]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(59),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(59)
    );
\outlier_value[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(5),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(5)
    );
\outlier_value[60]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(60),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(60)
    );
\outlier_value[61]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(61),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(61)
    );
\outlier_value[62]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(62),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(62)
    );
\outlier_value[63]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(63),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(63)
    );
\outlier_value[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(6),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(6)
    );
\outlier_value[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(7),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(7)
    );
\outlier_value[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(8),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(8)
    );
\outlier_value[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => quant_data_out(9),
      I1 => outlier_valid01_out,
      O => \data_out_r_reg[63]_0\(9)
    );
overbound_ok_carry: unisim.vcomponents.CARRY8
     port map (
      CI => overbound_ok_carry_i_1_n_0,
      CI_TOP => '0',
      CO(7) => overbound_ok_carry_n_0,
      CO(6) => overbound_ok_carry_n_1,
      CO(5) => overbound_ok_carry_n_2,
      CO(4) => overbound_ok_carry_n_3,
      CO(3) => overbound_ok_carry_n_4,
      CO(2) => overbound_ok_carry_n_5,
      CO(1) => overbound_ok_carry_n_6,
      CO(0) => overbound_ok_carry_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => NLW_overbound_ok_carry_O_UNCONNECTED(7 downto 0),
      S(7) => overbound_ok_carry_i_2_n_0,
      S(6) => overbound_ok_carry_i_3_n_0,
      S(5) => overbound_ok_carry_i_4_n_0,
      S(4) => overbound_ok_carry_i_5_n_0,
      S(3) => overbound_ok_carry_i_6_n_0,
      S(2) => overbound_ok_carry_i_7_n_0,
      S(1) => overbound_ok_carry_i_8_n_0,
      S(0) => overbound_ok_carry_i_9_n_0
    );
\overbound_ok_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => overbound_ok_carry_n_0,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__0_n_0\,
      CO(6) => \overbound_ok_carry__0_n_1\,
      CO(5) => \overbound_ok_carry__0_n_2\,
      CO(4) => \overbound_ok_carry__0_n_3\,
      CO(3) => \overbound_ok_carry__0_n_4\,
      CO(2) => \overbound_ok_carry__0_n_5\,
      CO(1) => \overbound_ok_carry__0_n_6\,
      CO(0) => \overbound_ok_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_overbound_ok_carry__0_O_UNCONNECTED\(7 downto 0),
      S(7) => \overbound_ok_carry__0_i_1_n_0\,
      S(6) => \overbound_ok_carry__0_i_2_n_0\,
      S(5) => \overbound_ok_carry__0_i_3_n_0\,
      S(4) => \overbound_ok_carry__0_i_4_n_0\,
      S(3) => \overbound_ok_carry__0_i_5_n_0\,
      S(2) => \overbound_ok_carry__0_i_6_n_0\,
      S(1) => \overbound_ok_carry__0_i_7_n_0\,
      S(0) => \overbound_ok_carry__0_i_8_n_0\
    );
\overbound_ok_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(32),
      I1 => abs_recon_error0(33),
      I2 => recon_error(63),
      I3 => recon_error(32),
      I4 => recon_error(33),
      O => \overbound_ok_carry__0_i_1_n_0\
    );
\overbound_ok_carry__0_i_10\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__0_i_9_n_0\,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__0_i_10_n_0\,
      CO(6) => \overbound_ok_carry__0_i_10_n_1\,
      CO(5) => \overbound_ok_carry__0_i_10_n_2\,
      CO(4) => \overbound_ok_carry__0_i_10_n_3\,
      CO(3) => \overbound_ok_carry__0_i_10_n_4\,
      CO(2) => \overbound_ok_carry__0_i_10_n_5\,
      CO(1) => \overbound_ok_carry__0_i_10_n_6\,
      CO(0) => \overbound_ok_carry__0_i_10_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(40 downto 33),
      S(7) => \overbound_ok_carry__0_i_19_n_0\,
      S(6) => \overbound_ok_carry__0_i_20_n_0\,
      S(5) => \overbound_ok_carry__0_i_21_n_0\,
      S(4) => \overbound_ok_carry__0_i_22_n_0\,
      S(3) => \overbound_ok_carry__0_i_23_n_0\,
      S(2) => \overbound_ok_carry__0_i_24_n_0\,
      S(1) => \overbound_ok_carry__0_i_25_n_0\,
      S(0) => \overbound_ok_carry__0_i_26_n_0\
    );
\overbound_ok_carry__0_i_11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(32),
      O => \overbound_ok_carry__0_i_11_n_0\
    );
\overbound_ok_carry__0_i_12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(31),
      O => \overbound_ok_carry__0_i_12_n_0\
    );
\overbound_ok_carry__0_i_13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(30),
      O => \overbound_ok_carry__0_i_13_n_0\
    );
\overbound_ok_carry__0_i_14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(29),
      O => \overbound_ok_carry__0_i_14_n_0\
    );
\overbound_ok_carry__0_i_15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(28),
      O => \overbound_ok_carry__0_i_15_n_0\
    );
\overbound_ok_carry__0_i_16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(27),
      O => \overbound_ok_carry__0_i_16_n_0\
    );
\overbound_ok_carry__0_i_17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(26),
      O => \overbound_ok_carry__0_i_17_n_0\
    );
\overbound_ok_carry__0_i_18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(25),
      O => \overbound_ok_carry__0_i_18_n_0\
    );
\overbound_ok_carry__0_i_19\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(40),
      O => \overbound_ok_carry__0_i_19_n_0\
    );
\overbound_ok_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(30),
      I1 => abs_recon_error0(31),
      I2 => recon_error(63),
      I3 => recon_error(30),
      I4 => recon_error(31),
      O => \overbound_ok_carry__0_i_2_n_0\
    );
\overbound_ok_carry__0_i_20\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(39),
      O => \overbound_ok_carry__0_i_20_n_0\
    );
\overbound_ok_carry__0_i_21\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(38),
      O => \overbound_ok_carry__0_i_21_n_0\
    );
\overbound_ok_carry__0_i_22\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(37),
      O => \overbound_ok_carry__0_i_22_n_0\
    );
\overbound_ok_carry__0_i_23\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(36),
      O => \overbound_ok_carry__0_i_23_n_0\
    );
\overbound_ok_carry__0_i_24\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(35),
      O => \overbound_ok_carry__0_i_24_n_0\
    );
\overbound_ok_carry__0_i_25\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(34),
      O => \overbound_ok_carry__0_i_25_n_0\
    );
\overbound_ok_carry__0_i_26\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(33),
      O => \overbound_ok_carry__0_i_26_n_0\
    );
\overbound_ok_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(28),
      I1 => abs_recon_error0(29),
      I2 => recon_error(63),
      I3 => recon_error(28),
      I4 => recon_error(29),
      O => \overbound_ok_carry__0_i_3_n_0\
    );
\overbound_ok_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(26),
      I1 => abs_recon_error0(27),
      I2 => recon_error(63),
      I3 => recon_error(26),
      I4 => recon_error(27),
      O => \overbound_ok_carry__0_i_4_n_0\
    );
\overbound_ok_carry__0_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(24),
      I1 => abs_recon_error0(25),
      I2 => recon_error(63),
      I3 => recon_error(24),
      I4 => recon_error(25),
      O => \overbound_ok_carry__0_i_5_n_0\
    );
\overbound_ok_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(22),
      I1 => abs_recon_error0(23),
      I2 => recon_error(63),
      I3 => recon_error(22),
      I4 => recon_error(23),
      O => \overbound_ok_carry__0_i_6_n_0\
    );
\overbound_ok_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(20),
      I1 => abs_recon_error0(21),
      I2 => recon_error(63),
      I3 => recon_error(20),
      I4 => recon_error(21),
      O => \overbound_ok_carry__0_i_7_n_0\
    );
\overbound_ok_carry__0_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(18),
      I1 => abs_recon_error0(19),
      I2 => recon_error(63),
      I3 => recon_error(18),
      I4 => recon_error(19),
      O => \overbound_ok_carry__0_i_8_n_0\
    );
\overbound_ok_carry__0_i_9\: unisim.vcomponents.CARRY8
     port map (
      CI => overbound_ok_carry_i_12_n_0,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__0_i_9_n_0\,
      CO(6) => \overbound_ok_carry__0_i_9_n_1\,
      CO(5) => \overbound_ok_carry__0_i_9_n_2\,
      CO(4) => \overbound_ok_carry__0_i_9_n_3\,
      CO(3) => \overbound_ok_carry__0_i_9_n_4\,
      CO(2) => \overbound_ok_carry__0_i_9_n_5\,
      CO(1) => \overbound_ok_carry__0_i_9_n_6\,
      CO(0) => \overbound_ok_carry__0_i_9_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(32 downto 25),
      S(7) => \overbound_ok_carry__0_i_11_n_0\,
      S(6) => \overbound_ok_carry__0_i_12_n_0\,
      S(5) => \overbound_ok_carry__0_i_13_n_0\,
      S(4) => \overbound_ok_carry__0_i_14_n_0\,
      S(3) => \overbound_ok_carry__0_i_15_n_0\,
      S(2) => \overbound_ok_carry__0_i_16_n_0\,
      S(1) => \overbound_ok_carry__0_i_17_n_0\,
      S(0) => \overbound_ok_carry__0_i_18_n_0\
    );
\overbound_ok_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__1_n_0\,
      CO(6) => \overbound_ok_carry__1_n_1\,
      CO(5) => \overbound_ok_carry__1_n_2\,
      CO(4) => \overbound_ok_carry__1_n_3\,
      CO(3) => \overbound_ok_carry__1_n_4\,
      CO(2) => \overbound_ok_carry__1_n_5\,
      CO(1) => \overbound_ok_carry__1_n_6\,
      CO(0) => \overbound_ok_carry__1_n_7\,
      DI(7) => \overbound_ok_carry__1_i_1_n_0\,
      DI(6 downto 0) => B"0000000",
      O(7 downto 0) => \NLW_overbound_ok_carry__1_O_UNCONNECTED\(7 downto 0),
      S(7) => \overbound_ok_carry__1_i_2_n_0\,
      S(6) => \overbound_ok_carry__1_i_3_n_0\,
      S(5) => \overbound_ok_carry__1_i_4_n_0\,
      S(4) => \overbound_ok_carry__1_i_5_n_0\,
      S(3) => \overbound_ok_carry__1_i_6_n_0\,
      S(2) => \overbound_ok_carry__1_i_7_n_0\,
      S(1) => \overbound_ok_carry__1_i_8_n_0\,
      S(0) => \overbound_ok_carry__1_i_9_n_0\
    );
\overbound_ok_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"47"
    )
        port map (
      I0 => abs_recon_error0(49),
      I1 => recon_error(63),
      I2 => recon_error(49),
      O => \overbound_ok_carry__1_i_1_n_0\
    );
\overbound_ok_carry__1_i_10\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__1_i_11_n_0\,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__1_i_10_n_0\,
      CO(6) => \overbound_ok_carry__1_i_10_n_1\,
      CO(5) => \overbound_ok_carry__1_i_10_n_2\,
      CO(4) => \overbound_ok_carry__1_i_10_n_3\,
      CO(3) => \overbound_ok_carry__1_i_10_n_4\,
      CO(2) => \overbound_ok_carry__1_i_10_n_5\,
      CO(1) => \overbound_ok_carry__1_i_10_n_6\,
      CO(0) => \overbound_ok_carry__1_i_10_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(56 downto 49),
      S(7) => \overbound_ok_carry__1_i_12_n_0\,
      S(6) => \overbound_ok_carry__1_i_13_n_0\,
      S(5) => \overbound_ok_carry__1_i_14_n_0\,
      S(4) => \overbound_ok_carry__1_i_15_n_0\,
      S(3) => \overbound_ok_carry__1_i_16_n_0\,
      S(2) => \overbound_ok_carry__1_i_17_n_0\,
      S(1) => \overbound_ok_carry__1_i_18_n_0\,
      S(0) => \overbound_ok_carry__1_i_19_n_0\
    );
\overbound_ok_carry__1_i_11\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__0_i_10_n_0\,
      CI_TOP => '0',
      CO(7) => \overbound_ok_carry__1_i_11_n_0\,
      CO(6) => \overbound_ok_carry__1_i_11_n_1\,
      CO(5) => \overbound_ok_carry__1_i_11_n_2\,
      CO(4) => \overbound_ok_carry__1_i_11_n_3\,
      CO(3) => \overbound_ok_carry__1_i_11_n_4\,
      CO(2) => \overbound_ok_carry__1_i_11_n_5\,
      CO(1) => \overbound_ok_carry__1_i_11_n_6\,
      CO(0) => \overbound_ok_carry__1_i_11_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(48 downto 41),
      S(7) => \overbound_ok_carry__1_i_20_n_0\,
      S(6) => \overbound_ok_carry__1_i_21_n_0\,
      S(5) => \overbound_ok_carry__1_i_22_n_0\,
      S(4) => \overbound_ok_carry__1_i_23_n_0\,
      S(3) => \overbound_ok_carry__1_i_24_n_0\,
      S(2) => \overbound_ok_carry__1_i_25_n_0\,
      S(1) => \overbound_ok_carry__1_i_26_n_0\,
      S(0) => \overbound_ok_carry__1_i_27_n_0\
    );
\overbound_ok_carry__1_i_12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(56),
      O => \overbound_ok_carry__1_i_12_n_0\
    );
\overbound_ok_carry__1_i_13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(55),
      O => \overbound_ok_carry__1_i_13_n_0\
    );
\overbound_ok_carry__1_i_14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(54),
      O => \overbound_ok_carry__1_i_14_n_0\
    );
\overbound_ok_carry__1_i_15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(53),
      O => \overbound_ok_carry__1_i_15_n_0\
    );
\overbound_ok_carry__1_i_16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(52),
      O => \overbound_ok_carry__1_i_16_n_0\
    );
\overbound_ok_carry__1_i_17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(51),
      O => \overbound_ok_carry__1_i_17_n_0\
    );
\overbound_ok_carry__1_i_18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(50),
      O => \overbound_ok_carry__1_i_18_n_0\
    );
\overbound_ok_carry__1_i_19\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(49),
      O => \overbound_ok_carry__1_i_19_n_0\
    );
\overbound_ok_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => abs_recon_error0(49),
      I1 => abs_recon_error0(48),
      I2 => recon_error(63),
      I3 => recon_error(49),
      I4 => recon_error(48),
      O => \overbound_ok_carry__1_i_2_n_0\
    );
\overbound_ok_carry__1_i_20\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(48),
      O => \overbound_ok_carry__1_i_20_n_0\
    );
\overbound_ok_carry__1_i_21\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(47),
      O => \overbound_ok_carry__1_i_21_n_0\
    );
\overbound_ok_carry__1_i_22\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(46),
      O => \overbound_ok_carry__1_i_22_n_0\
    );
\overbound_ok_carry__1_i_23\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(45),
      O => \overbound_ok_carry__1_i_23_n_0\
    );
\overbound_ok_carry__1_i_24\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(44),
      O => \overbound_ok_carry__1_i_24_n_0\
    );
\overbound_ok_carry__1_i_25\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(43),
      O => \overbound_ok_carry__1_i_25_n_0\
    );
\overbound_ok_carry__1_i_26\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(42),
      O => \overbound_ok_carry__1_i_26_n_0\
    );
\overbound_ok_carry__1_i_27\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(41),
      O => \overbound_ok_carry__1_i_27_n_0\
    );
\overbound_ok_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(46),
      I1 => abs_recon_error0(47),
      I2 => recon_error(63),
      I3 => recon_error(46),
      I4 => recon_error(47),
      O => \overbound_ok_carry__1_i_3_n_0\
    );
\overbound_ok_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(44),
      I1 => abs_recon_error0(45),
      I2 => recon_error(63),
      I3 => recon_error(44),
      I4 => recon_error(45),
      O => \overbound_ok_carry__1_i_4_n_0\
    );
\overbound_ok_carry__1_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(42),
      I1 => abs_recon_error0(43),
      I2 => recon_error(63),
      I3 => recon_error(42),
      I4 => recon_error(43),
      O => \overbound_ok_carry__1_i_5_n_0\
    );
\overbound_ok_carry__1_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(40),
      I1 => abs_recon_error0(41),
      I2 => recon_error(63),
      I3 => recon_error(40),
      I4 => recon_error(41),
      O => \overbound_ok_carry__1_i_6_n_0\
    );
\overbound_ok_carry__1_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(38),
      I1 => abs_recon_error0(39),
      I2 => recon_error(63),
      I3 => recon_error(38),
      I4 => recon_error(39),
      O => \overbound_ok_carry__1_i_7_n_0\
    );
\overbound_ok_carry__1_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(36),
      I1 => abs_recon_error0(37),
      I2 => recon_error(63),
      I3 => recon_error(36),
      I4 => recon_error(37),
      O => \overbound_ok_carry__1_i_8_n_0\
    );
\overbound_ok_carry__1_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(34),
      I1 => abs_recon_error0(35),
      I2 => recon_error(63),
      I3 => recon_error(34),
      I4 => recon_error(35),
      O => \overbound_ok_carry__1_i_9_n_0\
    );
\overbound_ok_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_overbound_ok_carry__2_CO_UNCONNECTED\(7),
      CO(6) => overbound_ok,
      CO(5) => \overbound_ok_carry__2_n_2\,
      CO(4) => \overbound_ok_carry__2_n_3\,
      CO(3) => \overbound_ok_carry__2_n_4\,
      CO(2) => \overbound_ok_carry__2_n_5\,
      CO(1) => \overbound_ok_carry__2_n_6\,
      CO(0) => \overbound_ok_carry__2_n_7\,
      DI(7) => '0',
      DI(6) => abs_recon_error(63),
      DI(5 downto 0) => B"000000",
      O(7 downto 0) => \NLW_overbound_ok_carry__2_O_UNCONNECTED\(7 downto 0),
      S(7) => '0',
      S(6) => \overbound_ok_carry__2_i_2_n_0\,
      S(5) => \overbound_ok_carry__2_i_3_n_0\,
      S(4) => \overbound_ok_carry__2_i_4_n_0\,
      S(3) => \overbound_ok_carry__2_i_5_n_0\,
      S(2) => \overbound_ok_carry__2_i_6_n_0\,
      S(1) => \overbound_ok_carry__2_i_7_n_0\,
      S(0) => \overbound_ok_carry__2_i_8_n_0\
    );
\overbound_ok_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => abs_recon_error0(63),
      I1 => recon_error(63),
      O => abs_recon_error(63)
    );
\overbound_ok_carry__2_i_10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(63),
      O => \overbound_ok_carry__2_i_10_n_0\
    );
\overbound_ok_carry__2_i_11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(62),
      O => \overbound_ok_carry__2_i_11_n_0\
    );
\overbound_ok_carry__2_i_12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(61),
      O => \overbound_ok_carry__2_i_12_n_0\
    );
\overbound_ok_carry__2_i_13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(60),
      O => \overbound_ok_carry__2_i_13_n_0\
    );
\overbound_ok_carry__2_i_14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(59),
      O => \overbound_ok_carry__2_i_14_n_0\
    );
\overbound_ok_carry__2_i_15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(58),
      O => \overbound_ok_carry__2_i_15_n_0\
    );
\overbound_ok_carry__2_i_16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(57),
      O => \overbound_ok_carry__2_i_16_n_0\
    );
\overbound_ok_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"101F"
    )
        port map (
      I0 => abs_recon_error0(62),
      I1 => abs_recon_error0(63),
      I2 => recon_error(63),
      I3 => recon_error(62),
      O => \overbound_ok_carry__2_i_2_n_0\
    );
\overbound_ok_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(60),
      I1 => abs_recon_error0(61),
      I2 => recon_error(63),
      I3 => recon_error(60),
      I4 => recon_error(61),
      O => \overbound_ok_carry__2_i_3_n_0\
    );
\overbound_ok_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(58),
      I1 => abs_recon_error0(59),
      I2 => recon_error(63),
      I3 => recon_error(58),
      I4 => recon_error(59),
      O => \overbound_ok_carry__2_i_4_n_0\
    );
\overbound_ok_carry__2_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(56),
      I1 => abs_recon_error0(57),
      I2 => recon_error(63),
      I3 => recon_error(56),
      I4 => recon_error(57),
      O => \overbound_ok_carry__2_i_5_n_0\
    );
\overbound_ok_carry__2_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(54),
      I1 => abs_recon_error0(55),
      I2 => recon_error(63),
      I3 => recon_error(54),
      I4 => recon_error(55),
      O => \overbound_ok_carry__2_i_6_n_0\
    );
\overbound_ok_carry__2_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(52),
      I1 => abs_recon_error0(53),
      I2 => recon_error(63),
      I3 => recon_error(52),
      I4 => recon_error(53),
      O => \overbound_ok_carry__2_i_7_n_0\
    );
\overbound_ok_carry__2_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(50),
      I1 => abs_recon_error0(51),
      I2 => recon_error(63),
      I3 => recon_error(50),
      I4 => recon_error(51),
      O => \overbound_ok_carry__2_i_8_n_0\
    );
\overbound_ok_carry__2_i_9\: unisim.vcomponents.CARRY8
     port map (
      CI => \overbound_ok_carry__1_i_10_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_overbound_ok_carry__2_i_9_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \overbound_ok_carry__2_i_9_n_2\,
      CO(4) => \overbound_ok_carry__2_i_9_n_3\,
      CO(3) => \overbound_ok_carry__2_i_9_n_4\,
      CO(2) => \overbound_ok_carry__2_i_9_n_5\,
      CO(1) => \overbound_ok_carry__2_i_9_n_6\,
      CO(0) => \overbound_ok_carry__2_i_9_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_overbound_ok_carry__2_i_9_O_UNCONNECTED\(7),
      O(6 downto 0) => abs_recon_error0(63 downto 57),
      S(7) => '0',
      S(6) => \overbound_ok_carry__2_i_10_n_0\,
      S(5) => \overbound_ok_carry__2_i_11_n_0\,
      S(4) => \overbound_ok_carry__2_i_12_n_0\,
      S(3) => \overbound_ok_carry__2_i_13_n_0\,
      S(2) => \overbound_ok_carry__2_i_14_n_0\,
      S(1) => \overbound_ok_carry__2_i_15_n_0\,
      S(0) => \overbound_ok_carry__2_i_16_n_0\
    );
overbound_ok_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0407"
    )
        port map (
      I0 => abs_recon_error0(1),
      I1 => recon_error(63),
      I2 => diff_r(0),
      I3 => recon_error(1),
      O => overbound_ok_carry_i_1_n_0
    );
overbound_ok_carry_i_10: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => overbound_ok_carry_i_10_n_0,
      CO(6) => overbound_ok_carry_i_10_n_1,
      CO(5) => overbound_ok_carry_i_10_n_2,
      CO(4) => overbound_ok_carry_i_10_n_3,
      CO(3) => overbound_ok_carry_i_10_n_4,
      CO(2) => overbound_ok_carry_i_10_n_5,
      CO(1) => overbound_ok_carry_i_10_n_6,
      CO(0) => overbound_ok_carry_i_10_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(8 downto 1),
      S(7) => overbound_ok_carry_i_13_n_0,
      S(6) => overbound_ok_carry_i_14_n_0,
      S(5) => overbound_ok_carry_i_15_n_0,
      S(4) => overbound_ok_carry_i_16_n_0,
      S(3) => overbound_ok_carry_i_17_n_0,
      S(2) => overbound_ok_carry_i_18_n_0,
      S(1) => overbound_ok_carry_i_19_n_0,
      S(0) => overbound_ok_carry_i_20_n_0
    );
overbound_ok_carry_i_11: unisim.vcomponents.CARRY8
     port map (
      CI => overbound_ok_carry_i_10_n_0,
      CI_TOP => '0',
      CO(7) => overbound_ok_carry_i_11_n_0,
      CO(6) => overbound_ok_carry_i_11_n_1,
      CO(5) => overbound_ok_carry_i_11_n_2,
      CO(4) => overbound_ok_carry_i_11_n_3,
      CO(3) => overbound_ok_carry_i_11_n_4,
      CO(2) => overbound_ok_carry_i_11_n_5,
      CO(1) => overbound_ok_carry_i_11_n_6,
      CO(0) => overbound_ok_carry_i_11_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(16 downto 9),
      S(7) => overbound_ok_carry_i_21_n_0,
      S(6) => overbound_ok_carry_i_22_n_0,
      S(5) => overbound_ok_carry_i_23_n_0,
      S(4) => overbound_ok_carry_i_24_n_0,
      S(3) => overbound_ok_carry_i_25_n_0,
      S(2) => overbound_ok_carry_i_26_n_0,
      S(1) => overbound_ok_carry_i_27_n_0,
      S(0) => overbound_ok_carry_i_28_n_0
    );
overbound_ok_carry_i_12: unisim.vcomponents.CARRY8
     port map (
      CI => overbound_ok_carry_i_11_n_0,
      CI_TOP => '0',
      CO(7) => overbound_ok_carry_i_12_n_0,
      CO(6) => overbound_ok_carry_i_12_n_1,
      CO(5) => overbound_ok_carry_i_12_n_2,
      CO(4) => overbound_ok_carry_i_12_n_3,
      CO(3) => overbound_ok_carry_i_12_n_4,
      CO(2) => overbound_ok_carry_i_12_n_5,
      CO(1) => overbound_ok_carry_i_12_n_6,
      CO(0) => overbound_ok_carry_i_12_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_recon_error0(24 downto 17),
      S(7) => overbound_ok_carry_i_29_n_0,
      S(6) => overbound_ok_carry_i_30_n_0,
      S(5) => overbound_ok_carry_i_31_n_0,
      S(4) => overbound_ok_carry_i_32_n_0,
      S(3) => overbound_ok_carry_i_33_n_0,
      S(2) => overbound_ok_carry_i_34_n_0,
      S(1) => overbound_ok_carry_i_35_n_0,
      S(0) => overbound_ok_carry_i_36_n_0
    );
overbound_ok_carry_i_13: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(8),
      O => overbound_ok_carry_i_13_n_0
    );
overbound_ok_carry_i_14: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(7),
      O => overbound_ok_carry_i_14_n_0
    );
overbound_ok_carry_i_15: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(6),
      O => overbound_ok_carry_i_15_n_0
    );
overbound_ok_carry_i_16: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(5),
      O => overbound_ok_carry_i_16_n_0
    );
overbound_ok_carry_i_17: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(4),
      O => overbound_ok_carry_i_17_n_0
    );
overbound_ok_carry_i_18: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(3),
      O => overbound_ok_carry_i_18_n_0
    );
overbound_ok_carry_i_19: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(2),
      O => overbound_ok_carry_i_19_n_0
    );
overbound_ok_carry_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(16),
      I1 => abs_recon_error0(17),
      I2 => recon_error(63),
      I3 => recon_error(16),
      I4 => recon_error(17),
      O => overbound_ok_carry_i_2_n_0
    );
overbound_ok_carry_i_20: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(1),
      O => overbound_ok_carry_i_20_n_0
    );
overbound_ok_carry_i_21: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(16),
      O => overbound_ok_carry_i_21_n_0
    );
overbound_ok_carry_i_22: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(15),
      O => overbound_ok_carry_i_22_n_0
    );
overbound_ok_carry_i_23: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(14),
      O => overbound_ok_carry_i_23_n_0
    );
overbound_ok_carry_i_24: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(13),
      O => overbound_ok_carry_i_24_n_0
    );
overbound_ok_carry_i_25: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(12),
      O => overbound_ok_carry_i_25_n_0
    );
overbound_ok_carry_i_26: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(11),
      O => overbound_ok_carry_i_26_n_0
    );
overbound_ok_carry_i_27: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(10),
      O => overbound_ok_carry_i_27_n_0
    );
overbound_ok_carry_i_28: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(9),
      O => overbound_ok_carry_i_28_n_0
    );
overbound_ok_carry_i_29: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(24),
      O => overbound_ok_carry_i_29_n_0
    );
overbound_ok_carry_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(14),
      I1 => abs_recon_error0(15),
      I2 => recon_error(63),
      I3 => recon_error(14),
      I4 => recon_error(15),
      O => overbound_ok_carry_i_3_n_0
    );
overbound_ok_carry_i_30: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(23),
      O => overbound_ok_carry_i_30_n_0
    );
overbound_ok_carry_i_31: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(22),
      O => overbound_ok_carry_i_31_n_0
    );
overbound_ok_carry_i_32: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(21),
      O => overbound_ok_carry_i_32_n_0
    );
overbound_ok_carry_i_33: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(20),
      O => overbound_ok_carry_i_33_n_0
    );
overbound_ok_carry_i_34: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(19),
      O => overbound_ok_carry_i_34_n_0
    );
overbound_ok_carry_i_35: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(18),
      O => overbound_ok_carry_i_35_n_0
    );
overbound_ok_carry_i_36: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => recon_error(17),
      O => overbound_ok_carry_i_36_n_0
    );
overbound_ok_carry_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(12),
      I1 => abs_recon_error0(13),
      I2 => recon_error(63),
      I3 => recon_error(12),
      I4 => recon_error(13),
      O => overbound_ok_carry_i_4_n_0
    );
overbound_ok_carry_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(10),
      I1 => abs_recon_error0(11),
      I2 => recon_error(63),
      I3 => recon_error(10),
      I4 => recon_error(11),
      O => overbound_ok_carry_i_5_n_0
    );
overbound_ok_carry_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(8),
      I1 => abs_recon_error0(9),
      I2 => recon_error(63),
      I3 => recon_error(8),
      I4 => recon_error(9),
      O => overbound_ok_carry_i_6_n_0
    );
overbound_ok_carry_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(6),
      I1 => abs_recon_error0(7),
      I2 => recon_error(63),
      I3 => recon_error(6),
      I4 => recon_error(7),
      O => overbound_ok_carry_i_7_n_0
    );
overbound_ok_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(4),
      I1 => abs_recon_error0(5),
      I2 => recon_error(63),
      I3 => recon_error(4),
      I4 => recon_error(5),
      O => overbound_ok_carry_i_8_n_0
    );
overbound_ok_carry_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1010101F"
    )
        port map (
      I0 => abs_recon_error0(2),
      I1 => abs_recon_error0(3),
      I2 => recon_error(63),
      I3 => recon_error(2),
      I4 => recon_error(3),
      O => overbound_ok_carry_i_9_n_0
    );
\pred_out_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(0),
      Q => quant_pred_out(0),
      R => SR(0)
    );
\pred_out_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(10),
      Q => quant_pred_out(10),
      R => SR(0)
    );
\pred_out_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(11),
      Q => quant_pred_out(11),
      R => SR(0)
    );
\pred_out_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(12),
      Q => quant_pred_out(12),
      R => SR(0)
    );
\pred_out_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(13),
      Q => quant_pred_out(13),
      R => SR(0)
    );
\pred_out_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(14),
      Q => quant_pred_out(14),
      R => SR(0)
    );
\pred_out_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(15),
      Q => quant_pred_out(15),
      R => SR(0)
    );
\pred_out_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(16),
      Q => quant_pred_out(16),
      R => SR(0)
    );
\pred_out_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(17),
      Q => quant_pred_out(17),
      R => SR(0)
    );
\pred_out_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(18),
      Q => quant_pred_out(18),
      R => SR(0)
    );
\pred_out_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(19),
      Q => quant_pred_out(19),
      R => SR(0)
    );
\pred_out_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(1),
      Q => quant_pred_out(1),
      R => SR(0)
    );
\pred_out_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(20),
      Q => quant_pred_out(20),
      R => SR(0)
    );
\pred_out_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(21),
      Q => quant_pred_out(21),
      R => SR(0)
    );
\pred_out_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(22),
      Q => quant_pred_out(22),
      R => SR(0)
    );
\pred_out_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(23),
      Q => quant_pred_out(23),
      R => SR(0)
    );
\pred_out_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(24),
      Q => quant_pred_out(24),
      R => SR(0)
    );
\pred_out_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(25),
      Q => quant_pred_out(25),
      R => SR(0)
    );
\pred_out_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(26),
      Q => quant_pred_out(26),
      R => SR(0)
    );
\pred_out_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(27),
      Q => quant_pred_out(27),
      R => SR(0)
    );
\pred_out_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(28),
      Q => quant_pred_out(28),
      R => SR(0)
    );
\pred_out_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(29),
      Q => quant_pred_out(29),
      R => SR(0)
    );
\pred_out_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(2),
      Q => quant_pred_out(2),
      R => SR(0)
    );
\pred_out_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(30),
      Q => quant_pred_out(30),
      R => SR(0)
    );
\pred_out_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(31),
      Q => quant_pred_out(31),
      R => SR(0)
    );
\pred_out_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(32),
      Q => quant_pred_out(32),
      R => SR(0)
    );
\pred_out_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(33),
      Q => quant_pred_out(33),
      R => SR(0)
    );
\pred_out_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(34),
      Q => quant_pred_out(34),
      R => SR(0)
    );
\pred_out_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(35),
      Q => quant_pred_out(35),
      R => SR(0)
    );
\pred_out_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(36),
      Q => quant_pred_out(36),
      R => SR(0)
    );
\pred_out_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(37),
      Q => quant_pred_out(37),
      R => SR(0)
    );
\pred_out_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(38),
      Q => quant_pred_out(38),
      R => SR(0)
    );
\pred_out_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(39),
      Q => quant_pred_out(39),
      R => SR(0)
    );
\pred_out_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(3),
      Q => quant_pred_out(3),
      R => SR(0)
    );
\pred_out_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(40),
      Q => quant_pred_out(40),
      R => SR(0)
    );
\pred_out_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(41),
      Q => quant_pred_out(41),
      R => SR(0)
    );
\pred_out_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(42),
      Q => quant_pred_out(42),
      R => SR(0)
    );
\pred_out_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(43),
      Q => quant_pred_out(43),
      R => SR(0)
    );
\pred_out_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(44),
      Q => quant_pred_out(44),
      R => SR(0)
    );
\pred_out_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(45),
      Q => quant_pred_out(45),
      R => SR(0)
    );
\pred_out_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(46),
      Q => quant_pred_out(46),
      R => SR(0)
    );
\pred_out_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(47),
      Q => quant_pred_out(47),
      R => SR(0)
    );
\pred_out_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(48),
      Q => quant_pred_out(48),
      R => SR(0)
    );
\pred_out_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(49),
      Q => quant_pred_out(49),
      R => SR(0)
    );
\pred_out_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(4),
      Q => quant_pred_out(4),
      R => SR(0)
    );
\pred_out_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(50),
      Q => quant_pred_out(50),
      R => SR(0)
    );
\pred_out_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(51),
      Q => quant_pred_out(51),
      R => SR(0)
    );
\pred_out_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(52),
      Q => quant_pred_out(52),
      R => SR(0)
    );
\pred_out_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(53),
      Q => quant_pred_out(53),
      R => SR(0)
    );
\pred_out_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(54),
      Q => quant_pred_out(54),
      R => SR(0)
    );
\pred_out_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(55),
      Q => quant_pred_out(55),
      R => SR(0)
    );
\pred_out_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(56),
      Q => quant_pred_out(56),
      R => SR(0)
    );
\pred_out_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(57),
      Q => quant_pred_out(57),
      R => SR(0)
    );
\pred_out_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(58),
      Q => quant_pred_out(58),
      R => SR(0)
    );
\pred_out_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(59),
      Q => quant_pred_out(59),
      R => SR(0)
    );
\pred_out_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(5),
      Q => quant_pred_out(5),
      R => SR(0)
    );
\pred_out_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(60),
      Q => quant_pred_out(60),
      R => SR(0)
    );
\pred_out_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(61),
      Q => quant_pred_out(61),
      R => SR(0)
    );
\pred_out_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(62),
      Q => quant_pred_out(62),
      R => SR(0)
    );
\pred_out_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(63),
      Q => quant_pred_out(63),
      R => SR(0)
    );
\pred_out_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(6),
      Q => quant_pred_out(6),
      R => SR(0)
    );
\pred_out_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(7),
      Q => quant_pred_out(7),
      R => SR(0)
    );
\pred_out_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(8),
      Q => quant_pred_out(8),
      R => SR(0)
    );
\pred_out_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => pred_r(9),
      Q => quant_pred_out(9),
      R => SR(0)
    );
\pred_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(0),
      Q => pred_r(0),
      R => SR(0)
    );
\pred_r_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(10),
      Q => pred_r(10),
      R => SR(0)
    );
\pred_r_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(11),
      Q => pred_r(11),
      R => SR(0)
    );
\pred_r_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(12),
      Q => pred_r(12),
      R => SR(0)
    );
\pred_r_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(13),
      Q => pred_r(13),
      R => SR(0)
    );
\pred_r_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(14),
      Q => pred_r(14),
      R => SR(0)
    );
\pred_r_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(15),
      Q => pred_r(15),
      R => SR(0)
    );
\pred_r_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(16),
      Q => pred_r(16),
      R => SR(0)
    );
\pred_r_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(17),
      Q => pred_r(17),
      R => SR(0)
    );
\pred_r_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(18),
      Q => pred_r(18),
      R => SR(0)
    );
\pred_r_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(19),
      Q => pred_r(19),
      R => SR(0)
    );
\pred_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(1),
      Q => pred_r(1),
      R => SR(0)
    );
\pred_r_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(20),
      Q => pred_r(20),
      R => SR(0)
    );
\pred_r_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(21),
      Q => pred_r(21),
      R => SR(0)
    );
\pred_r_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(22),
      Q => pred_r(22),
      R => SR(0)
    );
\pred_r_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(23),
      Q => pred_r(23),
      R => SR(0)
    );
\pred_r_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(24),
      Q => pred_r(24),
      R => SR(0)
    );
\pred_r_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(25),
      Q => pred_r(25),
      R => SR(0)
    );
\pred_r_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(26),
      Q => pred_r(26),
      R => SR(0)
    );
\pred_r_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(27),
      Q => pred_r(27),
      R => SR(0)
    );
\pred_r_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(28),
      Q => pred_r(28),
      R => SR(0)
    );
\pred_r_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(29),
      Q => pred_r(29),
      R => SR(0)
    );
\pred_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(2),
      Q => pred_r(2),
      R => SR(0)
    );
\pred_r_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(30),
      Q => pred_r(30),
      R => SR(0)
    );
\pred_r_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(31),
      Q => pred_r(31),
      R => SR(0)
    );
\pred_r_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(32),
      Q => pred_r(32),
      R => SR(0)
    );
\pred_r_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(33),
      Q => pred_r(33),
      R => SR(0)
    );
\pred_r_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(34),
      Q => pred_r(34),
      R => SR(0)
    );
\pred_r_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(35),
      Q => pred_r(35),
      R => SR(0)
    );
\pred_r_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(36),
      Q => pred_r(36),
      R => SR(0)
    );
\pred_r_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(37),
      Q => pred_r(37),
      R => SR(0)
    );
\pred_r_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(38),
      Q => pred_r(38),
      R => SR(0)
    );
\pred_r_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(39),
      Q => pred_r(39),
      R => SR(0)
    );
\pred_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(3),
      Q => pred_r(3),
      R => SR(0)
    );
\pred_r_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(40),
      Q => pred_r(40),
      R => SR(0)
    );
\pred_r_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(41),
      Q => pred_r(41),
      R => SR(0)
    );
\pred_r_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(42),
      Q => pred_r(42),
      R => SR(0)
    );
\pred_r_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(43),
      Q => pred_r(43),
      R => SR(0)
    );
\pred_r_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(44),
      Q => pred_r(44),
      R => SR(0)
    );
\pred_r_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(45),
      Q => pred_r(45),
      R => SR(0)
    );
\pred_r_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(46),
      Q => pred_r(46),
      R => SR(0)
    );
\pred_r_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(47),
      Q => pred_r(47),
      R => SR(0)
    );
\pred_r_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(48),
      Q => pred_r(48),
      R => SR(0)
    );
\pred_r_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(49),
      Q => pred_r(49),
      R => SR(0)
    );
\pred_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(4),
      Q => pred_r(4),
      R => SR(0)
    );
\pred_r_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(50),
      Q => pred_r(50),
      R => SR(0)
    );
\pred_r_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(51),
      Q => pred_r(51),
      R => SR(0)
    );
\pred_r_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(52),
      Q => pred_r(52),
      R => SR(0)
    );
\pred_r_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(53),
      Q => pred_r(53),
      R => SR(0)
    );
\pred_r_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(54),
      Q => pred_r(54),
      R => SR(0)
    );
\pred_r_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(55),
      Q => pred_r(55),
      R => SR(0)
    );
\pred_r_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(56),
      Q => pred_r(56),
      R => SR(0)
    );
\pred_r_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(57),
      Q => pred_r(57),
      R => SR(0)
    );
\pred_r_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(58),
      Q => pred_r(58),
      R => SR(0)
    );
\pred_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(59),
      Q => pred_r(59),
      R => SR(0)
    );
\pred_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(5),
      Q => pred_r(5),
      R => SR(0)
    );
\pred_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(60),
      Q => pred_r(60),
      R => SR(0)
    );
\pred_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(61),
      Q => pred_r(61),
      R => SR(0)
    );
\pred_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(62),
      Q => pred_r(62),
      R => SR(0)
    );
\pred_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(63),
      Q => pred_r(63),
      R => SR(0)
    );
\pred_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(6),
      Q => pred_r(6),
      R => SR(0)
    );
\pred_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(7),
      Q => pred_r(7),
      R => SR(0)
    );
\pred_r_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(8),
      Q => pred_r(8),
      R => SR(0)
    );
\pred_r_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \diff_r_reg[63]_0\(0),
      D => \pred_r_reg[63]_0\(9),
      Q => pred_r(9),
      R => SR(0)
    );
\quant_diff_r[59]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55C3AAC3"
    )
        port map (
      I0 => \code_bullet_r[9]_i_4_n_0\,
      I1 => diff_r(59),
      I2 => \code_bullet_r[9]_i_5_n_0\,
      I3 => diff_r(63),
      I4 => abs_diff0(59),
      O => quant_diff_comb(59)
    );
\quant_diff_r[60]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => \code_bullet_r[9]_i_4_n_0\,
      I1 => abs_diff0(59),
      I2 => diff_r(63),
      I3 => abs_diff0(60),
      I4 => \quant_diff_r[60]_i_2_n_0\,
      I5 => diff_r(60),
      O => quant_diff_comb(60)
    );
\quant_diff_r[60]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFFFFFFFFFF"
    )
        port map (
      I0 => diff_r(58),
      I1 => diff_r(56),
      I2 => \code_bullet_r[5]_i_3_n_0\,
      I3 => diff_r(55),
      I4 => diff_r(57),
      I5 => diff_r(59),
      O => \quant_diff_r[60]_i_2_n_0\
    );
\quant_diff_r[61]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48487B"
    )
        port map (
      I0 => \quant_diff_r[62]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(61),
      I3 => \quant_diff_r[63]_i_2_n_0\,
      I4 => diff_r(61),
      O => quant_diff_comb(61)
    );
\quant_diff_r[62]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E010E01FEF"
    )
        port map (
      I0 => \quant_diff_r[62]_i_2_n_0\,
      I1 => abs_diff0(61),
      I2 => diff_r(63),
      I3 => abs_diff0(62),
      I4 => \quant_diff_r[62]_i_3_n_0\,
      I5 => diff_r(62),
      O => quant_diff_comb(62)
    );
\quant_diff_r[62]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => abs_diff0(60),
      I1 => abs_diff0(59),
      I2 => abs_diff0(58),
      I3 => abs_diff0(57),
      I4 => \code_bullet_r[7]_i_2_n_0\,
      O => \quant_diff_r[62]_i_2_n_0\
    );
\quant_diff_r[62]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \quant_diff_r[63]_i_2_n_0\,
      I1 => diff_r(61),
      O => \quant_diff_r[62]_i_3_n_0\
    );
\quant_diff_r[63]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF0400"
    )
        port map (
      I0 => diff_r(63),
      I1 => diff_r(61),
      I2 => \quant_diff_r[63]_i_2_n_0\,
      I3 => diff_r(62),
      I4 => \quant_diff_r[63]_i_3_n_0\,
      O => quant_diff_comb(63)
    );
\quant_diff_r[63]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \quant_diff_r[60]_i_2_n_0\,
      I1 => diff_r(60),
      O => \quant_diff_r[63]_i_2_n_0\
    );
\quant_diff_r[63]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22222228"
    )
        port map (
      I0 => diff_r(63),
      I1 => abs_diff0(63),
      I2 => abs_diff0(62),
      I3 => abs_diff0(61),
      I4 => \quant_diff_r[62]_i_2_n_0\,
      O => \quant_diff_r[63]_i_3_n_0\
    );
\quant_diff_r_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(59),
      Q => quant_diff_raw(59),
      R => SR(0)
    );
\quant_diff_r_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(60),
      Q => quant_diff_raw(60),
      R => SR(0)
    );
\quant_diff_r_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(61),
      Q => quant_diff_raw(61),
      R => SR(0)
    );
\quant_diff_r_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(62),
      Q => quant_diff_raw(62),
      R => SR(0)
    );
\quant_diff_r_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \^e\(0),
      D => quant_diff_comb(63),
      Q => quant_diff_raw(63),
      R => SR(0)
    );
quant_valid_r_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => quant_valid_r_reg_0,
      Q => \^quant_diff_valid\,
      R => SR(0)
    );
\recon_buf[0][0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(0),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(0),
      O => D(0)
    );
\recon_buf[0][10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(10),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(10),
      O => D(10)
    );
\recon_buf[0][11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(11),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(11),
      O => D(11)
    );
\recon_buf[0][12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(12),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(12),
      O => D(12)
    );
\recon_buf[0][13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(13),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(13),
      O => D(13)
    );
\recon_buf[0][14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(14),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(14),
      O => D(14)
    );
\recon_buf[0][15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(15),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(15),
      O => D(15)
    );
\recon_buf[0][16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(16),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(16),
      O => D(16)
    );
\recon_buf[0][17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(17),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(17),
      O => D(17)
    );
\recon_buf[0][18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(18),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(18),
      O => D(18)
    );
\recon_buf[0][19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(19),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(19),
      O => D(19)
    );
\recon_buf[0][1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(1),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(1),
      O => D(1)
    );
\recon_buf[0][20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(20),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(20),
      O => D(20)
    );
\recon_buf[0][21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(21),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(21),
      O => D(21)
    );
\recon_buf[0][22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(22),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(22),
      O => D(22)
    );
\recon_buf[0][23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(23),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(23),
      O => D(23)
    );
\recon_buf[0][24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(24),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(24),
      O => D(24)
    );
\recon_buf[0][25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(25),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(25),
      O => D(25)
    );
\recon_buf[0][26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(26),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(26),
      O => D(26)
    );
\recon_buf[0][27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(27),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(27),
      O => D(27)
    );
\recon_buf[0][28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(28),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(28),
      O => D(28)
    );
\recon_buf[0][29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(29),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(29),
      O => D(29)
    );
\recon_buf[0][2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(2),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(2),
      O => D(2)
    );
\recon_buf[0][30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(30),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(30),
      O => D(30)
    );
\recon_buf[0][31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(31),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(31),
      O => D(31)
    );
\recon_buf[0][32]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(32),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(32),
      O => D(32)
    );
\recon_buf[0][33]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(33),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(33),
      O => D(33)
    );
\recon_buf[0][34]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(34),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(34),
      O => D(34)
    );
\recon_buf[0][35]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(35),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(35),
      O => D(35)
    );
\recon_buf[0][36]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(36),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(36),
      O => D(36)
    );
\recon_buf[0][37]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(37),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(37),
      O => D(37)
    );
\recon_buf[0][38]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(38),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(38),
      O => D(38)
    );
\recon_buf[0][39]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(39),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(39),
      O => D(39)
    );
\recon_buf[0][3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(3),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(3),
      O => D(3)
    );
\recon_buf[0][40]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(40),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(40),
      O => D(40)
    );
\recon_buf[0][41]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(41),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(41),
      O => D(41)
    );
\recon_buf[0][42]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(42),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(42),
      O => D(42)
    );
\recon_buf[0][43]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(43),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(43),
      O => D(43)
    );
\recon_buf[0][44]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(44),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(44),
      O => D(44)
    );
\recon_buf[0][45]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(45),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(45),
      O => D(45)
    );
\recon_buf[0][46]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(46),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(46),
      O => D(46)
    );
\recon_buf[0][47]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(47),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(47),
      O => D(47)
    );
\recon_buf[0][48]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(48),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(48),
      O => D(48)
    );
\recon_buf[0][49]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(49),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(49),
      O => D(49)
    );
\recon_buf[0][4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(4),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(4),
      O => D(4)
    );
\recon_buf[0][50]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(50),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(50),
      O => D(50)
    );
\recon_buf[0][51]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(51),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(51),
      O => D(51)
    );
\recon_buf[0][52]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(52),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(52),
      O => D(52)
    );
\recon_buf[0][53]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(53),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(53),
      O => D(53)
    );
\recon_buf[0][54]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(54),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(54),
      O => D(54)
    );
\recon_buf[0][55]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(55),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(55),
      O => D(55)
    );
\recon_buf[0][56]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(56),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(56),
      O => D(56)
    );
\recon_buf[0][57]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(57),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(57),
      O => D(57)
    );
\recon_buf[0][57]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(50),
      I1 => quant_code(0),
      O => \recon_buf[0][57]_i_10_n_0\
    );
\recon_buf[0][57]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(57),
      I1 => quant_code(7),
      O => \recon_buf[0][57]_i_3_n_0\
    );
\recon_buf[0][57]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(56),
      I1 => quant_code(6),
      O => \recon_buf[0][57]_i_4_n_0\
    );
\recon_buf[0][57]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(55),
      I1 => quant_code(5),
      O => \recon_buf[0][57]_i_5_n_0\
    );
\recon_buf[0][57]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(54),
      I1 => quant_code(4),
      O => \recon_buf[0][57]_i_6_n_0\
    );
\recon_buf[0][57]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(53),
      I1 => quant_code(3),
      O => \recon_buf[0][57]_i_7_n_0\
    );
\recon_buf[0][57]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(52),
      I1 => quant_code(2),
      O => \recon_buf[0][57]_i_8_n_0\
    );
\recon_buf[0][57]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(51),
      I1 => quant_code(1),
      O => \recon_buf[0][57]_i_9_n_0\
    );
\recon_buf[0][58]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(58),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(58),
      O => D(58)
    );
\recon_buf[0][59]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(59),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(59),
      O => D(59)
    );
\recon_buf[0][5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(5),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(5),
      O => D(5)
    );
\recon_buf[0][60]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(60),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(60),
      O => D(60)
    );
\recon_buf[0][61]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(61),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(61),
      O => D(61)
    );
\recon_buf[0][62]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(62),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(62),
      O => D(62)
    );
\recon_buf[0][63]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_diff_feedback0(63),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(63),
      O => D(63)
    );
\recon_buf[0][63]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_diff_raw(63),
      I1 => quant_pred_out(63),
      O => \recon_buf[0][63]_i_4_n_0\
    );
\recon_buf[0][63]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(62),
      I1 => quant_diff_raw(62),
      O => \recon_buf[0][63]_i_5_n_0\
    );
\recon_buf[0][63]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(61),
      I1 => quant_diff_raw(61),
      O => \recon_buf[0][63]_i_6_n_0\
    );
\recon_buf[0][63]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(60),
      I1 => quant_diff_raw(60),
      O => \recon_buf[0][63]_i_7_n_0\
    );
\recon_buf[0][63]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(59),
      I1 => quant_diff_raw(59),
      O => \recon_buf[0][63]_i_8_n_0\
    );
\recon_buf[0][63]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => quant_pred_out(58),
      I1 => quant_code(8),
      O => \recon_buf[0][63]_i_9_n_0\
    );
\recon_buf[0][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(6),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(6),
      O => D(6)
    );
\recon_buf[0][7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(7),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(7),
      O => D(7)
    );
\recon_buf[0][8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(8),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(8),
      O => D(8)
    );
\recon_buf[0][9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => quant_pred_out(9),
      I1 => quant_is_quantizable_fb,
      I2 => quant_data_out(9),
      O => D(9)
    );
\recon_buf_reg[0][57]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \recon_buf_reg[0][57]_i_2_n_0\,
      CO(6) => \recon_buf_reg[0][57]_i_2_n_1\,
      CO(5) => \recon_buf_reg[0][57]_i_2_n_2\,
      CO(4) => \recon_buf_reg[0][57]_i_2_n_3\,
      CO(3) => \recon_buf_reg[0][57]_i_2_n_4\,
      CO(2) => \recon_buf_reg[0][57]_i_2_n_5\,
      CO(1) => \recon_buf_reg[0][57]_i_2_n_6\,
      CO(0) => \recon_buf_reg[0][57]_i_2_n_7\,
      DI(7 downto 0) => quant_pred_out(57 downto 50),
      O(7 downto 0) => quant_diff_feedback0(57 downto 50),
      S(7) => \recon_buf[0][57]_i_3_n_0\,
      S(6) => \recon_buf[0][57]_i_4_n_0\,
      S(5) => \recon_buf[0][57]_i_5_n_0\,
      S(4) => \recon_buf[0][57]_i_6_n_0\,
      S(3) => \recon_buf[0][57]_i_7_n_0\,
      S(2) => \recon_buf[0][57]_i_8_n_0\,
      S(1) => \recon_buf[0][57]_i_9_n_0\,
      S(0) => \recon_buf[0][57]_i_10_n_0\
    );
\recon_buf_reg[0][63]_i_3\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_buf_reg[0][57]_i_2_n_0\,
      CI_TOP => '0',
      CO(7 downto 5) => \NLW_recon_buf_reg[0][63]_i_3_CO_UNCONNECTED\(7 downto 5),
      CO(4) => \recon_buf_reg[0][63]_i_3_n_3\,
      CO(3) => \recon_buf_reg[0][63]_i_3_n_4\,
      CO(2) => \recon_buf_reg[0][63]_i_3_n_5\,
      CO(1) => \recon_buf_reg[0][63]_i_3_n_6\,
      CO(0) => \recon_buf_reg[0][63]_i_3_n_7\,
      DI(7 downto 5) => B"000",
      DI(4 downto 0) => quant_pred_out(62 downto 58),
      O(7 downto 6) => \NLW_recon_buf_reg[0][63]_i_3_O_UNCONNECTED\(7 downto 6),
      O(5 downto 0) => quant_diff_feedback0(63 downto 58),
      S(7 downto 6) => B"00",
      S(5) => \recon_buf[0][63]_i_4_n_0\,
      S(4) => \recon_buf[0][63]_i_5_n_0\,
      S(3) => \recon_buf[0][63]_i_6_n_0\,
      S(2) => \recon_buf[0][63]_i_7_n_0\,
      S(1) => \recon_buf[0][63]_i_8_n_0\,
      S(0) => \recon_buf[0][63]_i_9_n_0\
    );
\recon_error__0_carry\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry_n_0\,
      CO(6) => \recon_error__0_carry_n_1\,
      CO(5) => \recon_error__0_carry_n_2\,
      CO(4) => \recon_error__0_carry_n_3\,
      CO(3) => \recon_error__0_carry_n_4\,
      CO(2) => \recon_error__0_carry_n_5\,
      CO(1) => \recon_error__0_carry_n_6\,
      CO(0) => \recon_error__0_carry_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 1) => \NLW_recon_error__0_carry_O_UNCONNECTED\(7 downto 1),
      O(0) => recon_error(1),
      S(7) => \recon_error__0_carry_i_2_n_0\,
      S(6) => \recon_error__0_carry_i_3_n_0\,
      S(5) => \recon_error__0_carry_i_4_n_0\,
      S(4) => \recon_error__0_carry_i_5_n_0\,
      S(3) => \recon_error__0_carry_i_6_n_0\,
      S(2) => \recon_error__0_carry_i_7_n_0\,
      S(1) => \recon_error__0_carry_i_8_n_0\,
      S(0) => \recon_error__0_carry_i_9_n_0\
    );
\recon_error__0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__0_n_0\,
      CO(6) => \recon_error__0_carry__0_n_1\,
      CO(5) => \recon_error__0_carry__0_n_2\,
      CO(4) => \recon_error__0_carry__0_n_3\,
      CO(3) => \recon_error__0_carry__0_n_4\,
      CO(2) => \recon_error__0_carry__0_n_5\,
      CO(1) => \recon_error__0_carry__0_n_6\,
      CO(0) => \recon_error__0_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_recon_error__0_carry__0_O_UNCONNECTED\(7 downto 0),
      S(7) => \recon_error__0_carry__0_i_1_n_0\,
      S(6) => \recon_error__0_carry__0_i_2_n_0\,
      S(5) => \recon_error__0_carry__0_i_3_n_0\,
      S(4) => \recon_error__0_carry__0_i_4_n_0\,
      S(3) => \recon_error__0_carry__0_i_5_n_0\,
      S(2) => \recon_error__0_carry__0_i_6_n_0\,
      S(1) => \recon_error__0_carry__0_i_7_n_0\,
      S(0) => \recon_error__0_carry__0_i_8_n_0\
    );
\recon_error__0_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(16),
      O => \recon_error__0_carry__0_i_1_n_0\
    );
\recon_error__0_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(15),
      O => \recon_error__0_carry__0_i_2_n_0\
    );
\recon_error__0_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(14),
      O => \recon_error__0_carry__0_i_3_n_0\
    );
\recon_error__0_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(13),
      O => \recon_error__0_carry__0_i_4_n_0\
    );
\recon_error__0_carry__0_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(12),
      O => \recon_error__0_carry__0_i_5_n_0\
    );
\recon_error__0_carry__0_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(11),
      O => \recon_error__0_carry__0_i_6_n_0\
    );
\recon_error__0_carry__0_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(10),
      O => \recon_error__0_carry__0_i_7_n_0\
    );
\recon_error__0_carry__0_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(9),
      O => \recon_error__0_carry__0_i_8_n_0\
    );
\recon_error__0_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__1_n_0\,
      CO(6) => \recon_error__0_carry__1_n_1\,
      CO(5) => \recon_error__0_carry__1_n_2\,
      CO(4) => \recon_error__0_carry__1_n_3\,
      CO(3) => \recon_error__0_carry__1_n_4\,
      CO(2) => \recon_error__0_carry__1_n_5\,
      CO(1) => \recon_error__0_carry__1_n_6\,
      CO(0) => \recon_error__0_carry__1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_recon_error__0_carry__1_O_UNCONNECTED\(7 downto 0),
      S(7) => \recon_error__0_carry__1_i_1_n_0\,
      S(6) => \recon_error__0_carry__1_i_2_n_0\,
      S(5) => \recon_error__0_carry__1_i_3_n_0\,
      S(4) => \recon_error__0_carry__1_i_4_n_0\,
      S(3) => \recon_error__0_carry__1_i_5_n_0\,
      S(2) => \recon_error__0_carry__1_i_6_n_0\,
      S(1) => \recon_error__0_carry__1_i_7_n_0\,
      S(0) => \recon_error__0_carry__1_i_8_n_0\
    );
\recon_error__0_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(24),
      O => \recon_error__0_carry__1_i_1_n_0\
    );
\recon_error__0_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(23),
      O => \recon_error__0_carry__1_i_2_n_0\
    );
\recon_error__0_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(22),
      O => \recon_error__0_carry__1_i_3_n_0\
    );
\recon_error__0_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(21),
      O => \recon_error__0_carry__1_i_4_n_0\
    );
\recon_error__0_carry__1_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(20),
      O => \recon_error__0_carry__1_i_5_n_0\
    );
\recon_error__0_carry__1_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(19),
      O => \recon_error__0_carry__1_i_6_n_0\
    );
\recon_error__0_carry__1_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(18),
      O => \recon_error__0_carry__1_i_7_n_0\
    );
\recon_error__0_carry__1_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(17),
      O => \recon_error__0_carry__1_i_8_n_0\
    );
\recon_error__0_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__1_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__2_n_0\,
      CO(6) => \recon_error__0_carry__2_n_1\,
      CO(5) => \recon_error__0_carry__2_n_2\,
      CO(4) => \recon_error__0_carry__2_n_3\,
      CO(3) => \recon_error__0_carry__2_n_4\,
      CO(2) => \recon_error__0_carry__2_n_5\,
      CO(1) => \recon_error__0_carry__2_n_6\,
      CO(0) => \recon_error__0_carry__2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_recon_error__0_carry__2_O_UNCONNECTED\(7 downto 0),
      S(7) => \recon_error__0_carry__2_i_1_n_0\,
      S(6) => \recon_error__0_carry__2_i_2_n_0\,
      S(5) => \recon_error__0_carry__2_i_3_n_0\,
      S(4) => \recon_error__0_carry__2_i_4_n_0\,
      S(3) => \recon_error__0_carry__2_i_5_n_0\,
      S(2) => \recon_error__0_carry__2_i_6_n_0\,
      S(1) => \recon_error__0_carry__2_i_7_n_0\,
      S(0) => \recon_error__0_carry__2_i_8_n_0\
    );
\recon_error__0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(32),
      O => \recon_error__0_carry__2_i_1_n_0\
    );
\recon_error__0_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(31),
      O => \recon_error__0_carry__2_i_2_n_0\
    );
\recon_error__0_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(30),
      O => \recon_error__0_carry__2_i_3_n_0\
    );
\recon_error__0_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(29),
      O => \recon_error__0_carry__2_i_4_n_0\
    );
\recon_error__0_carry__2_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(28),
      O => \recon_error__0_carry__2_i_5_n_0\
    );
\recon_error__0_carry__2_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(27),
      O => \recon_error__0_carry__2_i_6_n_0\
    );
\recon_error__0_carry__2_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(26),
      O => \recon_error__0_carry__2_i_7_n_0\
    );
\recon_error__0_carry__2_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(25),
      O => \recon_error__0_carry__2_i_8_n_0\
    );
\recon_error__0_carry__3\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__2_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__3_n_0\,
      CO(6) => \recon_error__0_carry__3_n_1\,
      CO(5) => \recon_error__0_carry__3_n_2\,
      CO(4) => \recon_error__0_carry__3_n_3\,
      CO(3) => \recon_error__0_carry__3_n_4\,
      CO(2) => \recon_error__0_carry__3_n_5\,
      CO(1) => \recon_error__0_carry__3_n_6\,
      CO(0) => \recon_error__0_carry__3_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_recon_error__0_carry__3_O_UNCONNECTED\(7 downto 0),
      S(7) => \recon_error__0_carry__3_i_1_n_0\,
      S(6) => \recon_error__0_carry__3_i_2_n_0\,
      S(5) => \recon_error__0_carry__3_i_3_n_0\,
      S(4) => \recon_error__0_carry__3_i_4_n_0\,
      S(3) => \recon_error__0_carry__3_i_5_n_0\,
      S(2) => \recon_error__0_carry__3_i_6_n_0\,
      S(1) => \recon_error__0_carry__3_i_7_n_0\,
      S(0) => \recon_error__0_carry__3_i_8_n_0\
    );
\recon_error__0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(40),
      O => \recon_error__0_carry__3_i_1_n_0\
    );
\recon_error__0_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(39),
      O => \recon_error__0_carry__3_i_2_n_0\
    );
\recon_error__0_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(38),
      O => \recon_error__0_carry__3_i_3_n_0\
    );
\recon_error__0_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(37),
      O => \recon_error__0_carry__3_i_4_n_0\
    );
\recon_error__0_carry__3_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(36),
      O => \recon_error__0_carry__3_i_5_n_0\
    );
\recon_error__0_carry__3_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(35),
      O => \recon_error__0_carry__3_i_6_n_0\
    );
\recon_error__0_carry__3_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(34),
      O => \recon_error__0_carry__3_i_7_n_0\
    );
\recon_error__0_carry__3_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(33),
      O => \recon_error__0_carry__3_i_8_n_0\
    );
\recon_error__0_carry__4\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__3_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__4_n_0\,
      CO(6) => \recon_error__0_carry__4_n_1\,
      CO(5) => \recon_error__0_carry__4_n_2\,
      CO(4) => \recon_error__0_carry__4_n_3\,
      CO(3) => \recon_error__0_carry__4_n_4\,
      CO(2) => \recon_error__0_carry__4_n_5\,
      CO(1) => \recon_error__0_carry__4_n_6\,
      CO(0) => \recon_error__0_carry__4_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_recon_error__0_carry__4_O_UNCONNECTED\(7 downto 0),
      S(7) => \recon_error__0_carry__4_i_1_n_0\,
      S(6) => \recon_error__0_carry__4_i_2_n_0\,
      S(5) => \recon_error__0_carry__4_i_3_n_0\,
      S(4) => \recon_error__0_carry__4_i_4_n_0\,
      S(3) => \recon_error__0_carry__4_i_5_n_0\,
      S(2) => \recon_error__0_carry__4_i_6_n_0\,
      S(1) => \recon_error__0_carry__4_i_7_n_0\,
      S(0) => \recon_error__0_carry__4_i_8_n_0\
    );
\recon_error__0_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(48),
      O => \recon_error__0_carry__4_i_1_n_0\
    );
\recon_error__0_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(47),
      O => \recon_error__0_carry__4_i_2_n_0\
    );
\recon_error__0_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(46),
      O => \recon_error__0_carry__4_i_3_n_0\
    );
\recon_error__0_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(45),
      O => \recon_error__0_carry__4_i_4_n_0\
    );
\recon_error__0_carry__4_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(44),
      O => \recon_error__0_carry__4_i_5_n_0\
    );
\recon_error__0_carry__4_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(43),
      O => \recon_error__0_carry__4_i_6_n_0\
    );
\recon_error__0_carry__4_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(42),
      O => \recon_error__0_carry__4_i_7_n_0\
    );
\recon_error__0_carry__4_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(41),
      O => \recon_error__0_carry__4_i_8_n_0\
    );
\recon_error__0_carry__5\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__4_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error__0_carry__5_n_0\,
      CO(6) => \recon_error__0_carry__5_n_1\,
      CO(5) => \recon_error__0_carry__5_n_2\,
      CO(4) => \recon_error__0_carry__5_n_3\,
      CO(3) => \recon_error__0_carry__5_n_4\,
      CO(2) => \recon_error__0_carry__5_n_5\,
      CO(1) => \recon_error__0_carry__5_n_6\,
      CO(0) => \recon_error__0_carry__5_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => abs_diff0(56 downto 49),
      S(7) => \recon_error__0_carry__5_i_1_n_0\,
      S(6) => \recon_error__0_carry__5_i_2_n_0\,
      S(5) => \recon_error__0_carry__5_i_3_n_0\,
      S(4) => \recon_error__0_carry__5_i_4_n_0\,
      S(3) => \recon_error__0_carry__5_i_5_n_0\,
      S(2) => \recon_error__0_carry__5_i_6_n_0\,
      S(1) => \recon_error__0_carry__5_i_7_n_0\,
      S(0) => \recon_error__0_carry__5_i_8_n_0\
    );
\recon_error__0_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(56),
      O => \recon_error__0_carry__5_i_1_n_0\
    );
\recon_error__0_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(55),
      O => \recon_error__0_carry__5_i_2_n_0\
    );
\recon_error__0_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(54),
      O => \recon_error__0_carry__5_i_3_n_0\
    );
\recon_error__0_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(53),
      O => \recon_error__0_carry__5_i_4_n_0\
    );
\recon_error__0_carry__5_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(52),
      O => \recon_error__0_carry__5_i_5_n_0\
    );
\recon_error__0_carry__5_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(51),
      O => \recon_error__0_carry__5_i_6_n_0\
    );
\recon_error__0_carry__5_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(50),
      O => \recon_error__0_carry__5_i_7_n_0\
    );
\recon_error__0_carry__5_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(49),
      O => \recon_error__0_carry__5_i_8_n_0\
    );
\recon_error__0_carry__6\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry__5_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_recon_error__0_carry__6_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \recon_error__0_carry__6_n_2\,
      CO(4) => \recon_error__0_carry__6_n_3\,
      CO(3) => \recon_error__0_carry__6_n_4\,
      CO(2) => \recon_error__0_carry__6_n_5\,
      CO(1) => \recon_error__0_carry__6_n_6\,
      CO(0) => \recon_error__0_carry__6_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_recon_error__0_carry__6_O_UNCONNECTED\(7),
      O(6 downto 0) => abs_diff0(63 downto 57),
      S(7) => '0',
      S(6) => \recon_error__0_carry__6_i_1_n_0\,
      S(5) => \recon_error__0_carry__6_i_2_n_0\,
      S(4) => \recon_error__0_carry__6_i_3_n_0\,
      S(3) => \recon_error__0_carry__6_i_4_n_0\,
      S(2) => \recon_error__0_carry__6_i_5_n_0\,
      S(1) => \recon_error__0_carry__6_i_6_n_0\,
      S(0) => \recon_error__0_carry__6_i_7_n_0\
    );
\recon_error__0_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(63),
      O => \recon_error__0_carry__6_i_1_n_0\
    );
\recon_error__0_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(62),
      O => \recon_error__0_carry__6_i_2_n_0\
    );
\recon_error__0_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(61),
      O => \recon_error__0_carry__6_i_3_n_0\
    );
\recon_error__0_carry__6_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(60),
      O => \recon_error__0_carry__6_i_4_n_0\
    );
\recon_error__0_carry__6_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(59),
      O => \recon_error__0_carry__6_i_5_n_0\
    );
\recon_error__0_carry__6_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(58),
      O => \recon_error__0_carry__6_i_6_n_0\
    );
\recon_error__0_carry__6_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(57),
      O => \recon_error__0_carry__6_i_7_n_0\
    );
\recon_error__0_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(0),
      O => \recon_error__0_carry_i_1_n_0\
    );
\recon_error__0_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(8),
      O => \recon_error__0_carry_i_2_n_0\
    );
\recon_error__0_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(7),
      O => \recon_error__0_carry_i_3_n_0\
    );
\recon_error__0_carry_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(6),
      O => \recon_error__0_carry_i_4_n_0\
    );
\recon_error__0_carry_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(5),
      O => \recon_error__0_carry_i_5_n_0\
    );
\recon_error__0_carry_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(4),
      O => \recon_error__0_carry_i_6_n_0\
    );
\recon_error__0_carry_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(3),
      O => \recon_error__0_carry_i_7_n_0\
    );
\recon_error__0_carry_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(2),
      O => \recon_error__0_carry_i_8_n_0\
    );
\recon_error__0_carry_i_9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(1),
      O => \recon_error__0_carry_i_9_n_0\
    );
recon_error_carry: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error__0_carry_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => recon_error_carry_n_0,
      CO(6) => recon_error_carry_n_1,
      CO(5) => recon_error_carry_n_2,
      CO(4) => recon_error_carry_n_3,
      CO(3) => recon_error_carry_n_4,
      CO(2) => recon_error_carry_n_5,
      CO(1) => recon_error_carry_n_6,
      CO(0) => recon_error_carry_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 1) => recon_error(8 downto 2),
      O(0) => NLW_recon_error_carry_O_UNCONNECTED(0),
      S(7) => recon_error_carry_i_1_n_0,
      S(6) => recon_error_carry_i_2_n_0,
      S(5) => recon_error_carry_i_3_n_0,
      S(4) => recon_error_carry_i_4_n_0,
      S(3) => recon_error_carry_i_5_n_0,
      S(2) => recon_error_carry_i_6_n_0,
      S(1) => recon_error_carry_i_7_n_0,
      S(0) => recon_error_carry_i_8_n_0
    );
\recon_error_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => recon_error_carry_n_0,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__0_n_0\,
      CO(6) => \recon_error_carry__0_n_1\,
      CO(5) => \recon_error_carry__0_n_2\,
      CO(4) => \recon_error_carry__0_n_3\,
      CO(3) => \recon_error_carry__0_n_4\,
      CO(2) => \recon_error_carry__0_n_5\,
      CO(1) => \recon_error_carry__0_n_6\,
      CO(0) => \recon_error_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => recon_error(16 downto 9),
      S(7) => \recon_error_carry__0_i_1_n_0\,
      S(6) => \recon_error_carry__0_i_2_n_0\,
      S(5) => \recon_error_carry__0_i_3_n_0\,
      S(4) => \recon_error_carry__0_i_4_n_0\,
      S(3) => \recon_error_carry__0_i_5_n_0\,
      S(2) => \recon_error_carry__0_i_6_n_0\,
      S(1) => \recon_error_carry__0_i_7_n_0\,
      S(0) => \recon_error_carry__0_i_8_n_0\
    );
\recon_error_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(16),
      O => \recon_error_carry__0_i_1_n_0\
    );
\recon_error_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(15),
      O => \recon_error_carry__0_i_2_n_0\
    );
\recon_error_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(14),
      O => \recon_error_carry__0_i_3_n_0\
    );
\recon_error_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(13),
      O => \recon_error_carry__0_i_4_n_0\
    );
\recon_error_carry__0_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(12),
      O => \recon_error_carry__0_i_5_n_0\
    );
\recon_error_carry__0_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(11),
      O => \recon_error_carry__0_i_6_n_0\
    );
\recon_error_carry__0_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(10),
      O => \recon_error_carry__0_i_7_n_0\
    );
\recon_error_carry__0_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(9),
      O => \recon_error_carry__0_i_8_n_0\
    );
\recon_error_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__1_n_0\,
      CO(6) => \recon_error_carry__1_n_1\,
      CO(5) => \recon_error_carry__1_n_2\,
      CO(4) => \recon_error_carry__1_n_3\,
      CO(3) => \recon_error_carry__1_n_4\,
      CO(2) => \recon_error_carry__1_n_5\,
      CO(1) => \recon_error_carry__1_n_6\,
      CO(0) => \recon_error_carry__1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => recon_error(24 downto 17),
      S(7) => \recon_error_carry__1_i_1_n_0\,
      S(6) => \recon_error_carry__1_i_2_n_0\,
      S(5) => \recon_error_carry__1_i_3_n_0\,
      S(4) => \recon_error_carry__1_i_4_n_0\,
      S(3) => \recon_error_carry__1_i_5_n_0\,
      S(2) => \recon_error_carry__1_i_6_n_0\,
      S(1) => \recon_error_carry__1_i_7_n_0\,
      S(0) => \recon_error_carry__1_i_8_n_0\
    );
\recon_error_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(24),
      O => \recon_error_carry__1_i_1_n_0\
    );
\recon_error_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(23),
      O => \recon_error_carry__1_i_2_n_0\
    );
\recon_error_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(22),
      O => \recon_error_carry__1_i_3_n_0\
    );
\recon_error_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(21),
      O => \recon_error_carry__1_i_4_n_0\
    );
\recon_error_carry__1_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(20),
      O => \recon_error_carry__1_i_5_n_0\
    );
\recon_error_carry__1_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(19),
      O => \recon_error_carry__1_i_6_n_0\
    );
\recon_error_carry__1_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(18),
      O => \recon_error_carry__1_i_7_n_0\
    );
\recon_error_carry__1_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(17),
      O => \recon_error_carry__1_i_8_n_0\
    );
\recon_error_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__1_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__2_n_0\,
      CO(6) => \recon_error_carry__2_n_1\,
      CO(5) => \recon_error_carry__2_n_2\,
      CO(4) => \recon_error_carry__2_n_3\,
      CO(3) => \recon_error_carry__2_n_4\,
      CO(2) => \recon_error_carry__2_n_5\,
      CO(1) => \recon_error_carry__2_n_6\,
      CO(0) => \recon_error_carry__2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => recon_error(32 downto 25),
      S(7) => \recon_error_carry__2_i_1_n_0\,
      S(6) => \recon_error_carry__2_i_2_n_0\,
      S(5) => \recon_error_carry__2_i_3_n_0\,
      S(4) => \recon_error_carry__2_i_4_n_0\,
      S(3) => \recon_error_carry__2_i_5_n_0\,
      S(2) => \recon_error_carry__2_i_6_n_0\,
      S(1) => \recon_error_carry__2_i_7_n_0\,
      S(0) => \recon_error_carry__2_i_8_n_0\
    );
\recon_error_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(32),
      O => \recon_error_carry__2_i_1_n_0\
    );
\recon_error_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(31),
      O => \recon_error_carry__2_i_2_n_0\
    );
\recon_error_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(30),
      O => \recon_error_carry__2_i_3_n_0\
    );
\recon_error_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(29),
      O => \recon_error_carry__2_i_4_n_0\
    );
\recon_error_carry__2_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(28),
      O => \recon_error_carry__2_i_5_n_0\
    );
\recon_error_carry__2_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(27),
      O => \recon_error_carry__2_i_6_n_0\
    );
\recon_error_carry__2_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(26),
      O => \recon_error_carry__2_i_7_n_0\
    );
\recon_error_carry__2_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(25),
      O => \recon_error_carry__2_i_8_n_0\
    );
\recon_error_carry__3\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__2_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__3_n_0\,
      CO(6) => \recon_error_carry__3_n_1\,
      CO(5) => \recon_error_carry__3_n_2\,
      CO(4) => \recon_error_carry__3_n_3\,
      CO(3) => \recon_error_carry__3_n_4\,
      CO(2) => \recon_error_carry__3_n_5\,
      CO(1) => \recon_error_carry__3_n_6\,
      CO(0) => \recon_error_carry__3_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => recon_error(40 downto 33),
      S(7) => \recon_error_carry__3_i_1_n_0\,
      S(6) => \recon_error_carry__3_i_2_n_0\,
      S(5) => \recon_error_carry__3_i_3_n_0\,
      S(4) => \recon_error_carry__3_i_4_n_0\,
      S(3) => \recon_error_carry__3_i_5_n_0\,
      S(2) => \recon_error_carry__3_i_6_n_0\,
      S(1) => \recon_error_carry__3_i_7_n_0\,
      S(0) => \recon_error_carry__3_i_8_n_0\
    );
\recon_error_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(40),
      O => \recon_error_carry__3_i_1_n_0\
    );
\recon_error_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(39),
      O => \recon_error_carry__3_i_2_n_0\
    );
\recon_error_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(38),
      O => \recon_error_carry__3_i_3_n_0\
    );
\recon_error_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(37),
      O => \recon_error_carry__3_i_4_n_0\
    );
\recon_error_carry__3_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(36),
      O => \recon_error_carry__3_i_5_n_0\
    );
\recon_error_carry__3_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(35),
      O => \recon_error_carry__3_i_6_n_0\
    );
\recon_error_carry__3_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(34),
      O => \recon_error_carry__3_i_7_n_0\
    );
\recon_error_carry__3_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(33),
      O => \recon_error_carry__3_i_8_n_0\
    );
\recon_error_carry__4\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__3_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__4_n_0\,
      CO(6) => \recon_error_carry__4_n_1\,
      CO(5) => \recon_error_carry__4_n_2\,
      CO(4) => \recon_error_carry__4_n_3\,
      CO(3) => \recon_error_carry__4_n_4\,
      CO(2) => \recon_error_carry__4_n_5\,
      CO(1) => \recon_error_carry__4_n_6\,
      CO(0) => \recon_error_carry__4_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => recon_error(48 downto 41),
      S(7) => \recon_error_carry__4_i_1_n_0\,
      S(6) => \recon_error_carry__4_i_2_n_0\,
      S(5) => \recon_error_carry__4_i_3_n_0\,
      S(4) => \recon_error_carry__4_i_4_n_0\,
      S(3) => \recon_error_carry__4_i_5_n_0\,
      S(2) => \recon_error_carry__4_i_6_n_0\,
      S(1) => \recon_error_carry__4_i_7_n_0\,
      S(0) => \recon_error_carry__4_i_8_n_0\
    );
\recon_error_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(48),
      O => \recon_error_carry__4_i_1_n_0\
    );
\recon_error_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(47),
      O => \recon_error_carry__4_i_2_n_0\
    );
\recon_error_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(46),
      O => \recon_error_carry__4_i_3_n_0\
    );
\recon_error_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(45),
      O => \recon_error_carry__4_i_4_n_0\
    );
\recon_error_carry__4_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(44),
      O => \recon_error_carry__4_i_5_n_0\
    );
\recon_error_carry__4_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(43),
      O => \recon_error_carry__4_i_6_n_0\
    );
\recon_error_carry__4_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(42),
      O => \recon_error_carry__4_i_7_n_0\
    );
\recon_error_carry__4_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(41),
      O => \recon_error_carry__4_i_8_n_0\
    );
\recon_error_carry__5\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__4_n_0\,
      CI_TOP => '0',
      CO(7) => \recon_error_carry__5_n_0\,
      CO(6) => \recon_error_carry__5_n_1\,
      CO(5) => \recon_error_carry__5_n_2\,
      CO(4) => \recon_error_carry__5_n_3\,
      CO(3) => \recon_error_carry__5_n_4\,
      CO(2) => \recon_error_carry__5_n_5\,
      CO(1) => \recon_error_carry__5_n_6\,
      CO(0) => \recon_error_carry__5_n_7\,
      DI(7 downto 2) => quant_diff_comb(56 downto 51),
      DI(1) => \recon_error_carry__5_i_1_n_0\,
      DI(0) => '0',
      O(7 downto 0) => recon_error(56 downto 49),
      S(7) => \recon_error_carry__5_i_2_n_0\,
      S(6) => \recon_error_carry__5_i_3_n_0\,
      S(5) => \recon_error_carry__5_i_4_n_0\,
      S(4) => \recon_error_carry__5_i_5_n_0\,
      S(3) => \recon_error_carry__5_i_6_n_0\,
      S(2) => \recon_error_carry__5_i_7_n_0\,
      S(1) => \recon_error_carry__5_i_8_n_0\,
      S(0) => \recon_error_carry__5_i_9_n_0\
    );
\recon_error_carry__5_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55AA3C3C"
    )
        port map (
      I0 => abs_diff0(50),
      I1 => diff_r(49),
      I2 => diff_r(50),
      I3 => abs_diff0(49),
      I4 => diff_r(63),
      O => \recon_error_carry__5_i_1_n_0\
    );
\recon_error_carry__5_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E0EF1FE010"
    )
        port map (
      I0 => \code_bullet_r[5]_i_2_n_0\,
      I1 => abs_diff0(55),
      I2 => diff_r(63),
      I3 => abs_diff0(56),
      I4 => \code_bullet_r[6]_i_2_n_0\,
      I5 => diff_r(56),
      O => \recon_error_carry__5_i_2_n_0\
    );
\recon_error_carry__5_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48B784"
    )
        port map (
      I0 => \code_bullet_r[5]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(55),
      I3 => \code_bullet_r[5]_i_3_n_0\,
      I4 => diff_r(55),
      O => \recon_error_carry__5_i_3_n_0\
    );
\recon_error_carry__5_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48B784"
    )
        port map (
      I0 => \code_bullet_r[4]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(54),
      I3 => \code_bullet_r[4]_i_3_n_0\,
      I4 => diff_r(54),
      O => \recon_error_carry__5_i_4_n_0\
    );
\recon_error_carry__5_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E0EF1FE010"
    )
        port map (
      I0 => \code_bullet_r[2]_i_2_n_0\,
      I1 => abs_diff0(52),
      I2 => diff_r(63),
      I3 => abs_diff0(53),
      I4 => \code_bullet_r[3]_i_2_n_0\,
      I5 => diff_r(53),
      O => \recon_error_carry__5_i_5_n_0\
    );
\recon_error_carry__5_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48B784"
    )
        port map (
      I0 => \code_bullet_r[2]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(52),
      I3 => \code_bullet_r[2]_i_3_n_0\,
      I4 => diff_r(52),
      O => \recon_error_carry__5_i_6_n_0\
    );
\recon_error_carry__5_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3A3A3ACACACACA3A"
    )
        port map (
      I0 => \code_bullet_r[1]_i_2_n_0\,
      I1 => abs_diff0(51),
      I2 => diff_r(63),
      I3 => abs_diff0(49),
      I4 => abs_diff0(50),
      I5 => diff_r(51),
      O => \recon_error_carry__5_i_7_n_0\
    );
\recon_error_carry__5_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"278D8D27"
    )
        port map (
      I0 => diff_r(63),
      I1 => abs_diff0(49),
      I2 => diff_r(49),
      I3 => abs_diff0(50),
      I4 => diff_r(50),
      O => \recon_error_carry__5_i_8_n_0\
    );
\recon_error_carry__5_i_9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(49),
      O => \recon_error_carry__5_i_9_n_0\
    );
\recon_error_carry__6\: unisim.vcomponents.CARRY8
     port map (
      CI => \recon_error_carry__5_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_recon_error_carry__6_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \recon_error_carry__6_n_2\,
      CO(4) => \recon_error_carry__6_n_3\,
      CO(3) => \recon_error_carry__6_n_4\,
      CO(2) => \recon_error_carry__6_n_5\,
      CO(1) => \recon_error_carry__6_n_6\,
      CO(0) => \recon_error_carry__6_n_7\,
      DI(7 downto 6) => B"00",
      DI(5 downto 0) => quant_diff_comb(62 downto 57),
      O(7) => \NLW_recon_error_carry__6_O_UNCONNECTED\(7),
      O(6 downto 0) => recon_error(63 downto 57),
      S(7) => '0',
      S(6) => \recon_error_carry__6_i_1_n_0\,
      S(5) => \recon_error_carry__6_i_2_n_0\,
      S(4) => \recon_error_carry__6_i_3_n_0\,
      S(3) => \recon_error_carry__6_i_4_n_0\,
      S(2) => \recon_error_carry__6_i_5_n_0\,
      S(1) => \recon_error_carry__6_i_6_n_0\,
      S(0) => \recon_error_carry__6_i_7_n_0\
    );
\recon_error_carry__6_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF5155"
    )
        port map (
      I0 => diff_r(63),
      I1 => diff_r(61),
      I2 => \quant_diff_r[63]_i_2_n_0\,
      I3 => diff_r(62),
      I4 => \quant_diff_r[63]_i_3_n_0\,
      O => \recon_error_carry__6_i_1_n_0\
    );
\recon_error_carry__6_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E0EF1FE010"
    )
        port map (
      I0 => \quant_diff_r[62]_i_2_n_0\,
      I1 => abs_diff0(61),
      I2 => diff_r(63),
      I3 => abs_diff0(62),
      I4 => \quant_diff_r[62]_i_3_n_0\,
      I5 => diff_r(62),
      O => \recon_error_carry__6_i_2_n_0\
    );
\recon_error_carry__6_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48B784"
    )
        port map (
      I0 => \quant_diff_r[62]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(61),
      I3 => \quant_diff_r[63]_i_2_n_0\,
      I4 => diff_r(61),
      O => \recon_error_carry__6_i_3_n_0\
    );
\recon_error_carry__6_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E0EF1FE010"
    )
        port map (
      I0 => \code_bullet_r[9]_i_4_n_0\,
      I1 => abs_diff0(59),
      I2 => diff_r(63),
      I3 => abs_diff0(60),
      I4 => \quant_diff_r[60]_i_2_n_0\,
      I5 => diff_r(60),
      O => \recon_error_carry__6_i_4_n_0\
    );
\recon_error_carry__6_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66F099F0"
    )
        port map (
      I0 => \code_bullet_r[9]_i_4_n_0\,
      I1 => diff_r(59),
      I2 => \code_bullet_r[9]_i_5_n_0\,
      I3 => diff_r(63),
      I4 => abs_diff0(59),
      O => \recon_error_carry__6_i_5_n_0\
    );
\recon_error_carry__6_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FEF10E0EF1FE010"
    )
        port map (
      I0 => \code_bullet_r[7]_i_2_n_0\,
      I1 => abs_diff0(57),
      I2 => diff_r(63),
      I3 => abs_diff0(58),
      I4 => \code_bullet_r[8]_i_2_n_0\,
      I5 => diff_r(58),
      O => \recon_error_carry__6_i_6_n_0\
    );
\recon_error_carry__6_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7B48B784"
    )
        port map (
      I0 => \code_bullet_r[7]_i_2_n_0\,
      I1 => diff_r(63),
      I2 => abs_diff0(57),
      I3 => \code_bullet_r[7]_i_3_n_0\,
      I4 => diff_r(57),
      O => \recon_error_carry__6_i_7_n_0\
    );
recon_error_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(8),
      O => recon_error_carry_i_1_n_0
    );
recon_error_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(7),
      O => recon_error_carry_i_2_n_0
    );
recon_error_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(6),
      O => recon_error_carry_i_3_n_0
    );
recon_error_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(5),
      O => recon_error_carry_i_4_n_0
    );
recon_error_carry_i_5: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(4),
      O => recon_error_carry_i_5_n_0
    );
recon_error_carry_i_6: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(3),
      O => recon_error_carry_i_6_n_0
    );
recon_error_carry_i_7: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(2),
      O => recon_error_carry_i_7_n_0
    );
recon_error_carry_i_8: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => diff_r(1),
      O => recon_error_carry_i_8_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_huffman_encoder is
  port (
    byte_valid_reg : out STD_LOGIC;
    flush_done_reg : out STD_LOGIC;
    outlier_valid01_out : out STD_LOGIC;
    lut_valid_r : out STD_LOGIC;
    m_axis_outlier_tready_0 : out STD_LOGIC;
    lut_valid_r_reg_0 : out STD_LOGIC;
    m_axis_outlier_tvalid : out STD_LOGIC;
    m_axis_outlier_tdata : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axis_outlier_tlast : out STD_LOGIC;
    m_axis_byte_tdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    padding_bits : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    \byte_out_reg[0]\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 9 downto 0 );
    flush : in STD_LOGIC;
    m_axis_byte_tready : in STD_LOGIC;
    m_axis_outlier_tready : in STD_LOGIC;
    flush_done_d1 : in STD_LOGIC;
    quant_code_valid : in STD_LOGIC;
    \outlier_value_reg[63]_0\ : in STD_LOGIC_VECTOR ( 63 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_huffman_encoder : entity is "huffman_encoder";
end sz_design_sz_encoder_0_0_huffman_encoder;

architecture STRUCTURE of sz_design_sz_encoder_0_0_huffman_encoder is
  signal bp_inst_n_10 : STD_LOGIC;
  signal bp_inst_n_11 : STD_LOGIC;
  signal bp_inst_n_12 : STD_LOGIC;
  signal bp_inst_n_13 : STD_LOGIC;
  signal bp_inst_n_14 : STD_LOGIC;
  signal bp_inst_n_146 : STD_LOGIC;
  signal bp_inst_n_147 : STD_LOGIC;
  signal bp_inst_n_148 : STD_LOGIC;
  signal bp_inst_n_149 : STD_LOGIC;
  signal bp_inst_n_15 : STD_LOGIC;
  signal bp_inst_n_150 : STD_LOGIC;
  signal bp_inst_n_151 : STD_LOGIC;
  signal bp_inst_n_152 : STD_LOGIC;
  signal bp_inst_n_153 : STD_LOGIC;
  signal bp_inst_n_154 : STD_LOGIC;
  signal bp_inst_n_155 : STD_LOGIC;
  signal bp_inst_n_156 : STD_LOGIC;
  signal bp_inst_n_157 : STD_LOGIC;
  signal bp_inst_n_158 : STD_LOGIC;
  signal bp_inst_n_159 : STD_LOGIC;
  signal bp_inst_n_16 : STD_LOGIC;
  signal bp_inst_n_160 : STD_LOGIC;
  signal bp_inst_n_161 : STD_LOGIC;
  signal bp_inst_n_162 : STD_LOGIC;
  signal bp_inst_n_163 : STD_LOGIC;
  signal bp_inst_n_164 : STD_LOGIC;
  signal bp_inst_n_165 : STD_LOGIC;
  signal bp_inst_n_166 : STD_LOGIC;
  signal bp_inst_n_167 : STD_LOGIC;
  signal bp_inst_n_168 : STD_LOGIC;
  signal bp_inst_n_169 : STD_LOGIC;
  signal bp_inst_n_17 : STD_LOGIC;
  signal bp_inst_n_18 : STD_LOGIC;
  signal bp_inst_n_19 : STD_LOGIC;
  signal bp_inst_n_20 : STD_LOGIC;
  signal bp_inst_n_21 : STD_LOGIC;
  signal bp_inst_n_22 : STD_LOGIC;
  signal bp_inst_n_23 : STD_LOGIC;
  signal bp_inst_n_24 : STD_LOGIC;
  signal bp_inst_n_25 : STD_LOGIC;
  signal bp_inst_n_26 : STD_LOGIC;
  signal bp_inst_n_27 : STD_LOGIC;
  signal bp_inst_n_28 : STD_LOGIC;
  signal bp_inst_n_29 : STD_LOGIC;
  signal bp_inst_n_30 : STD_LOGIC;
  signal bp_inst_n_31 : STD_LOGIC;
  signal bp_inst_n_32 : STD_LOGIC;
  signal bp_inst_n_33 : STD_LOGIC;
  signal bp_inst_n_34 : STD_LOGIC;
  signal bp_inst_n_35 : STD_LOGIC;
  signal bp_inst_n_36 : STD_LOGIC;
  signal bp_inst_n_37 : STD_LOGIC;
  signal bp_inst_n_38 : STD_LOGIC;
  signal bp_inst_n_39 : STD_LOGIC;
  signal bp_inst_n_4 : STD_LOGIC;
  signal bp_inst_n_40 : STD_LOGIC;
  signal bp_inst_n_42 : STD_LOGIC;
  signal bp_inst_n_44 : STD_LOGIC;
  signal bp_inst_n_46 : STD_LOGIC;
  signal bp_inst_n_5 : STD_LOGIC;
  signal bp_inst_n_6 : STD_LOGIC;
  signal bp_inst_n_7 : STD_LOGIC;
  signal bp_inst_n_9 : STD_LOGIC;
  signal byte2_shr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal byte_out_c : STD_LOGIC_VECTOR ( 0 to 0 );
  signal code_r : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal flush_d1 : STD_LOGIC;
  signal length : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal lut_data : STD_LOGIC_VECTOR ( 11 downto 4 );
  signal lut_inst_n_13 : STD_LOGIC;
  signal lut_inst_n_14 : STD_LOGIC;
  signal lut_inst_n_15 : STD_LOGIC;
  signal lut_inst_n_16 : STD_LOGIC;
  signal lut_inst_n_25 : STD_LOGIC;
  signal lut_inst_n_26 : STD_LOGIC;
  signal lut_inst_n_27 : STD_LOGIC;
  signal lut_inst_n_28 : STD_LOGIC;
  signal lut_inst_n_29 : STD_LOGIC;
  signal lut_inst_n_30 : STD_LOGIC;
  signal lut_inst_n_31 : STD_LOGIC;
  signal lut_inst_n_32 : STD_LOGIC;
  signal lut_inst_n_33 : STD_LOGIC;
  signal \^lut_valid_r\ : STD_LOGIC;
  signal lut_valid_r0 : STD_LOGIC;
  signal \^m_axis_outlier_tready_0\ : STD_LOGIC;
  signal outlier_idx : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal outlier_idx0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \outlier_idx0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_1\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_2\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_3\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_4\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_5\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_6\ : STD_LOGIC;
  signal \outlier_idx0_carry__0_n_7\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_1\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_2\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_3\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_4\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_5\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_6\ : STD_LOGIC;
  signal \outlier_idx0_carry__1_n_7\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_2\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_3\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_4\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_5\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_6\ : STD_LOGIC;
  signal \outlier_idx0_carry__2_n_7\ : STD_LOGIC;
  signal outlier_idx0_carry_i_1_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_2_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_3_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_4_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_5_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_6_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_7_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_i_8_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_n_0 : STD_LOGIC;
  signal outlier_idx0_carry_n_1 : STD_LOGIC;
  signal outlier_idx0_carry_n_2 : STD_LOGIC;
  signal outlier_idx0_carry_n_3 : STD_LOGIC;
  signal outlier_idx0_carry_n_4 : STD_LOGIC;
  signal outlier_idx0_carry_n_5 : STD_LOGIC;
  signal outlier_idx0_carry_n_6 : STD_LOGIC;
  signal outlier_idx0_carry_n_7 : STD_LOGIC;
  signal outlier_valid : STD_LOGIC;
  signal \^outlier_valid01_out\ : STD_LOGIC;
  signal outlier_valid_i_3_n_0 : STD_LOGIC;
  signal outlier_value : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal padding_c : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal pend_r : STD_LOGIC_VECTOR ( 0 to 0 );
  signal sample_idx_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sample_idx_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_10\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_11\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_12\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_13\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_14\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_15\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_8\ : STD_LOGIC;
  signal \sample_idx_reg[0]_i_1_n_9\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_10\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_11\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_12\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_13\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_14\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_15\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_8\ : STD_LOGIC;
  signal \sample_idx_reg[16]_i_1_n_9\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_10\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_11\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_12\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_13\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_14\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_15\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_8\ : STD_LOGIC;
  signal \sample_idx_reg[24]_i_1_n_9\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_10\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_11\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_12\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_13\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_14\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_15\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_8\ : STD_LOGIC;
  signal \sample_idx_reg[8]_i_1_n_9\ : STD_LOGIC;
  signal \state_r__0\ : STD_LOGIC;
  signal \NLW_outlier_idx0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_outlier_idx0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_sample_idx_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of outlier_idx0_carry : label is 35;
  attribute ADDER_THRESHOLD of \outlier_idx0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \outlier_idx0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \outlier_idx0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \sample_idx_reg[0]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_idx_reg[16]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_idx_reg[24]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_idx_reg[8]_i_1\ : label is 16;
begin
  lut_valid_r <= \^lut_valid_r\;
  m_axis_outlier_tready_0 <= \^m_axis_outlier_tready_0\;
  outlier_valid01_out <= \^outlier_valid01_out\;
bp_inst: entity work.sz_design_sz_encoder_0_0_bit_packer
     port map (
      D(0) => byte_out_c(0),
      DOUTADOUT(11 downto 8) => length(3 downto 0),
      DOUTADOUT(7 downto 0) => lut_data(11 downto 4),
      E(0) => bp_inst_n_7,
      Q(3) => code_r(9),
      Q(2 downto 1) => code_r(7 downto 6),
      Q(0) => code_r(4),
      \buf_r_reg[0]_0\ => lut_inst_n_28,
      \buf_r_reg[1]_0\(0) => bp_inst_n_168,
      \buf_r_reg[1]_1\ => lut_inst_n_30,
      \buf_r_reg[2]_0\ => bp_inst_n_162,
      \buf_r_reg[2]_1\ => lut_inst_n_31,
      \buf_r_reg[3]_0\ => lut_inst_n_32,
      \byte_out[7]_i_8_0\ => lut_inst_n_29,
      \byte_out_reg[0]_0\ => \byte_out_reg[0]\,
      \byte_out_reg[1]_0\ => lut_inst_n_13,
      \byte_out_reg[1]_1\ => lut_inst_n_14,
      \byte_out_reg[2]_0\ => lut_inst_n_27,
      \byte_out_reg[3]_0\ => lut_inst_n_15,
      byte_valid_reg_0 => byte_valid_reg,
      byte_valid_reg_1 => lut_inst_n_26,
      byte_valid_reg_2 => lut_inst_n_25,
      clk => clk,
      \cnt_r_reg[0]_0\ => bp_inst_n_146,
      \cnt_r_reg[2]_0\ => bp_inst_n_167,
      \cnt_r_reg[2]_1\ => lut_inst_n_16,
      \cnt_r_reg[3]_0\(3) => padding_c(3),
      \cnt_r_reg[3]_0\(2) => bp_inst_n_42,
      \cnt_r_reg[3]_0\(1) => padding_c(1),
      \cnt_r_reg[3]_0\(0) => bp_inst_n_44,
      \cnt_r_reg[3]_1\(0) => lut_inst_n_33,
      \code_r_reg[7]\ => \^outlier_valid01_out\,
      data_reg => bp_inst_n_4,
      data_reg_0 => bp_inst_n_5,
      data_reg_1 => bp_inst_n_6,
      data_reg_10 => bp_inst_n_155,
      data_reg_11 => bp_inst_n_156,
      data_reg_12 => bp_inst_n_157,
      data_reg_13 => bp_inst_n_158,
      data_reg_14 => bp_inst_n_159,
      data_reg_15 => bp_inst_n_160,
      data_reg_16 => bp_inst_n_161,
      data_reg_17 => bp_inst_n_163,
      data_reg_18 => bp_inst_n_164,
      data_reg_19 => bp_inst_n_165,
      data_reg_2 => bp_inst_n_147,
      data_reg_20 => bp_inst_n_166,
      data_reg_21 => bp_inst_n_169,
      data_reg_3 => bp_inst_n_148,
      data_reg_4 => bp_inst_n_149,
      data_reg_5 => bp_inst_n_150,
      data_reg_6 => bp_inst_n_151,
      data_reg_7 => bp_inst_n_152,
      data_reg_8 => bp_inst_n_153,
      data_reg_9 => bp_inst_n_154,
      flush_d1 => flush_d1,
      flush_done_d1 => flush_done_d1,
      flush_done_reg_0 => flush_done_reg,
      lut_valid_r_reg(0) => bp_inst_n_46,
      lut_valid_r_reg_0 => lut_valid_r_reg_0,
      lut_valid_r_reg_1 => \^lut_valid_r\,
      m_axis_byte_tdata(7 downto 0) => m_axis_byte_tdata(7 downto 0),
      m_axis_byte_tready => m_axis_byte_tready,
      m_axis_outlier_tdata(95 downto 0) => m_axis_outlier_tdata(95 downto 0),
      \m_axis_outlier_tdata[63]\(63 downto 0) => outlier_value(63 downto 0),
      \m_axis_outlier_tdata[95]\(31 downto 0) => outlier_idx(31 downto 0),
      m_axis_outlier_tlast => m_axis_outlier_tlast,
      m_axis_outlier_tready => m_axis_outlier_tready,
      m_axis_outlier_tready_0 => \^m_axis_outlier_tready_0\,
      m_axis_outlier_tvalid => m_axis_outlier_tvalid,
      \out\(0) => sample_idx_reg(0),
      outlier_idx0(30 downto 0) => outlier_idx0(31 downto 1),
      outlier_valid => outlier_valid,
      outlier_valid_reg => outlier_valid_i_3_n_0,
      padding_bits(3 downto 0) => padding_bits(3 downto 0),
      \pend_r_reg[0]_0\(0) => pend_r(0),
      \pend_r_reg[7]_0\(7 downto 0) => byte2_shr(7 downto 0),
      quant_code_valid => quant_code_valid,
      \sample_idx_reg[30]\(31) => bp_inst_n_9,
      \sample_idx_reg[30]\(30) => bp_inst_n_10,
      \sample_idx_reg[30]\(29) => bp_inst_n_11,
      \sample_idx_reg[30]\(28) => bp_inst_n_12,
      \sample_idx_reg[30]\(27) => bp_inst_n_13,
      \sample_idx_reg[30]\(26) => bp_inst_n_14,
      \sample_idx_reg[30]\(25) => bp_inst_n_15,
      \sample_idx_reg[30]\(24) => bp_inst_n_16,
      \sample_idx_reg[30]\(23) => bp_inst_n_17,
      \sample_idx_reg[30]\(22) => bp_inst_n_18,
      \sample_idx_reg[30]\(21) => bp_inst_n_19,
      \sample_idx_reg[30]\(20) => bp_inst_n_20,
      \sample_idx_reg[30]\(19) => bp_inst_n_21,
      \sample_idx_reg[30]\(18) => bp_inst_n_22,
      \sample_idx_reg[30]\(17) => bp_inst_n_23,
      \sample_idx_reg[30]\(16) => bp_inst_n_24,
      \sample_idx_reg[30]\(15) => bp_inst_n_25,
      \sample_idx_reg[30]\(14) => bp_inst_n_26,
      \sample_idx_reg[30]\(13) => bp_inst_n_27,
      \sample_idx_reg[30]\(12) => bp_inst_n_28,
      \sample_idx_reg[30]\(11) => bp_inst_n_29,
      \sample_idx_reg[30]\(10) => bp_inst_n_30,
      \sample_idx_reg[30]\(9) => bp_inst_n_31,
      \sample_idx_reg[30]\(8) => bp_inst_n_32,
      \sample_idx_reg[30]\(7) => bp_inst_n_33,
      \sample_idx_reg[30]\(6) => bp_inst_n_34,
      \sample_idx_reg[30]\(5) => bp_inst_n_35,
      \sample_idx_reg[30]\(4) => bp_inst_n_36,
      \sample_idx_reg[30]\(3) => bp_inst_n_37,
      \sample_idx_reg[30]\(2) => bp_inst_n_38,
      \sample_idx_reg[30]\(1) => bp_inst_n_39,
      \sample_idx_reg[30]\(0) => bp_inst_n_40,
      sel => lut_valid_r0,
      \state_r__0\ => \state_r__0\
    );
\code_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(0),
      Q => code_r(0)
    );
\code_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(1),
      Q => code_r(1)
    );
\code_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(2),
      Q => code_r(2)
    );
\code_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(3),
      Q => code_r(3)
    );
\code_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(4),
      Q => code_r(4)
    );
\code_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(5),
      Q => code_r(5)
    );
\code_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(6),
      Q => code_r(6)
    );
\code_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(7),
      Q => code_r(7)
    );
\code_r_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(8),
      Q => code_r(8)
    );
\code_r_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => D(9),
      Q => code_r(9)
    );
flush_d1_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \byte_out_reg[0]\,
      D => flush,
      Q => flush_d1
    );
lut_inst: entity work.sz_design_sz_encoder_0_0_huffman_lut
     port map (
      D(9 downto 0) => D(9 downto 0),
      DOUTADOUT(11 downto 8) => length(3 downto 0),
      DOUTADOUT(7 downto 0) => lut_data(11 downto 4),
      \buf_r[2]_i_2_0\(0) => bp_inst_n_168,
      \buf_r[3]_i_2_0\ => bp_inst_n_162,
      \buf_r_reg[0]\ => bp_inst_n_167,
      \buf_r_reg[1]\ => bp_inst_n_169,
      \buf_r_reg[3]\ => bp_inst_n_166,
      \byte_out[0]_i_2_0\ => bp_inst_n_158,
      \byte_out[1]_i_3_0\ => bp_inst_n_165,
      \byte_out[1]_i_3_1\ => bp_inst_n_161,
      \byte_out[2]_i_4\ => bp_inst_n_164,
      \byte_out_reg[0]\(0) => pend_r(0),
      \byte_out_reg[0]_0\ => bp_inst_n_150,
      \byte_out_reg[0]_1\ => bp_inst_n_147,
      \byte_out_reg[0]_2\ => bp_inst_n_155,
      \byte_out_reg[0]_3\ => bp_inst_n_154,
      clk => clk,
      \cnt_r_reg[0]\ => lut_inst_n_13,
      \cnt_r_reg[3]\ => lut_inst_n_26,
      \cnt_r_reg[3]_0\ => lut_inst_n_29,
      \cnt_r_reg[3]_1\(0) => lut_inst_n_33,
      \cnt_r_reg[3]_2\ => \^m_axis_outlier_tready_0\,
      \cnt_r_reg[3]_3\(3) => padding_c(3),
      \cnt_r_reg[3]_3\(2) => bp_inst_n_42,
      \cnt_r_reg[3]_3\(1) => padding_c(1),
      \cnt_r_reg[3]_3\(0) => bp_inst_n_44,
      data_reg_0 => lut_inst_n_14,
      data_reg_1 => lut_inst_n_15,
      data_reg_2 => lut_inst_n_16,
      data_reg_3(7 downto 0) => byte2_shr(7 downto 0),
      data_reg_4 => lut_inst_n_25,
      data_reg_5 => lut_inst_n_27,
      data_reg_6 => lut_inst_n_28,
      data_reg_7 => lut_inst_n_30,
      data_reg_8 => lut_inst_n_31,
      data_reg_9 => lut_inst_n_32,
      \pend_r[1]_i_2_0\ => bp_inst_n_5,
      \pend_r[1]_i_2_1\ => bp_inst_n_160,
      \pend_r[4]_i_2_0\ => bp_inst_n_6,
      \pend_r[4]_i_2_1\ => bp_inst_n_156,
      \pend_r[4]_i_2_2\ => bp_inst_n_4,
      \pend_r_reg[0]\(0) => byte_out_c(0),
      \pend_r_reg[0]_0\ => bp_inst_n_146,
      \pend_r_reg[0]_1\ => bp_inst_n_157,
      \pend_r_reg[0]_2\ => bp_inst_n_163,
      \pend_r_reg[1]\ => bp_inst_n_152,
      \pend_r_reg[3]\ => bp_inst_n_149,
      \pend_r_reg[5]\ => bp_inst_n_151,
      \pend_r_reg[7]\ => bp_inst_n_148,
      \pend_r_reg[7]_0\ => bp_inst_n_153,
      \pend_r_reg[7]_1\ => bp_inst_n_159,
      \state_r__0\ => \state_r__0\
    );
lut_valid_r_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_46,
      CLR => \byte_out_reg[0]\,
      D => lut_valid_r0,
      Q => \^lut_valid_r\
    );
outlier_idx0_carry: unisim.vcomponents.CARRY8
     port map (
      CI => sample_idx_reg(0),
      CI_TOP => '0',
      CO(7) => outlier_idx0_carry_n_0,
      CO(6) => outlier_idx0_carry_n_1,
      CO(5) => outlier_idx0_carry_n_2,
      CO(4) => outlier_idx0_carry_n_3,
      CO(3) => outlier_idx0_carry_n_4,
      CO(2) => outlier_idx0_carry_n_5,
      CO(1) => outlier_idx0_carry_n_6,
      CO(0) => outlier_idx0_carry_n_7,
      DI(7 downto 0) => sample_idx_reg(8 downto 1),
      O(7 downto 0) => outlier_idx0(8 downto 1),
      S(7) => outlier_idx0_carry_i_1_n_0,
      S(6) => outlier_idx0_carry_i_2_n_0,
      S(5) => outlier_idx0_carry_i_3_n_0,
      S(4) => outlier_idx0_carry_i_4_n_0,
      S(3) => outlier_idx0_carry_i_5_n_0,
      S(2) => outlier_idx0_carry_i_6_n_0,
      S(1) => outlier_idx0_carry_i_7_n_0,
      S(0) => outlier_idx0_carry_i_8_n_0
    );
\outlier_idx0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => outlier_idx0_carry_n_0,
      CI_TOP => '0',
      CO(7) => \outlier_idx0_carry__0_n_0\,
      CO(6) => \outlier_idx0_carry__0_n_1\,
      CO(5) => \outlier_idx0_carry__0_n_2\,
      CO(4) => \outlier_idx0_carry__0_n_3\,
      CO(3) => \outlier_idx0_carry__0_n_4\,
      CO(2) => \outlier_idx0_carry__0_n_5\,
      CO(1) => \outlier_idx0_carry__0_n_6\,
      CO(0) => \outlier_idx0_carry__0_n_7\,
      DI(7 downto 0) => sample_idx_reg(16 downto 9),
      O(7 downto 0) => outlier_idx0(16 downto 9),
      S(7) => \outlier_idx0_carry__0_i_1_n_0\,
      S(6) => \outlier_idx0_carry__0_i_2_n_0\,
      S(5) => \outlier_idx0_carry__0_i_3_n_0\,
      S(4) => \outlier_idx0_carry__0_i_4_n_0\,
      S(3) => \outlier_idx0_carry__0_i_5_n_0\,
      S(2) => \outlier_idx0_carry__0_i_6_n_0\,
      S(1) => \outlier_idx0_carry__0_i_7_n_0\,
      S(0) => \outlier_idx0_carry__0_i_8_n_0\
    );
\outlier_idx0_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(16),
      O => \outlier_idx0_carry__0_i_1_n_0\
    );
\outlier_idx0_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(15),
      O => \outlier_idx0_carry__0_i_2_n_0\
    );
\outlier_idx0_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(14),
      O => \outlier_idx0_carry__0_i_3_n_0\
    );
\outlier_idx0_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(13),
      O => \outlier_idx0_carry__0_i_4_n_0\
    );
\outlier_idx0_carry__0_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(12),
      O => \outlier_idx0_carry__0_i_5_n_0\
    );
\outlier_idx0_carry__0_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(11),
      O => \outlier_idx0_carry__0_i_6_n_0\
    );
\outlier_idx0_carry__0_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(10),
      O => \outlier_idx0_carry__0_i_7_n_0\
    );
\outlier_idx0_carry__0_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(9),
      O => \outlier_idx0_carry__0_i_8_n_0\
    );
\outlier_idx0_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \outlier_idx0_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \outlier_idx0_carry__1_n_0\,
      CO(6) => \outlier_idx0_carry__1_n_1\,
      CO(5) => \outlier_idx0_carry__1_n_2\,
      CO(4) => \outlier_idx0_carry__1_n_3\,
      CO(3) => \outlier_idx0_carry__1_n_4\,
      CO(2) => \outlier_idx0_carry__1_n_5\,
      CO(1) => \outlier_idx0_carry__1_n_6\,
      CO(0) => \outlier_idx0_carry__1_n_7\,
      DI(7 downto 0) => sample_idx_reg(24 downto 17),
      O(7 downto 0) => outlier_idx0(24 downto 17),
      S(7) => \outlier_idx0_carry__1_i_1_n_0\,
      S(6) => \outlier_idx0_carry__1_i_2_n_0\,
      S(5) => \outlier_idx0_carry__1_i_3_n_0\,
      S(4) => \outlier_idx0_carry__1_i_4_n_0\,
      S(3) => \outlier_idx0_carry__1_i_5_n_0\,
      S(2) => \outlier_idx0_carry__1_i_6_n_0\,
      S(1) => \outlier_idx0_carry__1_i_7_n_0\,
      S(0) => \outlier_idx0_carry__1_i_8_n_0\
    );
\outlier_idx0_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(24),
      O => \outlier_idx0_carry__1_i_1_n_0\
    );
\outlier_idx0_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(23),
      O => \outlier_idx0_carry__1_i_2_n_0\
    );
\outlier_idx0_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(22),
      O => \outlier_idx0_carry__1_i_3_n_0\
    );
\outlier_idx0_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(21),
      O => \outlier_idx0_carry__1_i_4_n_0\
    );
\outlier_idx0_carry__1_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(20),
      O => \outlier_idx0_carry__1_i_5_n_0\
    );
\outlier_idx0_carry__1_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(19),
      O => \outlier_idx0_carry__1_i_6_n_0\
    );
\outlier_idx0_carry__1_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(18),
      O => \outlier_idx0_carry__1_i_7_n_0\
    );
\outlier_idx0_carry__1_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(17),
      O => \outlier_idx0_carry__1_i_8_n_0\
    );
\outlier_idx0_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \outlier_idx0_carry__1_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_outlier_idx0_carry__2_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \outlier_idx0_carry__2_n_2\,
      CO(4) => \outlier_idx0_carry__2_n_3\,
      CO(3) => \outlier_idx0_carry__2_n_4\,
      CO(2) => \outlier_idx0_carry__2_n_5\,
      CO(1) => \outlier_idx0_carry__2_n_6\,
      CO(0) => \outlier_idx0_carry__2_n_7\,
      DI(7 downto 6) => B"00",
      DI(5 downto 0) => sample_idx_reg(30 downto 25),
      O(7) => \NLW_outlier_idx0_carry__2_O_UNCONNECTED\(7),
      O(6 downto 0) => outlier_idx0(31 downto 25),
      S(7) => '0',
      S(6) => \outlier_idx0_carry__2_i_1_n_0\,
      S(5) => \outlier_idx0_carry__2_i_2_n_0\,
      S(4) => \outlier_idx0_carry__2_i_3_n_0\,
      S(3) => \outlier_idx0_carry__2_i_4_n_0\,
      S(2) => \outlier_idx0_carry__2_i_5_n_0\,
      S(1) => \outlier_idx0_carry__2_i_6_n_0\,
      S(0) => \outlier_idx0_carry__2_i_7_n_0\
    );
\outlier_idx0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(31),
      O => \outlier_idx0_carry__2_i_1_n_0\
    );
\outlier_idx0_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(30),
      O => \outlier_idx0_carry__2_i_2_n_0\
    );
\outlier_idx0_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(29),
      O => \outlier_idx0_carry__2_i_3_n_0\
    );
\outlier_idx0_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(28),
      O => \outlier_idx0_carry__2_i_4_n_0\
    );
\outlier_idx0_carry__2_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(27),
      O => \outlier_idx0_carry__2_i_5_n_0\
    );
\outlier_idx0_carry__2_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(26),
      O => \outlier_idx0_carry__2_i_6_n_0\
    );
\outlier_idx0_carry__2_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(25),
      O => \outlier_idx0_carry__2_i_7_n_0\
    );
outlier_idx0_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(8),
      O => outlier_idx0_carry_i_1_n_0
    );
outlier_idx0_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(7),
      O => outlier_idx0_carry_i_2_n_0
    );
outlier_idx0_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(6),
      O => outlier_idx0_carry_i_3_n_0
    );
outlier_idx0_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(5),
      O => outlier_idx0_carry_i_4_n_0
    );
outlier_idx0_carry_i_5: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(4),
      O => outlier_idx0_carry_i_5_n_0
    );
outlier_idx0_carry_i_6: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(3),
      O => outlier_idx0_carry_i_6_n_0
    );
outlier_idx0_carry_i_7: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(2),
      O => outlier_idx0_carry_i_7_n_0
    );
outlier_idx0_carry_i_8: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(1),
      O => outlier_idx0_carry_i_8_n_0
    );
\outlier_idx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_40,
      Q => outlier_idx(0)
    );
\outlier_idx_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_30,
      Q => outlier_idx(10)
    );
\outlier_idx_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_29,
      Q => outlier_idx(11)
    );
\outlier_idx_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_28,
      Q => outlier_idx(12)
    );
\outlier_idx_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_27,
      Q => outlier_idx(13)
    );
\outlier_idx_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_26,
      Q => outlier_idx(14)
    );
\outlier_idx_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_25,
      Q => outlier_idx(15)
    );
\outlier_idx_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_24,
      Q => outlier_idx(16)
    );
\outlier_idx_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_23,
      Q => outlier_idx(17)
    );
\outlier_idx_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_22,
      Q => outlier_idx(18)
    );
\outlier_idx_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_21,
      Q => outlier_idx(19)
    );
\outlier_idx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_39,
      Q => outlier_idx(1)
    );
\outlier_idx_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_20,
      Q => outlier_idx(20)
    );
\outlier_idx_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_19,
      Q => outlier_idx(21)
    );
\outlier_idx_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_18,
      Q => outlier_idx(22)
    );
\outlier_idx_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_17,
      Q => outlier_idx(23)
    );
\outlier_idx_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_16,
      Q => outlier_idx(24)
    );
\outlier_idx_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_15,
      Q => outlier_idx(25)
    );
\outlier_idx_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_14,
      Q => outlier_idx(26)
    );
\outlier_idx_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_13,
      Q => outlier_idx(27)
    );
\outlier_idx_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_12,
      Q => outlier_idx(28)
    );
\outlier_idx_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_11,
      Q => outlier_idx(29)
    );
\outlier_idx_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_38,
      Q => outlier_idx(2)
    );
\outlier_idx_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_10,
      Q => outlier_idx(30)
    );
\outlier_idx_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_9,
      Q => outlier_idx(31)
    );
\outlier_idx_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_37,
      Q => outlier_idx(3)
    );
\outlier_idx_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_36,
      Q => outlier_idx(4)
    );
\outlier_idx_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_35,
      Q => outlier_idx(5)
    );
\outlier_idx_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_34,
      Q => outlier_idx(6)
    );
\outlier_idx_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_33,
      Q => outlier_idx(7)
    );
\outlier_idx_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_32,
      Q => outlier_idx(8)
    );
\outlier_idx_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => bp_inst_n_31,
      Q => outlier_idx(9)
    );
outlier_valid_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => code_r(3),
      I1 => code_r(1),
      I2 => code_r(5),
      I3 => code_r(8),
      I4 => code_r(0),
      I5 => code_r(2),
      O => outlier_valid_i_3_n_0
    );
outlier_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \^outlier_valid01_out\,
      Q => outlier_valid
    );
\outlier_value_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(0),
      Q => outlier_value(0)
    );
\outlier_value_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(10),
      Q => outlier_value(10)
    );
\outlier_value_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(11),
      Q => outlier_value(11)
    );
\outlier_value_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(12),
      Q => outlier_value(12)
    );
\outlier_value_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(13),
      Q => outlier_value(13)
    );
\outlier_value_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(14),
      Q => outlier_value(14)
    );
\outlier_value_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(15),
      Q => outlier_value(15)
    );
\outlier_value_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(16),
      Q => outlier_value(16)
    );
\outlier_value_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(17),
      Q => outlier_value(17)
    );
\outlier_value_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(18),
      Q => outlier_value(18)
    );
\outlier_value_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(19),
      Q => outlier_value(19)
    );
\outlier_value_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(1),
      Q => outlier_value(1)
    );
\outlier_value_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(20),
      Q => outlier_value(20)
    );
\outlier_value_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(21),
      Q => outlier_value(21)
    );
\outlier_value_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(22),
      Q => outlier_value(22)
    );
\outlier_value_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(23),
      Q => outlier_value(23)
    );
\outlier_value_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(24),
      Q => outlier_value(24)
    );
\outlier_value_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(25),
      Q => outlier_value(25)
    );
\outlier_value_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(26),
      Q => outlier_value(26)
    );
\outlier_value_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(27),
      Q => outlier_value(27)
    );
\outlier_value_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(28),
      Q => outlier_value(28)
    );
\outlier_value_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(29),
      Q => outlier_value(29)
    );
\outlier_value_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(2),
      Q => outlier_value(2)
    );
\outlier_value_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(30),
      Q => outlier_value(30)
    );
\outlier_value_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(31),
      Q => outlier_value(31)
    );
\outlier_value_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(32),
      Q => outlier_value(32)
    );
\outlier_value_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(33),
      Q => outlier_value(33)
    );
\outlier_value_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(34),
      Q => outlier_value(34)
    );
\outlier_value_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(35),
      Q => outlier_value(35)
    );
\outlier_value_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(36),
      Q => outlier_value(36)
    );
\outlier_value_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(37),
      Q => outlier_value(37)
    );
\outlier_value_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(38),
      Q => outlier_value(38)
    );
\outlier_value_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(39),
      Q => outlier_value(39)
    );
\outlier_value_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(3),
      Q => outlier_value(3)
    );
\outlier_value_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(40),
      Q => outlier_value(40)
    );
\outlier_value_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(41),
      Q => outlier_value(41)
    );
\outlier_value_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(42),
      Q => outlier_value(42)
    );
\outlier_value_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(43),
      Q => outlier_value(43)
    );
\outlier_value_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(44),
      Q => outlier_value(44)
    );
\outlier_value_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(45),
      Q => outlier_value(45)
    );
\outlier_value_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(46),
      Q => outlier_value(46)
    );
\outlier_value_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(47),
      Q => outlier_value(47)
    );
\outlier_value_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(48),
      Q => outlier_value(48)
    );
\outlier_value_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(49),
      Q => outlier_value(49)
    );
\outlier_value_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(4),
      Q => outlier_value(4)
    );
\outlier_value_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(50),
      Q => outlier_value(50)
    );
\outlier_value_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(51),
      Q => outlier_value(51)
    );
\outlier_value_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(52),
      Q => outlier_value(52)
    );
\outlier_value_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(53),
      Q => outlier_value(53)
    );
\outlier_value_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(54),
      Q => outlier_value(54)
    );
\outlier_value_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(55),
      Q => outlier_value(55)
    );
\outlier_value_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(56),
      Q => outlier_value(56)
    );
\outlier_value_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(57),
      Q => outlier_value(57)
    );
\outlier_value_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(58),
      Q => outlier_value(58)
    );
\outlier_value_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(59),
      Q => outlier_value(59)
    );
\outlier_value_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(5),
      Q => outlier_value(5)
    );
\outlier_value_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(60),
      Q => outlier_value(60)
    );
\outlier_value_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(61),
      Q => outlier_value(61)
    );
\outlier_value_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(62),
      Q => outlier_value(62)
    );
\outlier_value_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(63),
      Q => outlier_value(63)
    );
\outlier_value_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(6),
      Q => outlier_value(6)
    );
\outlier_value_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(7),
      Q => outlier_value(7)
    );
\outlier_value_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(8),
      Q => outlier_value(8)
    );
\outlier_value_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => bp_inst_n_7,
      CLR => \byte_out_reg[0]\,
      D => \outlier_value_reg[63]_0\(9),
      Q => outlier_value(9)
    );
\sample_idx[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_idx_reg(0),
      O => outlier_idx0(0)
    );
\sample_idx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_15\,
      Q => sample_idx_reg(0)
    );
\sample_idx_reg[0]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \sample_idx_reg[0]_i_1_n_0\,
      CO(6) => \sample_idx_reg[0]_i_1_n_1\,
      CO(5) => \sample_idx_reg[0]_i_1_n_2\,
      CO(4) => \sample_idx_reg[0]_i_1_n_3\,
      CO(3) => \sample_idx_reg[0]_i_1_n_4\,
      CO(2) => \sample_idx_reg[0]_i_1_n_5\,
      CO(1) => \sample_idx_reg[0]_i_1_n_6\,
      CO(0) => \sample_idx_reg[0]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \sample_idx_reg[0]_i_1_n_8\,
      O(6) => \sample_idx_reg[0]_i_1_n_9\,
      O(5) => \sample_idx_reg[0]_i_1_n_10\,
      O(4) => \sample_idx_reg[0]_i_1_n_11\,
      O(3) => \sample_idx_reg[0]_i_1_n_12\,
      O(2) => \sample_idx_reg[0]_i_1_n_13\,
      O(1) => \sample_idx_reg[0]_i_1_n_14\,
      O(0) => \sample_idx_reg[0]_i_1_n_15\,
      S(7 downto 1) => sample_idx_reg(7 downto 1),
      S(0) => outlier_idx0(0)
    );
\sample_idx_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_13\,
      Q => sample_idx_reg(10)
    );
\sample_idx_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_12\,
      Q => sample_idx_reg(11)
    );
\sample_idx_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_11\,
      Q => sample_idx_reg(12)
    );
\sample_idx_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_10\,
      Q => sample_idx_reg(13)
    );
\sample_idx_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_9\,
      Q => sample_idx_reg(14)
    );
\sample_idx_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_8\,
      Q => sample_idx_reg(15)
    );
\sample_idx_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_15\,
      Q => sample_idx_reg(16)
    );
\sample_idx_reg[16]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_idx_reg[8]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \sample_idx_reg[16]_i_1_n_0\,
      CO(6) => \sample_idx_reg[16]_i_1_n_1\,
      CO(5) => \sample_idx_reg[16]_i_1_n_2\,
      CO(4) => \sample_idx_reg[16]_i_1_n_3\,
      CO(3) => \sample_idx_reg[16]_i_1_n_4\,
      CO(2) => \sample_idx_reg[16]_i_1_n_5\,
      CO(1) => \sample_idx_reg[16]_i_1_n_6\,
      CO(0) => \sample_idx_reg[16]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \sample_idx_reg[16]_i_1_n_8\,
      O(6) => \sample_idx_reg[16]_i_1_n_9\,
      O(5) => \sample_idx_reg[16]_i_1_n_10\,
      O(4) => \sample_idx_reg[16]_i_1_n_11\,
      O(3) => \sample_idx_reg[16]_i_1_n_12\,
      O(2) => \sample_idx_reg[16]_i_1_n_13\,
      O(1) => \sample_idx_reg[16]_i_1_n_14\,
      O(0) => \sample_idx_reg[16]_i_1_n_15\,
      S(7 downto 0) => sample_idx_reg(23 downto 16)
    );
\sample_idx_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_14\,
      Q => sample_idx_reg(17)
    );
\sample_idx_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_13\,
      Q => sample_idx_reg(18)
    );
\sample_idx_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_12\,
      Q => sample_idx_reg(19)
    );
\sample_idx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_14\,
      Q => sample_idx_reg(1)
    );
\sample_idx_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_11\,
      Q => sample_idx_reg(20)
    );
\sample_idx_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_10\,
      Q => sample_idx_reg(21)
    );
\sample_idx_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_9\,
      Q => sample_idx_reg(22)
    );
\sample_idx_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[16]_i_1_n_8\,
      Q => sample_idx_reg(23)
    );
\sample_idx_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_15\,
      Q => sample_idx_reg(24)
    );
\sample_idx_reg[24]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_idx_reg[16]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_sample_idx_reg[24]_i_1_CO_UNCONNECTED\(7),
      CO(6) => \sample_idx_reg[24]_i_1_n_1\,
      CO(5) => \sample_idx_reg[24]_i_1_n_2\,
      CO(4) => \sample_idx_reg[24]_i_1_n_3\,
      CO(3) => \sample_idx_reg[24]_i_1_n_4\,
      CO(2) => \sample_idx_reg[24]_i_1_n_5\,
      CO(1) => \sample_idx_reg[24]_i_1_n_6\,
      CO(0) => \sample_idx_reg[24]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \sample_idx_reg[24]_i_1_n_8\,
      O(6) => \sample_idx_reg[24]_i_1_n_9\,
      O(5) => \sample_idx_reg[24]_i_1_n_10\,
      O(4) => \sample_idx_reg[24]_i_1_n_11\,
      O(3) => \sample_idx_reg[24]_i_1_n_12\,
      O(2) => \sample_idx_reg[24]_i_1_n_13\,
      O(1) => \sample_idx_reg[24]_i_1_n_14\,
      O(0) => \sample_idx_reg[24]_i_1_n_15\,
      S(7 downto 0) => sample_idx_reg(31 downto 24)
    );
\sample_idx_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_14\,
      Q => sample_idx_reg(25)
    );
\sample_idx_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_13\,
      Q => sample_idx_reg(26)
    );
\sample_idx_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_12\,
      Q => sample_idx_reg(27)
    );
\sample_idx_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_11\,
      Q => sample_idx_reg(28)
    );
\sample_idx_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_10\,
      Q => sample_idx_reg(29)
    );
\sample_idx_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_13\,
      Q => sample_idx_reg(2)
    );
\sample_idx_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_9\,
      Q => sample_idx_reg(30)
    );
\sample_idx_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[24]_i_1_n_8\,
      Q => sample_idx_reg(31)
    );
\sample_idx_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_12\,
      Q => sample_idx_reg(3)
    );
\sample_idx_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_11\,
      Q => sample_idx_reg(4)
    );
\sample_idx_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_10\,
      Q => sample_idx_reg(5)
    );
\sample_idx_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_9\,
      Q => sample_idx_reg(6)
    );
\sample_idx_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[0]_i_1_n_8\,
      Q => sample_idx_reg(7)
    );
\sample_idx_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_15\,
      Q => sample_idx_reg(8)
    );
\sample_idx_reg[8]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_idx_reg[0]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \sample_idx_reg[8]_i_1_n_0\,
      CO(6) => \sample_idx_reg[8]_i_1_n_1\,
      CO(5) => \sample_idx_reg[8]_i_1_n_2\,
      CO(4) => \sample_idx_reg[8]_i_1_n_3\,
      CO(3) => \sample_idx_reg[8]_i_1_n_4\,
      CO(2) => \sample_idx_reg[8]_i_1_n_5\,
      CO(1) => \sample_idx_reg[8]_i_1_n_6\,
      CO(0) => \sample_idx_reg[8]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \sample_idx_reg[8]_i_1_n_8\,
      O(6) => \sample_idx_reg[8]_i_1_n_9\,
      O(5) => \sample_idx_reg[8]_i_1_n_10\,
      O(4) => \sample_idx_reg[8]_i_1_n_11\,
      O(3) => \sample_idx_reg[8]_i_1_n_12\,
      O(2) => \sample_idx_reg[8]_i_1_n_13\,
      O(1) => \sample_idx_reg[8]_i_1_n_14\,
      O(0) => \sample_idx_reg[8]_i_1_n_15\,
      S(7 downto 0) => sample_idx_reg(15 downto 8)
    );
\sample_idx_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => lut_valid_r0,
      CLR => \byte_out_reg[0]\,
      D => \sample_idx_reg[8]_i_1_n_14\,
      Q => sample_idx_reg(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0_sz_encoder_top is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_tkeep : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    m_axis_byte_tdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_byte_tkeep : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_byte_tvalid : out STD_LOGIC;
    m_axis_byte_tlast : out STD_LOGIC;
    m_axis_byte_tready : in STD_LOGIC;
    m_axis_outlier_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_outlier_tkeep : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_outlier_tvalid : out STD_LOGIC;
    m_axis_outlier_tlast : out STD_LOGIC;
    m_axis_outlier_tready : in STD_LOGIC;
    flush : in STD_LOGIC;
    flush_done : out STD_LOGIC;
    padding_bits : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute CODE_BITS : integer;
  attribute CODE_BITS of sz_design_sz_encoder_0_0_sz_encoder_top : entity is 11;
  attribute FRAC_BITS : integer;
  attribute FRAC_BITS of sz_design_sz_encoder_0_0_sz_encoder_top : entity is 55;
  attribute K : integer;
  attribute K of sz_design_sz_encoder_0_0_sz_encoder_top : entity is 6;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of sz_design_sz_encoder_0_0_sz_encoder_top : entity is "sz_encoder_top";
  attribute RADIUS : integer;
  attribute RADIUS of sz_design_sz_encoder_0_0_sz_encoder_top : entity is 512;
  attribute WIDTH : integer;
  attribute WIDTH of sz_design_sz_encoder_0_0_sz_encoder_top : entity is 64;
end sz_design_sz_encoder_0_0_sz_encoder_top;

architecture STRUCTURE of sz_design_sz_encoder_0_0_sz_encoder_top is
  signal \<const0>\ : STD_LOGIC;
  signal code_valid_r0 : STD_LOGIC;
  signal diff_valid_r : STD_LOGIC;
  signal flush_done_d1 : STD_LOGIC;
  signal huffman_code_in : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal input_accept : STD_LOGIC;
  signal lorenzo_data_out : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal lorenzo_diff : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal lorenzo_pred : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal lut_valid_r : STD_LOGIC;
  signal \^m_axis_byte_tlast\ : STD_LOGIC;
  signal \^m_axis_outlier_tdata\ : STD_LOGIC_VECTOR ( 95 downto 0 );
  signal outlier_valid01_out : STD_LOGIC;
  signal quant_code_valid : STD_LOGIC;
  signal quant_diff_feedback : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal quant_diff_valid : STD_LOGIC;
  signal u_huffman_n_4 : STD_LOGIC;
  signal u_huffman_n_5 : STD_LOGIC;
  signal u_lorenzo_n_0 : STD_LOGIC;
  signal u_lorenzo_n_3 : STD_LOGIC;
  signal u_lorenzo_n_4 : STD_LOGIC;
  signal u_lorenzo_n_5 : STD_LOGIC;
  signal u_quantize_n_10 : STD_LOGIC;
  signal u_quantize_n_11 : STD_LOGIC;
  signal u_quantize_n_12 : STD_LOGIC;
  signal u_quantize_n_13 : STD_LOGIC;
  signal u_quantize_n_14 : STD_LOGIC;
  signal u_quantize_n_15 : STD_LOGIC;
  signal u_quantize_n_16 : STD_LOGIC;
  signal u_quantize_n_17 : STD_LOGIC;
  signal u_quantize_n_18 : STD_LOGIC;
  signal u_quantize_n_19 : STD_LOGIC;
  signal u_quantize_n_20 : STD_LOGIC;
  signal u_quantize_n_21 : STD_LOGIC;
  signal u_quantize_n_22 : STD_LOGIC;
  signal u_quantize_n_23 : STD_LOGIC;
  signal u_quantize_n_24 : STD_LOGIC;
  signal u_quantize_n_25 : STD_LOGIC;
  signal u_quantize_n_26 : STD_LOGIC;
  signal u_quantize_n_27 : STD_LOGIC;
  signal u_quantize_n_28 : STD_LOGIC;
  signal u_quantize_n_29 : STD_LOGIC;
  signal u_quantize_n_30 : STD_LOGIC;
  signal u_quantize_n_31 : STD_LOGIC;
  signal u_quantize_n_32 : STD_LOGIC;
  signal u_quantize_n_33 : STD_LOGIC;
  signal u_quantize_n_34 : STD_LOGIC;
  signal u_quantize_n_35 : STD_LOGIC;
  signal u_quantize_n_36 : STD_LOGIC;
  signal u_quantize_n_37 : STD_LOGIC;
  signal u_quantize_n_38 : STD_LOGIC;
  signal u_quantize_n_39 : STD_LOGIC;
  signal u_quantize_n_4 : STD_LOGIC;
  signal u_quantize_n_40 : STD_LOGIC;
  signal u_quantize_n_41 : STD_LOGIC;
  signal u_quantize_n_42 : STD_LOGIC;
  signal u_quantize_n_43 : STD_LOGIC;
  signal u_quantize_n_44 : STD_LOGIC;
  signal u_quantize_n_45 : STD_LOGIC;
  signal u_quantize_n_46 : STD_LOGIC;
  signal u_quantize_n_47 : STD_LOGIC;
  signal u_quantize_n_48 : STD_LOGIC;
  signal u_quantize_n_49 : STD_LOGIC;
  signal u_quantize_n_5 : STD_LOGIC;
  signal u_quantize_n_50 : STD_LOGIC;
  signal u_quantize_n_51 : STD_LOGIC;
  signal u_quantize_n_52 : STD_LOGIC;
  signal u_quantize_n_53 : STD_LOGIC;
  signal u_quantize_n_54 : STD_LOGIC;
  signal u_quantize_n_55 : STD_LOGIC;
  signal u_quantize_n_56 : STD_LOGIC;
  signal u_quantize_n_57 : STD_LOGIC;
  signal u_quantize_n_58 : STD_LOGIC;
  signal u_quantize_n_59 : STD_LOGIC;
  signal u_quantize_n_6 : STD_LOGIC;
  signal u_quantize_n_60 : STD_LOGIC;
  signal u_quantize_n_61 : STD_LOGIC;
  signal u_quantize_n_62 : STD_LOGIC;
  signal u_quantize_n_63 : STD_LOGIC;
  signal u_quantize_n_64 : STD_LOGIC;
  signal u_quantize_n_65 : STD_LOGIC;
  signal u_quantize_n_66 : STD_LOGIC;
  signal u_quantize_n_67 : STD_LOGIC;
  signal u_quantize_n_7 : STD_LOGIC;
  signal u_quantize_n_8 : STD_LOGIC;
  signal u_quantize_n_9 : STD_LOGIC;
begin
  flush_done <= \^m_axis_byte_tlast\;
  m_axis_byte_tkeep(0) <= \<const0>\;
  m_axis_byte_tlast <= \^m_axis_byte_tlast\;
  m_axis_outlier_tdata(127) <= \<const0>\;
  m_axis_outlier_tdata(126) <= \<const0>\;
  m_axis_outlier_tdata(125) <= \<const0>\;
  m_axis_outlier_tdata(124) <= \<const0>\;
  m_axis_outlier_tdata(123) <= \<const0>\;
  m_axis_outlier_tdata(122) <= \<const0>\;
  m_axis_outlier_tdata(121) <= \<const0>\;
  m_axis_outlier_tdata(120) <= \<const0>\;
  m_axis_outlier_tdata(119) <= \<const0>\;
  m_axis_outlier_tdata(118) <= \<const0>\;
  m_axis_outlier_tdata(117) <= \<const0>\;
  m_axis_outlier_tdata(116) <= \<const0>\;
  m_axis_outlier_tdata(115) <= \<const0>\;
  m_axis_outlier_tdata(114) <= \<const0>\;
  m_axis_outlier_tdata(113) <= \<const0>\;
  m_axis_outlier_tdata(112) <= \<const0>\;
  m_axis_outlier_tdata(111) <= \<const0>\;
  m_axis_outlier_tdata(110) <= \<const0>\;
  m_axis_outlier_tdata(109) <= \<const0>\;
  m_axis_outlier_tdata(108) <= \<const0>\;
  m_axis_outlier_tdata(107) <= \<const0>\;
  m_axis_outlier_tdata(106) <= \<const0>\;
  m_axis_outlier_tdata(105) <= \<const0>\;
  m_axis_outlier_tdata(104) <= \<const0>\;
  m_axis_outlier_tdata(103) <= \<const0>\;
  m_axis_outlier_tdata(102) <= \<const0>\;
  m_axis_outlier_tdata(101) <= \<const0>\;
  m_axis_outlier_tdata(100) <= \<const0>\;
  m_axis_outlier_tdata(99) <= \<const0>\;
  m_axis_outlier_tdata(98) <= \<const0>\;
  m_axis_outlier_tdata(97) <= \<const0>\;
  m_axis_outlier_tdata(96) <= \<const0>\;
  m_axis_outlier_tdata(95 downto 0) <= \^m_axis_outlier_tdata\(95 downto 0);
  m_axis_outlier_tkeep(15) <= \<const0>\;
  m_axis_outlier_tkeep(14) <= \<const0>\;
  m_axis_outlier_tkeep(13) <= \<const0>\;
  m_axis_outlier_tkeep(12) <= \<const0>\;
  m_axis_outlier_tkeep(11) <= \<const0>\;
  m_axis_outlier_tkeep(10) <= \<const0>\;
  m_axis_outlier_tkeep(9) <= \<const0>\;
  m_axis_outlier_tkeep(8) <= \<const0>\;
  m_axis_outlier_tkeep(7) <= \<const0>\;
  m_axis_outlier_tkeep(6) <= \<const0>\;
  m_axis_outlier_tkeep(5) <= \<const0>\;
  m_axis_outlier_tkeep(4) <= \<const0>\;
  m_axis_outlier_tkeep(3) <= \<const0>\;
  m_axis_outlier_tkeep(2) <= \<const0>\;
  m_axis_outlier_tkeep(1) <= \<const0>\;
  m_axis_outlier_tkeep(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
flush_done_d1_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => u_lorenzo_n_0,
      D => \^m_axis_byte_tlast\,
      Q => flush_done_d1
    );
u_huffman: entity work.sz_design_sz_encoder_0_0_huffman_encoder
     port map (
      D(9 downto 0) => huffman_code_in(9 downto 0),
      \byte_out_reg[0]\ => u_lorenzo_n_0,
      byte_valid_reg => m_axis_byte_tvalid,
      clk => clk,
      flush => flush,
      flush_done_d1 => flush_done_d1,
      flush_done_reg => \^m_axis_byte_tlast\,
      lut_valid_r => lut_valid_r,
      lut_valid_r_reg_0 => u_huffman_n_5,
      m_axis_byte_tdata(7 downto 0) => m_axis_byte_tdata(7 downto 0),
      m_axis_byte_tready => m_axis_byte_tready,
      m_axis_outlier_tdata(95 downto 0) => \^m_axis_outlier_tdata\(95 downto 0),
      m_axis_outlier_tlast => m_axis_outlier_tlast,
      m_axis_outlier_tready => m_axis_outlier_tready,
      m_axis_outlier_tready_0 => u_huffman_n_4,
      m_axis_outlier_tvalid => m_axis_outlier_tvalid,
      outlier_valid01_out => outlier_valid01_out,
      \outlier_value_reg[63]_0\(63) => u_quantize_n_4,
      \outlier_value_reg[63]_0\(62) => u_quantize_n_5,
      \outlier_value_reg[63]_0\(61) => u_quantize_n_6,
      \outlier_value_reg[63]_0\(60) => u_quantize_n_7,
      \outlier_value_reg[63]_0\(59) => u_quantize_n_8,
      \outlier_value_reg[63]_0\(58) => u_quantize_n_9,
      \outlier_value_reg[63]_0\(57) => u_quantize_n_10,
      \outlier_value_reg[63]_0\(56) => u_quantize_n_11,
      \outlier_value_reg[63]_0\(55) => u_quantize_n_12,
      \outlier_value_reg[63]_0\(54) => u_quantize_n_13,
      \outlier_value_reg[63]_0\(53) => u_quantize_n_14,
      \outlier_value_reg[63]_0\(52) => u_quantize_n_15,
      \outlier_value_reg[63]_0\(51) => u_quantize_n_16,
      \outlier_value_reg[63]_0\(50) => u_quantize_n_17,
      \outlier_value_reg[63]_0\(49) => u_quantize_n_18,
      \outlier_value_reg[63]_0\(48) => u_quantize_n_19,
      \outlier_value_reg[63]_0\(47) => u_quantize_n_20,
      \outlier_value_reg[63]_0\(46) => u_quantize_n_21,
      \outlier_value_reg[63]_0\(45) => u_quantize_n_22,
      \outlier_value_reg[63]_0\(44) => u_quantize_n_23,
      \outlier_value_reg[63]_0\(43) => u_quantize_n_24,
      \outlier_value_reg[63]_0\(42) => u_quantize_n_25,
      \outlier_value_reg[63]_0\(41) => u_quantize_n_26,
      \outlier_value_reg[63]_0\(40) => u_quantize_n_27,
      \outlier_value_reg[63]_0\(39) => u_quantize_n_28,
      \outlier_value_reg[63]_0\(38) => u_quantize_n_29,
      \outlier_value_reg[63]_0\(37) => u_quantize_n_30,
      \outlier_value_reg[63]_0\(36) => u_quantize_n_31,
      \outlier_value_reg[63]_0\(35) => u_quantize_n_32,
      \outlier_value_reg[63]_0\(34) => u_quantize_n_33,
      \outlier_value_reg[63]_0\(33) => u_quantize_n_34,
      \outlier_value_reg[63]_0\(32) => u_quantize_n_35,
      \outlier_value_reg[63]_0\(31) => u_quantize_n_36,
      \outlier_value_reg[63]_0\(30) => u_quantize_n_37,
      \outlier_value_reg[63]_0\(29) => u_quantize_n_38,
      \outlier_value_reg[63]_0\(28) => u_quantize_n_39,
      \outlier_value_reg[63]_0\(27) => u_quantize_n_40,
      \outlier_value_reg[63]_0\(26) => u_quantize_n_41,
      \outlier_value_reg[63]_0\(25) => u_quantize_n_42,
      \outlier_value_reg[63]_0\(24) => u_quantize_n_43,
      \outlier_value_reg[63]_0\(23) => u_quantize_n_44,
      \outlier_value_reg[63]_0\(22) => u_quantize_n_45,
      \outlier_value_reg[63]_0\(21) => u_quantize_n_46,
      \outlier_value_reg[63]_0\(20) => u_quantize_n_47,
      \outlier_value_reg[63]_0\(19) => u_quantize_n_48,
      \outlier_value_reg[63]_0\(18) => u_quantize_n_49,
      \outlier_value_reg[63]_0\(17) => u_quantize_n_50,
      \outlier_value_reg[63]_0\(16) => u_quantize_n_51,
      \outlier_value_reg[63]_0\(15) => u_quantize_n_52,
      \outlier_value_reg[63]_0\(14) => u_quantize_n_53,
      \outlier_value_reg[63]_0\(13) => u_quantize_n_54,
      \outlier_value_reg[63]_0\(12) => u_quantize_n_55,
      \outlier_value_reg[63]_0\(11) => u_quantize_n_56,
      \outlier_value_reg[63]_0\(10) => u_quantize_n_57,
      \outlier_value_reg[63]_0\(9) => u_quantize_n_58,
      \outlier_value_reg[63]_0\(8) => u_quantize_n_59,
      \outlier_value_reg[63]_0\(7) => u_quantize_n_60,
      \outlier_value_reg[63]_0\(6) => u_quantize_n_61,
      \outlier_value_reg[63]_0\(5) => u_quantize_n_62,
      \outlier_value_reg[63]_0\(4) => u_quantize_n_63,
      \outlier_value_reg[63]_0\(3) => u_quantize_n_64,
      \outlier_value_reg[63]_0\(2) => u_quantize_n_65,
      \outlier_value_reg[63]_0\(1) => u_quantize_n_66,
      \outlier_value_reg[63]_0\(0) => u_quantize_n_67,
      padding_bits(3 downto 0) => padding_bits(3 downto 0),
      quant_code_valid => quant_code_valid
    );
u_lorenzo: entity work.sz_design_sz_encoder_0_0_lorenzo_1d
     port map (
      D(63 downto 0) => quant_diff_feedback(63 downto 0),
      E(0) => input_accept,
      Q(63 downto 0) => lorenzo_diff(63 downto 0),
      clk => clk,
      \data_out_r_reg[63]_0\(63 downto 0) => lorenzo_data_out(63 downto 0),
      diff_valid_r => diff_valid_r,
      diff_valid_r_reg => u_huffman_n_5,
      o_valid_r_reg_0 => u_lorenzo_n_5,
      \pred_r_reg[63]_0\(63 downto 0) => lorenzo_pred(63 downto 0),
      quant_code_valid => quant_code_valid,
      quant_diff_valid => quant_diff_valid,
      quant_valid_r_reg(0) => code_valid_r0,
      \recon_buf_count_reg[1]_0\ => u_lorenzo_n_4,
      \recon_buf_count_reg[2]_0\ => u_lorenzo_n_3,
      rst_n => rst_n,
      rst_n_0 => u_lorenzo_n_0,
      s_axis_tdata(64 downto 0) => s_axis_tdata(64 downto 0),
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid
    );
u_quantize: entity work.sz_design_sz_encoder_0_0_sz_quantize
     port map (
      D(63 downto 0) => quant_diff_feedback(63 downto 0),
      E(0) => code_valid_r0,
      SR(0) => u_lorenzo_n_0,
      clk => clk,
      \code_bullet_r_reg[9]_0\ => u_lorenzo_n_3,
      code_valid_r_reg_0 => u_huffman_n_4,
      \data_out_r_reg[63]_0\(63) => u_quantize_n_4,
      \data_out_r_reg[63]_0\(62) => u_quantize_n_5,
      \data_out_r_reg[63]_0\(61) => u_quantize_n_6,
      \data_out_r_reg[63]_0\(60) => u_quantize_n_7,
      \data_out_r_reg[63]_0\(59) => u_quantize_n_8,
      \data_out_r_reg[63]_0\(58) => u_quantize_n_9,
      \data_out_r_reg[63]_0\(57) => u_quantize_n_10,
      \data_out_r_reg[63]_0\(56) => u_quantize_n_11,
      \data_out_r_reg[63]_0\(55) => u_quantize_n_12,
      \data_out_r_reg[63]_0\(54) => u_quantize_n_13,
      \data_out_r_reg[63]_0\(53) => u_quantize_n_14,
      \data_out_r_reg[63]_0\(52) => u_quantize_n_15,
      \data_out_r_reg[63]_0\(51) => u_quantize_n_16,
      \data_out_r_reg[63]_0\(50) => u_quantize_n_17,
      \data_out_r_reg[63]_0\(49) => u_quantize_n_18,
      \data_out_r_reg[63]_0\(48) => u_quantize_n_19,
      \data_out_r_reg[63]_0\(47) => u_quantize_n_20,
      \data_out_r_reg[63]_0\(46) => u_quantize_n_21,
      \data_out_r_reg[63]_0\(45) => u_quantize_n_22,
      \data_out_r_reg[63]_0\(44) => u_quantize_n_23,
      \data_out_r_reg[63]_0\(43) => u_quantize_n_24,
      \data_out_r_reg[63]_0\(42) => u_quantize_n_25,
      \data_out_r_reg[63]_0\(41) => u_quantize_n_26,
      \data_out_r_reg[63]_0\(40) => u_quantize_n_27,
      \data_out_r_reg[63]_0\(39) => u_quantize_n_28,
      \data_out_r_reg[63]_0\(38) => u_quantize_n_29,
      \data_out_r_reg[63]_0\(37) => u_quantize_n_30,
      \data_out_r_reg[63]_0\(36) => u_quantize_n_31,
      \data_out_r_reg[63]_0\(35) => u_quantize_n_32,
      \data_out_r_reg[63]_0\(34) => u_quantize_n_33,
      \data_out_r_reg[63]_0\(33) => u_quantize_n_34,
      \data_out_r_reg[63]_0\(32) => u_quantize_n_35,
      \data_out_r_reg[63]_0\(31) => u_quantize_n_36,
      \data_out_r_reg[63]_0\(30) => u_quantize_n_37,
      \data_out_r_reg[63]_0\(29) => u_quantize_n_38,
      \data_out_r_reg[63]_0\(28) => u_quantize_n_39,
      \data_out_r_reg[63]_0\(27) => u_quantize_n_40,
      \data_out_r_reg[63]_0\(26) => u_quantize_n_41,
      \data_out_r_reg[63]_0\(25) => u_quantize_n_42,
      \data_out_r_reg[63]_0\(24) => u_quantize_n_43,
      \data_out_r_reg[63]_0\(23) => u_quantize_n_44,
      \data_out_r_reg[63]_0\(22) => u_quantize_n_45,
      \data_out_r_reg[63]_0\(21) => u_quantize_n_46,
      \data_out_r_reg[63]_0\(20) => u_quantize_n_47,
      \data_out_r_reg[63]_0\(19) => u_quantize_n_48,
      \data_out_r_reg[63]_0\(18) => u_quantize_n_49,
      \data_out_r_reg[63]_0\(17) => u_quantize_n_50,
      \data_out_r_reg[63]_0\(16) => u_quantize_n_51,
      \data_out_r_reg[63]_0\(15) => u_quantize_n_52,
      \data_out_r_reg[63]_0\(14) => u_quantize_n_53,
      \data_out_r_reg[63]_0\(13) => u_quantize_n_54,
      \data_out_r_reg[63]_0\(12) => u_quantize_n_55,
      \data_out_r_reg[63]_0\(11) => u_quantize_n_56,
      \data_out_r_reg[63]_0\(10) => u_quantize_n_57,
      \data_out_r_reg[63]_0\(9) => u_quantize_n_58,
      \data_out_r_reg[63]_0\(8) => u_quantize_n_59,
      \data_out_r_reg[63]_0\(7) => u_quantize_n_60,
      \data_out_r_reg[63]_0\(6) => u_quantize_n_61,
      \data_out_r_reg[63]_0\(5) => u_quantize_n_62,
      \data_out_r_reg[63]_0\(4) => u_quantize_n_63,
      \data_out_r_reg[63]_0\(3) => u_quantize_n_64,
      \data_out_r_reg[63]_0\(2) => u_quantize_n_65,
      \data_out_r_reg[63]_0\(1) => u_quantize_n_66,
      \data_out_r_reg[63]_0\(0) => u_quantize_n_67,
      \data_r_reg[63]_0\(63 downto 0) => lorenzo_data_out(63 downto 0),
      \diff_r_reg[63]_0\(0) => input_accept,
      \diff_r_reg[63]_1\(63 downto 0) => lorenzo_diff(63 downto 0),
      diff_valid_r => diff_valid_r,
      diff_valid_r_reg_0 => u_lorenzo_n_5,
      is_quantizable_r_reg_0(9 downto 0) => huffman_code_in(9 downto 0),
      lut_valid_r => lut_valid_r,
      outlier_valid01_out => outlier_valid01_out,
      \pred_r_reg[63]_0\(63 downto 0) => lorenzo_pred(63 downto 0),
      quant_code_valid => quant_code_valid,
      quant_diff_valid => quant_diff_valid,
      quant_valid_r_reg_0 => u_lorenzo_n_4
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity sz_design_sz_encoder_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axis_tkeep : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    m_axis_byte_tdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_byte_tkeep : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_byte_tvalid : out STD_LOGIC;
    m_axis_byte_tlast : out STD_LOGIC;
    m_axis_byte_tready : in STD_LOGIC;
    m_axis_outlier_tdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axis_outlier_tkeep : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_outlier_tvalid : out STD_LOGIC;
    m_axis_outlier_tlast : out STD_LOGIC;
    m_axis_outlier_tready : in STD_LOGIC;
    flush : in STD_LOGIC;
    flush_done : out STD_LOGIC;
    padding_bits : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of sz_design_sz_encoder_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of sz_design_sz_encoder_0_0 : entity is "sz_design_sz_encoder_0_0,sz_encoder_top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of sz_design_sz_encoder_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of sz_design_sz_encoder_0_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of sz_design_sz_encoder_0_0 : entity is "sz_encoder_top,Vivado 2024.2";
end sz_design_sz_encoder_0_0;

architecture STRUCTURE of sz_design_sz_encoder_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^m_axis_outlier_tdata\ : STD_LOGIC_VECTOR ( 95 downto 0 );
  signal NLW_inst_m_axis_byte_tkeep_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_inst_m_axis_outlier_tdata_UNCONNECTED : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal NLW_inst_m_axis_outlier_tkeep_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute CODE_BITS : integer;
  attribute CODE_BITS of inst : label is 11;
  attribute FRAC_BITS : integer;
  attribute FRAC_BITS of inst : label is 55;
  attribute K : integer;
  attribute K of inst : label is 6;
  attribute RADIUS : integer;
  attribute RADIUS of inst : label is 512;
  attribute WIDTH : integer;
  attribute WIDTH of inst : label is 64;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis_byte:m_axis_outlier:s_axis, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_byte_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TLAST";
  attribute X_INTERFACE_INFO of m_axis_byte_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TREADY";
  attribute X_INTERFACE_INFO of m_axis_byte_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TVALID";
  attribute X_INTERFACE_INFO of m_axis_outlier_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TLAST";
  attribute X_INTERFACE_INFO of m_axis_outlier_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TREADY";
  attribute X_INTERFACE_INFO of m_axis_outlier_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TVALID";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_MODE of rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of m_axis_byte_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TDATA";
  attribute X_INTERFACE_MODE of m_axis_byte_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_byte_tdata : signal is "XIL_INTERFACENAME m_axis_byte, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_byte_tkeep : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TKEEP";
  attribute X_INTERFACE_INFO of m_axis_outlier_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TDATA";
  attribute X_INTERFACE_MODE of m_axis_outlier_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_outlier_tdata : signal is "XIL_INTERFACENAME m_axis_outlier, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_outlier_tkeep : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TKEEP";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
  attribute X_INTERFACE_MODE of s_axis_tdata : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axis_tdata : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tkeep : signal is "xilinx.com:interface:axis:1.0 s_axis TKEEP";
begin
  m_axis_byte_tkeep(0) <= \<const1>\;
  m_axis_outlier_tdata(127) <= \<const0>\;
  m_axis_outlier_tdata(126) <= \<const0>\;
  m_axis_outlier_tdata(125) <= \<const0>\;
  m_axis_outlier_tdata(124) <= \<const0>\;
  m_axis_outlier_tdata(123) <= \<const0>\;
  m_axis_outlier_tdata(122) <= \<const0>\;
  m_axis_outlier_tdata(121) <= \<const0>\;
  m_axis_outlier_tdata(120) <= \<const0>\;
  m_axis_outlier_tdata(119) <= \<const0>\;
  m_axis_outlier_tdata(118) <= \<const0>\;
  m_axis_outlier_tdata(117) <= \<const0>\;
  m_axis_outlier_tdata(116) <= \<const0>\;
  m_axis_outlier_tdata(115) <= \<const0>\;
  m_axis_outlier_tdata(114) <= \<const0>\;
  m_axis_outlier_tdata(113) <= \<const0>\;
  m_axis_outlier_tdata(112) <= \<const0>\;
  m_axis_outlier_tdata(111) <= \<const0>\;
  m_axis_outlier_tdata(110) <= \<const0>\;
  m_axis_outlier_tdata(109) <= \<const0>\;
  m_axis_outlier_tdata(108) <= \<const0>\;
  m_axis_outlier_tdata(107) <= \<const0>\;
  m_axis_outlier_tdata(106) <= \<const0>\;
  m_axis_outlier_tdata(105) <= \<const0>\;
  m_axis_outlier_tdata(104) <= \<const0>\;
  m_axis_outlier_tdata(103) <= \<const0>\;
  m_axis_outlier_tdata(102) <= \<const0>\;
  m_axis_outlier_tdata(101) <= \<const0>\;
  m_axis_outlier_tdata(100) <= \<const0>\;
  m_axis_outlier_tdata(99) <= \<const0>\;
  m_axis_outlier_tdata(98) <= \<const0>\;
  m_axis_outlier_tdata(97) <= \<const0>\;
  m_axis_outlier_tdata(96) <= \<const0>\;
  m_axis_outlier_tdata(95 downto 0) <= \^m_axis_outlier_tdata\(95 downto 0);
  m_axis_outlier_tkeep(15) <= \<const1>\;
  m_axis_outlier_tkeep(14) <= \<const1>\;
  m_axis_outlier_tkeep(13) <= \<const1>\;
  m_axis_outlier_tkeep(12) <= \<const1>\;
  m_axis_outlier_tkeep(11) <= \<const1>\;
  m_axis_outlier_tkeep(10) <= \<const1>\;
  m_axis_outlier_tkeep(9) <= \<const1>\;
  m_axis_outlier_tkeep(8) <= \<const1>\;
  m_axis_outlier_tkeep(7) <= \<const1>\;
  m_axis_outlier_tkeep(6) <= \<const1>\;
  m_axis_outlier_tkeep(5) <= \<const1>\;
  m_axis_outlier_tkeep(4) <= \<const1>\;
  m_axis_outlier_tkeep(3) <= \<const1>\;
  m_axis_outlier_tkeep(2) <= \<const1>\;
  m_axis_outlier_tkeep(1) <= \<const1>\;
  m_axis_outlier_tkeep(0) <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.sz_design_sz_encoder_0_0_sz_encoder_top
     port map (
      clk => clk,
      flush => flush,
      flush_done => flush_done,
      m_axis_byte_tdata(7 downto 0) => m_axis_byte_tdata(7 downto 0),
      m_axis_byte_tkeep(0) => NLW_inst_m_axis_byte_tkeep_UNCONNECTED(0),
      m_axis_byte_tlast => m_axis_byte_tlast,
      m_axis_byte_tready => m_axis_byte_tready,
      m_axis_byte_tvalid => m_axis_byte_tvalid,
      m_axis_outlier_tdata(127 downto 96) => NLW_inst_m_axis_outlier_tdata_UNCONNECTED(127 downto 96),
      m_axis_outlier_tdata(95 downto 0) => \^m_axis_outlier_tdata\(95 downto 0),
      m_axis_outlier_tkeep(15 downto 0) => NLW_inst_m_axis_outlier_tkeep_UNCONNECTED(15 downto 0),
      m_axis_outlier_tlast => m_axis_outlier_tlast,
      m_axis_outlier_tready => m_axis_outlier_tready,
      m_axis_outlier_tvalid => m_axis_outlier_tvalid,
      padding_bits(3 downto 0) => padding_bits(3 downto 0),
      rst_n => rst_n,
      s_axis_tdata(127 downto 65) => B"000000000000000000000000000000000000000000000000000000000000000",
      s_axis_tdata(64 downto 0) => s_axis_tdata(64 downto 0),
      s_axis_tkeep(15 downto 0) => B"0000000000000000",
      s_axis_tlast => '0',
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid
    );
end STRUCTURE;
