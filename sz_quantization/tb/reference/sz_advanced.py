"""
Advanced SZ Compression - Algorithm Implementation

This implementation follows Algorithm 1 from the SZ paper:
"Computation of prediction, quantization, and decompression"

================================================================================
ALGORITHM 1: SZ Compression (Point-by-Point)
================================================================================

Input:
    • current data point: d(x,y)
    • dependencies: d(x−1,y−1), d(x−1,y), d(x,y−1)
    • max. quantizable number: capacity
    • precision: p
    • radius: r

Intermediate:
    • prediction: pred
    • decompressed value: d_re
    • quantization code: code

Steps:
    1.  pred ← ℓ(d(x−1,y−1), d(x−1,y), d(x,y−1))  [1-layer 2D Lorenzo]
    2.  diff ← d(x,y) − pred
    3.  d_ori ← d(x,y)                            [register original value]
    4.  code◦ ← ⌊|diff| / p⌋ + 1
    5.  if code◦ < capacity then                  [check if quantizable]
    6.      code◦ ← (diff > 0) ? code◦ : −code◦  [apply sign]
    7.      code• ← CAST_TO_INTEGER(code◦ / 2) + r
    8.      d_re ← pred + 2 × (code• − r) × p    [SZ reconstruction]
            write back d_re to where d(0,0) was   [SZ/waveSZ mode]
            write back pred to where d(0,0) was   [GhostSZ mode]
    10.     return code• if |d_re − d_ori| ≤ p   [overbound check]
    11. end if
    12. write back d_ori to where d(x,y) was     [outlier handling]
    13. return 0                                  [0 marks outlier]

================================================================================

Key differences from simple SZ:
    • No pre-quantization - works directly on original values
    • Magnitude+sign coding (lines 4-7) instead of shift-based coding
    • Overbound check (line 10) guarantees error bound
    • Write-back strategy (line 8) with mode selection (SZ/waveSZ/GhostSZ)
    • Point-by-point processing allows streaming

"""

import numpy as np
import struct
import sys
import os

# =============================================================================
# PREDEFINED HUFFMAN TABLE (reused from simple SZ)
# =============================================================================

def build_huffman_table(radius=512):
    """Build canonical Huffman table for 2*radius codes."""
    num_codes = 2 * radius  # 1024 codes for radius=512

    # Assign bit lengths based on distance from center
    code_lengths = []
    for code in range(num_codes):
        dist = abs(code - radius)
        if dist <= 3:
            code_lengths.append(5)
        elif dist <= 15:
            code_lengths.append(7)
        elif dist <= 63:
            code_lengths.append(9)
        elif dist <= 255:
            code_lengths.append(11)
        else:
            code_lengths.append(12)

    # Build canonical Huffman codes
    symbols_by_length = {}
    for symbol, length in enumerate(code_lengths):
        if length not in symbols_by_length:
            symbols_by_length[length] = []
        symbols_by_length[length].append(symbol)

    encode_table = {}
    code = 0
    prev_length = 0

    for length in sorted(symbols_by_length.keys()):
        code <<= (length - prev_length)
        for symbol in sorted(symbols_by_length[length]):
            encode_table[symbol] = (code, length)
            code += 1
        prev_length = length

    decode_table = {v: k for k, v in encode_table.items()}

    return encode_table, decode_table, code_lengths


# Precompute tables
RADIUS = 512
CAPACITY = 2 * RADIUS  # 1024
ENCODE_TABLE, DECODE_TABLE, CODE_LENGTHS = build_huffman_table(RADIUS)


# =============================================================================
# ADVANCED QUANTIZATION: MAGNITUDE + SIGN CODING
# =============================================================================

