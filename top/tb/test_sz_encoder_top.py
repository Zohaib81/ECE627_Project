"""
Full SZ Encoder Pipeline Verification

Tests the complete Lorenzo -> Quantizer -> Huffman pipeline by:
1. Driving raw data samples to the top module
2. Running SW reference model on the same data
3. Comparing HW byte output against SW reference
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, ClockCycles
import os
import csv
import re

# ─── Parameters ──────────────────────────────────────────────────────────────

_params = {}


def _init_params(dut):
    if _params:
        return
    _params["FRAC_BITS"] = int(dut.FRAC_BITS.value)
    _params["K"]         = int(dut.K.value)
    _params["RADIUS"]    = int(dut.RADIUS.value)
    _params["WIDTH"]     = int(dut.WIDTH.value)
    _params["SHIFT"]     = _params["FRAC_BITS"] - _params["K"]
    _params["CAPACITY"]  = 2 * _params["RADIUS"]
    _params["MASK"]      = (1 << _params["WIDTH"]) - 1


# ─── Python Reference Model ──────────────────────────────────────────────────

def trunc_toward_zero(val):
    if val >= 0:
        return val >> 1
    else:
        return (val >> 1) + 1 if val & 1 else val >> 1


def float_to_fixed(val, frac_bits, width):
    raw = int(round(val * (1 << frac_bits)))
    max_val = (1 << (width - 1)) - 1
    min_val = -(1 << (width - 1))
    return max(min_val, min(max_val, raw))


def sz_quantize_ref(diff_raw, shift, radius, capacity):
    """Exact match to sz_quantize.sv"""
    abs_diff = -diff_raw if diff_raw < 0 else diff_raw
    code_circle = (abs_diff >> shift) + 1
    is_quantizable = 1 if code_circle < capacity else 0
    signed_code = -code_circle if diff_raw < 0 else code_circle
    half = trunc_toward_zero(signed_code)
    code_bullet = half + radius
    doubled = half << 1
    quant_diff = doubled << shift
    return code_bullet, is_quantizable, quant_diff


def to_unsigned(val, width):
    return val & ((1 << width) - 1)


def to_signed(val, width):
    if val >= (1 << (width - 1)):
        return val - (1 << width)
    return val


# ─── Huffman LUT ─────────────────────────────────────────────────────────────

_huffman_lut = None


def load_huffman_lut():
    global _huffman_lut
    if _huffman_lut is not None:
        return _huffman_lut

    _huffman_lut = {}
    lut_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            '..', '..', 'huffman_encoding', 'src', 'huffman_lut.sv')

    with open(lut_path) as f:
        for line in f:
            match = re.search(r"10'd(\d+)\s*:\s*data\s*<=\s*16'h([0-9A-Fa-f]+)", line)
            if match:
                addr = int(match.group(1))
                hex_val = int(match.group(2), 16)
                _huffman_lut[addr] = hex_val

    return _huffman_lut


def huffman_encode_ref(codes):
    """Exact match to bit_packer.sv"""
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

    # Flush
    padding_bits = 0
    if bits_in_buffer > 0:
        padding_bits = 8 - bits_in_buffer
        byte = (bit_buffer << padding_bits) & 0xFF
        output_bytes.append(byte)

    return output_bytes, padding_bits


# ─── SW Full Pipeline ────────────────────────────────────────────────────────

def run_sw_pipeline(data_float, params):
    """Run complete SW SZ pipeline: Lorenzo -> Quantize -> Huffman codes."""
    W = params["WIDTH"]
    F = params["FRAC_BITS"]
    SHIFT = params["SHIFT"]
    RADIUS = params["RADIUS"]
    CAPACITY = params["CAPACITY"]
    PRECISION = 1 << SHIFT

    data_raw = [float_to_fixed(v, F, W) for v in data_float]

    codes = []
    outliers = []
    pred_raw = 0

    for i, d_ori in enumerate(data_raw):
        diff_raw = d_ori - pred_raw

        code_bullet, is_quant, quant_diff = sz_quantize_ref(diff_raw, SHIFT, RADIUS, CAPACITY)

        # Overbound check
        if is_quant:
            d_re_candidate = pred_raw + quant_diff
            if abs(d_re_candidate - d_ori) <= PRECISION:
                codes.append(code_bullet)
                pred_raw = d_re_candidate
                continue

        # Outlier
        codes.append(0)
        outliers.append(i)
        pred_raw = d_ori

    return data_raw, codes, outliers


# ─── Reset ───────────────────────────────────────────────────────────────────

async def reset_dut(dut):
    dut.rst_n.value = 0
    dut.data_in.value = 0
    dut.data_valid.value = 0
    dut.first.value = 0
    dut.byte_ready.value = 1
    dut.outlier_ready.value = 1
    dut.flush.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await RisingEdge(dut.clk)


# ─── Test: Synthetic Data ────────────────────────────────────────────────────

@cocotb.test()
async def test_synthetic_sine(dut):
    """Test with synthetic sine wave data."""
    _init_params(dut)

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    W = _params["WIDTH"]
    F = _params["FRAC_BITS"]

    dut._log.info(f"=== Synthetic Sine Test ===")
    dut._log.info(f"WIDTH={W}, FRAC_BITS={F}, K={_params['K']}")

    # Generate sine wave
    import math
    data_float = [5.0 + 2.0 * math.sin(i * 0.1) for i in range(100)]

    # SW reference
    data_raw, sw_codes, sw_outliers = run_sw_pipeline(data_float, _params)
    sw_bytes, sw_padding = huffman_encode_ref(sw_codes)

    dut._log.info(f"SW: {len(sw_codes)} codes, {len(sw_outliers)} outliers, {len(sw_bytes)} bytes")

    # Drive HW
    hw_bytes = []
    hw_outliers = []

    for i, d_raw in enumerate(data_raw):
        if i % 20 == 0:
            dut._log.info(f"Progress: {i}/{len(data_raw)} samples, {len(hw_bytes)} bytes collected")

        # For first sample, assert first before checking ready (Lorenzo needs first to generate ready)
        if i == 0:
            dut.first.value = 1

        # Wait for ready with timeout
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                hw_outliers.append(int(dut.outlier_idx.value))
            timeout += 1
            if timeout > 1000:
                dut._log.error(f"TIMEOUT waiting for data_ready at sample {i}")
                dut._log.error(f"  data_ready={int(dut.data_ready.value)}")
                assert False, f"Timeout at sample {i}"

        dut.data_in.value = to_unsigned(d_raw, W)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0
        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Collect outputs
        for _ in range(3):
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                hw_outliers.append(int(dut.outlier_idx.value))

    dut._log.info(f"All samples sent, draining pipeline...")

    # Drain pipeline
    for j in range(100):
        await RisingEdge(dut.clk)
        if int(dut.byte_valid.value) == 1:
            hw_bytes.append(int(dut.byte_out.value))
        if int(dut.outlier_valid.value) == 1:
            hw_outliers.append(int(dut.outlier_idx.value))

    dut._log.info(f"Flushing...")

    # Flush
    dut.flush.value = 1
    await RisingEdge(dut.clk)
    dut.flush.value = 0

    for _ in range(30):
        await RisingEdge(dut.clk)
        if int(dut.byte_valid.value) == 1:
            hw_bytes.append(int(dut.byte_out.value))
        if int(dut.flush_done.value) == 1:
            dut._log.info(f"Flush done!")
            break

    dut._log.info(f"HW: {len(hw_bytes)} bytes, {len(hw_outliers)} outliers")

    # Compare
    mismatches = 0
    for i in range(max(len(sw_bytes), len(hw_bytes))):
        sw_b = sw_bytes[i] if i < len(sw_bytes) else -1
        hw_b = hw_bytes[i] if i < len(hw_bytes) else -1
        if sw_b != hw_b:
            if mismatches < 10:
                dut._log.error(f"Byte {i}: SW=0x{sw_b:02x}, HW=0x{hw_b:02x}")
            mismatches += 1

    if mismatches == 0:
        dut._log.info(f"All {len(sw_bytes)} bytes match!")

    assert len(hw_bytes) == len(sw_bytes), f"Byte count: SW={len(sw_bytes)}, HW={len(hw_bytes)}"
    assert mismatches == 0, f"{mismatches} byte mismatches"
    dut._log.info("test_synthetic_sine PASSED")


# ─── Test: Real Dataset ──────────────────────────────────────────────────────

@cocotb.test()
async def test_c6h6_dataset(dut):
    """Test with real C6H6 air quality data."""
    _init_params(dut)

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    W = _params["WIDTH"]
    F = _params["FRAC_BITS"]
    K = _params["K"]

    dut._log.info(f"=== C6H6 Dataset Test ===")
    dut._log.info(f"WIDTH={W}, FRAC_BITS={F}, K={K}")

    # Load data
    csv_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            '..', '..', 'sz_quantization', 'tb', 'data', 'AirQualityUCI.csv')

    if not os.path.exists(csv_path):
        dut._log.warning(f"CSV not found at {csv_path}, using synthetic data")
        import math
        data_float = [5.0 + 2.0 * math.sin(i * 0.1) for i in range(500)]
    else:
        data_float = []
        with open(csv_path) as f:
            reader = csv.DictReader(f)
            for row in reader:
                try:
                    val = float(row['C6H6(GT)'])
                    data_float.append(val)
                except (ValueError, KeyError):
                    continue

    # Limit to first 500 samples for test speed
    data_float = data_float[:500]

    # SW reference
    data_raw, sw_codes, sw_outliers = run_sw_pipeline(data_float, _params)
    sw_bytes, sw_padding = huffman_encode_ref(sw_codes)

    n = len(data_float)
    num_quantized = n - len(sw_outliers)

    dut._log.info(f"Samples: {n}")
    dut._log.info(f"Quantized: {num_quantized} ({100*num_quantized/n:.1f}%)")
    dut._log.info(f"Outliers: {len(sw_outliers)} ({100*len(sw_outliers)/n:.1f}%)")

    # Drive HW
    hw_bytes = []
    hw_outliers = []

    for i, d_raw in enumerate(data_raw):
        if i % 100 == 0:
            dut._log.info(f"Progress: {i}/{len(data_raw)} samples, {len(hw_bytes)} bytes collected")

        # For first sample, assert first before checking ready (Lorenzo needs first to generate ready)
        if i == 0:
            dut.first.value = 1

        # Wait for ready with timeout
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                hw_outliers.append(int(dut.outlier_idx.value))
            timeout += 1
            if timeout > 1000:
                dut._log.error(f"TIMEOUT waiting for data_ready at sample {i}")
                assert False, f"Timeout at sample {i}"

        dut.data_in.value = to_unsigned(d_raw, W)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0
        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Collect outputs - need enough delay for pipeline to produce bytes
        for _ in range(4):
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                hw_outliers.append(int(dut.outlier_idx.value))

    dut._log.info(f"All {len(data_raw)} samples sent, draining pipeline...")

    # Drain pipeline
    for _ in range(200):
        await RisingEdge(dut.clk)
        if int(dut.byte_valid.value) == 1:
            hw_bytes.append(int(dut.byte_out.value))
        if int(dut.outlier_valid.value) == 1:
            hw_outliers.append(int(dut.outlier_idx.value))

    dut._log.info(f"Flushing...")

    # Flush
    dut.flush.value = 1
    await RisingEdge(dut.clk)
    dut.flush.value = 0

    for _ in range(50):
        await RisingEdge(dut.clk)
        if int(dut.byte_valid.value) == 1:
            hw_bytes.append(int(dut.byte_out.value))
        if int(dut.flush_done.value) == 1:
            dut._log.info(f"Flush done!")
            break

    dut._log.info(f"HW: {len(hw_bytes)} bytes, {len(hw_outliers)} outliers")

    # Compression stats
    original_bits = n * W
    huffman_bits = len(sw_bytes) * 8
    outlier_bits = len(sw_outliers) * (32 + W)
    total_bits = huffman_bits + outlier_bits

    dut._log.info(f"Original: {original_bits//8:,} bytes")
    dut._log.info(f"Huffman: {len(sw_bytes):,} bytes")
    dut._log.info(f"Outliers overhead: {outlier_bits//8:,} bytes")
    dut._log.info(f"Total compressed: {total_bits//8:,} bytes")
    dut._log.info(f"Compression ratio: {original_bits/total_bits:.2f}x")

    # Compare bytes
    mismatches = 0
    for i in range(max(len(sw_bytes), len(hw_bytes))):
        sw_b = sw_bytes[i] if i < len(sw_bytes) else -1
        hw_b = hw_bytes[i] if i < len(hw_bytes) else -1
        if sw_b != hw_b:
            if mismatches < 10:
                dut._log.error(f"Byte {i}: SW=0x{sw_b:02x}, HW=0x{hw_b:02x}")
            mismatches += 1

    if mismatches == 0:
        dut._log.info(f"All {len(sw_bytes)} bytes match!")

    assert len(hw_bytes) == len(sw_bytes), f"Byte count: SW={len(sw_bytes)}, HW={len(hw_bytes)}"
    assert mismatches == 0, f"{mismatches} byte mismatches"
    dut._log.info("test_c6h6_dataset PASSED")
