"""Test script for sz_advanced.py - generates test data and runs the full pipeline."""

import numpy as np
import os
from sz_advanced import compress, decompress, verify

TEST_DIR = os.path.dirname(os.path.abspath(__file__))


def generate_test_data():
    """Generate several synthetic float32 datasets."""
    np.random.seed(42)
    datasets = {}

    # 1D smooth sine wave (compresses well)
    x = np.linspace(0, 4 * np.pi, 1000)
    datasets["sine_1d"] = {
        "data": np.sin(x).astype(np.float32),
        "dims": None,
    }

    # 1D noisy ramp
    ramp = np.linspace(0, 100, 2000).astype(np.float32)
    ramp += np.random.normal(0, 0.5, len(ramp)).astype(np.float32)
    datasets["noisy_ramp_1d"] = {
        "data": ramp,
        "dims": None,
    }

    # 2D smooth gradient (50x50)
    rows, cols = 50, 50
    yy, xx = np.meshgrid(np.linspace(0, 1, cols), np.linspace(0, 1, rows))
    grad = (xx + yy).astype(np.float32)
    datasets["gradient_2d"] = {
        "data": grad.flatten(),
        "dims": [rows, cols],
    }

    # 2D sine pattern (40x60)
    rows, cols = 40, 60
    yy, xx = np.meshgrid(np.linspace(0, 2 * np.pi, cols),
                          np.linspace(0, 2 * np.pi, rows))
    pattern = (np.sin(xx) * np.cos(yy)).astype(np.float32)
    datasets["sine_2d"] = {
        "data": pattern.flatten(),
        "dims": [rows, cols],
    }

    return datasets


def run_test(name, data, dims, error_bound, mode):
    """Run compress -> decompress -> verify for one test case."""
    tag = f"{name}_eb{error_bound}_{mode}"
    input_f32 = os.path.join(TEST_DIR, f"{tag}_input.f32")
    compressed = os.path.join(TEST_DIR, f"{tag}.sza")
    decompressed = os.path.join(TEST_DIR, f"{tag}_output.f32")

    # Write raw input
    data.tofile(input_f32)

    print(f"\n{'='*70}")
    print(f"TEST: {tag}")
    print(f"{'='*70}")

    # Compress
    print(f"\n--- Compress ---")
    ratio = compress(input_f32, compressed, error_bound, dims, mode)

    # Decompress
    print(f"\n--- Decompress ---")
    decompress(compressed, decompressed)

    # Verify
    print(f"\n--- Verify ---")
    verify(input_f32, decompressed)

    # Cleanup temp files
    for f in [input_f32, compressed, decompressed]:
        if os.path.exists(f):
            os.remove(f)

    return ratio


def main():
    datasets = generate_test_data()

    results = []

    # Test each dataset with default SZ mode
    for name, info in datasets.items():
        ratio = run_test(name, info["data"], info["dims"],
                         error_bound=0.001, mode="SZ")
        results.append((name, "SZ", 0.001, ratio))

    # Test modes on the 1D sine wave
    for mode in ["waveSZ", "GhostSZ"]:
        ratio = run_test("sine_1d", datasets["sine_1d"]["data"],
                         None, error_bound=0.001, mode=mode)
        results.append(("sine_1d", mode, 0.001, ratio))

    # Test tighter error bound
    ratio = run_test("sine_1d", datasets["sine_1d"]["data"],
                     None, error_bound=0.0001, mode="SZ")
    results.append(("sine_1d", "SZ", 0.0001, ratio))

    # Summary
    print(f"\n{'='*70}")
    print("SUMMARY")
    print(f"{'='*70}")
    print(f"{'Dataset':<20} {'Mode':<10} {'Error Bound':<14} {'Ratio':<10}")
    print("-" * 54)
    for name, mode, eb, ratio in results:
        print(f"{name:<20} {mode:<10} {eb:<14.4f} {ratio:<10.2f}x")


if __name__ == "__main__":
    main()
