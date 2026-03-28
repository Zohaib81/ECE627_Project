//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Mon Mar 23 19:05:23 2026
//Host        : RP-LT05 running 64-bit major release  (build 9200)
//Command     : generate_target sz_design.bd
//Design      : sz_design
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "sz_design,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=sz_design,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=10,numReposBlks=10,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=7,da_zynq_ultra_ps_e_cnt=5,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "sz_design.hwdef" *) 
module sz_design
   ();

  wire [31:0]axi_dma_byte_M_AXI_S2MM_AWADDR;
  wire [1:0]axi_dma_byte_M_AXI_S2MM_AWBURST;
  wire [3:0]axi_dma_byte_M_AXI_S2MM_AWCACHE;
  wire [7:0]axi_dma_byte_M_AXI_S2MM_AWLEN;
  wire [2:0]axi_dma_byte_M_AXI_S2MM_AWPROT;
  wire axi_dma_byte_M_AXI_S2MM_AWREADY;
  wire [2:0]axi_dma_byte_M_AXI_S2MM_AWSIZE;
  wire axi_dma_byte_M_AXI_S2MM_AWVALID;
  wire axi_dma_byte_M_AXI_S2MM_BREADY;
  wire [1:0]axi_dma_byte_M_AXI_S2MM_BRESP;
  wire axi_dma_byte_M_AXI_S2MM_BVALID;
  wire [31:0]axi_dma_byte_M_AXI_S2MM_WDATA;
  wire axi_dma_byte_M_AXI_S2MM_WLAST;
  wire axi_dma_byte_M_AXI_S2MM_WREADY;
  wire [3:0]axi_dma_byte_M_AXI_S2MM_WSTRB;
  wire axi_dma_byte_M_AXI_S2MM_WVALID;
  wire [127:0]axi_dma_input_M_AXIS_MM2S_TDATA;
  wire [15:0]axi_dma_input_M_AXIS_MM2S_TKEEP;
  wire axi_dma_input_M_AXIS_MM2S_TLAST;
  wire axi_dma_input_M_AXIS_MM2S_TREADY;
  wire axi_dma_input_M_AXIS_MM2S_TVALID;
  wire [31:0]axi_dma_input_M_AXI_MM2S_ARADDR;
  wire [1:0]axi_dma_input_M_AXI_MM2S_ARBURST;
  wire [3:0]axi_dma_input_M_AXI_MM2S_ARCACHE;
  wire [7:0]axi_dma_input_M_AXI_MM2S_ARLEN;
  wire [2:0]axi_dma_input_M_AXI_MM2S_ARPROT;
  wire axi_dma_input_M_AXI_MM2S_ARREADY;
  wire [2:0]axi_dma_input_M_AXI_MM2S_ARSIZE;
  wire axi_dma_input_M_AXI_MM2S_ARVALID;
  wire [127:0]axi_dma_input_M_AXI_MM2S_RDATA;
  wire axi_dma_input_M_AXI_MM2S_RLAST;
  wire axi_dma_input_M_AXI_MM2S_RREADY;
  wire [1:0]axi_dma_input_M_AXI_MM2S_RRESP;
  wire axi_dma_input_M_AXI_MM2S_RVALID;
  wire [31:0]axi_dma_outlier_M_AXI_S2MM_AWADDR;
  wire [1:0]axi_dma_outlier_M_AXI_S2MM_AWBURST;
  wire [3:0]axi_dma_outlier_M_AXI_S2MM_AWCACHE;
  wire [7:0]axi_dma_outlier_M_AXI_S2MM_AWLEN;
  wire [2:0]axi_dma_outlier_M_AXI_S2MM_AWPROT;
  wire axi_dma_outlier_M_AXI_S2MM_AWREADY;
  wire [2:0]axi_dma_outlier_M_AXI_S2MM_AWSIZE;
  wire axi_dma_outlier_M_AXI_S2MM_AWVALID;
  wire axi_dma_outlier_M_AXI_S2MM_BREADY;
  wire [1:0]axi_dma_outlier_M_AXI_S2MM_BRESP;
  wire axi_dma_outlier_M_AXI_S2MM_BVALID;
  wire [127:0]axi_dma_outlier_M_AXI_S2MM_WDATA;
  wire axi_dma_outlier_M_AXI_S2MM_WLAST;
  wire axi_dma_outlier_M_AXI_S2MM_WREADY;
  wire [15:0]axi_dma_outlier_M_AXI_S2MM_WSTRB;
  wire axi_dma_outlier_M_AXI_S2MM_WVALID;
  wire [0:0]axi_gpio_flush_gpio_io_o;
  wire [48:0]axi_smc_hp1_M00_AXI_AWADDR;
  wire [1:0]axi_smc_hp1_M00_AXI_AWBURST;
  wire [3:0]axi_smc_hp1_M00_AXI_AWCACHE;
  wire [7:0]axi_smc_hp1_M00_AXI_AWLEN;
  wire [0:0]axi_smc_hp1_M00_AXI_AWLOCK;
  wire [2:0]axi_smc_hp1_M00_AXI_AWPROT;
  wire [3:0]axi_smc_hp1_M00_AXI_AWQOS;
  wire axi_smc_hp1_M00_AXI_AWREADY;
  wire [2:0]axi_smc_hp1_M00_AXI_AWSIZE;
  wire axi_smc_hp1_M00_AXI_AWVALID;
  wire axi_smc_hp1_M00_AXI_BREADY;
  wire [1:0]axi_smc_hp1_M00_AXI_BRESP;
  wire axi_smc_hp1_M00_AXI_BVALID;
  wire [127:0]axi_smc_hp1_M00_AXI_WDATA;
  wire axi_smc_hp1_M00_AXI_WLAST;
  wire axi_smc_hp1_M00_AXI_WREADY;
  wire [15:0]axi_smc_hp1_M00_AXI_WSTRB;
  wire axi_smc_hp1_M00_AXI_WVALID;
  wire [9:0]axi_smc_lite_M00_AXI_ARADDR;
  wire axi_smc_lite_M00_AXI_ARREADY;
  wire axi_smc_lite_M00_AXI_ARVALID;
  wire [9:0]axi_smc_lite_M00_AXI_AWADDR;
  wire axi_smc_lite_M00_AXI_AWREADY;
  wire axi_smc_lite_M00_AXI_AWVALID;
  wire axi_smc_lite_M00_AXI_BREADY;
  wire [1:0]axi_smc_lite_M00_AXI_BRESP;
  wire axi_smc_lite_M00_AXI_BVALID;
  wire [31:0]axi_smc_lite_M00_AXI_RDATA;
  wire axi_smc_lite_M00_AXI_RREADY;
  wire [1:0]axi_smc_lite_M00_AXI_RRESP;
  wire axi_smc_lite_M00_AXI_RVALID;
  wire [31:0]axi_smc_lite_M00_AXI_WDATA;
  wire axi_smc_lite_M00_AXI_WREADY;
  wire axi_smc_lite_M00_AXI_WVALID;
  wire [9:0]axi_smc_lite_M01_AXI_ARADDR;
  wire axi_smc_lite_M01_AXI_ARREADY;
  wire axi_smc_lite_M01_AXI_ARVALID;
  wire [9:0]axi_smc_lite_M01_AXI_AWADDR;
  wire axi_smc_lite_M01_AXI_AWREADY;
  wire axi_smc_lite_M01_AXI_AWVALID;
  wire axi_smc_lite_M01_AXI_BREADY;
  wire [1:0]axi_smc_lite_M01_AXI_BRESP;
  wire axi_smc_lite_M01_AXI_BVALID;
  wire [31:0]axi_smc_lite_M01_AXI_RDATA;
  wire axi_smc_lite_M01_AXI_RREADY;
  wire [1:0]axi_smc_lite_M01_AXI_RRESP;
  wire axi_smc_lite_M01_AXI_RVALID;
  wire [31:0]axi_smc_lite_M01_AXI_WDATA;
  wire axi_smc_lite_M01_AXI_WREADY;
  wire axi_smc_lite_M01_AXI_WVALID;
  wire [9:0]axi_smc_lite_M02_AXI_ARADDR;
  wire axi_smc_lite_M02_AXI_ARREADY;
  wire axi_smc_lite_M02_AXI_ARVALID;
  wire [9:0]axi_smc_lite_M02_AXI_AWADDR;
  wire axi_smc_lite_M02_AXI_AWREADY;
  wire axi_smc_lite_M02_AXI_AWVALID;
  wire axi_smc_lite_M02_AXI_BREADY;
  wire [1:0]axi_smc_lite_M02_AXI_BRESP;
  wire axi_smc_lite_M02_AXI_BVALID;
  wire [31:0]axi_smc_lite_M02_AXI_RDATA;
  wire axi_smc_lite_M02_AXI_RREADY;
  wire [1:0]axi_smc_lite_M02_AXI_RRESP;
  wire axi_smc_lite_M02_AXI_RVALID;
  wire [31:0]axi_smc_lite_M02_AXI_WDATA;
  wire axi_smc_lite_M02_AXI_WREADY;
  wire axi_smc_lite_M02_AXI_WVALID;
  wire [8:0]axi_smc_lite_M03_AXI_ARADDR;
  wire axi_smc_lite_M03_AXI_ARREADY;
  wire axi_smc_lite_M03_AXI_ARVALID;
  wire [8:0]axi_smc_lite_M03_AXI_AWADDR;
  wire axi_smc_lite_M03_AXI_AWREADY;
  wire axi_smc_lite_M03_AXI_AWVALID;
  wire axi_smc_lite_M03_AXI_BREADY;
  wire [1:0]axi_smc_lite_M03_AXI_BRESP;
  wire axi_smc_lite_M03_AXI_BVALID;
  wire [31:0]axi_smc_lite_M03_AXI_RDATA;
  wire axi_smc_lite_M03_AXI_RREADY;
  wire [1:0]axi_smc_lite_M03_AXI_RRESP;
  wire axi_smc_lite_M03_AXI_RVALID;
  wire [31:0]axi_smc_lite_M03_AXI_WDATA;
  wire axi_smc_lite_M03_AXI_WREADY;
  wire [3:0]axi_smc_lite_M03_AXI_WSTRB;
  wire axi_smc_lite_M03_AXI_WVALID;
  wire [4:0]flush_status_concat_dout;
  wire [0:0]rst_pl_clk0_interconnect_aresetn;
  wire [0:0]rst_pl_clk0_peripheral_aresetn;
  wire sz_encoder_0_flush_done;
  wire [7:0]sz_encoder_0_m_axis_byte_TDATA;
  wire [0:0]sz_encoder_0_m_axis_byte_TKEEP;
  wire sz_encoder_0_m_axis_byte_TLAST;
  wire sz_encoder_0_m_axis_byte_TREADY;
  wire sz_encoder_0_m_axis_byte_TVALID;
  wire [127:0]sz_encoder_0_m_axis_outlier_TDATA;
  wire [15:0]sz_encoder_0_m_axis_outlier_TKEEP;
  wire sz_encoder_0_m_axis_outlier_TLAST;
  wire sz_encoder_0_m_axis_outlier_TREADY;
  wire sz_encoder_0_m_axis_outlier_TVALID;
  wire [3:0]sz_encoder_0_padding_bits;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID;
  wire [127:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID;
  wire [127:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID;
  wire zynq_ultra_ps_e_0_pl_clk0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  sz_design_axi_dma_byte_0 axi_dma_byte
       (.axi_resetn(rst_pl_clk0_peripheral_aresetn),
        .m_axi_s2mm_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .m_axi_s2mm_awaddr(axi_dma_byte_M_AXI_S2MM_AWADDR),
        .m_axi_s2mm_awburst(axi_dma_byte_M_AXI_S2MM_AWBURST),
        .m_axi_s2mm_awcache(axi_dma_byte_M_AXI_S2MM_AWCACHE),
        .m_axi_s2mm_awlen(axi_dma_byte_M_AXI_S2MM_AWLEN),
        .m_axi_s2mm_awprot(axi_dma_byte_M_AXI_S2MM_AWPROT),
        .m_axi_s2mm_awready(axi_dma_byte_M_AXI_S2MM_AWREADY),
        .m_axi_s2mm_awsize(axi_dma_byte_M_AXI_S2MM_AWSIZE),
        .m_axi_s2mm_awvalid(axi_dma_byte_M_AXI_S2MM_AWVALID),
        .m_axi_s2mm_bready(axi_dma_byte_M_AXI_S2MM_BREADY),
        .m_axi_s2mm_bresp(axi_dma_byte_M_AXI_S2MM_BRESP),
        .m_axi_s2mm_bvalid(axi_dma_byte_M_AXI_S2MM_BVALID),
        .m_axi_s2mm_wdata(axi_dma_byte_M_AXI_S2MM_WDATA),
        .m_axi_s2mm_wlast(axi_dma_byte_M_AXI_S2MM_WLAST),
        .m_axi_s2mm_wready(axi_dma_byte_M_AXI_S2MM_WREADY),
        .m_axi_s2mm_wstrb(axi_dma_byte_M_AXI_S2MM_WSTRB),
        .m_axi_s2mm_wvalid(axi_dma_byte_M_AXI_S2MM_WVALID),
        .s_axi_lite_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .s_axi_lite_araddr(axi_smc_lite_M01_AXI_ARADDR),
        .s_axi_lite_arready(axi_smc_lite_M01_AXI_ARREADY),
        .s_axi_lite_arvalid(axi_smc_lite_M01_AXI_ARVALID),
        .s_axi_lite_awaddr(axi_smc_lite_M01_AXI_AWADDR),
        .s_axi_lite_awready(axi_smc_lite_M01_AXI_AWREADY),
        .s_axi_lite_awvalid(axi_smc_lite_M01_AXI_AWVALID),
        .s_axi_lite_bready(axi_smc_lite_M01_AXI_BREADY),
        .s_axi_lite_bresp(axi_smc_lite_M01_AXI_BRESP),
        .s_axi_lite_bvalid(axi_smc_lite_M01_AXI_BVALID),
        .s_axi_lite_rdata(axi_smc_lite_M01_AXI_RDATA),
        .s_axi_lite_rready(axi_smc_lite_M01_AXI_RREADY),
        .s_axi_lite_rresp(axi_smc_lite_M01_AXI_RRESP),
        .s_axi_lite_rvalid(axi_smc_lite_M01_AXI_RVALID),
        .s_axi_lite_wdata(axi_smc_lite_M01_AXI_WDATA),
        .s_axi_lite_wready(axi_smc_lite_M01_AXI_WREADY),
        .s_axi_lite_wvalid(axi_smc_lite_M01_AXI_WVALID),
        .s_axis_s2mm_tdata(sz_encoder_0_m_axis_byte_TDATA),
        .s_axis_s2mm_tkeep(sz_encoder_0_m_axis_byte_TKEEP),
        .s_axis_s2mm_tlast(sz_encoder_0_m_axis_byte_TLAST),
        .s_axis_s2mm_tready(sz_encoder_0_m_axis_byte_TREADY),
        .s_axis_s2mm_tvalid(sz_encoder_0_m_axis_byte_TVALID));
  sz_design_axi_dma_input_0 axi_dma_input
       (.axi_resetn(rst_pl_clk0_peripheral_aresetn),
        .m_axi_mm2s_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .m_axi_mm2s_araddr(axi_dma_input_M_AXI_MM2S_ARADDR),
        .m_axi_mm2s_arburst(axi_dma_input_M_AXI_MM2S_ARBURST),
        .m_axi_mm2s_arcache(axi_dma_input_M_AXI_MM2S_ARCACHE),
        .m_axi_mm2s_arlen(axi_dma_input_M_AXI_MM2S_ARLEN),
        .m_axi_mm2s_arprot(axi_dma_input_M_AXI_MM2S_ARPROT),
        .m_axi_mm2s_arready(axi_dma_input_M_AXI_MM2S_ARREADY),
        .m_axi_mm2s_arsize(axi_dma_input_M_AXI_MM2S_ARSIZE),
        .m_axi_mm2s_arvalid(axi_dma_input_M_AXI_MM2S_ARVALID),
        .m_axi_mm2s_rdata(axi_dma_input_M_AXI_MM2S_RDATA),
        .m_axi_mm2s_rlast(axi_dma_input_M_AXI_MM2S_RLAST),
        .m_axi_mm2s_rready(axi_dma_input_M_AXI_MM2S_RREADY),
        .m_axi_mm2s_rresp(axi_dma_input_M_AXI_MM2S_RRESP),
        .m_axi_mm2s_rvalid(axi_dma_input_M_AXI_MM2S_RVALID),
        .m_axis_mm2s_tdata(axi_dma_input_M_AXIS_MM2S_TDATA),
        .m_axis_mm2s_tkeep(axi_dma_input_M_AXIS_MM2S_TKEEP),
        .m_axis_mm2s_tlast(axi_dma_input_M_AXIS_MM2S_TLAST),
        .m_axis_mm2s_tready(axi_dma_input_M_AXIS_MM2S_TREADY),
        .m_axis_mm2s_tvalid(axi_dma_input_M_AXIS_MM2S_TVALID),
        .s_axi_lite_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .s_axi_lite_araddr(axi_smc_lite_M00_AXI_ARADDR),
        .s_axi_lite_arready(axi_smc_lite_M00_AXI_ARREADY),
        .s_axi_lite_arvalid(axi_smc_lite_M00_AXI_ARVALID),
        .s_axi_lite_awaddr(axi_smc_lite_M00_AXI_AWADDR),
        .s_axi_lite_awready(axi_smc_lite_M00_AXI_AWREADY),
        .s_axi_lite_awvalid(axi_smc_lite_M00_AXI_AWVALID),
        .s_axi_lite_bready(axi_smc_lite_M00_AXI_BREADY),
        .s_axi_lite_bresp(axi_smc_lite_M00_AXI_BRESP),
        .s_axi_lite_bvalid(axi_smc_lite_M00_AXI_BVALID),
        .s_axi_lite_rdata(axi_smc_lite_M00_AXI_RDATA),
        .s_axi_lite_rready(axi_smc_lite_M00_AXI_RREADY),
        .s_axi_lite_rresp(axi_smc_lite_M00_AXI_RRESP),
        .s_axi_lite_rvalid(axi_smc_lite_M00_AXI_RVALID),
        .s_axi_lite_wdata(axi_smc_lite_M00_AXI_WDATA),
        .s_axi_lite_wready(axi_smc_lite_M00_AXI_WREADY),
        .s_axi_lite_wvalid(axi_smc_lite_M00_AXI_WVALID));
  sz_design_axi_dma_outlier_0 axi_dma_outlier
       (.axi_resetn(rst_pl_clk0_peripheral_aresetn),
        .m_axi_s2mm_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .m_axi_s2mm_awaddr(axi_dma_outlier_M_AXI_S2MM_AWADDR),
        .m_axi_s2mm_awburst(axi_dma_outlier_M_AXI_S2MM_AWBURST),
        .m_axi_s2mm_awcache(axi_dma_outlier_M_AXI_S2MM_AWCACHE),
        .m_axi_s2mm_awlen(axi_dma_outlier_M_AXI_S2MM_AWLEN),
        .m_axi_s2mm_awprot(axi_dma_outlier_M_AXI_S2MM_AWPROT),
        .m_axi_s2mm_awready(axi_dma_outlier_M_AXI_S2MM_AWREADY),
        .m_axi_s2mm_awsize(axi_dma_outlier_M_AXI_S2MM_AWSIZE),
        .m_axi_s2mm_awvalid(axi_dma_outlier_M_AXI_S2MM_AWVALID),
        .m_axi_s2mm_bready(axi_dma_outlier_M_AXI_S2MM_BREADY),
        .m_axi_s2mm_bresp(axi_dma_outlier_M_AXI_S2MM_BRESP),
        .m_axi_s2mm_bvalid(axi_dma_outlier_M_AXI_S2MM_BVALID),
        .m_axi_s2mm_wdata(axi_dma_outlier_M_AXI_S2MM_WDATA),
        .m_axi_s2mm_wlast(axi_dma_outlier_M_AXI_S2MM_WLAST),
        .m_axi_s2mm_wready(axi_dma_outlier_M_AXI_S2MM_WREADY),
        .m_axi_s2mm_wstrb(axi_dma_outlier_M_AXI_S2MM_WSTRB),
        .m_axi_s2mm_wvalid(axi_dma_outlier_M_AXI_S2MM_WVALID),
        .s_axi_lite_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .s_axi_lite_araddr(axi_smc_lite_M02_AXI_ARADDR),
        .s_axi_lite_arready(axi_smc_lite_M02_AXI_ARREADY),
        .s_axi_lite_arvalid(axi_smc_lite_M02_AXI_ARVALID),
        .s_axi_lite_awaddr(axi_smc_lite_M02_AXI_AWADDR),
        .s_axi_lite_awready(axi_smc_lite_M02_AXI_AWREADY),
        .s_axi_lite_awvalid(axi_smc_lite_M02_AXI_AWVALID),
        .s_axi_lite_bready(axi_smc_lite_M02_AXI_BREADY),
        .s_axi_lite_bresp(axi_smc_lite_M02_AXI_BRESP),
        .s_axi_lite_bvalid(axi_smc_lite_M02_AXI_BVALID),
        .s_axi_lite_rdata(axi_smc_lite_M02_AXI_RDATA),
        .s_axi_lite_rready(axi_smc_lite_M02_AXI_RREADY),
        .s_axi_lite_rresp(axi_smc_lite_M02_AXI_RRESP),
        .s_axi_lite_rvalid(axi_smc_lite_M02_AXI_RVALID),
        .s_axi_lite_wdata(axi_smc_lite_M02_AXI_WDATA),
        .s_axi_lite_wready(axi_smc_lite_M02_AXI_WREADY),
        .s_axi_lite_wvalid(axi_smc_lite_M02_AXI_WVALID),
        .s_axis_s2mm_tdata(sz_encoder_0_m_axis_outlier_TDATA),
        .s_axis_s2mm_tkeep(sz_encoder_0_m_axis_outlier_TKEEP),
        .s_axis_s2mm_tlast(sz_encoder_0_m_axis_outlier_TLAST),
        .s_axis_s2mm_tready(sz_encoder_0_m_axis_outlier_TREADY),
        .s_axis_s2mm_tvalid(sz_encoder_0_m_axis_outlier_TVALID));
  sz_design_axi_gpio_flush_0 axi_gpio_flush
       (.gpio2_io_i(flush_status_concat_dout),
        .gpio_io_o(axi_gpio_flush_gpio_io_o),
        .s_axi_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .s_axi_araddr(axi_smc_lite_M03_AXI_ARADDR),
        .s_axi_aresetn(rst_pl_clk0_peripheral_aresetn),
        .s_axi_arready(axi_smc_lite_M03_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_lite_M03_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_lite_M03_AXI_AWADDR),
        .s_axi_awready(axi_smc_lite_M03_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_lite_M03_AXI_AWVALID),
        .s_axi_bready(axi_smc_lite_M03_AXI_BREADY),
        .s_axi_bresp(axi_smc_lite_M03_AXI_BRESP),
        .s_axi_bvalid(axi_smc_lite_M03_AXI_BVALID),
        .s_axi_rdata(axi_smc_lite_M03_AXI_RDATA),
        .s_axi_rready(axi_smc_lite_M03_AXI_RREADY),
        .s_axi_rresp(axi_smc_lite_M03_AXI_RRESP),
        .s_axi_rvalid(axi_smc_lite_M03_AXI_RVALID),
        .s_axi_wdata(axi_smc_lite_M03_AXI_WDATA),
        .s_axi_wready(axi_smc_lite_M03_AXI_WREADY),
        .s_axi_wstrb(axi_smc_lite_M03_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_lite_M03_AXI_WVALID));
  sz_design_axi_smc_hp1_0 axi_smc_hp1
       (.M00_AXI_awaddr(axi_smc_hp1_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_smc_hp1_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_smc_hp1_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_smc_hp1_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_smc_hp1_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_smc_hp1_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_smc_hp1_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_smc_hp1_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_smc_hp1_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_smc_hp1_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_hp1_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_hp1_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_hp1_M00_AXI_BVALID),
        .M00_AXI_wdata(axi_smc_hp1_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_smc_hp1_M00_AXI_WLAST),
        .M00_AXI_wready(axi_smc_hp1_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_smc_hp1_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_smc_hp1_M00_AXI_WVALID),
        .S00_AXI_awaddr(axi_dma_byte_M_AXI_S2MM_AWADDR),
        .S00_AXI_awburst(axi_dma_byte_M_AXI_S2MM_AWBURST),
        .S00_AXI_awcache(axi_dma_byte_M_AXI_S2MM_AWCACHE),
        .S00_AXI_awlen(axi_dma_byte_M_AXI_S2MM_AWLEN),
        .S00_AXI_awlock(1'b0),
        .S00_AXI_awprot(axi_dma_byte_M_AXI_S2MM_AWPROT),
        .S00_AXI_awqos({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_awready(axi_dma_byte_M_AXI_S2MM_AWREADY),
        .S00_AXI_awsize(axi_dma_byte_M_AXI_S2MM_AWSIZE),
        .S00_AXI_awvalid(axi_dma_byte_M_AXI_S2MM_AWVALID),
        .S00_AXI_bready(axi_dma_byte_M_AXI_S2MM_BREADY),
        .S00_AXI_bresp(axi_dma_byte_M_AXI_S2MM_BRESP),
        .S00_AXI_bvalid(axi_dma_byte_M_AXI_S2MM_BVALID),
        .S00_AXI_wdata(axi_dma_byte_M_AXI_S2MM_WDATA),
        .S00_AXI_wlast(axi_dma_byte_M_AXI_S2MM_WLAST),
        .S00_AXI_wready(axi_dma_byte_M_AXI_S2MM_WREADY),
        .S00_AXI_wstrb(axi_dma_byte_M_AXI_S2MM_WSTRB),
        .S00_AXI_wvalid(axi_dma_byte_M_AXI_S2MM_WVALID),
        .aclk(zynq_ultra_ps_e_0_pl_clk0),
        .aresetn(rst_pl_clk0_interconnect_aresetn));
  sz_design_axi_smc_lite_0 axi_smc_lite
       (.M00_AXI_araddr(axi_smc_lite_M00_AXI_ARADDR),
        .M00_AXI_arready(axi_smc_lite_M00_AXI_ARREADY),
        .M00_AXI_arvalid(axi_smc_lite_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_smc_lite_M00_AXI_AWADDR),
        .M00_AXI_awready(axi_smc_lite_M00_AXI_AWREADY),
        .M00_AXI_awvalid(axi_smc_lite_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_lite_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_lite_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_lite_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_smc_lite_M00_AXI_RDATA),
        .M00_AXI_rready(axi_smc_lite_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_smc_lite_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_smc_lite_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_smc_lite_M00_AXI_WDATA),
        .M00_AXI_wready(axi_smc_lite_M00_AXI_WREADY),
        .M00_AXI_wvalid(axi_smc_lite_M00_AXI_WVALID),
        .M01_AXI_araddr(axi_smc_lite_M01_AXI_ARADDR),
        .M01_AXI_arready(axi_smc_lite_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_smc_lite_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_smc_lite_M01_AXI_AWADDR),
        .M01_AXI_awready(axi_smc_lite_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_smc_lite_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_smc_lite_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_smc_lite_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_smc_lite_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_smc_lite_M01_AXI_RDATA),
        .M01_AXI_rready(axi_smc_lite_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_smc_lite_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_smc_lite_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_smc_lite_M01_AXI_WDATA),
        .M01_AXI_wready(axi_smc_lite_M01_AXI_WREADY),
        .M01_AXI_wvalid(axi_smc_lite_M01_AXI_WVALID),
        .M02_AXI_araddr(axi_smc_lite_M02_AXI_ARADDR),
        .M02_AXI_arready(axi_smc_lite_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axi_smc_lite_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_smc_lite_M02_AXI_AWADDR),
        .M02_AXI_awready(axi_smc_lite_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axi_smc_lite_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_smc_lite_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_smc_lite_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_smc_lite_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_smc_lite_M02_AXI_RDATA),
        .M02_AXI_rready(axi_smc_lite_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_smc_lite_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_smc_lite_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_smc_lite_M02_AXI_WDATA),
        .M02_AXI_wready(axi_smc_lite_M02_AXI_WREADY),
        .M02_AXI_wvalid(axi_smc_lite_M02_AXI_WVALID),
        .M03_AXI_araddr(axi_smc_lite_M03_AXI_ARADDR),
        .M03_AXI_arready(axi_smc_lite_M03_AXI_ARREADY),
        .M03_AXI_arvalid(axi_smc_lite_M03_AXI_ARVALID),
        .M03_AXI_awaddr(axi_smc_lite_M03_AXI_AWADDR),
        .M03_AXI_awready(axi_smc_lite_M03_AXI_AWREADY),
        .M03_AXI_awvalid(axi_smc_lite_M03_AXI_AWVALID),
        .M03_AXI_bready(axi_smc_lite_M03_AXI_BREADY),
        .M03_AXI_bresp(axi_smc_lite_M03_AXI_BRESP),
        .M03_AXI_bvalid(axi_smc_lite_M03_AXI_BVALID),
        .M03_AXI_rdata(axi_smc_lite_M03_AXI_RDATA),
        .M03_AXI_rready(axi_smc_lite_M03_AXI_RREADY),
        .M03_AXI_rresp(axi_smc_lite_M03_AXI_RRESP),
        .M03_AXI_rvalid(axi_smc_lite_M03_AXI_RVALID),
        .M03_AXI_wdata(axi_smc_lite_M03_AXI_WDATA),
        .M03_AXI_wready(axi_smc_lite_M03_AXI_WREADY),
        .M03_AXI_wstrb(axi_smc_lite_M03_AXI_WSTRB),
        .M03_AXI_wvalid(axi_smc_lite_M03_AXI_WVALID),
        .S00_AXI_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .S00_AXI_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .S00_AXI_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .S00_AXI_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .S00_AXI_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .S00_AXI_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .S00_AXI_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .S00_AXI_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .S00_AXI_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .S00_AXI_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .S00_AXI_aruser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER),
        .S00_AXI_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .S00_AXI_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .S00_AXI_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .S00_AXI_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .S00_AXI_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .S00_AXI_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .S00_AXI_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .S00_AXI_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .S00_AXI_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .S00_AXI_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .S00_AXI_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .S00_AXI_awuser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER),
        .S00_AXI_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .S00_AXI_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .S00_AXI_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .S00_AXI_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .S00_AXI_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .S00_AXI_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .S00_AXI_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .S00_AXI_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .S00_AXI_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .S00_AXI_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .S00_AXI_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .S00_AXI_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .S00_AXI_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .S00_AXI_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .S00_AXI_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .S00_AXI_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID),
        .aclk(zynq_ultra_ps_e_0_pl_clk0),
        .aresetn(rst_pl_clk0_interconnect_aresetn));
  sz_design_flush_status_concat_0 flush_status_concat
       (.In0(sz_encoder_0_flush_done),
        .In1(sz_encoder_0_padding_bits),
        .dout(flush_status_concat_dout));
  sz_design_rst_pl_clk0_0 rst_pl_clk0
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .interconnect_aresetn(rst_pl_clk0_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(rst_pl_clk0_peripheral_aresetn),
        .slowest_sync_clk(zynq_ultra_ps_e_0_pl_clk0));
  sz_design_sz_encoder_0_0 sz_encoder_0
       (.clk(zynq_ultra_ps_e_0_pl_clk0),
        .flush(axi_gpio_flush_gpio_io_o),
        .flush_done(sz_encoder_0_flush_done),
        .m_axis_byte_tdata(sz_encoder_0_m_axis_byte_TDATA),
        .m_axis_byte_tkeep(sz_encoder_0_m_axis_byte_TKEEP),
        .m_axis_byte_tlast(sz_encoder_0_m_axis_byte_TLAST),
        .m_axis_byte_tready(sz_encoder_0_m_axis_byte_TREADY),
        .m_axis_byte_tvalid(sz_encoder_0_m_axis_byte_TVALID),
        .m_axis_outlier_tdata(sz_encoder_0_m_axis_outlier_TDATA),
        .m_axis_outlier_tkeep(sz_encoder_0_m_axis_outlier_TKEEP),
        .m_axis_outlier_tlast(sz_encoder_0_m_axis_outlier_TLAST),
        .m_axis_outlier_tready(sz_encoder_0_m_axis_outlier_TREADY),
        .m_axis_outlier_tvalid(sz_encoder_0_m_axis_outlier_TVALID),
        .padding_bits(sz_encoder_0_padding_bits),
        .rst_n(rst_pl_clk0_peripheral_aresetn),
        .s_axis_tdata(axi_dma_input_M_AXIS_MM2S_TDATA),
        .s_axis_tkeep(axi_dma_input_M_AXIS_MM2S_TKEEP),
        .s_axis_tlast(axi_dma_input_M_AXIS_MM2S_TLAST),
        .s_axis_tready(axi_dma_input_M_AXIS_MM2S_TREADY),
        .s_axis_tvalid(axi_dma_input_M_AXIS_MM2S_TVALID));
  sz_design_zynq_ultra_ps_e_0_0 zynq_ultra_ps_e_0
       (.maxigp0_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .maxigp0_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .maxigp0_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .maxigp0_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .maxigp0_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .maxigp0_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .maxigp0_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .maxigp0_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .maxigp0_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .maxigp0_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .maxigp0_aruser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER),
        .maxigp0_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .maxigp0_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .maxigp0_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .maxigp0_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .maxigp0_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .maxigp0_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .maxigp0_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .maxigp0_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .maxigp0_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .maxigp0_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .maxigp0_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .maxigp0_awuser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER),
        .maxigp0_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .maxigp0_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .maxigp0_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .maxigp0_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .maxigp0_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .maxigp0_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .maxigp0_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .maxigp0_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .maxigp0_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .maxigp0_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .maxigp0_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .maxigp0_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .maxigp0_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .maxigp0_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .maxigp0_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .maxigp0_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID),
        .maxihpm0_fpd_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .pl_clk0(zynq_ultra_ps_e_0_pl_clk0),
        .pl_ps_irq0(1'b0),
        .pl_resetn0(zynq_ultra_ps_e_0_pl_resetn0),
        .saxigp2_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_dma_input_M_AXI_MM2S_ARADDR}),
        .saxigp2_arburst(axi_dma_input_M_AXI_MM2S_ARBURST),
        .saxigp2_arcache(axi_dma_input_M_AXI_MM2S_ARCACHE),
        .saxigp2_arid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_arlen(axi_dma_input_M_AXI_MM2S_ARLEN),
        .saxigp2_arlock(1'b0),
        .saxigp2_arprot(axi_dma_input_M_AXI_MM2S_ARPROT),
        .saxigp2_arqos({1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_arready(axi_dma_input_M_AXI_MM2S_ARREADY),
        .saxigp2_arsize(axi_dma_input_M_AXI_MM2S_ARSIZE),
        .saxigp2_aruser(1'b0),
        .saxigp2_arvalid(axi_dma_input_M_AXI_MM2S_ARVALID),
        .saxigp2_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_awburst({1'b0,1'b1}),
        .saxigp2_awcache({1'b0,1'b0,1'b1,1'b1}),
        .saxigp2_awid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_awlock(1'b0),
        .saxigp2_awprot({1'b0,1'b0,1'b0}),
        .saxigp2_awqos({1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_awsize({1'b1,1'b0,1'b0}),
        .saxigp2_awuser(1'b0),
        .saxigp2_awvalid(1'b0),
        .saxigp2_bready(1'b0),
        .saxigp2_rdata(axi_dma_input_M_AXI_MM2S_RDATA),
        .saxigp2_rlast(axi_dma_input_M_AXI_MM2S_RLAST),
        .saxigp2_rready(axi_dma_input_M_AXI_MM2S_RREADY),
        .saxigp2_rresp(axi_dma_input_M_AXI_MM2S_RRESP),
        .saxigp2_rvalid(axi_dma_input_M_AXI_MM2S_RVALID),
        .saxigp2_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp2_wlast(1'b0),
        .saxigp2_wstrb({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .saxigp2_wvalid(1'b0),
        .saxigp3_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp3_arburst({1'b0,1'b1}),
        .saxigp3_arcache({1'b0,1'b0,1'b1,1'b1}),
        .saxigp3_arid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp3_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp3_arlock(1'b0),
        .saxigp3_arprot({1'b0,1'b0,1'b0}),
        .saxigp3_arqos({1'b0,1'b0,1'b0,1'b0}),
        .saxigp3_arsize({1'b1,1'b0,1'b0}),
        .saxigp3_aruser(1'b0),
        .saxigp3_arvalid(1'b0),
        .saxigp3_awaddr(axi_smc_hp1_M00_AXI_AWADDR),
        .saxigp3_awburst(axi_smc_hp1_M00_AXI_AWBURST),
        .saxigp3_awcache(axi_smc_hp1_M00_AXI_AWCACHE),
        .saxigp3_awid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp3_awlen(axi_smc_hp1_M00_AXI_AWLEN),
        .saxigp3_awlock(axi_smc_hp1_M00_AXI_AWLOCK),
        .saxigp3_awprot(axi_smc_hp1_M00_AXI_AWPROT),
        .saxigp3_awqos(axi_smc_hp1_M00_AXI_AWQOS),
        .saxigp3_awready(axi_smc_hp1_M00_AXI_AWREADY),
        .saxigp3_awsize(axi_smc_hp1_M00_AXI_AWSIZE),
        .saxigp3_awuser(1'b0),
        .saxigp3_awvalid(axi_smc_hp1_M00_AXI_AWVALID),
        .saxigp3_bready(axi_smc_hp1_M00_AXI_BREADY),
        .saxigp3_bresp(axi_smc_hp1_M00_AXI_BRESP),
        .saxigp3_bvalid(axi_smc_hp1_M00_AXI_BVALID),
        .saxigp3_rready(1'b0),
        .saxigp3_wdata(axi_smc_hp1_M00_AXI_WDATA),
        .saxigp3_wlast(axi_smc_hp1_M00_AXI_WLAST),
        .saxigp3_wready(axi_smc_hp1_M00_AXI_WREADY),
        .saxigp3_wstrb(axi_smc_hp1_M00_AXI_WSTRB),
        .saxigp3_wvalid(axi_smc_hp1_M00_AXI_WVALID),
        .saxigp4_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_arburst({1'b0,1'b1}),
        .saxigp4_arcache({1'b0,1'b0,1'b1,1'b1}),
        .saxigp4_arid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_arlock(1'b0),
        .saxigp4_arprot({1'b0,1'b0,1'b0}),
        .saxigp4_arqos({1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_arsize({1'b1,1'b0,1'b0}),
        .saxigp4_aruser(1'b0),
        .saxigp4_arvalid(1'b0),
        .saxigp4_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_dma_outlier_M_AXI_S2MM_AWADDR}),
        .saxigp4_awburst(axi_dma_outlier_M_AXI_S2MM_AWBURST),
        .saxigp4_awcache(axi_dma_outlier_M_AXI_S2MM_AWCACHE),
        .saxigp4_awid({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_awlen(axi_dma_outlier_M_AXI_S2MM_AWLEN),
        .saxigp4_awlock(1'b0),
        .saxigp4_awprot(axi_dma_outlier_M_AXI_S2MM_AWPROT),
        .saxigp4_awqos({1'b0,1'b0,1'b0,1'b0}),
        .saxigp4_awready(axi_dma_outlier_M_AXI_S2MM_AWREADY),
        .saxigp4_awsize(axi_dma_outlier_M_AXI_S2MM_AWSIZE),
        .saxigp4_awuser(1'b0),
        .saxigp4_awvalid(axi_dma_outlier_M_AXI_S2MM_AWVALID),
        .saxigp4_bready(axi_dma_outlier_M_AXI_S2MM_BREADY),
        .saxigp4_bresp(axi_dma_outlier_M_AXI_S2MM_BRESP),
        .saxigp4_bvalid(axi_dma_outlier_M_AXI_S2MM_BVALID),
        .saxigp4_rready(1'b0),
        .saxigp4_wdata(axi_dma_outlier_M_AXI_S2MM_WDATA),
        .saxigp4_wlast(axi_dma_outlier_M_AXI_S2MM_WLAST),
        .saxigp4_wready(axi_dma_outlier_M_AXI_S2MM_WREADY),
        .saxigp4_wstrb(axi_dma_outlier_M_AXI_S2MM_WSTRB),
        .saxigp4_wvalid(axi_dma_outlier_M_AXI_S2MM_WVALID),
        .saxihp0_fpd_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .saxihp1_fpd_aclk(zynq_ultra_ps_e_0_pl_clk0),
        .saxihp2_fpd_aclk(zynq_ultra_ps_e_0_pl_clk0));
endmodule
