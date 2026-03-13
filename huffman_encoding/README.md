# Huffman Encoder — RTL Implementation

ECE 627 Course Project — Huffman Encoder for SZ Compression

Author: Emon Sarkar  
Department of Electrical and Computer Engineering  
University of Waterloo

---

## Module Overview

The Huffman encoder accepts a stream of quantization codes (0–1023), looks up
each code's variable-length codeword from a pre-built static LUT, packs the
bits into a byte stream using a shift-register accumulator, and emits the
packed bytes one at a time.  Code 0 is reserved as the outlier marker and
simultaneously triggers the outlier side-channel output.

---

## File Structure

```
src/
  huffman_lut.sv          1024-entry Huffman LUT (BRAM-style, 1-cycle latency)
  bit_packer.sv           Variable-length bit packer → byte stream
  huffman_encoder.sv      Top-level: LUT + packer + pipeline control

tb/
  tb_huffman_encoder_unit.sv   Unit testbench (self-contained, 3 small cases)
  tb_huffman_encoder_full.sv   Full-dataset testbench (9357 codes, in-sim compare)
  inputs/
    codes.txt             9357 pre-generated quantization codes (one per line)
  golden/
    golden_bytes.txt      10863 expected output bytes in hex (one per line)

Makefile
README.md
```

---

## Top-Level Interface: `huffman_encoder`

| Port | Dir | Width | Description |
|------|-----|-------|-------------|
| `clk` | in | 1 | Clock |
| `rst_n` | in | 1 | Active-low synchronous reset |
| `code_valid` | in | 1 | Code ready at input |
| `code` | in | 10 | Quantization code (0–1023; 0 = outlier) |
| `code_ready` | out | 1 | Encoder can accept this cycle |
| `outlier_data_in` | in | 64 | Float64 value for outlier (when `code==0`) |
| `outlier_valid` | out | 1 | Pulses when current code is an outlier |
| `outlier_idx` | out | 32 | Sample index of the outlier |
| `outlier_value` | out | 64 | Float64 value of the outlier |
| `outlier_ready` | in | 1 | Downstream can accept outlier this cycle |
| `byte_valid` | out | 1 | Output byte ready |
| `byte_out` | out | 8 | Output byte |
| `byte_ready` | in | 1 | Downstream can accept byte this cycle |
| `flush` | in | 1 | Assert after last `code_valid` |
| `flush_done` | out | 1 | Pulses when flush is complete |
| `padding_bits` | out | 4 | Number of zero padding bits in last byte |

### Handshake

All three channels are fully AXI-stream latency-insensitive (valid/ready at both ends):

- **Input:** `code_valid` / `code_ready` — sender holds `code_valid=1` until
  `code_ready=1` at a rising edge.  Transfer occurs at that edge.

- **Byte output:** `byte_valid` / `byte_ready` — downstream asserts `byte_ready=0`
  to stall the encoder.  The entire pipeline freezes (no byte is lost or duplicated).

- **Outlier output:** `outlier_valid` / `outlier_ready` — outlier data is held
  stable until `outlier_ready=1`.  The pipeline stalls on further codes while
  an outlier is pending.

---

## Architecture



- **`huffman_lut`**: 1024×16-bit registered ROM.
  `data[15:12]` = codeword length (1–12), `data[11:0]` = codeword.
  One-cycle BRAM-style latency.

- **`bit_packer`**: 19-bit LSB-first shift-register accumulator.
  Drains one or two bytes per cycle as bits accumulate.  State machine:
  `S_RUN` (normal), `S_PEND` (pending 2nd byte), `S_DONE` (flush complete).
  All variable-length shifts are in continuous `assign` wires.

- **`huffman_encoder`**: Connects the two submodules with a 1-entry skid
  buffer (`lut_valid_r`) so no code is dropped when `bit_packer` is busy.
  Maintains a sample index counter for the outlier side-channel.
  Delays `flush` by one cycle to align with the LUT pipeline stage.

---

## Huffman Code Parameters

| Parameter | Value |
|-----------|-------|
| `RADIUS` | 512 |
| `CAPACITY` | 1024 |
| Codeword lengths | 5, 7, 9, 11, 12 bits (by distance from center 512) |
| Outlier marker (`code=0`) | 12-bit codeword `0xC80` |

---

## Running the Testbenches

### Option A — Icarus Verilog (iverilog + GTKWave)

