module lorenzo_1d #(
    parameter WIDTH = 64,
    parameter FRAC_BITS = 55,
    parameter K = 10,
    parameter RADIUS = 512
) (
    input clk,
    input rst,
    input first,
    input i_valid,
    input i_ready,
    input i_recon_valid,
    input i_recon_ready,
    output o_valid,
    output o_ready,
    output o_recon_valid,
    output o_recon_ready,
    input signed [WIDTH-1:0] data,
    input signed [WIDTH-1:0] reconstructed_f,
    output signed [WIDTH-1:0] diff,
    output signed [WIDTH-1:0] pred
);

    logic valid_r1, valid_r2, valid_r3;
    logic signed [WIDTH-1:0] data_r1, diff_r, diff_f;
    logic signed [WIDTH-1:0] recon_r1, pred_r, pred_f;

    logic can_proceed;
    /* Only process the data if we have a valid input 
    -> (i_valid and first is high (0 input) or i_recon high (reconstructed feedback))
    */
    assign can_proceed = i_valid && (first || i_recon_valid);

    assign o_ready = i_ready && (first || i_recon_valid);
    
    // Tell the Quantizer we consumed the feedback
    assign o_recon_ready = i_recon_ready && i_ready && i_valid && !first;

    assign o_valid = valid_r3;
    assign diff = diff_f;
    assign pred = pred_f;
    assign o_recon_valid = i_recon_valid;

    always_ff @(posedge clk) begin
        if (rst) begin
            valid_r1 <= 0; valid_r2 <= 0; valid_r3 <= 0;
            data_r1 <= 0; diff_r <= 0; diff_f <= 0;
            recon_r1 <= 0; pred_r <= 0; pred_f <= 0;
        end else begin
            
            // Cycle 1
            if (i_ready) begin
                valid_r1 <= can_proceed;
                if (can_proceed) begin
                    
                    data_r1  <= data;
                    recon_r1 <= first ? '0 : reconstructed_f;
                end else begin
                    // Insert a bubble (0) if we cannot proceed
                    valid_r1 <= 0;
                end
            end

            // Cycle 2
            if (i_ready) begin
                valid_r2 <= valid_r1;
                if (valid_r1) begin
                    diff_r <= data_r1;
                    pred_r <= recon_r1;
                end
                // Cycle 3
                valid_r3 <= valid_r2;
                if (valid_r2) begin
                    diff_f <= diff_r - pred_r; // Compute diff which is sent to Quantizer
                    pred_f <= pred_r;
                end
            end
        end
    end
endmodule