def quantization_code_advanced(diff, precision, capacity, radius):
    """
    ALGORITHM 1: Lines 4-7 - Magnitude+sign coding

    Line 4: code◦ ← ⌊|diff| / p⌋ + 1
    Line 5: if code◦ < capacity then
    Line 6:     code◦ ← (diff > 0) ? code◦ : −code◦
    Line 7:     code• ← CAST_TO_INTEGER(code◦ / 2) + r

    Args:
        diff: prediction error (original - predicted)
        precision: p (error bound)
        capacity: max quantizable number
        radius: r (offset for unsigned code)

    Returns:
        (code•, is_quantizable)
    """
    # ALGORITHM 1, Line 4: code◦ ← ⌊|diff| / p⌋ + 1
    code_circle = abs(diff / precision) + 1

    # ALGORITHM 1, Line 5: if code◦ < capacity then
    if code_circle < capacity:
        # ALGORITHM 1, Line 6: apply sign (diff > 0) ? code◦ : −code◦
        if diff > 0:
            signed_code = code_circle
        else:
            signed_code = -code_circle

        # ALGORITHM 1, Line 7: code• ← CAST_TO_INTEGER(code◦ / 2) + r
        code_bullet = int(signed_code / 2) + radius

        # Bounds check
        
        if code_bullet < 0 or code_bullet >= 2 * radius:
            return 0, False


        return code_bullet, True

    else:
        return 0, False


def quantization_decode_advanced(code_bullet, radius, precision):
    """
    ALGORITHM 1: Line 8 (inverse) - Decode quantization code to difference

    Line 8: d_re ← pred + 2 × (code• − r) × p

    This function extracts the diff part: 2 × (code• − r) × p

    Args:
        code_bullet: code• (quantization code)
        radius: r (code offset)
        precision: p (error bound)

    Returns:
        diff: the reconstructed difference
    """
    # ALGORITHM 1, Line 8 (diff component): 2 × (code• − r) × p
    # CRITICAL: cast to int to avoid uint16 underflow
    diff = 2 * (int(code_bullet) - radius) * precision
    return diff


# =============================================================================
# LORENZO PREDICTION WITH WRITE-BACK
# =============================================================================

def lorenzo_predict_1d_advanced(data, precision, capacity, radius, mode='SZ'):
    """
    ALGORITHM 1: Complete implementation for 1D data

    Point-by-point processing of ALGORITHM 1:
        Line 1:  pred ← ℓ(d(x−1))  [1D Lorenzo: pred = d(x−1)]
        Line 2:  diff ← d(x) − pred
        Line 3:  d_ori ← d(x)
        Lines 4-7: Quantization coding
        Line 8:  d_re ← pred + 2 × (code• − r) × p
        Line 8:  Write-back (d_re for SZ/waveSZ, pred for GhostSZ)
        Line 10: Overbound check |d_re − d_ori| ≤ p
        Lines 12-13: Outlier handling

    Args:
        data: original float array
        precision: p (error bound)
        capacity: max quantizable number
        radius: r (code offset)
        mode: 'SZ', 'waveSZ', or 'GhostSZ'

    Returns:
        (codes, outliers, reconstructed)
    """
    n = len(data)
    codes = np.zeros(n, dtype=np.uint16)
    outliers = {}
    reconstructed = np.zeros(n, dtype=np.float64)

    for i in range(n):
        # ALGORITHM 1, Line 1: pred ← ℓ(d(x−1))
        # 1D Lorenzo: prediction is previous reconstructed value
        if i == 0:
            pred = 0.0
        else:
            pred = reconstructed[i - 1]

        # ALGORITHM 1, Line 2: diff ← d(x) − pred
        diff = data[i] - pred

        # ALGORITHM 1, Line 3: d_ori ← d(x)  [register original value]
        dori = data[i]

        # ALGORITHM 1, Lines 4-7: Quantization coding
        code_bullet, is_quantizable = quantization_code_advanced(
            diff, precision, capacity, radius
        )

        if is_quantizable:
            # ALGORITHM 1, Line 8: d_re ← pred + 2 × (code• − r) × p
            decoded_diff = quantization_decode_advanced(code_bullet, radius, precision)
            dre = pred + decoded_diff

            # ALGORITHM 1, Line 10: return code• if |d_re − d_ori| ≤ p
            if abs(dre - dori) <= precision:
                # ALGORITHM 1, Line 8: Write-back based on mode
                if mode == 'GhostSZ':
                    # GhostSZ: write back pred
                    reconstructed[i] = pred
                else:
                    # SZ/waveSZ: write back d_re
                    reconstructed[i] = dre

                codes[i] = code_bullet
                continue

        # ALGORITHM 1, Lines 12-13: Outlier handling
        # Line 12: write back d_ori
        reconstructed[i] = dori
        # Line 13: return 0 (marks outlier)
        codes[i] = 0
        outliers[i] = float(dori)

    return codes, outliers, reconstructed


