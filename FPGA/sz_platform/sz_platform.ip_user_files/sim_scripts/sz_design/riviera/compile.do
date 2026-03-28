transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_vip_v1_1_19
vlib riviera/zynq_ultra_ps_e_vip_v1_0_19
vlib riviera/xil_defaultlib
vlib riviera/lib_pkg_v1_0_4
vlib riviera/fifo_generator_v13_2_11
vlib riviera/lib_fifo_v1_0_20
vlib riviera/lib_srl_fifo_v1_0_4
vlib riviera/lib_cdc_v1_0_3
vlib riviera/axi_datamover_v5_1_35
vlib riviera/axi_sg_v4_1_19
vlib riviera/axi_dma_v7_1_34
vlib riviera/axi_lite_ipif_v3_0_4
vlib riviera/interrupt_control_v3_1_5
vlib riviera/axi_gpio_v2_0_35
vlib riviera/xlconcat_v2_1_6
vlib riviera/xlconstant_v1_1_9
vlib riviera/proc_sys_reset_v5_0_16
vlib riviera/smartconnect_v1_0
vlib riviera/axi_register_slice_v2_1_33

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_19 riviera/axi_vip_v1_1_19
vmap zynq_ultra_ps_e_vip_v1_0_19 riviera/zynq_ultra_ps_e_vip_v1_0_19
vmap xil_defaultlib riviera/xil_defaultlib
vmap lib_pkg_v1_0_4 riviera/lib_pkg_v1_0_4
vmap fifo_generator_v13_2_11 riviera/fifo_generator_v13_2_11
vmap lib_fifo_v1_0_20 riviera/lib_fifo_v1_0_20
vmap lib_srl_fifo_v1_0_4 riviera/lib_srl_fifo_v1_0_4
vmap lib_cdc_v1_0_3 riviera/lib_cdc_v1_0_3
vmap axi_datamover_v5_1_35 riviera/axi_datamover_v5_1_35
vmap axi_sg_v4_1_19 riviera/axi_sg_v4_1_19
vmap axi_dma_v7_1_34 riviera/axi_dma_v7_1_34
vmap axi_lite_ipif_v3_0_4 riviera/axi_lite_ipif_v3_0_4
vmap interrupt_control_v3_1_5 riviera/interrupt_control_v3_1_5
vmap axi_gpio_v2_0_35 riviera/axi_gpio_v2_0_35
vmap xlconcat_v2_1_6 riviera/xlconcat_v2_1_6
vmap xlconstant_v1_1_9 riviera/xlconstant_v1_1_9
vmap proc_sys_reset_v5_0_16 riviera/proc_sys_reset_v5_0_16
vmap smartconnect_v1_0 riviera/smartconnect_v1_0
vmap axi_register_slice_v2_1_33 riviera/axi_register_slice_v2_1_33

vlog -work xilinx_vip  -incr "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"D:/xilinx2024_2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/xilinx2024_2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/xilinx2024_2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_19  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/8c45/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work zynq_ultra_ps_e_vip_v1_0_19  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl/zynq_ultra_ps_e_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_zynq_ultra_ps_e_0_0_1/sim/sz_design_zynq_ultra_ps_e_0_0_vip_wrapper.v" \

vcom -work lib_pkg_v1_0_4 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/8c68/hdl/lib_pkg_v1_0_rfs.vhd" \

vlog -work fifo_generator_v13_2_11  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6080/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_11 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6080/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_11  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6080/hdl/fifo_generator_v13_2_rfs.v" \

vcom -work lib_fifo_v1_0_20 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/e160/hdl/lib_fifo_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_4 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/1e5a/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_3 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/2a4f/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_datamover_v5_1_35 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/4277/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_19 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/fc5d/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_34 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/70ff/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/sz_design/ip/sz_design_axi_dma_input_0_1/sim/sz_design_axi_dma_input_0.vhd" \
"../../../bd/sz_design/ip/sz_design_axi_dma_byte_0_1/sim/sz_design_axi_dma_byte_0.vhd" \
"../../../bd/sz_design/ip/sz_design_axi_dma_outlier_0_1/sim/sz_design_axi_dma_outlier_0.vhd" \

vcom -work axi_lite_ipif_v3_0_4 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work interrupt_control_v3_1_5 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/d8cc/hdl/interrupt_control_v3_1_vh_rfs.vhd" \

vcom -work axi_gpio_v2_0_35 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6718/hdl/axi_gpio_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/sz_design/ip/sz_design_axi_gpio_flush_0_1/sim/sz_design_axi_gpio_flush_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ipshared/f304/src/bit_packer.sv" \
"../../../bd/sz_design/ipshared/f304/src/huffman_encoder.sv" \
"../../../bd/sz_design/ipshared/f304/src/huffman_lut.sv" \
"../../../bd/sz_design/ipshared/f304/src/lorenzo_1d.sv" \
"../../../bd/sz_design/ipshared/f304/src/sz_quantize.sv" \
"../../../bd/sz_design/ipshared/f304/src/sz_encoder_top.sv" \
"../../../bd/sz_design/ip/sz_design_sz_encoder_0_0_1/sim/sz_design_sz_encoder_0_0.sv" \

