# ECE627 Project - SZ Compression Hardware Accelerator

## Hardware Architecture Overview
**Location:** `top/src/sz_encoder_top.sv`

### Top Module: sz_encoder_top

The `sz_encoder_top` module implements a complete SZ lossy compression encoder pipeline with three stages:

**Pipeline Stages:**
1. **Lorenzo Predictor** - Computes differences between consecutive samples
2. **Quantizer** - Maps differences to fixed-point quantization codes
3. **Huffman Encoder** - Variable-length encodes quantized values to compressed byte stream

**Module Parameters:**
- `WIDTH = 64` - Data width in bits (64-bit fixed-point)
- `FRAC_BITS = 55` - Fractional bits for fixed-point representation
- `K = 6` or `K = 10` - Quantization precision (2^-K fractional resolution)
- `RADIUS = 512` - Quantization radius for error control

### Signal Interface

#### Input Signals
- **`s_axis_tdata[127:0]`** - Input data stream (AXI-Stream)
  - `[63:0]` = 64-bit fixed-point data sample
  - `[64]` = First sample flag (resets predictor state)
- **`s_axis_tvalid/tready`** - AXI-Stream handshake signals

#### Output Signals
- **`m_axis_byte_tdata[7:0]`** - Compressed byte stream output
- **`m_axis_outlier_tdata[127:0]`** - Outlier stream (uncompressible samples)
  - `[63:0]` = Original outlier value
  - `[95:64]` = Sample index

#### Control Signals (GPIO)
- **`flush` (input)** - Triggers pipeline flush to finalize compression
- **`flush_done` (output)** - Indicates flush operation completed
- **`padding_bits[3:0]` (output)` - Number of padding bits in final byte

### GPIO Usage

The GPIO interface provides control signals between PS (Processing System) and PL (Programmable Logic):

**Why GPIO?**
- **Flush Control**: Ensures all buffered data is written out and byte stream is properly terminated with padding
- **Status Feedback**: Informs software when compression is complete and reports padding bits

**Software Implementation:**
```c
// GPIO Channel 1 (Output): bit[0] = flush
XGpio_DiscreteWrite(&gpio_flush, 1, 0x01);     // Assert flush

// GPIO Channel 2 (Input): bit[0] = flush_done, bits[4:1] = padding_bits
gpio_val = XGpio_DiscreteRead(&gpio_flush, 2);
padding_bits = (gpio_val >> 1) & 0x0F;
```

## Verification and Testing
**Location:** `top/tb/`

The SZ encoder is verified using both SystemVerilog and Python-based cocotb testbenches.

### Testing Approach

We compare hardware (HW) output against a software (SW) reference model:
- **SystemVerilog Testbench** (`tb_sz_encoder_top.sv`) - Traditional waveform-based debugging
- **Cocotb Testbenches** (Python) - Algorithmic verification with embedded SW reference model

The key advantage of cocotb is that it allows us to run the SW reference model directly within the testbench, enabling automatic byte-by-byte comparison against the hardware output.

### Test Dataset

**C6H6 (Benzene molecule trajectory)**
- 9,357 samples → 10,863 compressed bytes
- Compression ratio: ~13.8:1
- 106 outliers detected

## VPR Layout Analysis
**Location:** `VTR_Layout/`

VPR (Versatile Place and Route) implementations for different configurations:

| Configuration | Data Width | K (precision) | Nets | CLBs | LUTs | FFs | Grid | Critical Path | Fmax |
|--------------|------------|---------------|------|------|------|-----|------|---------------|------|
| **32b_k6** | 32-bit | k=6 (2^-6) | 1,082 | 264 | 1,741 | 646 | 21x21 | 7.91 ns | 126.38 MHz |
| **32_k10** | 32-bit | k=10 (2^-10) | 1,102 | 265 | 1,777 | 650 | 21x21 | 7.90 ns | 126.51 MHz |
| **64_k6** | 64-bit | k=6 (2^-6) | 1,355 | 289 | 2,400 | 1,191 | 22x22 | 13.25 ns | 75.46 MHz |
| **64b_k10** | 64-bit | k=10 (2^-10) | 1,391 | 298 | 2,452 | 1,195 | 22x22 | 13.63 ns | 73.35 MHz |

**Key Findings:**
- 64-bit designs require ~40% more LUTs and ~85% more flip-flops
- 32-bit achieves 126 MHz vs 73-75 MHz for 64-bit
- k=10 provides marginally better resource efficiency than k=6

## Physical Layout
**Location:** `VTR_Layout/`
**Technology:** SkyWater 130nm PDK via OpenLane flow

Two physical layouts were generated to demonstrate ASIC implementation characteristics:

### Configuration 1: 32-bit with k=6
![32-bit k=6 Layout](VTR_Layout/sz_w32_k6_layout.png)

- **Die Area**: 0.103 mm²
- **Total Cells**: 11,911
- **Critical Path**: 8.06 ns (100 MHz target)
- **Power**: 15.5 µW

### Configuration 2: 64-bit with k=10
![64-bit k=10 Layout](VTR_Layout/sz_w64_layout.png)

- **Die Area**: 0.168 mm²
- **Total Cells**: 19,381
- **Critical Path**: 8.51 ns (100 MHz target)
- **Power**: 25.9 µW

### Comparison

| Metric | 32-bit k=6 | 64-bit k=10 | Increase |
|--------|-----------|-------------|----------|
| Die Area | 0.103 mm² | 0.168 mm² | +63% |
| Total Cells | 11,911 | 19,381 | +63% |
| Power | 15.5 µW | 25.9 µW | +67% |

The 64-bit design scales proportionally with increased data width, maintaining similar core utilization (~41%) and achieving the 100 MHz timing target.

## FPGA Implementation
**Location:** `FPGA/sz_platform/`

### Kria KV260 Platform

Hardware-accelerated SZ compression tested on AMD Xilinx Kria KV260 board.

**Test Configuration:**
- 9,357 samples (64-bit fixed-point)
- Compression ratio: ~13.8:1 (74,856 → 10,863 bytes)
- 3 AXI DMA channels (input, byte output, outlier output)
- GPIO flush control for pipeline finalization

**Console Output:**

```
========================================
SZ Compression — Full Dataset Test
  Samples       : 9357
  Input buf     : 149712 bytes
  Golden bytes  : 10863
