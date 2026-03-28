// Lorenzo 1D Predictor - Latency Insensitive Implementation
//
// This module computes: diff = data - reconstructed_feedback
// It decouples input acceptance from feedback reception using internal buffering,
// making it fully latency insensitive.
//
// Pipeline: 2 cycles from input acceptance to output valid
//
// Flow control:
//   - Input channel (data): standard valid/ready handshake
//   - Feedback channel (reconstructed_f): standard valid/ready handshake
//   - Output channel (diff, pred): standard valid/ready handshake
//
// The module can accept new input data independently of feedback arrival.
// Feedback is matched with buffered data using a small FIFO.

module lorenzo_1d #(
    parameter WIDTH = 32,
    parameter FRAC_BITS = 55,
    parameter K = 10,
    parameter RADIUS = 512
) (
    input  logic                    clk,
    input  logic                    rst,

    // Control
    input  logic                    first,          // First sample flag (use 0 as prediction)

    // Input data channel (AXI-Stream style)
    input  logic                    i_valid,
    output logic                    o_ready,
    input  logic signed [WIDTH-1:0] data,

    // Feedback channel from quantizer (AXI-Stream style)
    input  logic                    i_recon_valid,
    output logic                    o_recon_ready,
    input  logic signed [WIDTH-1:0] reconstructed_f,

    // Output channel (AXI-Stream style)
    output logic                    o_valid,
    input  logic                    i_ready,
    output logic signed [WIDTH-1:0] diff,
    output logic signed [WIDTH-1:0] pred,
    output logic signed [WIDTH-1:0] data_out,  // Original data (for outlier handling)

    // Unused - kept for interface compatibility
    output logic                    o_recon_valid
);

    // -------------------------------------------------------------------------
    // Input data buffer (skid buffer for input data + first flag)
    // Allows accepting input independently of feedback
    // -------------------------------------------------------------------------

    localparam DATA_BUF_DEPTH = 4;  // Must be >= pipeline depth + 1

    logic signed [WIDTH-1:0] data_buf [DATA_BUF_DEPTH-1:0];
    logic                    first_buf [DATA_BUF_DEPTH-1:0];
    logic [$clog2(DATA_BUF_DEPTH):0] data_buf_count;
    logic [$clog2(DATA_BUF_DEPTH)-1:0] data_wr_ptr, data_rd_ptr;

    wire data_buf_full  = (data_buf_count == DATA_BUF_DEPTH);
    wire data_buf_empty = (data_buf_count == 0);

    // Accept input when buffer not full
    assign o_ready = !data_buf_full;

    wire input_accept = i_valid && o_ready;

    // Write to data buffer
    always_ff @(posedge clk) begin
        if (rst) begin
            data_wr_ptr <= '0;
            for (int i = 0; i < DATA_BUF_DEPTH; i++) begin
                data_buf[i]  <= '0;
                first_buf[i] <= 1'b0;
            end
        end else if (input_accept) begin
            data_buf[data_wr_ptr]  <= data;
            first_buf[data_wr_ptr] <= first;
            data_wr_ptr <= data_wr_ptr + 1;
        end
    end

    // -------------------------------------------------------------------------
    // Feedback buffer (for reconstructed values)
    // -------------------------------------------------------------------------

    localparam RECON_BUF_DEPTH = 4;

    logic signed [WIDTH-1:0] recon_buf [RECON_BUF_DEPTH-1:0];
    logic [$clog2(RECON_BUF_DEPTH):0] recon_buf_count;
    logic [$clog2(RECON_BUF_DEPTH)-1:0] recon_wr_ptr, recon_rd_ptr;

    wire recon_buf_full  = (recon_buf_count == RECON_BUF_DEPTH);
    wire recon_buf_empty = (recon_buf_count == 0);

    // Accept feedback when buffer not full
    assign o_recon_ready = !recon_buf_full;

    wire recon_accept = i_recon_valid && o_recon_ready;

    // Write to feedback buffer
    always_ff @(posedge clk) begin
        if (rst) begin
            recon_wr_ptr <= '0;
            for (int i = 0; i < RECON_BUF_DEPTH; i++) begin
                recon_buf[i] <= '0;
            end
        end else if (recon_accept) begin
            recon_buf[recon_wr_ptr] <= reconstructed_f;
            recon_wr_ptr <= recon_wr_ptr + 1;
        end
    end

    // -------------------------------------------------------------------------
    // Processing stage - compute diff when we have matching data and feedback
    // -------------------------------------------------------------------------

    // Read from data buffer
    wire signed [WIDTH-1:0] data_head  = data_buf[data_rd_ptr];
    wire                    first_head = first_buf[data_rd_ptr];

    // Read from feedback buffer
    wire signed [WIDTH-1:0] recon_head = recon_buf[recon_rd_ptr];

    // Can process when:
    // - Data buffer has entry AND
    // - Either it's 'first' (no feedback needed) OR feedback buffer has entry AND
    // - Output can accept (downstream ready or output not valid)
    wire output_accept = i_ready || !o_valid_r;
    wire can_process = !data_buf_empty &&
                       (first_head || !recon_buf_empty) &&
                       output_accept;

    // Consume from buffers when processing
    wire data_consume  = can_process;
    wire recon_consume = can_process && !first_head;

    // Update read pointers
    always_ff @(posedge clk) begin
        if (rst) begin
            data_rd_ptr <= '0;
        end else if (data_consume) begin
            data_rd_ptr <= data_rd_ptr + 1;
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            recon_rd_ptr <= '0;
        end else if (recon_consume) begin
            recon_rd_ptr <= recon_rd_ptr + 1;
        end
    end

    // Update buffer counts
    always_ff @(posedge clk) begin
        if (rst) begin
            data_buf_count <= '0;
        end else begin
            case ({input_accept, data_consume})
                2'b10:   data_buf_count <= data_buf_count + 1;
                2'b01:   data_buf_count <= data_buf_count - 1;
                default: data_buf_count <= data_buf_count;
            endcase
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            recon_buf_count <= '0;
        end else begin
            case ({recon_accept, recon_consume})
                2'b10:   recon_buf_count <= recon_buf_count + 1;
                2'b01:   recon_buf_count <= recon_buf_count - 1;
                default: recon_buf_count <= recon_buf_count;
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // Output register stage
    // -------------------------------------------------------------------------

    logic                    o_valid_r;
    logic signed [WIDTH-1:0] diff_r;
    logic signed [WIDTH-1:0] pred_r;
    logic signed [WIDTH-1:0] data_out_r;

    always_ff @(posedge clk) begin
        if (rst) begin
            o_valid_r  <= 1'b0;
            diff_r     <= '0;
            pred_r     <= '0;
            data_out_r <= '0;
        end else begin
            if (i_ready) begin
                o_valid_r <= 1'b0;
            end
            if (can_process) begin
                o_valid_r  <= 1'b1;
                pred_r     <= first_head ? '0 : recon_head;
                diff_r     <= data_head - (first_head ? '0 : recon_head);
                data_out_r <= data_head;  // Pass through original data
            end
        end
    end

    assign o_valid   = o_valid_r;
    assign diff      = diff_r;
    assign pred      = pred_r;
    assign data_out  = data_out_r;

    // Unused output - always low (feedback passthrough not needed in this design)
    assign o_recon_valid = 1'b0;

    // -------------------------------------------------------------------------
    // Waveform dumping for simulation
    // -------------------------------------------------------------------------
    `ifdef COCOTB_SIM
    initial begin
        if ($test$plusargs("WAVES")) begin
            $dumpfile("lorenzo_1d.vcd");
            $dumpvars(0, lorenzo_1d);
        end
    end
    `endif

endmodule
