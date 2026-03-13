"""
SZ Compression Pipeline - Stage-by-Stage Output (Encode Only)

For EVERY data point, prints the input and output of each stage:
  Stage 1: Raw Input                 - raw bytes  -> float value
  Stage 2+3: Lorenzo + Quantization  - interleaved per-point with feedback loop
             Shows: feedback_in (reconstructed[i-1]) -> prediction -> diff
                    -> quantization code -> d_re (reconstructed) -> feedback_out
  Stage 4: Huffman Encode            - code -> codeword bits

The feedback loop is key: Lorenzo predicts from RECONSTRUCTED (not original)
values. Each point's d_re becomes the feedback input for the next point.

Supports fp32 and fp64 input datasets. Includes a spike dataset with outliers.
"""

import numpy as np
import sys
import os
from sz_advanced import (
    quantization_code_advanced,
    quantization_decode_advanced,
    huffman_encode,
    RADIUS,
    CAPACITY,
    ENCODE_TABLE,
)

N_POINTS = 32
OUTPUT_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sz_stages_output.txt")


# ── helpers ──────────────────────────────────────────────────────────────────

def _header(title):
    w = 90
    print(f"\n{'=' * w}")
    print(f"  {title}")
    print(f"{'=' * w}")


def _sep(w=88):
    print(f"  {'-' * w}")


# ── dataset generators ───────────────────────────────────────────────────────

def generate_datasets():
    """Return dict of {name: (data_array, dtype_name, dims)}.
    32 points each. Includes a spike dataset that forces outliers."""
    np.random.seed(42)
    datasets = {}

    # ── fp32 datasets ────────────────────────────────────────────────────
    x = np.linspace(0, 2 * np.pi, N_POINTS)
    datasets["fp32_sine_1d"] = (
        np.sin(x).astype(np.float32), "float32", None
    )

    # Spike dataset: smooth ramp with huge spikes that exceed quantization capacity
    ramp = np.linspace(0, 1, N_POINTS).astype(np.float32)
    ramp[7]  = 100.0   # huge spike -> outlier
    ramp[15] = -80.0   # huge negative spike -> outlier
    ramp[23] = 200.0   # another spike -> outlier
    datasets["fp32_spikes_1d"] = (
        ramp.astype(np.float32), "float32", None
    )

    # ── fp64 datasets ────────────────────────────────────────────────────
    datasets["fp64_sine_1d"] = (
        np.sin(x).astype(np.float64), "float64", None
    )

    # Same spike data in fp64
    datasets["fp64_spikes_1d"] = (
        ramp.astype(np.float64), "float64", None
    )

    return datasets


# ── stage 1 ──────────────────────────────────────────────────────────────────

def stage1_input(data, dtype_name, dims):
    """Stage 1: raw bytes -> float value, for every point."""
    _header("STAGE 1 : RAW INPUT DATA")
    n = len(data)
    is_2d = dims is not None and len(dims) == 2
    bytes_per = data.dtype.itemsize

    print(f"  dtype  : {dtype_name}  ({bytes_per} bytes/element)")
    print(f"  shape  : {'%d x %d' % (dims[0], dims[1]) if is_2d else '1D (%d)' % n}")
    print(f"  total  : {n} elements, {data.nbytes} bytes")
    print()

    print(f"  {'idx':>5s}  {'raw bytes (hex)':>24s}  -->  {'float value':>18s}")
    _sep()
    for i in range(n):
        raw = data[i].tobytes().hex()
        spaced = " ".join(raw[k:k+2] for k in range(0, len(raw), 2))
        print(f"  {i:5d}  {spaced:>24s}  -->  {float(data[i]):18.10g}")


# ── stage 2+3 combined: Lorenzo + Quantization with feedback ─────────────────