========================================
  DMA input init OK
  DMA byte init OK
  DMA outlier init OK
  GPIO init OK
  Packing 9357 samples...
  All input sent: 149712 bytes in 10 chunks.
  Flush asserted.
  Flush done! Padding bits: 3

========================================
RESULTS:
  Bytes received  : 10863
  Expected (golden): 10863
  Padding bits    : 3 (expected 3)
  Outlier beats   : 107 (includes terminator)
========================================
  Golden comparison (10863 bytes checked):
    PASS: 10863
    FAIL: 0

  >> ALL 10863 BYTES MATCH GOLDEN — TEST PASSED <<

  First 32 output bytes:
    [  0]: df da e0 79 5d 69 6b 3a
    [  8]: d0 bc 1f 47 93 33 92 dd
    [ 16]: 89 0d 59 71 ac b0 57 22
    [ 24]: b4 3f ec de db 61 2a a9
========================================
```

- All 10,863 bytes match golden reference
- Correct padding bits (3)
- All 106 outliers detected

### Resource Utilization & Power

**FPGA Resources (Kria KV260 - Zynq UltraScale+):**
- **LUTs**: 4,685 / 117,120 (4.00%)
- **Flip-Flops**: 6,910 / 234,240 (2.95%)
- **Block RAM**: 5.5 / 144 (3.82%)
- **Total On-Chip Power**: 2.882 W
  - PL (encoder logic): ~31 mW
  - PS (ARM cores, DDR): 2.55 W

**Comparison to VPR and Physical Layout:**

| Metric | VPR (64-bit k=10) | Physical Layout (64-bit k=10) | Kria KV260 FPGA |
|--------|-------------------|-------------------------------|-----------------|
| LUTs | 2,452 | 4,730 cells | 4,685 LUTs |
| Flip-Flops | 1,195 | 3 FFs | 6,910 FFs |
| Frequency | 73.35 MHz | 100 MHz target | 100 MHz |
| Power | - | 25.9 µW (ASIC) | 31 mW (PL only) |
| Die Area | - | 0.168 mm² | - |

- FPGA uses ~2x the LUTs compared to VPR due to DMA controllers and interconnect overhead
- FPGA has significantly more flip-flops for pipeline registers and AXI-Stream buffering
- FPGA PL power (31 mW) is ~1,200x higher than ASIC layout estimate (25.9 µW) despite being on a newer 16nm node vs 130nm ASIC - this is due to FPGA's configurable fabric overhead (routing muxes, configuration memory) compared to hardwired ASIC logic
- Both implementations achieve 100 MHz operation successfully