Requirements: [Icarus Verilog](https://github.com/steveicarus/iverilog) (`iverilog`, `vvp`)

The `Makefile` targets are written for iverilog and run directly from the repo root.

```bash
# Unit test (3 small cases, self-contained):
make test_unit

# Full-dataset test (9357 codes, byte-by-byte comparison vs golden):
make test_full

# Open waveforms:
make wave_unit
make wave_full

# Clean build artifacts:
make clean
```

### Expected results

**`make test_unit`** — 19 PASS, 0 FAIL

**`make test_full`** — PASS — 10863/10863 bytes match, padding_bits = 3

---

### Option B — Vivado XSim

The testbench (`tb_huffman_encoder_full.sv`) uses relative file paths.  Vivado
XSim resolves relative paths from its own simulation working directory, which
is **not** the repo root.

**Step 1 — Copy the test data into the XSim working directory.**

Vivado's simulation working directory is:

```
<vivado_project_root>\huffman_vivado.sim\sim_1\behav\xsim\
```

Create the expected sub-folder layout inside that directory and copy the files:

```
huffman_vivado.sim\sim_1\behav\xsim\
  tb\
    inputs\
      codes.txt          ← copy from tb/inputs/codes.txt
    golden\
      golden_bytes.txt   ← copy from tb/golden/golden_bytes.txt
```

For example, if the Vivado project lives at `D:\627_proj\huffman_vivado\`:

```
D:\627_proj\huffman_vivado\huffman_vivado.sim\sim_1\behav\xsim\tb\inputs\codes.txt
D:\627_proj\huffman_vivado\huffman_vivado.sim\sim_1\behav\xsim\tb\golden\golden_bytes.txt
```

> The `huffman_vivado.sim\` directory is created automatically the first time
> you launch the simulation in Vivado.  If it does not exist yet, run the
> simulation once (it will fail with a file-not-found error), then copy the
> files and re-run.

**Step 2 — Set the simulation top module.**

In Vivado's Sources panel, ensure `tb_huffman_encoder_full` is set as the simulation top, and then Flow => Run Simulation => Run Behavioral Simulation

---

## Resource Utilization (Xilinx Vivado — Post-Implementation)

Target device: AMD Kria KV260

| Resource | Used | Available | Utilization |
|----------|------|-----------|-------------|
| LUT | 273 | 117,120 | 0.23% |
| FF | 176 | 234,240 | 0.08% |
| BRAM | 0.50 | 144 | 0.35% |

---

## Timing (Xilinx Vivado — Post-Implementation)

| Metric | Value |
|--------|-------|
| Target clock period | 10.00 ns (100 MHz) |
| Worst negative slack (WNS) | +5.748 ns |
| Maximum operating frequency | **~235 MHz** (= 1 / (10.00 − 5.748) ns) |

<!-- The design meets timing with significant slack, indicating it can be safely
clocked well above the 100 MHz target — up to approximately **230 MHz**. -->

---

## Resource Utilization and Timing (VTR / VPR)

VTR (Verilog-to-Routing) is an open-source academic FPGA CAD flow that provides
tool-independent synthesis, placement, routing, and timing analysis.  Unlike
Vivado (which targets a specific Xilinx device), VTR maps the design onto a
**generic academic FPGA architecture** — here `k6_frac_N10_mem32K_40nm`:
6-input fracturable LUTs, 10 logic elements per cluster, 32 KB block RAMs,
40 nm process technology model.  This gives a vendor-neutral resource and
timing estimate independent of any commercial toolchain.



### Area

| Resource | Used |
|----------|------|
| Logic Elements (FLEs) | 425 |
| Latches | 129 |
| LUTs (total, 2–6 input) | 504 |
| Memory | 0 (1024-entry case LUT mapped to distributed logic) |

### Timing

| Metric | Value |
|--------|-------|
| Architecture | k6-LUT, 40 nm academic model |
| Final critical path delay | 3.96 ns |
| Maximum operating frequency (Fmax) | **~253 MHz** |

---

## RTL-to-GDS Flow (OpenLane / SKY130)

The design was taken through a full RTL-to-GDS flow using
[OpenLane](https://github.com/The-OpenROAD-Project/OpenLane) targeting the
SkyWater **SKY130** open-source 130 nm CMOS process node.

### Layout

![Huffman Encoder GDS layout](img/huffman_encoder_layout.png)

### Area

| Metric | Value |
|--------|-------|
| Standard cells (logic) | 904 |
| Flip-Flops | 194 |
| Core area | 27,858 µm² |
| Die area | 34,002 µm² |
| Core utilization | ~42 % |


### Power (typical corner)

Power consumption at a 100 MHz clock period:

| Domain | Power |
|--------|-------|
| Sequential | 1.17 mW |
| Combinational | 2.23 mW |
| **Total** | **3.39 mW** |

---


