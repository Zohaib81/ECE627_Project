"""
Test that compares all HW codes against SW reference.
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, ClockCycles
import csv
import os

# ─── Parameters ──────────────────────────────────────────────────────────────

FRAC_BITS = 55
K = 6
RADIUS = 512
WIDTH = 64
SHIFT = FRAC_BITS - K
CAPACITY = 2 * RADIUS
MASK = (1 << WIDTH) - 1


# ─── SW Reference Functions ──────────────────────────────────────────────────

def float_to_fixed(val, frac_bits, width):
    raw = int(round(val * (1 << frac_bits)))
    max_val = (1 << (width - 1)) - 1
    min_val = -(1 << (width - 1))
    return max(min_val, min(max_val, raw))


def to_unsigned(val, width):
    return val & ((1 << width) - 1)


def to_signed(val, width):
    if val >= (1 << (width - 1)):
        return val - (1 << width)
    return val


def trunc_toward_zero(val):
    if val >= 0:
        return val >> 1
    else:
        return (val >> 1) + 1 if val & 1 else val >> 1


def sw_quantize(diff_raw):
    """SW quantization - returns (code_bullet, is_quantizable, quant_diff)"""
    abs_diff = -diff_raw if diff_raw < 0 else diff_raw
    code_circle = (abs_diff >> SHIFT) + 1
    capacity_ok = code_circle < CAPACITY

    signed_code = -code_circle if diff_raw < 0 else code_circle
    half = trunc_toward_zero(signed_code)
    code_bullet = half + RADIUS
    doubled = half << 1
    quant_diff = doubled << SHIFT

    # Overbound check
    recon_error = abs(quant_diff - diff_raw)
    precision = 1 << SHIFT
    overbound_ok = recon_error <= precision

    is_quantizable = capacity_ok and overbound_ok

    return code_bullet, is_quantizable, quant_diff


def run_sw_pipeline(data_raw):
    """Run SW pipeline, return codes."""
    codes = []
    pred_raw = 0

    for i, d_ori in enumerate(data_raw):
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

        # Outlier
        codes.append(0)
        pred_raw = d_ori

    return codes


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
async def test_all_codes(dut):
    """Check all HW codes match SW codes."""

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
    dut._log.info(f"SW codes: {len(sw_codes)}")
    dut._log.info(f"SW outliers (code=0): {sum(1 for c in sw_codes if c == 0)}")

    # Collect HW codes
    hw_codes = []
    input_idx = 0

    async def collect_codes():
        while True:
            await RisingEdge(dut.clk)
            if int(dut.u_quantize.code_valid.value) == 1:
                code = int(dut.u_quantize.code_bullet.value)
                is_quant = int(dut.u_quantize.is_quantizable.value)
                # Code sent to Huffman: code_bullet if is_quant else 0
                huffman_code = code if is_quant else 0
                hw_codes.append(huffman_code)

    # Start code collector
    code_collector = cocotb.start_soon(collect_codes())

    # Drive all inputs
    for i, d_raw in enumerate(data_raw):
        # Wait for ready
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            timeout += 1
            if timeout > 1000:
                dut._log.error(f"Timeout waiting for data_ready at sample {i}")
                assert False

        # Drive input
        dut.data_in.value = to_unsigned(d_raw, WIDTH)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0

        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Small delay between samples
        for _ in range(2):
            await RisingEdge(dut.clk)

    dut._log.info(f"All {len(data_raw)} samples sent, draining...")

    # Drain pipeline
    for _ in range(200):
        await RisingEdge(dut.clk)

    # Cancel collector
    code_collector.cancel()

    dut._log.info(f"HW codes collected: {len(hw_codes)}")
    dut._log.info(f"HW outliers (code=0): {sum(1 for c in hw_codes if c == 0)}")

    # Compare
    mismatches = 0
    for i in range(min(len(sw_codes), len(hw_codes))):
        if sw_codes[i] != hw_codes[i]:
            mismatches += 1
            if mismatches <= 20:
                dut._log.error(f"Code[{i}]: SW={sw_codes[i]}, HW={hw_codes[i]}")

    if len(sw_codes) != len(hw_codes):
        dut._log.error(f"Code count mismatch: SW={len(sw_codes)}, HW={len(hw_codes)}")

    if mismatches > 0:
        dut._log.error(f"Total mismatches: {mismatches}")

    # Show outlier indices
    sw_outlier_idx = [i for i, c in enumerate(sw_codes) if c == 0]
    hw_outlier_idx = [i for i, c in enumerate(hw_codes) if c == 0]
    dut._log.info(f"SW outlier indices: {sw_outlier_idx}")
    dut._log.info(f"HW outlier indices: {hw_outlier_idx}")

    assert len(hw_codes) == len(sw_codes), f"Code count mismatch: SW={len(sw_codes)}, HW={len(hw_codes)}"
    assert mismatches == 0, f"{mismatches} code mismatches"