def lorenzo_reconstruct_1d_advanced(codes, outliers, precision, radius, n, mode='SZ'):
    """
    ALGORITHM 1: Reconstruction (decoder side) for 1D data

    Mirrors the encoding process (Lines 1-2, 8) without the overbound check:
        Line 1: pred ← ℓ(d(x−1))
        Line 8: d_re ← pred + 2 × (code• − r) × p
        Line 8: Write-back based on mode
    """
    reconstructed = np.zeros(n, dtype=np.float64)

    for i in range(n):
        # ALGORITHM 1, Line 1: pred ← ℓ(d(x−1))
        if i == 0:
            pred = 0.0
        else:
            pred = reconstructed[i - 1]

        # Decode
        if codes[i] == 0:
            # ALGORITHM 1, Lines 12-13: Outlier - use original value
            reconstructed[i] = outliers.get(i, 0.0)
        else:
            # ALGORITHM 1, Line 8: d_re ← pred + 2 × (code• − r) × p
            decoded_diff = quantization_decode_advanced(codes[i], radius, precision)
            dre = pred + decoded_diff

            # ALGORITHM 1, Line 8: Write-back based on mode
            if mode == 'GhostSZ':
                reconstructed[i] = pred
            else:
                reconstructed[i] = dre

    return reconstructed


def lorenzo_predict_2d_advanced(data, precision, capacity, radius, mode='SZ'):
    """
    ALGORITHM 1: Complete implementation for 2D data

    Line 1: pred ← ℓ(d(x−1,y−1), d(x−1,y), d(x,y−1))
            [2D Lorenzo: pred = d(x,y−1) + d(x−1,y) − d(x−1,y−1)]

    All other lines same as 1D implementation.
    """
    rows, cols = data.shape
    codes = np.zeros((rows, cols), dtype=np.uint16)
    outliers = {}
    reconstructed = np.zeros((rows, cols), dtype=np.float64)

    idx = 0
    for i in range(rows):
        for j in range(cols):
            # ALGORITHM 1, Line 1: pred ← ℓ(d(x−1,y−1), d(x−1,y), d(x,y−1))
            # 2D Lorenzo: pred = d(x,y−1) + d(x−1,y) − d(x−1,y−1)
            if i == 0 and j == 0:
                pred = 0.0
            elif i == 0:
                pred = reconstructed[i, j - 1]
            elif j == 0:
                pred = reconstructed[i - 1, j]
            else:
                # Full 2D Lorenzo stencil
                pred = (reconstructed[i, j - 1] +
                       reconstructed[i - 1, j] -
                       reconstructed[i - 1, j - 1])

            # ALGORITHM 1, Line 2: diff ← d(x,y) − pred
            diff = data[i, j] - pred

            # ALGORITHM 1, Line 3: d_ori ← d(x,y)
            dori = data[i, j]

            # ALGORITHM 1, Lines 4-7: Quantization coding
            code_bullet, is_quantizable = quantization_code_advanced(
                diff, precision, capacity, radius
            )

            if is_quantizable:
                # ALGORITHM 1, Line 8: d_re ← pred + 2 × (code• − r) × p
                decoded_diff = quantization_decode_advanced(code_bullet, radius, precision)
                dre = pred + decoded_diff

                # ALGORITHM 1, Line 10: return code• if |d_re − d_ori| ≤ p
                if abs(dre - dori) <= precision:
                    # ALGORITHM 1, Line 8: Write-back based on mode
                    if mode == 'GhostSZ':
                        reconstructed[i, j] = pred
                    else:
                        reconstructed[i, j] = dre

                    codes[i, j] = code_bullet
                    idx += 1
                    continue

            # ALGORITHM 1, Lines 12-13: Outlier handling
            reconstructed[i, j] = dori
            codes[i, j] = 0
            outliers[idx] = float(dori)
            idx += 1

    return codes.flatten(), outliers, reconstructed.flatten()