vlog -work xlconcat_v2_1_6  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6120/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_flush_status_concat_0_1/sim/sz_design_flush_status_concat_0.v" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/sim/bd_6d87.v" \

vlog -work xlconstant_v1_1_9  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/e2d2/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_0/sim/bd_6d87_one_0.v" \

vcom -work proc_sys_reset_v5_0_16 -93  -incr \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0831/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_1/sim/bd_6d87_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/3718/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_2/sim/bd_6d87_arinsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_3/sim/bd_6d87_rinsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_4/sim/bd_6d87_awinsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_5/sim/bd_6d87_winsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_6/sim/bd_6d87_binsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_7/sim/bd_6d87_aroutsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_8/sim/bd_6d87_routsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_9/sim/bd_6d87_awoutsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_10/sim/bd_6d87_woutsw_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_11/sim/bd_6d87_boutsw_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_12/sim/bd_6d87_arni_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_13/sim/bd_6d87_rni_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_14/sim/bd_6d87_awni_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_15/sim/bd_6d87_wni_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_16/sim/bd_6d87_bni_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f49a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_17/sim/bd_6d87_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/2da8/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_18/sim/bd_6d87_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/63ed/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_19/sim/bd_6d87_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/cef3/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_20/sim/bd_6d87_s00a2s_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_21/sim/bd_6d87_sarn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_22/sim/bd_6d87_srn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_23/sim/bd_6d87_sawn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_24/sim/bd_6d87_swn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_25/sim/bd_6d87_sbn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/7f4f/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_26/sim/bd_6d87_m00s2a_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_27/sim/bd_6d87_m00arn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_28/sim/bd_6d87_m00rn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_29/sim/bd_6d87_m00awn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_30/sim/bd_6d87_m00wn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_31/sim/bd_6d87_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/37bc/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_32/sim/bd_6d87_m00e_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_33/sim/bd_6d87_m01s2a_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_34/sim/bd_6d87_m01arn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_35/sim/bd_6d87_m01rn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_36/sim/bd_6d87_m01awn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_37/sim/bd_6d87_m01wn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_38/sim/bd_6d87_m01bn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_39/sim/bd_6d87_m01e_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_40/sim/bd_6d87_m02s2a_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_41/sim/bd_6d87_m02arn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_42/sim/bd_6d87_m02rn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_43/sim/bd_6d87_m02awn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_44/sim/bd_6d87_m02wn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_45/sim/bd_6d87_m02bn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_46/sim/bd_6d87_m02e_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_47/sim/bd_6d87_m03s2a_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_48/sim/bd_6d87_m03arn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_49/sim/bd_6d87_m03rn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_50/sim/bd_6d87_m03awn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_51/sim/bd_6d87_m03wn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_52/sim/bd_6d87_m03bn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/bd_0/ip/ip_53/sim/bd_6d87_m03e_0.sv" \

vlog -work axi_register_slice_v2_1_33  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/3ee4/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_lite_0/sim/sz_design_axi_smc_lite_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/sz_design/ip/sz_design_rst_pl_clk0_0_1/sim/sz_design_rst_pl_clk0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/sim/bd_0216.v" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_0/sim/bd_0216_one_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_1/sim/bd_0216_psr_aclk_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_2/sim/bd_0216_s00mmu_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_3/sim/bd_0216_s00tr_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_4/sim/bd_0216_s00sic_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_5/sim/bd_0216_s00a2s_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_6/sim/bd_0216_sawn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_7/sim/bd_0216_swn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_8/sim/bd_0216_sbn_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_9/sim/bd_0216_m00s2a_0.sv" \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/bd_0/ip/ip_10/sim/bd_0216_m00e_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/ec67/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/6f8f/hdl" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/f0b6/hdl/verilog" "+incdir+../../../../sz_platform.gen/sources_1/bd/sz_design/ipshared/0127/hdl/verilog" "+incdir+D:/xilinx2024_2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_19 -l zynq_ultra_ps_e_vip_v1_0_19 -l xil_defaultlib -l lib_pkg_v1_0_4 -l fifo_generator_v13_2_11 -l lib_fifo_v1_0_20 -l lib_srl_fifo_v1_0_4 -l lib_cdc_v1_0_3 -l axi_datamover_v5_1_35 -l axi_sg_v4_1_19 -l axi_dma_v7_1_34 -l axi_lite_ipif_v3_0_4 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_35 -l xlconcat_v2_1_6 -l xlconstant_v1_1_9 -l proc_sys_reset_v5_0_16 -l smartconnect_v1_0 -l axi_register_slice_v2_1_33 \
"../../../bd/sz_design/ip/sz_design_axi_smc_hp1_0/sim/sz_design_axi_smc_hp1_0.v" \
"../../../bd/sz_design/sim/sz_design.v" \

vlog -work xil_defaultlib \
"glbl.v"

