# Makefile for SZ Encoder Top cocotb testbench

TOPLEVEL_LANG = verilog

# Source files
VERILOG_SOURCES  = $(PWD)/../src/sz_encoder_top.sv
VERILOG_SOURCES += $(PWD)/../../Lorenzo\ Predictor/src/lorenzo_1d.sv
VERILOG_SOURCES += $(PWD)/../../sz_quantization/src/sz_quantize.sv
VERILOG_SOURCES += $(PWD)/../../huffman_encoding/src/huffman_encoder.sv
VERILOG_SOURCES += $(PWD)/../../huffman_encoding/src/huffman_lut.sv
VERILOG_SOURCES += $(PWD)/../../huffman_encoding/src/bit_packer.sv

TOPLEVEL = sz_encoder_top
MODULE = test_sz_encoder_top

# Default parameters (Q8.55)
SZ_WIDTH ?= 64
SZ_FRAC  ?= 55
SZ_K     ?= 6
SZ_RAD   ?= 512

# Q8.24 shortcut
ifdef Q824
    SZ_WIDTH = 32
    SZ_FRAC  = 24
    SZ_K     = 10
    SZ_RAD   = 512
endif

COMPILE_ARGS += -DCOCOTB_SIM
COMPILE_ARGS += -g2012
COMPILE_ARGS += -Psz_encoder_top.WIDTH=$(SZ_WIDTH)
COMPILE_ARGS += -Psz_encoder_top.FRAC_BITS=$(SZ_FRAC)
COMPILE_ARGS += -Psz_encoder_top.K=$(SZ_K)
COMPILE_ARGS += -Psz_encoder_top.RADIUS=$(SZ_RAD)

# Waveform generation
ifdef WAVES
    PLUSARGS += +WAVES
endif

SIM = icarus

include $(shell cocotb-config --makefiles)/Makefile.sim