def stage2_3_lorenzo_quantize(data, precision, dims):
    """
    Stage 2+3 interleaved: for each point, show:
      INPUT:  feedback_in = reconstructed value from previous point(s)
      STAGE 2 OUTPUT: prediction (from feedback_in), diff = original - pred
      STAGE 3 OUTPUT: quantization code, d_re, |err|, status
      FEEDBACK OUT:   d_re written back (becomes feedback_in for next point)

    This is the actual SZ algorithm — prediction uses RECONSTRUCTED values,
    not originals. The feedback loop is:
        reconstructed[i-1] -> predict[i] -> diff[i] -> quantize -> d_re[i]
                                                                     |
                                                                     v
                                                          reconstructed[i] = d_re[i]
                                                                     |
                                                         (fed to predict[i+1])
    """
    _header("STAGE 2+3 : LORENZO PREDICTION + QUANTIZATION  (feedback loop)")

    n = len(data)
    is_2d = dims is not None and len(dims) == 2

    print(f"  precision (abs eb) : {precision:.6g}")
    print(f"  radius             : {RADIUS}")
    print(f"  capacity           : {CAPACITY}")

    if is_2d:
        rows, cols = dims
        print(f"  predictor          : 2D Lorenzo")
        print(f"  formula            : pred = d_re(x,y-1) + d_re(x-1,y) - d_re(x-1,y-1)")
    else:
        print(f"  predictor          : 1D Lorenzo")
        print(f"  formula            : pred = reconstructed[i-1]")

    print()
    print(f"  FEEDBACK LOOP: reconstructed[i] feeds into prediction[i+1]")
    print()

    # column headers
    print(f"  {'idx':>5s}"
          f"  {'d_ori':>12s}"
          f"  {'feedback_in':>12s}"
          f"  {'pred':>12s}"
          f"  {'diff':>12s}"
          f"  {'code':>6s}"
          f"  {'d_re':>12s}"
          f"  {'|err|':>10s}"
          f"  {'status':>7s}")
    _sep()

    codes = np.zeros(n, dtype=np.uint16)
    outliers = {}
    reconstructed = np.zeros(n, dtype=np.float64)
    predictions = np.zeros(n, dtype=np.float64)
    diffs_arr = np.zeros(n, dtype=np.float64)

    if is_2d:
        rows, cols = dims
        rec_2d = np.zeros((rows, cols), dtype=np.float64)
        data_2d = data.reshape(rows, cols)
        idx = 0
        for i in range(rows):
            for j in range(cols):
                dori = float(data_2d[i, j])

                # Lorenzo prediction from RECONSTRUCTED neighbours
                if i == 0 and j == 0:
                    pred = 0.0
                    fb_in = 0.0
                elif i == 0:
                    pred = rec_2d[i, j - 1]
                    fb_in = rec_2d[i, j - 1]
                elif j == 0:
                    pred = rec_2d[i - 1, j]
                    fb_in = rec_2d[i - 1, j]
                else:
                    pred = (rec_2d[i, j - 1]
                            + rec_2d[i - 1, j]
                            - rec_2d[i - 1, j - 1])
                    fb_in = rec_2d[i, j - 1]  # show left neighbour as primary

                diff = dori - pred
                predictions[idx] = pred
                diffs_arr[idx] = diff

                # Quantization
                code_bullet, is_quantizable = quantization_code_advanced(
                    diff, precision, CAPACITY, RADIUS
                )

                if is_quantizable:
                    decoded_diff = quantization_decode_advanced(code_bullet, RADIUS, precision)
                    dre = pred + decoded_diff
                    if abs(dre - dori) <= precision:
                        codes[idx] = code_bullet
                        rec_2d[i, j] = dre
                        reconstructed[idx] = dre
                        err = abs(dre - dori)
                        print(f"  {idx:5d}"
                              f"  {dori:12.6g}"
                              f"  {fb_in:12.6g}"
                              f"  {pred:12.6g}"
                              f"  {diff:12.6g}"
                              f"  {code_bullet:6d}"
                              f"  {dre:12.6g}"
                              f"  {err:10.2e}"
                              f"  {'OK':>7s}")
                        idx += 1
                        continue

                # Outlier
                codes[idx] = 0
                outliers[idx] = dori
                rec_2d[i, j] = dori
                reconstructed[idx] = dori
                print(f"  {idx:5d}"
                      f"  {dori:12.6g}"
                      f"  {fb_in:12.6g}"
                      f"  {pred:12.6g}"
                      f"  {diff:12.6g}"
                      f"  {'0':>6s}"
                      f"  {dori:12.6g}"
                      f"  {'--':>10s}"
                      f"  {'OUTLIER':>7s}")
                idx += 1
    else:
        for i in range(n):
            dori = float(data[i])

            # Lorenzo prediction from RECONSTRUCTED previous value
            if i == 0:
                pred = 0.0
                fb_in = 0.0
            else:
                pred = reconstructed[i - 1]
                fb_in = reconstructed[i - 1]

            diff = dori - pred
            predictions[i] = pred
            diffs_arr[i] = diff

            # Quantization
            code_bullet, is_quantizable = quantization_code_advanced(
                diff, precision, CAPACITY, RADIUS
            )

            if is_quantizable:
                decoded_diff = quantization_decode_advanced(code_bullet, RADIUS, precision)
                dre = pred + decoded_diff
                if abs(dre - dori) <= precision:
                    codes[i] = code_bullet
                    reconstructed[i] = dre
                    err = abs(dre - dori)
                    print(f"  {i:5d}"
                          f"  {dori:12.6g}"
                          f"  {fb_in:12.6g}"
                          f"  {pred:12.6g}"
                          f"  {diff:12.6g}"
                          f"  {code_bullet:6d}"
                          f"  {dre:12.6g}"
                          f"  {err:10.2e}"
                          f"  {'OK':>7s}")
                    continue

            # Outlier: write back original value
            codes[i] = 0
            outliers[i] = dori
            reconstructed[i] = dori
            print(f"  {i:5d}"
                  f"  {dori:12.6g}"
                  f"  {fb_in:12.6g}"
                  f"  {pred:12.6g}"
                  f"  {diff:12.6g}"
                  f"  {'0':>6s}"
                  f"  {dori:12.6g}"
                  f"  {'--':>10s}"
                  f"  {'OUTLIER':>7s}")

    # summary
    num_outliers = len(outliers)
    print()
    print(f"  quantized : {n - num_outliers} / {n}  ({100*(n - num_outliers)/n:.1f}%)")
    print(f"  outliers  : {num_outliers}")
    if num_outliers > 0:
        print(f"  outlier indices : {sorted(outliers.keys())}")
        print(f"  outlier values  : {[outliers[k] for k in sorted(outliers.keys())]}")
    print()
    print(f"  Note: 'feedback_in' = reconstructed[i-1] which is the d_re (or d_ori")
    print(f"  for outliers) from the PREVIOUS point. This is what the Lorenzo")
    print(f"  predictor uses -- NOT the original value. That's the feedback loop.")

    return codes, outliers, reconstructed


