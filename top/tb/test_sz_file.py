"""
End-to-End SZ File Generation and Verification Test

This testbench:
1. Drives data through the HW encoder
2. Collects the output bytes and outlier data
3. Writes a valid .sz file
4. Decodes the .sz file using the SW decoder (matching HW fixed-point algorithm)
5. Verifies the decoded data matches expected values within error bounds
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, ClockCycles
import os
import sys
import struct
import numpy as np
import csv
import re

# SZ constants
RADIUS = 512
MAGIC = b'SZA1'
VERSION = 1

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


# ─── Helper Functions ────────────────────────────────────────────────────────

def float_to_fixed(val, frac_bits, width):
    raw = int(round(val * (1 << frac_bits)))
    max_val = (1 << (width - 1)) - 1
    min_val = -(1 << (width - 1))
    return max(min_val, min(max_val, raw))


def fixed_to_float(val, frac_bits, width):
    # Handle signed conversion
    if val >= (1 << (width - 1)):
        val = val - (1 << width)
    return val / (1 << frac_bits)


def to_unsigned(val, width):
    return val & ((1 << width) - 1)


def to_signed(val, width):
    if val >= (1 << (width - 1)):
        return val - (1 << width)
    return val


def trunc_toward_zero(val):
    """Match HW truncation toward zero for signed division by 2."""
    if val >= 0:
        return val >> 1
    else:
        return (val >> 1) + 1 if val & 1 else val >> 1


# ─── Huffman LUT ─────────────────────────────────────────────────────────────

_huffman_lut = None
_huffman_decode_table = None


def load_huffman_lut():
    global _huffman_lut, _huffman_decode_table
    if _huffman_lut is not None:
        return _huffman_lut, _huffman_decode_table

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

    # Build decode table: (codeword, length) -> symbol
    _huffman_decode_table = {}
    for symbol, data in _huffman_lut.items():
        length = (data >> 12) & 0xF
        codeword = data & 0xFFF
        _huffman_decode_table[(codeword, length)] = symbol

    return _huffman_lut, _huffman_decode_table


def huffman_decode_hw(bitstream, num_symbols, padding_bits):
    """Huffman decode using the actual HW LUT."""
    _, decode_table = load_huffman_lut()
    codes = []

    # Convert bytes to bit string
    bits = ''
    for byte in bitstream:
        bits += format(byte, '08b')

    # Remove padding bits from the end
    if padding_bits > 0 and padding_bits < 8:
        bits = bits[:-(8 - padding_bits)]

    bit_idx = 0
    current_code = 0
    current_length = 0

    while len(codes) < num_symbols and bit_idx < len(bits):
        current_code = (current_code << 1) | int(bits[bit_idx])
        current_length += 1
        bit_idx += 1

        key = (current_code, current_length)
        if key in decode_table:
            codes.append(decode_table[key])
            current_code = 0
            current_length = 0

    return codes


def lorenzo_reconstruct_hw(codes, outliers, shift, radius, n, frac_bits, width):
    """
    Lorenzo reconstruction matching HW fixed-point algorithm.

    This matches the HW implementation:
    - quant_diff = (code_bullet - radius) * 2 << shift
    - reconstructed = pred + quant_diff (if quantizable) or original (if outlier)
    """
    reconstructed = []
    pred_raw = 0  # Fixed-point prediction

    for i in range(n):
        code = codes[i] if i < len(codes) else 0

        if code == 0:
            # Outlier - use original value from outlier dict
            if i in outliers:
                # Outlier value is stored as float, convert back to fixed
                recon_raw = int(round(outliers[i] * (1 << frac_bits)))
            else:
                recon_raw = 0
        else:
            # Quantized - compute reconstruction
            # Match HW: doubled = half << 1, quant_diff = doubled << shift
            half = code - radius
            doubled = half << 1
            quant_diff = doubled << shift
            recon_raw = pred_raw + quant_diff

        reconstructed.append(recon_raw)
        pred_raw = recon_raw

    # Convert back to float
    return [fixed_to_float(r, frac_bits, width) for r in reconstructed]


# ─── SZ File Format ──────────────────────────────────────────────────────────

def write_sz_file(filename, huffman_bytes, outliers, n, precision, data_min, data_max):
    """Write a valid .sz file from HW output."""
    with open(filename, 'wb') as f:
        # Header
        flags = 0
        if len(outliers) > 0:
            flags |= 0x01  # Has outliers
        # flags |= 0x00  # 1D data (no 2D flag)
        # mode = SZ (0) stored in upper bits

        f.write(MAGIC)
        f.write(struct.pack('B', VERSION))
        f.write(struct.pack('B', flags))
        f.write(struct.pack('<H', RADIUS))
        f.write(struct.pack('<Q', n))          # num elements
        f.write(struct.pack('<I', n))          # dim0
        f.write(struct.pack('<I', 0))          # dim1 (0 for 1D)
        f.write(struct.pack('<d', precision))  # abs error bound
        f.write(struct.pack('<f', data_min))
        f.write(struct.pack('<f', data_max))

        # Huffman bitstream
        # Calculate padding bits (bits in last byte that are padding)
        # We don't know exact padding from HW, assume flush_done gives us complete bytes
        padding_bits = 0  # Will be updated based on HW padding_bits output
        f.write(struct.pack('<I', len(huffman_bytes)))
        f.write(struct.pack('B', padding_bits))
        f.write(bytes(huffman_bytes))

        # Outliers
        if len(outliers) > 0:
            f.write(struct.pack('<I', len(outliers)))
            for idx, val in outliers.items():
                f.write(struct.pack('<I', idx))
                f.write(struct.pack('<d', val))  # Store as float64


def read_sz_file(filename):
    """Read and parse a .sz file."""
    with open(filename, 'rb') as f:
        magic = f.read(4)
        assert magic == MAGIC, f"Invalid magic: {magic}"

        version = struct.unpack('B', f.read(1))[0]
        flags = struct.unpack('B', f.read(1))[0]
        radius = struct.unpack('<H', f.read(2))[0]
        n = struct.unpack('<Q', f.read(8))[0]
        dim0 = struct.unpack('<I', f.read(4))[0]
        dim1 = struct.unpack('<I', f.read(4))[0]
        precision = struct.unpack('<d', f.read(8))[0]
        data_min = struct.unpack('<f', f.read(4))[0]
        data_max = struct.unpack('<f', f.read(4))[0]

        has_outliers = flags & 0x01
        is_2d = flags & 0x02

        # Huffman bitstream
        bitstream_len = struct.unpack('<I', f.read(4))[0]
        padding = struct.unpack('B', f.read(1))[0]
        bitstream = f.read(bitstream_len)

        # Outliers
        outliers = {}
        if has_outliers:
            num_outliers = struct.unpack('<I', f.read(4))[0]
            for _ in range(num_outliers):
                idx = struct.unpack('<I', f.read(4))[0]
                val = struct.unpack('<d', f.read(8))[0]
                outliers[idx] = val

    return {
        'n': n,
        'dim0': dim0,
        'dim1': dim1,
        'precision': precision,
        'data_min': data_min,
        'data_max': data_max,
        'bitstream': bitstream,
        'padding': padding,
        'outliers': outliers,
        'radius': radius,
    }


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


# ─── Test: Generate and Verify .sz File ──────────────────────────────────────

@cocotb.test()
async def test_sz_file_roundtrip(dut):
    """Generate .sz file from HW and verify with SW decoder."""
    _init_params(dut)

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    W = _params["WIDTH"]
    F = _params["FRAC_BITS"]
    K = _params["K"]
    SHIFT = _params["SHIFT"]

    dut._log.info(f"=== SZ File Roundtrip Test ===")
    dut._log.info(f"WIDTH={W}, FRAC_BITS={F}, K={K}")

    # Generate test data - sine wave
    import math
    data_float = [5.0 + 2.0 * math.sin(i * 0.1) for i in range(100)]
    data_min = min(data_float)
    data_max = max(data_float)

    # Compute precision (absolute error bound)
    # precision = 2^SHIFT in fixed-point units, convert to float
    precision_fixed = 1 << SHIFT
    precision_float = precision_fixed / (1 << F)

    dut._log.info(f"Data range: [{data_min:.6f}, {data_max:.6f}]")
    dut._log.info(f"Precision (float): {precision_float:.10f}")

    # Convert to fixed-point
    data_raw = [float_to_fixed(v, F, W) for v in data_float]
    n = len(data_raw)

    # Collect HW outputs
    hw_bytes = []
    hw_outliers = {}
    hw_padding = 0
    done = False

    async def collect_output():
        nonlocal hw_padding
        while not done:
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                idx = int(dut.outlier_idx.value)
                # Get outlier value and convert back to float
                val_raw = int(dut.outlier_value.value)
                val_signed = to_signed(val_raw, W)
                val_float = val_signed / (1 << F)
                hw_outliers[idx] = val_float
            if int(dut.flush_done.value) == 1:
                hw_padding = int(dut.padding_bits.value)

    # Start output collector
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

        dut.data_in.value = to_unsigned(d_raw, W)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0
        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Small delay
        for _ in range(3):
            await RisingEdge(dut.clk)

    dut._log.info(f"All {n} samples sent, draining pipeline...")

    # Drain pipeline
    for _ in range(200):
        await RisingEdge(dut.clk)

    # Flush
    dut.flush.value = 1
    await RisingEdge(dut.clk)
    dut.flush.value = 0

    # Wait for flush done
    for _ in range(50):
        await RisingEdge(dut.clk)
        if int(dut.flush_done.value) == 1:
            dut._log.info(f"Flush done, padding_bits={hw_padding}")
            break

    # Let collector finish
    for _ in range(10):
        await RisingEdge(dut.clk)

    done = True
    await RisingEdge(dut.clk)

    dut._log.info(f"HW output: {len(hw_bytes)} bytes, {len(hw_outliers)} outliers")

    # Write .sz file
    output_dir = os.path.dirname(os.path.abspath(__file__))
    sz_file = os.path.join(output_dir, "test_output.sz")

    write_sz_file(sz_file, hw_bytes, hw_outliers, n, precision_float, data_min, data_max)
    dut._log.info(f"Wrote .sz file: {sz_file} ({os.path.getsize(sz_file)} bytes)")

    # Read back and decode
    sz_data = read_sz_file(sz_file)
    dut._log.info(f"Read .sz file: n={sz_data['n']}, precision={sz_data['precision']:.10f}")
    dut._log.info(f"  Bitstream: {len(sz_data['bitstream'])} bytes, padding={sz_data['padding']}")
    dut._log.info(f"  Outliers: {len(sz_data['outliers'])}")

    # Huffman decode using HW LUT
    codes = huffman_decode_hw(sz_data['bitstream'], sz_data['n'], sz_data['padding'])
    dut._log.info(f"Decoded {len(codes)} codes")

    # Count outliers in codes (code=0)
    code_outliers = sum(1 for c in codes if c == 0)
    dut._log.info(f"Outlier codes (code=0): {code_outliers}")

    # Lorenzo reconstruction using HW-matching algorithm
    reconstructed = lorenzo_reconstruct_hw(
        codes,
        sz_data['outliers'],
        SHIFT,
        sz_data['radius'],
        sz_data['n'],
        F,
        W
    )
    dut._log.info(f"Reconstructed {len(reconstructed)} values")

    # Verify against original
    max_error = 0.0
    errors = []
    for i in range(n):
        original = data_float[i]
        recon = reconstructed[i]
        error = abs(original - recon)
        errors.append(error)
        if error > max_error:
            max_error = error

    dut._log.info(f"\n=== Verification Results ===")
    dut._log.info(f"Max error: {max_error:.10f}")
    dut._log.info(f"Precision bound: {precision_float:.10f}")

    # Check if max error is within bounds (with some margin for floating-point)
    error_ok = max_error <= precision_float * 1.01  # 1% margin for FP rounding

    if error_ok:
        dut._log.info(f"PASS: All errors within precision bound!")
    else:
        dut._log.error(f"FAIL: Max error {max_error} exceeds precision {precision_float}")
        # Show worst cases
        worst_indices = sorted(range(n), key=lambda i: errors[i], reverse=True)[:5]
        for idx in worst_indices:
            dut._log.error(f"  [{idx}] orig={data_float[idx]:.6f}, recon={reconstructed[idx]:.6f}, err={errors[idx]:.10f}")

    # Compression stats
    original_bytes = n * (W // 8)
    compressed_bytes = os.path.getsize(sz_file)
    ratio = original_bytes / compressed_bytes
    dut._log.info(f"\n=== Compression Stats ===")
    dut._log.info(f"Original: {original_bytes} bytes")
    dut._log.info(f"Compressed: {compressed_bytes} bytes")
    dut._log.info(f"Ratio: {ratio:.2f}x")

    assert error_ok, f"Reconstruction error {max_error} exceeds precision {precision_float}"
    dut._log.info("test_sz_file_roundtrip PASSED")


@cocotb.test()
async def test_sz_file_c6h6(dut):
    """Generate .sz file from C6H6 dataset and verify."""
    _init_params(dut)

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    W = _params["WIDTH"]
    F = _params["FRAC_BITS"]
    K = _params["K"]
    SHIFT = _params["SHIFT"]

    dut._log.info(f"=== C6H6 SZ File Test ===")
    dut._log.info(f"WIDTH={W}, FRAC_BITS={F}, K={K}")

    # Load C6H6 data
    csv_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            '..', '..', 'sz_quantization', 'tb', 'data', 'AirQualityUCI.csv')

    if not os.path.exists(csv_path):
        dut._log.warning(f"CSV not found, skipping test")
        return

    data_float = []
    with open(csv_path) as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                val = float(row['C6H6(GT)'])
                data_float.append(val)
            except (ValueError, KeyError):
                continue

    # Use first 200 samples for faster test
    data_float = data_float[:200]
    data_min = min(data_float)
    data_max = max(data_float)

    precision_fixed = 1 << SHIFT
    precision_float = precision_fixed / (1 << F)

    dut._log.info(f"Data range: [{data_min:.6f}, {data_max:.6f}]")
    dut._log.info(f"Precision (float): {precision_float:.10f}")

    data_raw = [float_to_fixed(v, F, W) for v in data_float]
    n = len(data_raw)

    # Collect HW outputs
    hw_bytes = []
    hw_outliers = {}
    hw_padding = 0
    done = False

    async def collect_output():
        nonlocal hw_padding
        while not done:
            await RisingEdge(dut.clk)
            if int(dut.byte_valid.value) == 1:
                hw_bytes.append(int(dut.byte_out.value))
            if int(dut.outlier_valid.value) == 1:
                idx = int(dut.outlier_idx.value)
                val_raw = int(dut.outlier_value.value)
                val_signed = to_signed(val_raw, W)
                val_float = val_signed / (1 << F)
                hw_outliers[idx] = val_float
            if int(dut.flush_done.value) == 1:
                hw_padding = int(dut.padding_bits.value)

    collector = cocotb.start_soon(collect_output())

    for i, d_raw in enumerate(data_raw):
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            timeout += 1
            if timeout > 1000:
                assert False, f"Timeout at sample {i}"

        dut.data_in.value = to_unsigned(d_raw, W)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0
        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        for _ in range(3):
            await RisingEdge(dut.clk)

    dut._log.info(f"All {n} samples sent, draining...")

    for _ in range(200):
        await RisingEdge(dut.clk)

    dut.flush.value = 1
    await RisingEdge(dut.clk)
    dut.flush.value = 0

    for _ in range(50):
        await RisingEdge(dut.clk)
        if int(dut.flush_done.value) == 1:
            break

    for _ in range(10):
        await RisingEdge(dut.clk)

    done = True
    await RisingEdge(dut.clk)

    dut._log.info(f"HW output: {len(hw_bytes)} bytes, {len(hw_outliers)} outliers")

    # Write .sz file
    output_dir = os.path.dirname(os.path.abspath(__file__))
    sz_file = os.path.join(output_dir, "test_c6h6.sz")

    write_sz_file(sz_file, hw_bytes, hw_outliers, n, precision_float, data_min, data_max)
    dut._log.info(f"Wrote .sz file: {sz_file} ({os.path.getsize(sz_file)} bytes)")

    # Read and decode
    sz_data = read_sz_file(sz_file)
    codes = huffman_decode_hw(sz_data['bitstream'], sz_data['n'], sz_data['padding'])

    dut._log.info(f"Decoded {len(codes)} codes")
    outlier_codes = sum(1 for c in codes if c == 0)
    dut._log.info(f"Outlier codes (code=0): {outlier_codes}")
    dut._log.info(f"Outlier dict: {len(sz_data['outliers'])} entries")

    # Debug: show outlier indices and values
    outlier_indices = [i for i, c in enumerate(codes) if c == 0]
    dut._log.info(f"Outlier indices in codes: {outlier_indices}")
    dut._log.info(f"Outlier dict keys: {list(sz_data['outliers'].keys())}")
    for idx in outlier_indices:
        orig = data_float[idx]
        stored = sz_data['outliers'].get(idx, 'MISSING')
        dut._log.info(f"  Outlier[{idx}]: original={orig:.10f}, stored={stored}")

    reconstructed = lorenzo_reconstruct_hw(
        codes,
        sz_data['outliers'],
        SHIFT,
        sz_data['radius'],
        sz_data['n'],
        F,
        W
    )

    # Verify
    max_error = 0.0
    max_error_idx = 0
    num_over_bound = 0
    for i in range(n):
        error = abs(data_float[i] - reconstructed[i])
        if error > max_error:
            max_error = error
            max_error_idx = i
        if error > precision_float * 1.01:
            num_over_bound += 1

    # Show worst sample
    dut._log.info(f"Worst error at index {max_error_idx}: orig={data_float[max_error_idx]:.6f}, recon={reconstructed[max_error_idx]:.6f}")

    dut._log.info(f"\n=== Verification Results ===")
    dut._log.info(f"Max error: {max_error:.10f}")
    dut._log.info(f"Precision bound: {precision_float:.10f}")
    dut._log.info(f"Samples over bound: {num_over_bound}")

    # Compression stats
    original_bytes = n * (W // 8)
    compressed_bytes = os.path.getsize(sz_file)
    ratio = original_bytes / compressed_bytes
    dut._log.info(f"\n=== Compression Stats ===")
    dut._log.info(f"Original: {original_bytes} bytes")
    dut._log.info(f"Compressed: {compressed_bytes} bytes")
    dut._log.info(f"Ratio: {ratio:.2f}x")
    dut._log.info(f"Outliers: {len(hw_outliers)} ({100*len(hw_outliers)/n:.1f}%)")

    error_ok = max_error <= precision_float * 1.01
    assert error_ok, f"Reconstruction error {max_error} exceeds precision {precision_float}"
    dut._log.info("test_sz_file_c6h6 PASSED")
