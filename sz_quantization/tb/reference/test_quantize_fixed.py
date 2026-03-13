"""
Generate Q8.24 fixed-point test vectors for sz_quantize.sv verification.

Traces every intermediate signal so you can compare against Verilog simulation.

Key insight: in Q8.24 fixed-point, the real value is raw_integer / 2^24.
Division by precision (2^-K) is a RIGHT shift by (FRAC_BITS - K), not left by K.

So the SV module parameter K must be set to (FRAC_BITS - K_actual) to get
a right shift, OR we fix the SV module to use a right shift directly.

Here we model the corrected version: shift = FRAC_BITS - K
"""

import numpy as np

# Parameters
FRAC_BITS = 24
WIDTH = 32
K_ACTUAL = 10          # precision = 2^(-K_ACTUAL) in real domain
SHIFT = FRAC_BITS - K_ACTUAL  # = 14, the actual right-shift in fixed-point
RADIUS = 512
CAPACITY = 2 * RADIUS

PRECISION = 2 ** (-K_ACTUAL)  # ~0.000977


def float_to_q824(val):
    """Convert float to Q8.24 signed integer."""
    raw = int(round(val * (1 << FRAC_BITS)))
    # Clamp to signed 32-bit
    if raw >= (1 << (WIDTH - 1)):
        raw = (1 << (WIDTH - 1)) - 1
    if raw < -(1 << (WIDTH - 1)):
        raw = -(1 << (WIDTH - 1))
    return raw


def q824_to_float(raw):
    """Convert Q8.24 signed integer back to float."""
    return raw / (1 << FRAC_BITS)


def trunc_toward_zero(val):
    """Integer division by 2, truncating toward zero (matching Python int(x/2))."""
    if val >= 0:
        return val >> 1
    else:
        # For negative odd: -5 >> 1 = -3 in Python (toward -inf)
        # We want -2 (toward zero), so add 1 when odd
        if val & 1:
            return (val >> 1) + 1
        else:
            return val >> 1


def arith_right_shift_toward_zero(val, shift):
    """Arithmetic right shift with truncation toward zero."""
    if shift == 0:
        return val
    if val >= 0:
        return val >> shift
    else:
        # Check if any bits are being shifted out
        mask = (1 << shift) - 1
        if val & mask:
            return (val >> shift) + 1
        else:
            return val >> shift


def sz_quantize_fixed(diff_raw):
    """
    Emulate sz_quantize.sv in pure fixed-point integer arithmetic.

    For Q8.24: |diff| / precision = |diff_raw| >> SHIFT  (where SHIFT = FRAC - K)

    Input:  diff as Q8.24 raw integer
    Output: dict with every intermediate signal value
    """
    trace = {"diff": diff_raw}

    # abs_diff
    abs_diff = -diff_raw if diff_raw < 0 else diff_raw
    trace["abs_diff"] = abs_diff

    # code_circle = (abs_diff >> SHIFT) + 1
    # This is floor(|diff| / precision) + 1 in fixed-point
    code_circle = (abs_diff >> SHIFT) + 1
    trace["code_circle"] = code_circle

    # is_quantizable
    is_quantizable = 1 if code_circle < CAPACITY else 0
    trace["is_quantizable"] = is_quantizable

    # signed_code
    if diff_raw < 0:
        signed_code = -code_circle
    else:
        signed_code = code_circle
    trace["signed_code"] = signed_code

    # half = trunc_toward_zero(signed_code / 2)
    half = trunc_toward_zero(signed_code)
    trace["half"] = half

    # code_bullet = half + RADIUS
    code_bullet = half + RADIUS
    trace["code_bullet"] = code_bullet

    # quant_diff = half * 2 * precision = (half << 1) << SHIFT in Q8.24
    # Because precision = 2^(-K), and in Q8.24: precision_raw = 2^(FRAC-K) = 2^SHIFT
    # So: 2 * half * precision_raw = half << (SHIFT + 1)
    doubled = half << 1
    quant_diff = doubled << SHIFT   # multiply by precision in Q8.24
    trace["doubled"] = doubled
    trace["quant_diff"] = quant_diff

    return trace