def lorenzo_reconstruct_2d_advanced(codes, outliers, precision, radius, rows, cols, mode='SZ'):
    """
    ALGORITHM 1: Reconstruction (decoder side) for 2D data

    Uses 2D Lorenzo predictor (Line 1) with same reconstruction as 1D.
    """
    reconstructed = np.zeros((rows, cols), dtype=np.float64)

    idx = 0
    for i in range(rows):
        for j in range(cols):
            # ALGORITHM 1, Line 1: pred ← ℓ(d(x−1,y−1), d(x−1,y), d(x,y−1))
            if i == 0 and j == 0:
                pred = 0.0
            elif i == 0:
                pred = reconstructed[i, j - 1]
            elif j == 0:
                pred = reconstructed[i - 1, j]
            else:
                pred = (reconstructed[i, j - 1] +
                       reconstructed[i - 1, j] -
                       reconstructed[i - 1, j - 1])

            # Decode
            if codes[idx] == 0:
                # ALGORITHM 1, Lines 12-13: Outlier
                reconstructed[i, j] = outliers.get(idx, 0.0)
            else:
                # ALGORITHM 1, Line 8: d_re ← pred + 2 × (code• − r) × p
                decoded_diff = quantization_decode_advanced(codes[idx], radius, precision)
                dre = pred + decoded_diff

                # ALGORITHM 1, Line 8: Write-back based on mode
                if mode == 'GhostSZ':
                    reconstructed[i, j] = pred
                else:
                    reconstructed[i, j] = dre

            idx += 1

    return reconstructed.flatten()


# =============================================================================
# HUFFMAN ENCODING (reused from simple SZ)
# =============================================================================

def huffman_encode(codes):
    """Huffman encode codes to bitstream."""
    bit_buffer = 0
    bits_in_buffer = 0
    output_bytes = bytearray()

    for code in codes:
        codeword, length = ENCODE_TABLE[code]

        bit_buffer = (bit_buffer << length) | codeword
        bits_in_buffer += length

        while bits_in_buffer >= 8:
            bits_in_buffer -= 8
            byte = (bit_buffer >> bits_in_buffer) & 0xFF
            output_bytes.append(byte)

    # Flush remaining bits
    if bits_in_buffer > 0:
        byte = (bit_buffer << (8 - bits_in_buffer)) & 0xFF
        output_bytes.append(byte)

    return bytes(output_bytes), bits_in_buffer


def huffman_decode(bitstream, num_symbols, padding_bits):
    """Huffman decode bitstream to codes."""
    codes = []

    bits = ''
    for byte in bitstream:
        bits += format(byte, '08b')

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
        if key in DECODE_TABLE:
            codes.append(DECODE_TABLE[key])
            current_code = 0
            current_length = 0

    return np.array(codes, dtype=np.uint16)


# =============================================================================
# FILE FORMAT (same as simple SZ)
# =============================================================================

MAGIC = b'SZA1'  # Advanced SZ version 1
VERSION = 1


