// SZ Encoder Top Module
//
// Combines Lorenzo Predictor -> Quantizer -> Huffman Encoder into a complete
// SZ lossy compression encoding pipeline with DMA-compatible streaming interfaces.
//
// Pipeline:
//   Input data -> Lorenzo (diff) -> Quantizer (code) -> Huffman -> byte stream
//
// The quantizer's quant_diff output feeds back to Lorenzo's reconstructed_f
// input to maintain predictor state.
//
// DMA Interface Mapping:
//   Input:   s_axis_tdata[127:0] — [63:0] = data, [64] = first flag
//   Byte out:  m_axis_byte_tdata[7:0]
//   Outlier out: m_axis_outlier_tdata[127:0] — [63:0] = value, [95:64] = idx

`timescale 1ns/1ps

module sz_encoder_top #(
    parameter WIDTH     = 64,
    parameter FRAC_BITS = 55,
    parameter K         = 6,
    parameter RADIUS    = 512
)(
    input  logic                    clk,
    input  logic                    rst_n,

    // Input data stream (DMA AXI-Stream compatible)
    input  logic [127:0]            s_axis_tdata,
    input  logic [15:0]             s_axis_tkeep,
    input  logic                    s_axis_tlast,
    input  logic                    s_axis_tvalid,
    output logic                    s_axis_tready,

    // Compressed byte stream output (DMA AXI-Stream compatible)
    output logic [7:0]              m_axis_byte_tdata,
    output logic [0:0]              m_axis_byte_tkeep,
    output logic                    m_axis_byte_tvalid,
    output logic                    m_axis_byte_tlast,
    input  logic                    m_axis_byte_tready,

    // Outlier output (DMA AXI-Stream compatible)
    // [63:0]  = outlier_value (original sample)
    // [95:64] = outlier_idx   (sample index)
    output logic [127:0]            m_axis_outlier_tdata,
    output logic [15:0]             m_axis_outlier_tkeep,
    output logic                    m_axis_outlier_tvalid,
    output logic                    m_axis_outlier_tlast,
    input  logic                    m_axis_outlier_tready,

    // Flush control
    input  logic                    flush,
    output logic                    flush_done,
    output logic [3:0]              padding_bits
);

    // -------------------------------------------------------------------------
    // Unpack DMA input: [63:0] = data, [64] = first
    // -------------------------------------------------------------------------
    logic signed [WIDTH-1:0] data_in;
    logic                    first;

    assign data_in = s_axis_tdata[WIDTH-1:0];
    assign first   = s_axis_tdata[64];

    // -------------------------------------------------------------------------
    // Internal signals for outlier merging
    // -------------------------------------------------------------------------
    logic                    outlier_valid;
    logic [31:0]             outlier_idx;
    logic [WIDTH-1:0]        outlier_value;
    logic                    outlier_ready;

    // outlier_tdata, outlier_tvalid, outlier_ready, outlier_tlast are driven
    // by the terminator mux at the bottom of this module.

    // -------------------------------------------------------------------------
    // Derived parameters
    // -------------------------------------------------------------------------
    localparam CODE_BITS = 11;

    // Internal signals: Lorenzo <-> Quantizer
    logic signed [WIDTH-1:0] lorenzo_diff;
    logic                    lorenzo_diff_valid;
    logic                    lorenzo_diff_ready;
    logic signed [WIDTH-1:0] lorenzo_pred;
    logic signed [WIDTH-1:0] lorenzo_data_out;  // Original data from Lorenzo

    // Quantizer feedback -> Lorenzo
    logic signed [WIDTH-1:0] quant_diff_raw;      // Raw quant_diff from quantizer
    logic signed [WIDTH-1:0] quant_pred_out;      // Prediction passed through quantizer
    logic signed [WIDTH-1:0] quant_data_out;      // Original data passed through quantizer
    logic                    quant_is_quantizable_fb; // is_quantizable for feedback path
    logic signed [WIDTH-1:0] quant_diff_feedback; // Reconstructed value for feedback
    logic                    quant_diff_valid;    // Quantizer feedback valid
    logic                    lorenzo_recon_ready; // Lorenzo ready to accept feedback

    // Quantizer -> Huffman
    logic [CODE_BITS-1:0]    quant_code;
    logic                    quant_is_quantizable;
    logic                    quant_code_valid;
    logic                    quant_code_ready;

    // Lorenzo ready signal to upstream
    logic lorenzo_upstream_ready;

    // -------------------------------------------------------------------------
    // Lorenzo Predictor
    // -------------------------------------------------------------------------

    lorenzo_1d #(
        .WIDTH     (WIDTH),
        .FRAC_BITS (FRAC_BITS),
        .K         (K),
        .RADIUS    (RADIUS)
    ) u_lorenzo (
        .clk              (clk),
        .rst              (~rst_n),              // Lorenzo uses active-high reset
        .first            (first),
        // Input data channel
        .i_valid          (s_axis_tvalid),
        .o_ready          (lorenzo_upstream_ready),
        .data             (data_in),
        // Feedback channel from quantizer
        .i_recon_valid    (quant_diff_valid),
        .o_recon_ready    (lorenzo_recon_ready),
        .reconstructed_f  (quant_diff_feedback),
        // Output channel to quantizer
        .o_valid          (lorenzo_diff_valid),
        .i_ready          (lorenzo_diff_ready),
        .diff             (lorenzo_diff),
        .pred             (lorenzo_pred),
        .data_out         (lorenzo_data_out),
        // Unused
        .o_recon_valid    ()
    );

    assign s_axis_tready = lorenzo_upstream_ready;

    // -------------------------------------------------------------------------
    // Quantizer
    // -------------------------------------------------------------------------

    sz_quantize #(
        .FRAC_BITS (FRAC_BITS),
        .K         (K),
        .RADIUS    (RADIUS),
        .WIDTH     (WIDTH)
    ) u_quantize (
        .clk           (clk),
        .rst_n         (rst_n),
        // Input channel with pass-through data
        .diff          (lorenzo_diff),
        .pred_in       (lorenzo_pred),
        .data_in       (lorenzo_data_out),
        .diff_valid    (lorenzo_diff_valid),
        .diff_ready    (lorenzo_diff_ready),
        // Output channel 1: code
        .code_bullet   (quant_code),
        .is_quantizable(quant_is_quantizable),
        .code_valid    (quant_code_valid),
        .code_ready    (quant_code_ready),
        // Output channel 2: feedback with pass-through data
        .quant_diff    (quant_diff_raw),
        .pred_out      (quant_pred_out),
        .data_out      (quant_data_out),
        .is_quantizable_fb (quant_is_quantizable_fb),
        .quant_valid   (quant_diff_valid),
        .quant_ready   (lorenzo_recon_ready)
    );

    // Compute reconstructed value for feedback to Lorenzo
    // For quantizable samples: reconstructed = prediction + quant_diff
    // For outliers: use original data as the new prediction base
    assign quant_diff_feedback = quant_is_quantizable_fb ?
                                 (quant_pred_out + quant_diff_raw) :
                                 quant_data_out;

    // -------------------------------------------------------------------------
    // Huffman Encoder
    // -------------------------------------------------------------------------

    // Map quantizer code to Huffman input
    // Huffman expects 10-bit code (0-1023), with 0 = outlier
    // For outliers (is_quantizable=0), send code=0 to Huffman
    logic [9:0] huffman_code_in;
    assign huffman_code_in = quant_is_quantizable ? quant_code[9:0] : 10'd0;

    huffman_encoder #(
        .WIDTH (WIDTH)
    ) u_huffman (
        .clk             (clk),
        .rst_n           (rst_n),
        .code_valid      (quant_code_valid),
        .code            (huffman_code_in),
        .code_ready      (quant_code_ready),
        .outlier_data_in (quant_data_out),
        .outlier_valid   (outlier_valid),
        .outlier_idx     (outlier_idx),
        .outlier_value   (outlier_value),
        .outlier_ready   (outlier_ready),
        .byte_valid      (m_axis_byte_tvalid),
        .byte_out        (m_axis_byte_tdata),
        .byte_ready      (m_axis_byte_tready),
        .flush           (flush),
        .flush_done      (flush_done),
        .padding_bits    (padding_bits)
    );

    // -------------------------------------------------------------------------
    // tlast & tkeep generation for DMA S2MM
    // -------------------------------------------------------------------------
    // Byte stream: tlast asserts on the final byte (coincides with flush_done)
    assign m_axis_byte_tlast = flush_done;
    assign m_axis_byte_tkeep = 1'b1;

    // Outlier stream: DO NOT assert tlast per-beat (would complete the DMA after
    // the first outlier, blocking the pipeline via out_busy).
    // Instead, send a terminator beat with tlast=1 one cycle after flush_done.
    logic flush_done_d1;
    logic outlier_term;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            flush_done_d1 <= 1'b0;
        else
            flush_done_d1 <= flush_done;
    end

    // 1-cycle pulse one cycle after flush_done
    assign outlier_term = flush_done_d1 & ~flush_done;

    // Mux: normal outlier output OR terminator beat (all-zero with tlast)
    assign m_axis_outlier_tdata  = outlier_term ? 128'd0 :
                                   {32'd0, outlier_idx, outlier_value};
    assign m_axis_outlier_tvalid = outlier_term | outlier_valid;
    assign m_axis_outlier_tlast  = outlier_term;
    assign outlier_ready         = outlier_term ? 1'b0 : m_axis_outlier_tready;
    assign m_axis_outlier_tkeep  = 16'hFFFF;

endmodule
