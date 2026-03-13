"""
Generate golden reference files for sz_quantize.sv verification.

Produces one golden .mem file per configuration (Q8.24, Q8.55, etc.)
containing the full SZ pipeline trace: for each sample, the diff input
and all expected outputs (code_bullet, is_quantizable, quant_diff),
plus pipeline-level signals (d_ori, pred, d_re, status).

The cocotb TB loads this file and compares every DUT output cycle-by-cycle.

File format (one hex line per sample, space-separated fields):
  diff  code_bullet  is_quantizable  quant_diff  d_ori  pred  d_re  status
  (hex) (dec)        (0/1)           (hex)       (hex)  (hex) (hex) (0=OK,1=OUTLIER)

Usage:
  python gen_golden.py                  # generates both Q8.24 and Q8.55
  python gen_golden.py --frac 55 --k 6  # custom config
"""

import csv
import os
import argparse

def trunc_toward_zero(val):
    """Integer division by 2, truncating toward zero."""
    if val >= 0:
        return val >> 1
    else:
        return (val >> 1) + 1 if val & 1 else val >> 1


def float_to_fixed(val, frac_bits, width):
    """Convert float to Q-format signed integer."""
    raw = int(round(val * (1 << frac_bits)))
    max_val = (1 << (width - 1)) - 1
    min_val = -(1 << (width - 1))
    if raw > max_val:
        raw = max_val
    if raw < min_val:
        raw = min_val
    return raw


def to_hex(val, width):
    """Signed int to unsigned hex string."""
    nibbles = width // 4
    return f'{val & ((1 << width) - 1):0{nibbles}X}'


def sz_quantize_ref(diff_raw, shift, radius, capacity):
    """
    Python reference model — exact match to sz_quantize.sv.
    Returns dict of all intermediate and output signals.
    """
    abs_diff = -diff_raw if diff_raw < 0 else diff_raw
    code_circle = (abs_diff >> shift) + 1
    is_quantizable = 1 if code_circle < capacity else 0

    signed_code = -code_circle if diff_raw < 0 else code_circle
    half = trunc_toward_zero(signed_code)
    code_bullet = half + radius

    doubled = half << 1
    quant_diff = doubled << shift

    return {
        'code_bullet': code_bullet,
        'is_quantizable': is_quantizable,
        'quant_diff': quant_diff,
    }


def generate_golden(frac_bits, width, k, radius, data_float, out_path):
    """Run full fixed-point SZ pipeline and write golden reference file."""
    shift = frac_bits - k
    capacity = 2 * radius
    precision_raw = 1 << shift
    n = len(data_float)
    code_mask = (1 << (capacity - 1).bit_length() + 1) - 1

    # Convert to fixed-point
    data_raw = [float_to_fixed(v, frac_bits, width) for v in data_float]

    pred_raw = 0
    lines = []

    for i in range(n):
        d_ori_raw = data_raw[i]
        diff_raw = d_ori_raw - pred_raw

        ref = sz_quantize_ref(diff_raw, shift, radius, capacity)

        # Pipeline-level: overbound check and feedback
        status = 1  # 1 = OUTLIER
        d_re_raw = d_ori_raw  # default: outlier stores original

        if ref['is_quantizable']:
            d_re_candidate = pred_raw + ref['quant_diff']
            error_raw = abs(d_re_candidate - d_ori_raw)
            if error_raw <= precision_raw:
                status = 0  # OK
                d_re_raw = d_re_candidate

        if status == 1:
            # Outlier: code_bullet forced to 0
            ref['code_bullet'] = 0
            d_re_raw = d_ori_raw

        # Write line: diff code_bullet is_quant quant_diff d_ori pred d_re status
        line = (f'{to_hex(diff_raw, width)} '
                f'{ref["code_bullet"]} '
                f'{ref["is_quantizable"]} '
                f'{to_hex(ref["quant_diff"], width)} '
                f'{to_hex(d_ori_raw, width)} '
                f'{to_hex(pred_raw, width)} '
                f'{to_hex(d_re_raw, width)} '
                f'{status}')
        lines.append(line)

        # Update feedback
        pred_raw = d_re_raw

    # Write file
    with open(out_path, 'w') as f:
        f.write(f'// Golden reference for sz_quantize.sv\n')
        f.write(f'// FRAC_BITS={frac_bits} WIDTH={width} K={k} RADIUS={radius}\n')
        f.write(f'// SHIFT={shift} CAPACITY={capacity} PRECISION_RAW={precision_raw}\n')
        f.write(f'// Samples: {n}\n')
        f.write(f'// Format: diff code_bullet is_quant quant_diff d_ori pred d_re status\n')
        f.write(f'//   diff/quant_diff/d_ori/pred/d_re: {width}-bit hex (unsigned representation)\n')
        f.write(f'//   code_bullet: decimal\n')
        f.write(f'//   is_quant: 0 or 1 (from quantizer, before overbound check)\n')
        f.write(f'//   status: 0=OK, 1=OUTLIER (after overbound check)\n')
        f.write(f'// Note: when status=1, code_bullet is forced to 0 (outlier marker)\n')
        f.write(f'//\n')
        for line in lines:
            f.write(line + '\n')

    # Stats
    num_outliers = sum(1 for l in lines if l.endswith(' 1'))
    print(f'  {os.path.basename(out_path)}: {n} samples, '
          f'{n - num_outliers} quantized, {num_outliers} outliers')

    return lines