def compress(input_file, output_file, error_bound=0.0001, dims=None, mode='SZ'):
    """
    Advanced SZ compression pipeline.

    Pipeline:
        1. Read data (no pre-quantization!)
        2. Lorenzo predict with advanced quantization
        3. Huffman encode
        4. Write file

    Args:
        mode: 'SZ', 'waveSZ', or 'GhostSZ'
    """
    # Read input
    data = np.fromfile(input_file, dtype=np.float32)
    n = len(data)

    print(f"Input: {n} elements ({n * 4} bytes)")
    print(f"Mode: {mode}")

    # Determine dimensions
    if dims is None:
        dims = [n]

    is_2d = len(dims) == 2
    dim0 = dims[0]
    dim1 = dims[1] if is_2d else 0

    # Compute data range and absolute error bound
    data_min = float(np.min(data))
    data_max = float(np.max(data))
    data_range = data_max - data_min
    abs_eb = error_bound * data_range

    print(f"Data range: [{data_min:.6g}, {data_max:.6g}]")
    print(f"Error bound: {error_bound} relative = {abs_eb:.6g} absolute")

    # Advanced Lorenzo prediction (no pre-quantization!)
    if is_2d:
        data_2d = data.reshape(dim0, dim1)
        codes, outliers, reconstructed = lorenzo_predict_2d_advanced(
            data_2d, abs_eb, CAPACITY, RADIUS, mode
        )
    else:
        codes, outliers, reconstructed = lorenzo_predict_1d_advanced(
            data, abs_eb, CAPACITY, RADIUS, mode
        )

    print(f"Outliers: {len(outliers)}")

    # Huffman encoding
    bitstream, padding = huffman_encode(codes)

    print(f"Huffman bitstream: {len(bitstream)} bytes")

    # Write output file
    with open(output_file, 'wb') as f:
        # Header
        flags = 0
        if len(outliers) > 0:
            flags |= 0x01
        if is_2d:
            flags |= 0x02

        # Encode mode in flags
        mode_id = {'SZ': 0, 'waveSZ': 1, 'GhostSZ': 2}.get(mode, 0)
        flags |= (mode_id << 4)  # Store mode in upper bits

        f.write(MAGIC)
        f.write(struct.pack('B', VERSION))
        f.write(struct.pack('B', flags))
        f.write(struct.pack('<H', RADIUS))
        f.write(struct.pack('<Q', n))
        f.write(struct.pack('<I', dim0))
        f.write(struct.pack('<I', dim1))
        f.write(struct.pack('<d', abs_eb))
        f.write(struct.pack('<f', data_min))
        f.write(struct.pack('<f', data_max))

        # Huffman data
        f.write(struct.pack('<I', len(bitstream)))
        f.write(struct.pack('B', padding))
        f.write(bitstream)

        # Outliers (store as float64 for precision)
        if len(outliers) > 0:
            f.write(struct.pack('<I', len(outliers)))
            for idx, val in outliers.items():
                f.write(struct.pack('<I', idx))
                f.write(struct.pack('<d', val))

    output_size = os.path.getsize(output_file)
    ratio = (n * 4) / output_size
    print(f"Output: {output_size} bytes")
    print(f"Compression ratio: {ratio:.2f}x")

    return ratio


def decompress(input_file, output_file):
    """Advanced SZ decompression pipeline."""
    with open(input_file, 'rb') as f:
        # Read header
        magic = f.read(4)
        if magic != MAGIC:
            raise ValueError(f"Invalid file format (magic: {magic})")

        version = struct.unpack('B', f.read(1))[0]
        flags = struct.unpack('B', f.read(1))[0]
        radius = struct.unpack('<H', f.read(2))[0]
        n = struct.unpack('<Q', f.read(8))[0]
        dim0 = struct.unpack('<I', f.read(4))[0]
        dim1 = struct.unpack('<I', f.read(4))[0]
        abs_eb = struct.unpack('<d', f.read(8))[0]
        data_min = struct.unpack('<f', f.read(4))[0]
        data_max = struct.unpack('<f', f.read(4))[0]

        has_outliers = flags & 0x01
        is_2d = flags & 0x02
        mode_id = (flags >> 4) & 0x03
        mode = ['SZ', 'waveSZ', 'GhostSZ'][mode_id]

        print(f"Elements: {n}")
        print(f"Dimensions: {'2D' if is_2d else '1D'} ({dim0}x{dim1 if dim1 else 1})")
        print(f"Error bound: {abs_eb:.6g}")
        print(f"Mode: {mode}")

        # Read Huffman data
        bitstream_len = struct.unpack('<I', f.read(4))[0]
        padding = struct.unpack('B', f.read(1))[0]
        bitstream = f.read(bitstream_len)

        # Read outliers
        outliers = {}
        if has_outliers:
            num_outliers = struct.unpack('<I', f.read(4))[0]
            for _ in range(num_outliers):
                idx = struct.unpack('<I', f.read(4))[0]
                val = struct.unpack('<d', f.read(8))[0]
                outliers[idx] = val
            print(f"Outliers: {num_outliers}")

    # Huffman decode
    codes = huffman_decode(bitstream, n, padding)

    # Lorenzo reconstruction
    if is_2d:
        data = lorenzo_reconstruct_2d_advanced(codes, outliers, abs_eb, radius, dim0, dim1, mode)
    else:
        data = lorenzo_reconstruct_1d_advanced(codes, outliers, abs_eb, radius, n, mode)

    # Write output
    data = data.astype(np.float32)
    data.tofile(output_file)

    print(f"Output: {n} elements written to {output_file}")

    return data


