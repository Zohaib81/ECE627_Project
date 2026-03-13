SIM ?= icarus
TOPLEVEL_LANG ?= verilog

# Source files
VERILOG_SOURCES = $(PWD)/../src/sz_quantize.sv

# Top-level module
COCOTB_TOPLEVEL = sz_quantize

# Python test module (without .py extension)
COCOTB_TEST_MODULES = test_sz_quantize

# Icarus flags for SystemVerilog support
COMPILE_ARGS += -g2012

# Waveform dumping (use WAVES=1 to enable)
ifdef WAVES
  PLUSARGS += +WAVES=1
  COCOTB_RESOLVE_X = ZEROS
endif

# ── Parameter overrides ──────────────────────────────────────────────────────
# Default: Q8.24 (WIDTH=32, FRAC_BITS=24, K=10)
# Override: make Q855=1   → Q8.55 (WIDTH=64, FRAC_BITS=55, K=6)
#
# Or set individual params:
#   make SZ_WIDTH=64 SZ_FRAC=55 SZ_K=6 SZ_RADIUS=512

ifdef Q855
  SZ_WIDTH  ?= 64
  SZ_FRAC   ?= 55
  SZ_K      ?= 6
  SZ_RADIUS ?= 512
endif

ifdef SZ_WIDTH
  COMPILE_ARGS += -Psz_quantize.WIDTH=$(SZ_WIDTH)
endif
ifdef SZ_FRAC
  COMPILE_ARGS += -Psz_quantize.FRAC_BITS=$(SZ_FRAC)
endif
ifdef SZ_K
  COMPILE_ARGS += -Psz_quantize.K=$(SZ_K)
endif
ifdef SZ_RADIUS
  COMPILE_ARGS += -Psz_quantize.RADIUS=$(SZ_RADIUS)
endif

include $(shell cocotb-config --makefiles)/Makefile.sim
