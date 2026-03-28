-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Mon Mar 23 16:31:28 2026
-- Host        : RP-LT05 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ sz_design_sz_encoder_0_0_stub.vhdl
-- Design      : sz_design_sz_encoder_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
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

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "sz_design_sz_encoder_0_0,sz_encoder_top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "package_project";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst_n,s_axis_tdata[127:0],s_axis_tkeep[15:0],s_axis_tlast,s_axis_tvalid,s_axis_tready,m_axis_byte_tdata[7:0],m_axis_byte_tkeep[0:0],m_axis_byte_tvalid,m_axis_byte_tlast,m_axis_byte_tready,m_axis_outlier_tdata[127:0],m_axis_outlier_tkeep[15:0],m_axis_outlier_tvalid,m_axis_outlier_tlast,m_axis_outlier_tready,flush,flush_done,padding_bits[3:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis_byte:m_axis_outlier:s_axis, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_MODE of rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
  attribute X_INTERFACE_MODE of s_axis_tdata : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axis_tdata : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tkeep : signal is "xilinx.com:interface:axis:1.0 s_axis TKEEP";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_INFO of m_axis_byte_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TDATA";
  attribute X_INTERFACE_MODE of m_axis_byte_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_byte_tdata : signal is "XIL_INTERFACENAME m_axis_byte, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_byte_tkeep : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TKEEP";
  attribute X_INTERFACE_INFO of m_axis_byte_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TVALID";
  attribute X_INTERFACE_INFO of m_axis_byte_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TLAST";
  attribute X_INTERFACE_INFO of m_axis_byte_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_byte TREADY";
  attribute X_INTERFACE_INFO of m_axis_outlier_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TDATA";
  attribute X_INTERFACE_MODE of m_axis_outlier_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_outlier_tdata : signal is "XIL_INTERFACENAME m_axis_outlier, TDATA_NUM_BYTES 16, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN sz_design_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_outlier_tkeep : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TKEEP";
  attribute X_INTERFACE_INFO of m_axis_outlier_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TVALID";
  attribute X_INTERFACE_INFO of m_axis_outlier_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TLAST";
  attribute X_INTERFACE_INFO of m_axis_outlier_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_outlier TREADY";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "sz_encoder_top,Vivado 2024.2";
begin
end;
