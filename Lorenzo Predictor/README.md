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
* **Stage 2 and 3:** Since we have already pipelined the "**can_proceed**" value, we don't need to use it here and can instead use **i_ready** and **valid_r1/valid_r2** signals for computing these pipeline stages. In Stage 2, we are simply moving data to another register. However in Stage 3, we compute **diff_f** and **pred_f** which are then assigned in combination to the **diff** and **pred** outputs. Note, the Quantizer only uses **diff**.

---

## Resource Utilization and Timing Results (VTR)

The k6_frac_N10_mem32K_40nm board was used in VTR using a parameterized **WIDTH** of 64 (Q8.55 format)

# AREA
* **Flip-Flops:** 332
* **Logic Elements:** 450
* **Lookup Tables:** 491

---

# Timing
* **Final Critical Path Delay:** 11.3038 ns
* **Maximum Frequency:** 88.4656 MHz
* **Final Hold WNS:** 0 ns
* **Final Hold TNS:** 0 ns