def load_c6h6_data(csv_path):
    """Load C6H6(GT) column from CSV."""
    values = []
    with open(csv_path) as f:
        reader = csv.DictReader(f)
        for row in reader:
            values.append(float(row['C6H6(GT)']))
    return values


def main():
    parser = argparse.ArgumentParser(description='Generate golden reference for sz_quantize.sv')
    parser.add_argument('--frac', type=int, help='FRAC_BITS (default: generate both 24 and 55)')
    parser.add_argument('--k', type=int, help='K value')
    parser.add_argument('--width', type=int, help='WIDTH')
    parser.add_argument('--radius', type=int, default=512, help='RADIUS (default: 512)')
    args = parser.parse_args()

    proj_root = os.path.dirname(os.path.abspath(__file__))
    csv_path = os.path.join(proj_root, 'AirQualityUCI.csv')
    data_float = load_c6h6_data(csv_path)

    # Synthetic test datasets (same as existing TB tests)
    import numpy as np
    synthetic = {
        'sine8': list(np.sin(np.linspace(0, np.pi, 8)).astype(np.float64)),
        'spike8': [0.0, 0.1, 0.2, 0.3, 50.0, 0.5, 0.6, 0.7],
        'neg8': [0.5, 0.2, -0.1, -0.4, -0.3, 0.0, 0.3, 0.1],
        'sine32': list(np.sin(np.linspace(0, 4 * np.pi, 32)).astype(np.float64)),
    }

    if args.frac is not None:
        # Single custom config
        frac = args.frac
        width = args.width or (32 if frac <= 24 else 64)
        k = args.k or (10 if frac <= 24 else 6)
        configs = [(frac, width, k)]
    else:
        # Generate both standard configs
        configs = [
            (24, 32, 10),  # Q8.24
            (55, 64, 6),   # Q8.55
        ]

    golden_dir = os.path.join(proj_root, 'tb', 'golden')
    os.makedirs(golden_dir, exist_ok=True)

    for frac, width, k in configs:
        tag = f'q8_{frac}'
        print(f'\n=== Generating golden files for Q8.{frac} (WIDTH={width}, K={k}) ===')

        # Synthetic datasets
        for name, syn_data in synthetic.items():
            out_path = os.path.join(golden_dir, f'golden_{name}_{tag}.txt')
            generate_golden(frac, width, k, args.radius, syn_data, out_path)

        # C6H6(GT) full dataset
        out_path = os.path.join(golden_dir, f'golden_c6h6_{tag}.txt')
        generate_golden(frac, width, k, args.radius, data_float, out_path)

    print(f'\nAll golden files written to {golden_dir}/')


if __name__ == '__main__':
    main()