# ── stage 4 ──────────────────────────────────────────────────────────────────

def stage4_huffman(codes):
    """Stage 4: code -> huffman codeword bits, for every point."""
    _header("STAGE 4 : HUFFMAN ENCODING")
    n = len(codes)
    print()

    print(f"  {'idx':>5s}  {'INPUT: code':>12s}  -->  "
          f"{'bits':>5s}  {'OUTPUT: codeword (binary)':s}")
    _sep()

    total_bits = 0
    for i in range(n):
        code = codes[i]
        codeword, length = ENCODE_TABLE[code]
        bits_str = format(codeword, f'0{length}b')
        total_bits += length
        print(f"  {i:5d}  {code:12d}  -->  "
              f"{length:5d}  {bits_str}")

    # produce the actual bitstream
    bitstream, padding_bits = huffman_encode(codes)

    compressed_bits = len(bitstream) * 8
    if padding_bits > 0 and padding_bits < 8:
        compressed_bits -= (8 - padding_bits)

    print()
    print(f"  total codeword bits   : {total_bits}")
    print(f"  bitstream bytes       : {len(bitstream)}")
    print(f"  padding bits          : {padding_bits}")
    print(f"  raw size (16-bit)     : {n * 2} bytes  ({n * 16} bits)")
    print(f"  avg bits/code         : {total_bits / n:.2f}")
    if total_bits > 0:
        print(f"  code-level ratio      : {(n * 16) / total_bits:.2f}x")

    # full bitstream hex dump
    hex_str = bitstream.hex()
    spaced = " ".join(hex_str[k:k+2] for k in range(0, len(hex_str), 2))
    print(f"\n  Full bitstream (hex):")
    line = "    "
    for byte_hex in spaced.split():
        if len(line) + 3 > 90:
            print(line)
            line = "    "
        line += byte_hex + " "
    if line.strip():
        print(line)

    return bitstream, padding_bits


