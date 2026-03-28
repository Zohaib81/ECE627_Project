"""
Test that compares all HW bytes against SW reference using continuous byte collection.
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, ClockCycles
import csv
import os
import re

# ─── Parameters ──────────────────────────────────────────────────────────────

FRAC_BITS = 55
K = 6
RADIUS = 512
WIDTH = 64
SHIFT = FRAC_BITS - K
CAPACITY = 2 * RADIUS


# ─── SW Reference Functions ──────────────────────────────────────────────────

def float_to_fixed(val, frac_bits, width):
    raw = int(round(val * (1 << frac_bits)))
    max_val = (1 << (width - 1)) - 1
    min_val = -(1 << (width - 1))
    return max(min_val, min(max_val, raw))


def to_unsigned(val, width):
    return val & ((1 << width) - 1)


def trunc_toward_zero(val):
    if val >= 0:
        return val >> 1
    else:
        return (val >> 1) + 1 if val & 1 else val >> 1


def sw_quantize(diff_raw):
    abs_diff = -diff_raw if diff_raw < 0 else diff_raw
    code_circle = (abs_diff >> SHIFT) + 1
    capacity_ok = code_circle < CAPACITY

    signed_code = -code_circle if diff_raw < 0 else code_circle
    half = trunc_toward_zero(signed_code)
    code_bullet = half + RADIUS
    doubled = half << 1
    quant_diff = doubled << SHIFT

    recon_error = abs(quant_diff - diff_raw)
    precision = 1 << SHIFT
    overbound_ok = recon_error <= precision

    is_quantizable = capacity_ok and overbound_ok
    return code_bullet, is_quantizable, quant_diff


def run_sw_pipeline(data_raw):
    codes = []
    pred_raw = 0
    for d_ori in data_raw:
        diff_raw = d_ori - pred_raw
        code_bullet, is_quant, quant_diff = sw_quantize(diff_raw)
        if is_quant:
            d_re = pred_raw + quant_diff
            recon_error = abs(d_re - d_ori)
            precision = 1 << SHIFT
            if recon_error <= precision:
                codes.append(code_bullet)
                pred_raw = d_re
                continue
        codes.append(0)
        pred_raw = d_ori
    return codes


def load_huffman_lut():
    lut = {}
    lut_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            '..', '..', 'huffman_encoding', 'src', 'huffman_lut.sv')
    with open(lut_path) as f:
        for line in f:
            match = re.search(r"10'd(\d+)\s*:\s*data\s*<=\s*16'h([0-9A-Fa-f]+)", line)
            if match:
                addr = int(match.group(1))
                hex_val = int(match.group(2), 16)
                lut[addr] = hex_val
    return lut


def huffman_encode_ref(codes):
    lut = load_huffman_lut()
    bit_buffer = 0
    bits_in_buffer = 0
    output_bytes = []

    for code in codes:
        data = lut[code]
        length = (data >> 12) & 0xF
        codeword = data & 0xFFF
        bit_buffer = (bit_buffer << length) | codeword
        bits_in_buffer += length
        while bits_in_buffer >= 8:
            bits_in_buffer -= 8
            byte = (bit_buffer >> bits_in_buffer) & 0xFF
            output_bytes.append(byte)

    padding_bits = 0
    if bits_in_buffer > 0:
        padding_bits = 8 - bits_in_buffer
        byte = (bit_buffer << padding_bits) & 0xFF
        output_bytes.append(byte)

    return output_bytes, padding_bits


# ─── Reset ───────────────────────────────────────────────────────────────────

async def reset_dut(dut):
    dut.rst_n.value = 0
    dut.data_in.value = 0
    dut.data_valid.value = 0
    dut.first.value = 0
    dut.byte_ready.value = 1
    dut.outlier_ready.value = 1
    dut.flush.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 5)


# ─── Test ────────────────────────────────────────────────────────────────────

@cocotb.test()
async def test_all_bytes(dut):
    """Check all HW bytes match SW bytes using continuous collection."""

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    # Load C6H6 data
    csv_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            '..', '..', 'sz_quantization', 'tb', 'data', 'AirQualityUCI.csv')
    data_float = []
    with open(csv_path) as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                val = float(row['C6H6(GT)'])
                data_float.append(val)
            except:
                continue
    data_float = data_float[:500]
    data_raw = [float_to_fixed(v, FRAC_BITS, WIDTH) for v in data_float]

    # SW reference
    sw_codes = run_sw_pipeline(data_raw)
    sw_bytes, sw_padding = huffman_encode_ref(sw_codes)
    dut._log.info(f"SW: {len(sw_codes)} codes -> {len(sw_bytes)} bytes, padding={sw_padding}")

    # Collect HW bytes continuously
    hw_bytes = []
    hw_outliers = []
    done = False

    async def collect_output():
        while not done:
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                hw_outliers.append(int(dut.outlier_idx.value))

    # Start collector
    collector = cocotb.start_soon(collect_output())

    # Drive all inputs
    for i, d_raw in enumerate(data_raw):
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            timeout += 1
            if timeout > 1000:
                dut._log.error(f"Timeout at sample {i}")
                assert False

        dut.data_in.value = to_unsigned(d_raw, WIDTH)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0
        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Add delay between samples like original test
        for _ in range(2):
            await RisingEdge(dut.clk)

        if (i+1) % 100 == 0:
            dut._log.info(f"Sent {i+1}/{len(data_raw)}, collected {len(hw_bytes)} bytes")

    dut._log.info(f"All {len(data_raw)} samples sent")

    # Drain pipeline
    for _ in range(200):
        await RisingEdge(dut.clk)

    # Flush
    dut.flush.value = 1
    await RisingEdge(dut.clk)
    dut.flush.value = 0

    # Wait for flush_done
    for _ in range(50):
        await RisingEdge(dut.clk)
        if int(dut.flush_done.value) == 1:
            break

    # Let a few more cycles pass
    for _ in range(10):
        await RisingEdge(dut.clk)

    done = True
    await RisingEdge(dut.clk)  # Let collector see done flag

    dut._log.info(f"HW: {len(hw_bytes)} bytes, {len(hw_outliers)} outliers")

    # Compare
    if len(hw_bytes) != len(sw_bytes):
        dut._log.error(f"Byte count mismatch: SW={len(sw_bytes)}, HW={len(hw_bytes)}")

    mismatches = 0
    for i in range(min(len(sw_bytes), len(hw_bytes))):
        if sw_bytes[i] != hw_bytes[i]:
            mismatches += 1
            if mismatches <= 10:
                dut._log.error(f"Byte[{i}]: SW=0x{sw_bytes[i]:02x}, HW=0x{hw_bytes[i]:02x}")

    if mismatches > 0 or len(hw_bytes) != len(sw_bytes):
        # Show first few bytes
        dut._log.info(f"First 20 SW bytes: {[f'0x{b:02x}' for b in sw_bytes[:20]]}")
        dut._log.info(f"First 20 HW bytes: {[f'0x{b:02x}' for b in hw_bytes[:20]]}")

    assert len(hw_bytes) == len(sw_bytes), f"Byte count: SW={len(sw_bytes)}, HW={len(hw_bytes)}"
    assert mismatches == 0, f"{mismatches} byte mismatches"