def run_sz_pipeline_fixed(data_float, precision_float):
    """
    Run the full SZ prediction + quantization in Q8.24 fixed-point.
    Returns trace for each element.
    """
    n = len(data_float)

    # Convert all data to Q8.24
    data_raw = [float_to_q824(v) for v in data_float]

    traces = []
    pred_raw = 0  # feedback register, starts at 0
    precision_raw = 1 << SHIFT  # precision in Q8.24 = 2^(FRAC-K)

    for i in range(n):
        d_ori_raw = data_raw[i]

        # diff = d_ori - pred
        diff_raw = d_ori_raw - pred_raw

        # Quantize
        t = sz_quantize_fixed(diff_raw)
        t["idx"] = i
        t["d_ori"] = d_ori_raw
        t["d_ori_float"] = q824_to_float(d_ori_raw)
        t["pred"] = pred_raw
        t["pred_float"] = q824_to_float(pred_raw)
        t["diff_float"] = q824_to_float(diff_raw)
        t["quant_diff_float"] = q824_to_float(t["quant_diff"])

        # Reconstruct d_re
        if t["is_quantizable"]:
            d_re_raw = pred_raw + t["quant_diff"]
            t["d_re"] = d_re_raw
            t["d_re_float"] = q824_to_float(d_re_raw)

            # Overbound check: |d_re - d_ori| <= precision
            error_raw = d_re_raw - d_ori_raw
            abs_error_raw = abs(error_raw)
            overbound_ok = abs_error_raw <= precision_raw
            t["error"] = error_raw
            t["error_float"] = q824_to_float(error_raw)
            t["abs_error_float"] = q824_to_float(abs_error_raw)
            t["overbound_ok"] = 1 if overbound_ok else 0

            if overbound_ok:
                t["status"] = "OK"
                pred_raw = d_re_raw  # feedback
            else:
                t["status"] = "OUTLIER (overbound)"
                t["code_bullet"] = 0
                pred_raw = d_ori_raw  # feedback = original
        else:
            t["d_re"] = d_ori_raw
            t["d_re_float"] = q824_to_float(d_ori_raw)
            t["error"] = 0
            t["error_float"] = 0.0
            t["abs_error_float"] = 0.0
            t["overbound_ok"] = 0
            t["status"] = "OUTLIER (capacity)"
            t["code_bullet"] = 0
            pred_raw = d_ori_raw  # feedback = original

        traces.append(t)

    return traces


def print_traces(traces):
    """Print traces in a format matching sz_stages_output.txt."""
    print(f"{'='*120}")
    print(f"  Q8.24 FIXED-POINT QUANTIZATION TRACE  (K={K_ACTUAL}, SHIFT={SHIFT}, RADIUS={RADIUS}, FRAC_BITS={FRAC_BITS})")
    print(f"  precision = 2^(-{K_ACTUAL}) = {PRECISION}")
    print(f"  precision in Q8.24 = {1 << SHIFT}")
    print(f"{'='*120}")

    # Header
    print(f"\n  {'idx':>3}  {'d_ori(f)':>12}  {'pred(f)':>12}  {'diff(f)':>12}  "
          f"{'code':>5}  {'quant_diff(f)':>14}  {'d_re(f)':>12}  {'err(f)':>10}  {'status'}")
    print(f"  {'-'*110}")

    for t in traces:
        print(f"  {t['idx']:>3}  "
              f"{t['d_ori_float']:>12.6f}  "
              f"{t['pred_float']:>12.6f}  "
              f"{t['diff_float']:>12.6f}  "
              f"{t['code_bullet']:>5}  "
              f"{t['quant_diff_float']:>14.6f}  "
              f"{t['d_re_float']:>12.6f}  "
              f"{t['abs_error_float']:>10.6f}  "
              f"{t['status']}")

    # Detailed hex trace for Verilog comparison
    print(f"\n{'='*120}")
    print(f"  VERILOG COMPARISON VECTORS (all values as 32-bit hex, signed Q8.24)")
    print(f"{'='*120}")
    print(f"\n  {'idx':>3}  {'diff':>12}  {'abs_diff':>12}  {'code_circle':>12}  "
          f"{'signed_code':>12}  {'half':>12}  {'code_bullet':>5}  {'doubled':>12}  "
          f"{'quant_diff':>12}  {'quant':>5}")
    print(f"  {'-'*120}")

    for t in traces:
        def to_hex32(v):
            return f"{v & 0xFFFFFFFF:08x}"

        print(f"  {t['idx']:>3}  "
              f"{to_hex32(t['diff']):>12}  "
              f"{to_hex32(t['abs_diff']):>12}  "
              f"{to_hex32(t['code_circle']):>12}  "
              f"{to_hex32(t['signed_code']):>12}  "
              f"{to_hex32(t['half']):>12}  "
              f"{t['code_bullet']:>5}  "
              f"{to_hex32(t['doubled']):>12}  "
              f"{to_hex32(t['quant_diff']):>12}  "
              f"{t['is_quantizable']:>5}")


def sz_dequantize_fixed(code_bullet):
    """
    Decode-side: given code_bullet, recover quant_diff in Q8.24.
    This is what the decoder does (no access to original diff).
    """
    trace = {"code_bullet": code_bullet}

    # half = code_bullet - RADIUS
    half = code_bullet - RADIUS
    trace["half"] = half

    # doubled = half * 2
    doubled = half << 1
    trace["doubled"] = doubled

    # quant_diff = doubled << SHIFT  (multiply by precision in Q8.24)
    quant_diff = doubled << SHIFT
    trace["quant_diff"] = quant_diff
    trace["quant_diff_float"] = q824_to_float(quant_diff)

    return trace


