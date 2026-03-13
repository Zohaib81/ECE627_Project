SV_FLAGS = -g2012
SRC      = src
TB       = tb

SRCS = $(SRC)/huffman_lut.sv $(SRC)/bit_packer.sv $(SRC)/huffman_encoder.sv

# ── Unit test: small self-contained cases ─────────────────────────────────────
# Usage: make test_unit

test_unit: $(SRCS) $(TB)/tb_huffman_encoder_unit.sv
	iverilog $(SV_FLAGS) -o $(TB)/sim_unit $(SRCS) $(TB)/tb_huffman_encoder_unit.sv
	vvp $(TB)/sim_unit | tee $(TB)/sim_unit.log

# ── Full-dataset test: 9357 codes, byte-for-byte comparison ──────────────────
# Usage: make test_full
# Reads:  tb/inputs/codes.txt   (9357 pre-generated codes)
#         tb/golden/golden_bytes.txt (10863 expected bytes)
# Writes: tb/rtl_output.txt

test_full: $(SRCS) $(TB)/tb_huffman_encoder_full.sv
	iverilog $(SV_FLAGS) -o $(TB)/sim_full $(SRCS) $(TB)/tb_huffman_encoder_full.sv
	vvp $(TB)/sim_full | tee $(TB)/sim_full.log

# ── Waveforms ─────────────────────────────────────────────────────────────────

wave_unit: $(TB)/sim_huffman_encoder_unit.vcd
	gtkwave $< &

wave_full: $(TB)/sim_huffman_encoder_full.vcd
	gtkwave $< &

$(TB)/sim_huffman_encoder_unit.vcd: $(SRCS) $(TB)/tb_huffman_encoder_unit.sv
	iverilog $(SV_FLAGS) -o $(TB)/sim_unit $(SRCS) $(TB)/tb_huffman_encoder_unit.sv
	vvp $(TB)/sim_unit > /dev/null

$(TB)/sim_huffman_encoder_full.vcd: $(SRCS) $(TB)/tb_huffman_encoder_full.sv
	iverilog $(SV_FLAGS) -o $(TB)/sim_full $(SRCS) $(TB)/tb_huffman_encoder_full.sv
	vvp $(TB)/sim_full > /dev/null

# ── Utilities ─────────────────────────────────────────────────────────────────

clean:
	rm -f $(TB)/sim_* $(TB)/*.vcd $(TB)/*.log $(TB)/rtl_output.txt

.PHONY: test_unit test_full wave_unit wave_full clean
