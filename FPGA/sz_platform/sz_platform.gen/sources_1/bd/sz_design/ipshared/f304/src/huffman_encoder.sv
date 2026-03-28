// Huffman Encoder — top-level
//
// Instantiates huffman_lut + bit_packer and manages the 1-cycle LUT latency.
// Also handles the outlier side-channel: code=0 is passed through to the
// bitstream (marks outlier position for decoder), and simultaneously signals
// outlier_valid with the sample index and original float64 value.
//
// Pipeline:
//   Cycle N:   code arrives  → fed to huffman_lut
//   Cycle N+1: (cw, len) out → fed to bit_packer → byte_out
//
// All channels are fully latency-insensitive (AXI-stream valid/ready):
//   Input  : code_valid    / code_ready
//   Output : byte_valid    / byte_ready
//   Outlier: outlier_valid / outlier_ready
//
// Outlier back-pressure:
//   Stage-1 is held (not consumed) while outlier_valid=1 and outlier_ready=0.
//   outlier_valid stays high until outlier_ready=1 (AXI-stream hold rule).
//   Firing is gated on bp_in_valid — so outlier fires exactly ONCE per code=0,
//   on the cycle the code is actually consumed from stage-1 (not when stalled).
//
// Flush:
//   Assert flush=1 after the last code_valid pulse. Flush is delayed by 1
//   cycle to align with the LUT pipeline stage.

`timescale 1ns/1ps

module huffman_encoder #(
    parameter WIDTH = 64  // Data width for outlier values
) (
    input  logic        clk,
    input  logic        rst_n,

    // Code input (from Quant block)
    input  logic        code_valid,       // new code ready
    input  logic [9:0]  code,             // quantization code (0-1023; 0 = outlier)
    output logic        code_ready,       // can accept new code this cycle

    // Outlier side-channel (AXI-stream: transfer when outlier_valid & outlier_ready)
    input  logic [WIDTH-1:0] outlier_data_in,  // original value for current outlier
    output logic             outlier_valid,    // outlier waiting to be accepted
    output logic [31:0]      outlier_idx,      // sample index of the outlier
    output logic [WIDTH-1:0] outlier_value,    // original value of the outlier
    input  logic             outlier_ready,    // downstream can accept outlier this cycle

    // Byte stream output (AXI-stream: transfer when byte_valid & byte_ready)
    output logic        byte_valid,
    output logic [7:0]  byte_out,
    input  logic        byte_ready,       // downstream back-pressure

    // Flush / end-of-stream
    input  logic        flush,            // assert after last code_valid
    output logic        flush_done,
    output logic [3:0]  padding_bits
);

    // -------------------------------------------------------------------------
    // Stage 0 → Stage 1 pipeline register (absorbs LUT latency)
    // -------------------------------------------------------------------------

    logic        lut_valid_r;      // Stage-1 valid (LUT output ready)
    logic [9:0]  code_r;           // code that entered LUT last cycle
    logic        flush_d1;         // flush delayed by 1 cycle

    // LUT outputs
    logic [15:0] lut_data;
    logic [3:0]  lut_length;
    logic [11:0] lut_codeword;

    assign lut_length   = lut_data[15:12];
    assign lut_codeword = lut_data[11:0];

    // -------------------------------------------------------------------------
    // LUT instantiation
    // -------------------------------------------------------------------------

    huffman_lut lut_inst (
        .clk  (clk),
        .addr (code),
        .data (lut_data)
    );

    // -------------------------------------------------------------------------
    // bit_packer instantiation
    // -------------------------------------------------------------------------

    logic bp_in_valid;
    logic bp_ready;

    // out_busy: outlier output channel is occupied — downstream hasn't accepted yet.
    // While busy, we must NOT consume another code from stage-1 (it might be a
    // second outlier, and we can't overwrite the pending outlier_valid/idx/value).
    wire out_busy = outlier_valid & ~outlier_ready;

    // Stage-1 can only be consumed when:
    //   - bit_packer can accept   (bp_ready)
    //   - outlier output is free  (~out_busy)
    assign bp_in_valid = lut_valid_r & bp_ready & ~out_busy;

    bit_packer bp_inst (
        .clk          (clk),
        .rst_n        (rst_n),
        .in_valid     (bp_in_valid),
        .codeword     (lut_codeword),
        .length       (lut_length),
        .flush        (flush_d1),
        .byte_valid   (byte_valid),
        .byte_out     (byte_out),
        .byte_ready   (byte_ready),
        .flush_done   (flush_done),
        .padding_bits (padding_bits),
        .ready        (bp_ready)
    );

    // -------------------------------------------------------------------------
    // Sample index counter (for outlier_idx)
    // -------------------------------------------------------------------------

    logic [31:0] sample_idx;   // increments with each accepted code

    // -------------------------------------------------------------------------
    // Pipeline registers and control
    // -------------------------------------------------------------------------

    // code_ready: accept new code when Stage-1 is empty OR being consumed this cycle.
    // Consuming requires both bp_ready AND ~out_busy (via bp_in_valid).
    assign code_ready = ~lut_valid_r | bp_in_valid;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            lut_valid_r   <= 1'b0;
            code_r        <= 10'b0;
            flush_d1      <= 1'b0;
            sample_idx    <= 32'b0;
            outlier_valid <= 1'b0;
            outlier_idx   <= 32'b0;
            outlier_value <= '0;
        end else begin
            // Stage 0 → Stage 1: register LUT inputs with hold-until-consumed logic.
            // - If bit_packer consumed this cycle (bp_in_valid=1): load next if available.
            // - If stage 1 is empty (!lut_valid_r): load if new code valid.
            // - If stage 1 is full but not consumed: hold.
            if (bp_in_valid || !lut_valid_r) begin
                lut_valid_r <= code_valid & code_ready;
                code_r      <= code;
            end
            // else: hold lut_valid_r=1 and code_r unchanged.
            flush_d1 <= flush;

            // Advance sample index on each accepted code
            if (code_valid & code_ready)
                sample_idx <= sample_idx + 32'd1;

            // Outlier side-channel (AXI-stream hold semantics):
            // - Set outlier_valid when the outlier code is actually consumed from
            //   stage-1 (bp_in_valid=1 gates the fire, so it fires exactly once).
            // - Hold outlier_valid until outlier_ready=1.
            // - When accepted and no new outlier fires simultaneously, clear.
            if (lut_valid_r && code_r == 10'd0 && bp_in_valid) begin
                // Outlier consumed this cycle — latch and signal downstream.
                outlier_valid <= 1'b1;
                outlier_idx   <= sample_idx - 32'd1; // index of the just-processed code
                outlier_value <= outlier_data_in;
            end else if (outlier_valid && outlier_ready) begin
                // Downstream accepted — clear (no new outlier firing this cycle).
                outlier_valid <= 1'b0;
                outlier_idx   <= 32'b0;
                outlier_value <= '0;
            end
            // else: hold outlier_valid/idx/value stable.
        end
    end

endmodule
