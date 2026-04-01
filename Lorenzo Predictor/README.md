## Lorenzo Predictor Module Description
**Author: Zohaib Saghir**

The purpose of the Lorenzo Predictor is to compress the data before it is Quantized and Huffman encoded. To do this, we utilize the high special locality of specific datasets (typically scientific data) where data points can be very similar to its neighbours. The Predictor simply takes a data input (from a dataset) and the reconstructed feedback from the Quantizer (prediction) and uses this to calculate the difference. This difference is then used by the Quantizer (and checked for error-bound conditions) to see if the prediction was accurate. If the prediction was within that error-bound, we use the predicted value which is compressed and can reduce storage space, speed up transmission, etc. If the prediction was outside the error-bound condition, we instead use the original data value and send that feedback back to the Lorenzo module for the next prediction and difference calculation.

---

## Module Interface

### Global Parameters
For the Lorenzo Predictor, only 1 parameter is needed:
* **WIDTH:** Defines the word width of the data

### Global Inputs
* **clk, rst:** synchronous clock and reset

### Control Signal Inputs
* **first:** Used to determine if the data from the sample is the first
* **i_valid:** Data is valid
* **i_ready:** Quantizer is ready to accept data
* **i_recon_valid:** Reconstruction feedback is valid
* **i_recon_ready:** Lorenzo is ready to accept reconstructed feedback

### Computation Inputs
* **data:** What the Lorenzo module is trying to predict. Also used in diff calculation
* **reconstructed_f:** Feedback from the Quantizer used for the prediction

### Control Signal Outputs
* **o_valid:** Tell Quantizer that the data is valid to read
* **o_ready:** Telling an upstream module that it is ready to accept the next data sample as long as Quantizer is ready to accept data (**i_ready**) and we have the required feedback/first value handling (either **first** or **i_recon_valid** are high).
* **o_recon_valid:** Simply an output for **i_recon_valid** (i.e., same functionality)
* **o_recon_ready:** Used to tell the Quantizer that the Lorenzo is ready to accept the reconstructed feedback. Gated with **i_recon_ready**, **i_ready**, **i_valid** (ready for transmission in pipeline), and **!first** (only accept reconstructed if it isn't the first sample).

---

## Other Control Logic

### can_proceed
We only process the input (reconstructed feedback from Quantizer) if **i_valid = 1** (data is valid) and it is either the first data sample (from a dataset) or if **i_recon_valid = 1** (reconstruction feedback is marked as valid by the Quantizer).

---

## Pipeline Flow

* **Reset Logic:** Register inputs/outputs with 0 during high reset.
* **Stage 1:** If Quantizer is ready to accept an input and "**can_proceed**" is high, we register the data and either 0 or the reconstructed feedback based on the **first** logic. If not, we set **valid_r1** to 0 (insert a bubble). The reason we don't set it directly to **i_valid** is because if **i_ready** and **i_valid** are high, but **i_recon_valid** and **first** are low, we are not able to consume an input because there is no valid data to calculate the difference. Therefore, setting **valid_r1 <= i_valid**, would then mark the data at pipeline stage 1 as valid for the Quantizer to use which is incorrect.
* **Stage 2:** Since we have already pipelined the "**can_proceed**" value, we don't need to use it here and can instead use **i_ready** and **valid_r1** signals for computing this stage. In Stage 2, we compute **diff_f** and **pred_f** which are then assigned in combination to the **diff** and **pred** outputs. Note, the Quantizer only uses **diff**.

---

## Testbench

Since computation is very minimal in the Lorenzo Predictor, the testbench simulates the scenario where the prediction results in an outlier, resulting in the reconstructed feedback being the original data. The testbench also tests the stall condition where computation is paused until the feedback is received from the Quantizer.

For example, for the following 32-bit data,

1. `32'h05F0DC50`
2. `32'h04B2D64C`
3. `32'h047FB876`

the testbench outputs 3 different values to ensure correct functionality. First, the data going through the pipeline, and the resulting prediction and difference calculation. The first piece of data will always result in a prediction of 0 due to no feedback at this moment. Once the Quantizer receives the predicition and the difference between the original data and the prediction, it will send feedback back to the Lorenzo. For simplicity, this feedback is always the original data (simulating an outlier case).

### Golden Output Comparison

| Sample | Input Data (Hex) | Prediction (Hex) | Difference (Hex) |
| :--- | :--- | :--- | :--- |
| **[1]** | `32'h05F0DC50` | `32'h00000000` | `32'h05F0DC50` |
| **[2]** | `32'h04B2D64C` | `32'h05F0DC50` | `32'hFEC1F9FC` |
| **[3]** | `32'h047FB876` | `32'h04B2D64C` | `32'hFFCCE22A` |

Which matches with the result in the testbench.

---

### Pipeline Stall Analysis

For the stall case, **i_recon_valid** is set to 0 and **first** is set to 0, forcing **o_ready** to be low as well. We then wait multiple cycles to ensure **o_ready** remains low, causing the pipeline to stall. The following outputs are pasted from Vivado's TCL Console which show correct functionality.

```text
TYPE |   TIMESTAMP   | SIGNAL    | STATUS / OBSERVATION
-----|---------------|-----------|-------------------------------------------
TEST | Time=65000    | o_ready=0 | o_ready is low. Lorenzo working as expected
TEST | Time=75000    | o_ready=0 | o_ready is low. Lorenzo working as expected
TEST | Time=85000    | o_ready=0 | o_ready is low. Lorenzo working as expected
TEST | Time=95000    | o_ready=0 | o_ready is low. Lorenzo working as expected
```
---

## Resource Utilization and Timing Results 

### AMD Vivado
The AMD Kria Kv260 architecture is used with a parameterized **WIDTH** of 64. Under the constraint of 2.5ns (400 MHz) and using -mode out_of_context for Synthesis, the following performance and area were achieved.

# Area
* **Flip-Flops:** 727
* **Lookup Tables:** 216
* **BRAM:** 0
* **URAM:** 0

# Timing
* **Final Critical Path Delay:** 2.118 ns
* **Maximum Frequency:** 472 MHz
* **Worst Negative Slack (WNS):** 0.382 ns
* **Total Negative Slack (TNS):** 0 ns

### VTR

The k6_frac_N10_mem32K_40nm achitecture was used in VTR with a parameterized **WIDTH** of 64. The following performance and area were achieved.

# Area
* **Flip-Flops:** 130
* **Logic Elements:** 487
* **Lookup Tables:** 530 (0-LUT: 1, 1-LUT: 2, 2-LUT: 47, 3-LUT: 21, 4-LUT: 300, 5-LUT: 19, 6-LUT: 140)

---

# Timing
* **Final Critical Path Delay:** 7.437 ns
* **Maximum Frequency:** 134.469 MHz
* **Final Hold WNS:** 0 ns
* **Final Hold TNS:** 0 ns