Author: Mahdi Hassen

# SZ Quantization Module

A hardware implementation of the quantization stage from the SZ lossy compression algorithm, designed for fixed-point data compression in time-series scientific computing applications.

## Overview

The `sz_quantize.sv` module implements Algorithm 1 from the SZ compression framework, converting prediction errors (diffs) into quantization codes suitable for entropy encoding. This module sits between the Lorenzo predictor and Huffman encoder stages.

**Pipeline Latency:** 2 clock cycles (input -> comb logic -> output)

## Inputs

- `clk` - System clock
- `rst_n` - Active-low asynchronous reset
- `diff [WIDTH-1:0]` - Signed prediction error from Lorenzo predictor
- `diff_valid` - Input valid signal
- `code_ready` - Downstream ready for code output
- `quant_ready` - Downstream ready for quant_diff output

## Outputs

- `diff_ready` - Ready to accept input 
- `code_bullet [CODE_BITS-1:0]` - Quantization code (unsigned, centered at RADIUS)
- `is_quantizable` - 1 if diff is within capacity, 0 if outlier
- `code_valid` - Code output valid
- `quant_diff [WIDTH-1:0]` - Dequantized diff for predictor feedback (signed)
- `quant_valid` - Quant_diff output valid 

### Quantization Algorithm

1. **Absolute Value Computation:** `abs_diff = |diff|`
2. **Code Circle Calculation:** `code_circle = floor(abs_diff / precision) + 1`
3. **Capacity Check:** `is_quantizable = (code_circle < CAPACITY)`
4. **Sign Application:** `signed_code = sign(diff) * code_circle`
5. **Final Code:** `code_bullet = truncate_toward_zero(signed_code / 2) + RADIUS`
6. **Dequantized Diff:** `quant_diff = 2 * half * precision` (for predictor feedback)

### Parameters

By default we host a Q8.24 fixed point representation.

- `FRAC_BITS` (default 24) - Fractional bits in fixed-point representation
- `K` (default 10) - Precision exponent (precision = 2^-K)
- `RADIUS` (default 512) - Center offset for unsigned code output
- `WIDTH` (default 32) - Total bit width of data path

Derived parameters:
- `SHIFT = FRAC_BITS - K` - Right-shift for division by precision
- `CAPACITY = 2 * RADIUS` - Maximum quantizable code range
- `CODE_BITS = ceil(log2(CAPACITY)) + 1`

### Handshaking Protocol

The module implements (a very basic) AXI-Stream style valid/ready handshaking on all channels:

- **Input Channel:** `diff` / `diff_valid` / `diff_ready`
- **Output Channel 1:** `code_bullet`, `is_quantizable` / `code_valid` / `code_ready`
- **Output Channel 2:** `quant_diff` / `quant_valid` / `quant_ready`

Data transfer occurs when both valid and ready are asserted on the rising clock edge.

## Testbench

The module is verified using a cocotb testbench with Icarus Verilog. We use a golden-reference methodology where a Python fixed-point model generates expected inputs and outputs, which are then compared cycle-by-cycle against the RTL.

The Python reference model in `tb/reference/` implements the exact same quantization algorithm using integer arithmetic to match the hardware behavior. The `gen_golden.py` script runs this model on test datasets and writes golden files containing the expected `diff`, `code_bullet`, `is_quantizable`, and `quant_diff` values for each sample.

We initially tested with small synthetic datasets (tests 1-4) to verify basic functionality. After the synthetic tests passed, we validated against real-world data using the UCI Air Quality dataset. The `c6h6` test runs 9,357 samples from the C6H6(GT) benzene concentration time series through the module. This dataset has realistic value distributions and exercises the full range of the quantizer including edge cases that synthetic data might miss.

The testbench reads DUT parameters (WIDTH, FRAC_BITS, K, RADIUS) directly from the module generics, so the same test code works for both Q8.24 and Q8.55 configurations. Each test drives `diff` values with valid/ready handshaking, waits for output valid, and compares all three outputs against the golden reference.

## Resource Utilization and Timing (VTR)

The module was PnR'd using VTR the synthesis results using VTR (Verilog-to-Routing) with 'k6_frac_N10_mem32K_40nm' architecture are as follows:

Logic Resources:
- Total Logic Elements: 112

- Total LUTs: 128 (3x 2-LUT, 11x 3-LUT, 52x 4-LUT, 26x 5-LUT, 21x 6-LUT)
- Flip-flops: 55

Timing:
- Critical path delay: 4.685 ns
- Maximum frequency (Fmax): 213.45 MHz
- Setup WNS: -4.685 ns, TNS: -157.45 ns
- Hold WNS: 0 ns, TNS: 0 ns

Routing:
- Total wirelength: 1,024 segments
- Average net length: 8.46 segments
- Max channel utilization: 20%
- Routing iterations: 9

## Physical Layout (Openlane + klayout)

The module was physically laid out using OpenLane with the open source Skywater 130nm PDK. The result is visualized below using KLayout:

![sz_quantize layout](sz_quantize_layout.png)

Area:
- Die area: 0.0129 mm²
- Core area: 9,240.11 µm²

Cells:
- Synthesis cell count: 340
- Total cells: 1,292
- Logic levels: 16

I/O:
- Inputs: 90
- Outputs: 56

Power (typical):
- Internal: 0.000702 µW
- Switching: 0.000537 µW
- Leakage: 3e-09 µW

Timing:
- Critical path delay: 5.61 ns

Routing:
- Wire length: 11,235
- Vias: 2,870

### Running Tests (refrence commands)

```bash
cd tb

# Default configuration (Q8.24)
make

# High-precision configuration (Q8.55)
make Q855=1

# Custom parameters
make SZ_WIDTH=64 SZ_FRAC=55 SZ_K=6

# With waveform generation
make WAVES=1
```

## Dependencies

- **Simulation:** Icarus Verilog 11.0+
- **Testbench:** cocotb 2.0+, Python 3.13+
- **Synthesis:** VTR 9.0+ (optional)