# ── main pipeline ────────────────────────────────────────────────────────────

def run_pipeline(name, data, dtype_name, dims, error_bound=0.001):
    """Run all 4 stages on one dataset, printing inputs/outputs for every point."""
    n = len(data)

    print(f"\n{'#' * 90}")
    print(f"#  DATASET: {name}")
    print(f"#  error_bound = {error_bound}  |  dtype = {dtype_name}  |  elements = {n}")
    print(f"{'#' * 90}")

    # absolute error bound
    data_min = float(np.min(data))
    data_max = float(np.max(data))
    data_range = data_max - data_min
    abs_eb = error_bound * data_range
    print(f"\n  data range : [{data_min:.6g}, {data_max:.6g}]  (range = {data_range:.6g})")
    print(f"  rel eb     : {error_bound}")
    print(f"  abs eb     : {abs_eb:.6g}")

    # Stage 1: raw bytes -> float
    stage1_input(data, dtype_name, dims)

    # Stage 2+3: Lorenzo + Quantization with feedback loop
    codes, outliers, reconstructed = stage2_3_lorenzo_quantize(
        data, abs_eb, dims
    )

    # Stage 4: code -> huffman bits
    bitstream, padding = stage4_huffman(codes)

    # Final summary
    _header("ENCODE SUMMARY")
    raw_bytes = data.nbytes
    huffman_bytes = len(bitstream)
    outlier_bytes = len(outliers) * 12
    header_bytes = 42
    total_compressed = header_bytes + huffman_bytes + outlier_bytes
    ratio = raw_bytes / total_compressed if total_compressed > 0 else float('inf')

    print(f"  raw input         : {raw_bytes} bytes")
    print(f"  header (approx)   : {header_bytes} bytes")
    print(f"  huffman bitstream : {huffman_bytes} bytes")
    print(f"  outlier data      : {outlier_bytes} bytes  ({len(outliers)} outliers)")
    print(f"  total compressed  : {total_compressed} bytes")
    print(f"  compression ratio : {ratio:.2f}x")
    print()


def main():
    # Redirect all output to a text file
    outpath = OUTPUT_FILE
    with open(outpath, 'w') as f:
        old_stdout = sys.stdout
        sys.stdout = f

        datasets = generate_datasets()

        for name, (data, dtype_name, dims) in datasets.items():
            # Spike datasets need a tight error bound to force outliers,
            # because the relative bound scales with the huge data range.
            if "spikes" in name:
                eb = 0.000001
            else:
                eb = 0.001
            run_pipeline(name, data, dtype_name, dims, error_bound=eb)

        sys.stdout = old_stdout

    size = os.path.getsize(outpath)
    print(f"Output written to: {outpath}  ({size} bytes)")


if __name__ == "__main__":
    main()