def run_roundtrip_test(data_float):
    """
    Full encode → decode round-trip test.
    Encodes each point, then decodes from code_bullet only, verifies match.
    """
    n = len(data_float)
    data_raw = [float_to_q824(v) for v in data_float]
    precision_raw = 1 << SHIFT

    enc_pred_raw = 0   # encoder feedback register
    dec_pred_raw = 0   # decoder feedback register
    results = []

    for i in range(n):
        d_ori_raw = data_raw[i]

        # === ENCODER ===
        enc_diff_raw = d_ori_raw - enc_pred_raw
        enc = sz_quantize_fixed(enc_diff_raw)

        is_outlier = False
        if enc["is_quantizable"]:
            enc_d_re = enc_pred_raw + enc["quant_diff"]
            error_raw = abs(enc_d_re - d_ori_raw)
            if error_raw <= precision_raw:
                code_out = enc["code_bullet"]
                enc_pred_raw = enc_d_re  # feedback
            else:
                code_out = 0
                is_outlier = True
                enc_pred_raw = d_ori_raw
        else:
            code_out = 0
            is_outlier = True
            enc_pred_raw = d_ori_raw

        # === DECODER (only sees code_bullet and outlier values) ===
        if code_out == 0:
            # Outlier: decoder uses stored original value
            dec_d_re = d_ori_raw
            dec_pred_raw = d_ori_raw
            dec = {"code_bullet": 0, "half": 0, "doubled": 0,
                   "quant_diff": 0, "quant_diff_float": 0.0}
        else:
            dec = sz_dequantize_fixed(code_out)
            dec_d_re = dec_pred_raw + dec["quant_diff"]
            dec_pred_raw = dec_d_re

        # === VERIFY ===
        enc_d_re_val = enc_pred_raw if not is_outlier else d_ori_raw
        match = (enc_d_re_val == dec_d_re) if not is_outlier else True
        orig_err = abs(q824_to_float(dec_d_re) - data_float[i])

        results.append({
            "idx": i,
            "d_ori_float": q824_to_float(d_ori_raw),
            "code": code_out,
            "is_outlier": is_outlier,
            "enc_d_re_float": q824_to_float(enc_d_re_val),
            "dec_d_re_float": q824_to_float(dec_d_re),
            "enc_d_re_raw": enc_d_re_val,
            "dec_d_re_raw": dec_d_re,
            "match": match,
            "orig_err": orig_err,
        })

    return results


def print_roundtrip(results, label):
    """Print encode/decode round-trip comparison."""
    print(f"\n{'='*100}")
    print(f"  ENCODE/DECODE ROUND-TRIP: {label}")
    print(f"{'='*100}")
    print(f"\n  {'idx':>3}  {'d_ori':>12}  {'code':>5}  {'outlier':>7}  "
          f"{'enc_d_re':>12}  {'dec_d_re':>12}  {'match':>5}  {'orig_err':>10}")
    print(f"  {'-'*85}")

    all_match = True
    max_err = 0.0
    for r in results:
        status = "OK" if r["match"] else "FAIL"
        if not r["match"]:
            all_match = False
        max_err = max(max_err, r["orig_err"])
        print(f"  {r['idx']:>3}  "
              f"{r['d_ori_float']:>12.6f}  "
              f"{r['code']:>5}  "
              f"{'YES' if r['is_outlier'] else 'no':>7}  "
              f"{r['enc_d_re_float']:>12.6f}  "
              f"{r['dec_d_re_float']:>12.6f}  "
              f"{status:>5}  "
              f"{r['orig_err']:>10.6f}")

    print(f"\n  Encoder/Decoder match: {'ALL PASS' if all_match else 'MISMATCH DETECTED'}")
    print(f"  Max reconstruction error: {max_err:.6f}  (precision = {PRECISION:.6f})")
    outlier_count = sum(1 for r in results if r["is_outlier"])
    print(f"  Outliers: {outlier_count} / {len(results)}")


def main():
    datasets = {
        "sine wave (8 pts)": np.sin(np.linspace(0, np.pi, 8)).astype(np.float32),
        "ramp with spike (8 pts)": np.array([0.0, 0.1, 0.2, 0.3, 50.0, 0.5, 0.6, 0.7], dtype=np.float32),
        "negative values (8 pts)": np.array([0.5, 0.2, -0.1, -0.4, -0.3, 0.0, 0.3, 0.1], dtype=np.float32),
        "edge cases": np.array([0.0, 0.0, PRECISION * 0.5, -PRECISION * 0.5,
                                127.0, -127.0, 0.001, -0.001], dtype=np.float32),
        "longer sine (32 pts)": np.sin(np.linspace(0, 4 * np.pi, 32)).astype(np.float32),
    }

    # Part 1: Detailed encode trace (for HW verification vectors)
    print(f"\n{'#'*120}")
    print(f"#  PART 1: DETAILED ENCODE TRACES (for Verilog signal comparison)")
    print(f"{'#'*120}")

    for name, data in list(datasets.items())[:3]:
        print(f"\n{'#'*120}")
        print(f"#  {name}")
        print(f"{'#'*120}")
        traces = run_sz_pipeline_fixed(data, PRECISION)
        print_traces(traces)

    # Part 2: Encode/Decode round-trip verification
    print(f"\n\n{'#'*120}")
    print(f"#  PART 2: ENCODE/DECODE ROUND-TRIP VERIFICATION")
    print(f"{'#'*120}")

    for name, data in datasets.items():
        results = run_roundtrip_test(data)
        print_roundtrip(results, name)


if __name__ == "__main__":
    main()