def verify(original_file, reconstructed_file):
    """Compute quality metrics."""
    original = np.fromfile(original_file, dtype=np.float32)
    reconstructed = np.fromfile(reconstructed_file, dtype=np.float32)

    if len(original) != len(reconstructed):
        print(f"Size mismatch: {len(original)} vs {len(reconstructed)}")
        return

    diff = original - reconstructed
    max_error = np.max(np.abs(diff))
    mse = np.mean(diff ** 2)
    rmse = np.sqrt(mse)
    data_range = np.max(original) - np.min(original)
    nrmse = rmse / data_range
    psnr = 20 * np.log10(data_range / rmse) if rmse > 0 else float('inf')

    print(f"\nVerification Metrics:")
    print(f"  Max error: {max_error:.6g}")
    print(f"  RMSE:      {rmse:.6g}")
    print(f"  NRMSE:     {nrmse:.6g}")
    print(f"  PSNR:      {psnr:.2f} dB")


def main():
    if len(sys.argv) < 3:
        print("Usage:")
        print("  python sz_advanced.py compress <input.f32> <output.sz> [-e ERROR_BOUND] [-d DIM0,DIM1] [-m MODE]")
        print("  python sz_advanced.py decompress <input.sz> <output.f32>")
        print("  python sz_advanced.py verify <original.f32> <reconstructed.f32>")
        print("")
        print("Modes: SZ (default), waveSZ, GhostSZ")
        print("")
        print("Examples:")
        print("  python sz_advanced.py compress data.f32 data.sz")
        print("  python sz_advanced.py compress data.f32 data.sz -e 0.001 -m GhostSZ")
        print("  python sz_advanced.py compress data.f32 data.sz -d 100,100")
        print("  python sz_advanced.py decompress data.sz reconstructed.f32")
        print("  python sz_advanced.py verify data.f32 reconstructed.f32")
        sys.exit(1)

    command = sys.argv[1]

    if command == 'compress':
        if len(sys.argv) < 4:
            print("Usage: python sz_advanced.py compress <input.f32> <output.sz> [-e ERROR_BOUND] [-d DIM0,DIM1] [-m MODE]")
            sys.exit(1)

        input_file = sys.argv[2]
        output_file = sys.argv[3]
        error_bound = 0.0001
        dims = None
        mode = 'SZ'

        # Parse optional arguments
        i = 4
        while i < len(sys.argv):
            if sys.argv[i] == '-e' and i + 1 < len(sys.argv):
                error_bound = float(sys.argv[i + 1])
                i += 2
            elif sys.argv[i] == '-d' and i + 1 < len(sys.argv):
                dims = [int(d) for d in sys.argv[i + 1].split(',')]
                i += 2
            elif sys.argv[i] == '-m' and i + 1 < len(sys.argv):
                mode = sys.argv[i + 1]
                if mode not in ['SZ', 'waveSZ', 'GhostSZ']:
                    print(f"Invalid mode: {mode}. Use SZ, waveSZ, or GhostSZ")
                    sys.exit(1)
                i += 2
            else:
                i += 1

        compress(input_file, output_file, error_bound, dims, mode)

    elif command == 'decompress':
        if len(sys.argv) < 4:
            print("Usage: python sz_advanced.py decompress <input.sz> <output.f32>")
            sys.exit(1)

        input_file = sys.argv[2]
        output_file = sys.argv[3]
        decompress(input_file, output_file)

    elif command == 'verify':
        if len(sys.argv) < 4:
            print("Usage: python sz_advanced.py verify <original.f32> <reconstructed.f32>")
            sys.exit(1)

        original = sys.argv[2]
        reconstructed = sys.argv[3]
        verify(original, reconstructed)

    else:
        print(f"Unknown command: {command}")
        sys.exit(1)


if __name__ == '__main__':
    main()
