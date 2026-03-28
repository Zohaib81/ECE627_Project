module sz_quantize #(
    parameter FRAC_BITS = 24,        // fractional bits (e.g. 24 for Q8.24, 55 for Q8.55)
    parameter K         = 10,        // precision = 2^(-K) in real domain
    parameter RADIUS    = 512,
    parameter WIDTH     = 32         // total word width (e.g. 32 for Q8.24, 64 for Q8.55)
)(
    input  wire                         clk,
    input  wire                         rst_n,

    // Input channel: prediction error + pass-through data
    input  wire signed [WIDTH-1:0]      diff,
    input  wire signed [WIDTH-1:0]      pred_in,      // Pass-through: prediction used
    input  wire signed [WIDTH-1:0]      data_in,      // Pass-through: original data
    input  wire                         diff_valid,
    output wire                         diff_ready,

    // Output channel 1: quantization code + outlier flag
    output wire        [CODE_BITS-1:0]  code_bullet,
    output wire                         is_quantizable,
    output wire                         code_valid,
    input  wire                         code_ready,

    // Output channel 2: dequantized diff (for feedback) + pass-through data
    output wire signed [WIDTH-1:0]      quant_diff,
    output wire signed [WIDTH-1:0]      pred_out,     // Pass-through: prediction used
    output wire signed [WIDTH-1:0]      data_out,     // Pass-through: original data
    output wire                         is_quantizable_fb, // is_quantizable for feedback path
    output wire                         quant_valid,
    input  wire                         quant_ready
);

    // Derived parameters
    localparam SHIFT    = FRAC_BITS - K;       // right-shift for division by precision
    localparam CAPACITY = 2 * RADIUS;          // max quantizable code
    localparam CODE_BITS = 11; // $clog2(CAPACITY)+1 = $clog2(1024)+1; hardcoded for Parmys Verilog-2005 frontend

    // Input register stage
    reg signed [WIDTH-1:0] diff_r;
    reg signed [WIDTH-1:0] pred_r;
    reg signed [WIDTH-1:0] data_r;
    reg                    diff_valid_r;

    wire input_accept = diff_valid && diff_ready;
    wire output_accept = (code_ready | ~code_valid_r) & (quant_ready | ~quant_valid_r);

    assign diff_ready = output_accept | ~diff_valid_r;

    always @(posedge clk) begin
        if (!rst_n) begin
            diff_r       <= '0;
            pred_r       <= '0;
            data_r       <= '0;
            diff_valid_r <= 1'b0;
        end else begin
            if (output_accept) begin
                diff_valid_r <= 1'b0;
            end
            if (input_accept) begin
                diff_r       <= diff;
                pred_r       <= pred_in;
                data_r       <= data_in;
                diff_valid_r <= 1'b1;
            end
        end
    end

    // Algorithm 1, Line 4: code_circle = floor(|diff| / p) + 1
    wire signed [WIDTH-1:0] abs_diff;
    wire        [WIDTH-1:0] code_circle;
    assign abs_diff    = diff_r[WIDTH-1] ? -diff_r : diff_r;
    assign code_circle = (abs_diff >> SHIFT) + 1;

    // Algorithm 1, Line 5: capacity check
    wire capacity_ok;
    assign capacity_ok = (code_circle < CAPACITY);

    // Algorithm 1, Line 6: apply sign
    wire signed [WIDTH-1:0] signed_code;
    assign signed_code = diff_r[WIDTH-1] ? -code_circle : code_circle;

    // Algorithm 1, Line 7: code_bullet = int(signed_code / 2) + radius
    // Truncate toward zero (matching Python int(x/2)), not toward -inf (>>>)
    wire signed [WIDTH-1:0] half;
    assign half = (signed_code[WIDTH-1] && signed_code[0])
        ? (signed_code >>> 1) + 1
        : (signed_code >>> 1);

    wire [CODE_BITS-1:0] code_bullet_comb;
    assign code_bullet_comb = half + RADIUS;

    // Algorithm 1, Line 8 (diff part): 2 * half * precision
    // precision_raw = 2^SHIFT, so multiply = left shift by SHIFT
    // quant_diff = (half * 2) << SHIFT
    wire signed [WIDTH-1:0] doubled;
    assign doubled = half <<< 1;
    wire signed [WIDTH-1:0] quant_diff_comb;
    assign quant_diff_comb = doubled <<< SHIFT;

    // Overbound check: |quant_diff - diff| <= precision
    // This ensures the reconstruction error is within tolerance
    // precision = 2^SHIFT, so check: |quant_diff_comb - diff_r| <= (1 << SHIFT)
    wire signed [WIDTH-1:0] recon_error;
    wire signed [WIDTH-1:0] abs_recon_error;
    wire signed [WIDTH-1:0] precision_val;
    assign recon_error = quant_diff_comb - diff_r;
    assign abs_recon_error = recon_error[WIDTH-1] ? -recon_error : recon_error;
    assign precision_val = (1 << SHIFT);
    wire overbound_ok;
    assign overbound_ok = (abs_recon_error <= precision_val);

    // Final quantizable check: capacity OK AND overbound OK
    wire is_quantizable_comb;
    assign is_quantizable_comb = capacity_ok && overbound_ok;

    // Output valid registers
    reg code_valid_r;
    reg quant_valid_r;

    // Output data registers
    reg [CODE_BITS-1:0]     code_bullet_r;
    reg                     is_quantizable_r;
    reg signed [WIDTH-1:0]  quant_diff_r;
    reg signed [WIDTH-1:0]  pred_out_r;
    reg signed [WIDTH-1:0]  data_out_r;
    reg                     is_quantizable_fb_r;

    always @(posedge clk) begin
        if (!rst_n) begin
            code_valid_r     <= 1'b0;
            quant_valid_r    <= 1'b0;
            code_bullet_r    <= '0;
            is_quantizable_r <= 1'b0;
            quant_diff_r     <= '0;
            pred_out_r       <= '0;
            data_out_r       <= '0;
            is_quantizable_fb_r <= 1'b0;
        end else begin
            // Code output channel
            if (code_ready) begin
                code_valid_r <= 1'b0;
            end
            if (diff_valid_r && output_accept) begin
                code_valid_r     <= 1'b1;
                code_bullet_r    <= code_bullet_comb;
                is_quantizable_r <= is_quantizable_comb;
            end

            // Quant output channel
            if (quant_ready) begin
                quant_valid_r <= 1'b0;
            end
            if (diff_valid_r && output_accept) begin
                quant_valid_r <= 1'b1;
                quant_diff_r  <= quant_diff_comb;
                pred_out_r    <= pred_r;
                data_out_r    <= data_r;
                is_quantizable_fb_r <= is_quantizable_comb;
            end
        end
    end

    assign code_bullet    = code_bullet_r;
    assign is_quantizable = is_quantizable_r;
    assign code_valid     = code_valid_r;

    assign quant_diff  = quant_diff_r;
    assign pred_out    = pred_out_r;
    assign data_out    = data_out_r;
    assign is_quantizable_fb = is_quantizable_fb_r;
    assign quant_valid = quant_valid_r;

    // Waveform dumping for simulation
    `ifdef COCOTB_SIM
    initial begin
        if ($test$plusargs("WAVES")) begin
            $dumpfile("sz_quantize.vcd");
            $dumpvars(0, sz_quantize);
        end
    end
    `endif

endmodule
