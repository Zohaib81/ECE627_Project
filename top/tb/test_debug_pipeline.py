"""
Debug testbench to trace values through each pipeline stage.
Compares HW signals at each stage against SW reference.
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, ClockCycles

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
async def test_debug_first_samples(dut):
    """Debug first few samples through the pipeline."""

    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    await reset_dut(dut)

    # C6H6 first few values
    data_float = [11.881723488680304, 9.397164889581603, 8.997816871326798,
                  9.228796421407274, 6.518224]

    data_raw = [float_to_fixed(v, FRAC_BITS, WIDTH) for v in data_float]


@cocotb.test()
async def test_all_codes(dut):
    """Check all codes match SW."""
    import csv
    import os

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

    # SW reference computation
    sw_results = []
    pred_raw = 0
    for i, d_ori in enumerate(data_raw):
        diff_raw = d_ori - pred_raw
        code_bullet, is_quant, quant_diff = sw_quantize(diff_raw)

        if is_quant:
            d_re = pred_raw + quant_diff
            recon_error = abs(d_re - d_ori)
            precision = 1 << SHIFT
            if recon_error <= precision:
                recon = d_re
            else:
                is_quant = False
                recon = d_ori
        else:
            recon = d_ori

        sw_results.append({
            'i': i,
            'data': d_ori,
            'pred': pred_raw,
            'diff': diff_raw,
            'code': code_bullet if is_quant else 0,
            'is_quant': is_quant,
            'quant_diff': quant_diff,
            'recon': recon
        })
        pred_raw = recon

    dut._log.info("=" * 60)
    dut._log.info("SW Reference Values:")
    dut._log.info("=" * 60)
    for r in sw_results:
        dut._log.info(f"Sample {r['i']}:")
        dut._log.info(f"  data:       {r['data']:20d} (0x{to_unsigned(r['data'], WIDTH):016x})")
        dut._log.info(f"  pred:       {r['pred']:20d} (0x{to_unsigned(r['pred'], WIDTH):016x})")
        dut._log.info(f"  diff:       {r['diff']:20d} (0x{to_unsigned(r['diff'], WIDTH):016x})")
        dut._log.info(f"  code:       {r['code']}")
        dut._log.info(f"  is_quant:   {r['is_quant']}")
        dut._log.info(f"  quant_diff: {r['quant_diff']:20d}")
        dut._log.info(f"  recon:      {r['recon']:20d} (0x{to_unsigned(r['recon'], WIDTH):016x})")

    dut._log.info("=" * 60)
    dut._log.info("HW Pipeline Trace:")
    dut._log.info("=" * 60)

    # Track HW outputs
    hw_lorenzo_outputs = []
    hw_quant_outputs = []

    for i, d_raw in enumerate(data_raw):
        dut._log.info(f"\n--- Driving sample {i} ---")
        dut._log.info(f"Input data: {d_raw} (0x{to_unsigned(d_raw, WIDTH):016x})")

        # Wait for ready
        timeout = 0
        while int(dut.data_ready.value) == 0:
            await RisingEdge(dut.clk)
            timeout += 1
            if timeout > 100:
                dut._log.error("Timeout waiting for data_ready")
                assert False

        # Drive input
        dut.data_in.value = to_unsigned(d_raw, WIDTH)
        dut.data_valid.value = 1
        dut.first.value = 1 if i == 0 else 0

        await RisingEdge(dut.clk)
        dut.data_valid.value = 0
        dut.first.value = 0

        # Monitor Lorenzo output
        for _ in range(20):
            await RisingEdge(dut.clk)

            # Check Lorenzo output
            if int(dut.u_lorenzo.o_valid.value) == 1:
                lorenzo_diff = to_signed(int(dut.u_lorenzo.diff.value), WIDTH)
                lorenzo_pred = to_signed(int(dut.u_lorenzo.pred.value), WIDTH)
                lorenzo_data = to_signed(int(dut.u_lorenzo.data_out.value), WIDTH)

                dut._log.info(f"Lorenzo output:")
                dut._log.info(f"  diff:     {lorenzo_diff:20d} (0x{to_unsigned(lorenzo_diff, WIDTH):016x})")
                dut._log.info(f"  pred:     {lorenzo_pred:20d} (0x{to_unsigned(lorenzo_pred, WIDTH):016x})")
                dut._log.info(f"  data_out: {lorenzo_data:20d} (0x{to_unsigned(lorenzo_data, WIDTH):016x})")

                hw_lorenzo_outputs.append({
                    'diff': lorenzo_diff,
                    'pred': lorenzo_pred,
                    'data': lorenzo_data
                })

            # Check Quantizer output
            if int(dut.u_quantize.code_valid.value) == 1:
                code = int(dut.u_quantize.code_bullet.value)
                is_quant = int(dut.u_quantize.is_quantizable.value)

                dut._log.info(f"Quantizer code output:")
                dut._log.info(f"  code:     {code}")
                dut._log.info(f"  is_quant: {is_quant}")

            if int(dut.u_quantize.quant_valid.value) == 1:
                quant_diff = to_signed(int(dut.u_quantize.quant_diff.value), WIDTH)
                pred_out = to_signed(int(dut.u_quantize.pred_out.value), WIDTH)
                data_out = to_signed(int(dut.u_quantize.data_out.value), WIDTH)
                is_quant_fb = int(dut.u_quantize.is_quantizable_fb.value)

                dut._log.info(f"Quantizer feedback output:")
                dut._log.info(f"  quant_diff:      {quant_diff:20d}")
                dut._log.info(f"  pred_out:        {pred_out:20d}")
                dut._log.info(f"  data_out:        {data_out:20d}")
                dut._log.info(f"  is_quant_fb:     {is_quant_fb}")

                # Compute feedback value
                if is_quant_fb:
                    feedback = pred_out + quant_diff
                else:
                    feedback = data_out
                dut._log.info(f"  -> feedback:     {feedback:20d} (0x{to_unsigned(feedback, WIDTH):016x})")

                hw_quant_outputs.append({
                    'quant_diff': quant_diff,
                    'pred_out': pred_out,
                    'data_out': data_out,
                    'is_quant_fb': is_quant_fb,
                    'feedback': feedback
                })

    # Wait for pipeline to drain
    dut._log.info("\n--- Draining pipeline ---")
    for _ in range(50):
        await RisingEdge(dut.clk)

        if int(dut.u_lorenzo.o_valid.value) == 1:
            lorenzo_diff = to_signed(int(dut.u_lorenzo.diff.value), WIDTH)
            lorenzo_pred = to_signed(int(dut.u_lorenzo.pred.value), WIDTH)
            lorenzo_data = to_signed(int(dut.u_lorenzo.data_out.value), WIDTH)

            dut._log.info(f"Lorenzo output (drain):")
            dut._log.info(f"  diff:     {lorenzo_diff:20d}")
            dut._log.info(f"  pred:     {lorenzo_pred:20d}")
            dut._log.info(f"  data_out: {lorenzo_data:20d}")

            hw_lorenzo_outputs.append({
                'diff': lorenzo_diff,
                'pred': lorenzo_pred,
                'data': lorenzo_data
            })

        if int(dut.u_quantize.code_valid.value) == 1:
            code = int(dut.u_quantize.code_bullet.value)
            is_quant = int(dut.u_quantize.is_quantizable.value)
            dut._log.info(f"Quantizer code (drain): {code}, is_quant={is_quant}")

        if int(dut.u_quantize.quant_valid.value) == 1:
            quant_diff = to_signed(int(dut.u_quantize.quant_diff.value), WIDTH)
            pred_out = to_signed(int(dut.u_quantize.pred_out.value), WIDTH)
            data_out = to_signed(int(dut.u_quantize.data_out.value), WIDTH)
            is_quant_fb = int(dut.u_quantize.is_quantizable_fb.value)

            if is_quant_fb:
                feedback = pred_out + quant_diff
            else:
                feedback = data_out

            dut._log.info(f"Quantizer feedback (drain): feedback={feedback}")

            hw_quant_outputs.append({
                'quant_diff': quant_diff,
                'pred_out': pred_out,
                'data_out': data_out,
                'is_quant_fb': is_quant_fb,
                'feedback': feedback
            })

    # Compare
    dut._log.info("\n" + "=" * 60)
    dut._log.info("Comparison:")
    dut._log.info("=" * 60)

    for i, (sw, hw_l) in enumerate(zip(sw_results, hw_lorenzo_outputs)):
        dut._log.info(f"\nSample {i}:")

        diff_match = sw['diff'] == hw_l['diff']
        pred_match = sw['pred'] == hw_l['pred']
        data_match = sw['data'] == hw_l['data']

        dut._log.info(f"  diff:  SW={sw['diff']:20d}  HW={hw_l['diff']:20d}  {'OK' if diff_match else 'MISMATCH'}")
        dut._log.info(f"  pred:  SW={sw['pred']:20d}  HW={hw_l['pred']:20d}  {'OK' if pred_match else 'MISMATCH'}")
        dut._log.info(f"  data:  SW={sw['data']:20d}  HW={hw_l['data']:20d}  {'OK' if data_match else 'MISMATCH'}")

        if not (diff_match and pred_match and data_match):
            dut._log.error(f"  *** MISMATCH at sample {i} ***")

    dut._log.info("\nDone!")
