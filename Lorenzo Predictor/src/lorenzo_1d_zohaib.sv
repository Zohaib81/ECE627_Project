module lorenzo_1d #(
    parameter WIDTH = 32,
    parameter FRAC_BITS = 24,
    parameter K = 10,
    parameter RADIUS = 512
) (
    input                     clk,
    input                     rst_n,
    
    // Data input
    input                     first,
    input signed [WIDTH-1:0]  data,
    input                     data_valid,
    output                    data_ready,
    
    // Output to Quantizer (prediction difference)
    output signed [WIDTH-1:0] lorenzo_diff, // original data - prediction
    output                    diff_valid,
    input                     diff_ready,
    
    // Input from Quantizer (dequantized diff)
    input signed [WIDTH-1:0]  quant_diff, // dequantized diff
    input                     quant_valid,
    input                     is_quantizable,
    output                    quant_ready
);
    
    localparam signed [WIDTH-1:0] PRECISION = (1 << (FRAC_BITS - K));
    
    logic                     consume_quant; // ready to take dequantized diff
    logic                     consume_data;
    logic                     consume_inputs;
    logic                     send_output;
    
    logic                     diff_valid_r;
    logic                     quant_valid_r;
    
    logic signed [WIDTH-1:0]  quant_diff_r;
    logic signed [WIDTH-1:0]  data_r;
    logic signed [WIDTH-1:0]  pred_r;
    
    assign consume_quant = quant_valid && quant_ready; // Lorenzo ready to accept and input is valid
    assign consume_data = data_valid && data_ready;
    assign send_output = diff_ready | ~diff_valid_r; // able to move to the next stage of the pipeline
    
    assign quant_ready = send_output | ~quant_valid_r; 
    
    assign data_ready  = ~quant_valid_r | send_output;
    assign consume_inputs = consume_data && consume_quant;
    
    assign diff_valid = diff_valid_r;
    
    logic signed [WIDTH-1:0] recon_history; // The stored reconstructed[i-1]
    
    logic signed [WIDTH-1:0] current_pred;
    assign current_pred = first ? '0 : recon_history;
    
    always @(posedge clk) begin
        if (!rst_n) begin
            data_r <= '0;
            pred_r <= '0;
            quant_diff_r <= '0;
            quant_valid_r <= 1'b0;
        end else begin
            if (send_output) begin
                quant_valid_r <= 1'b0;
            end
            if (consume_inputs) begin
                data_r <= data;
                pred_r <= current_pred;
                quant_diff_r <= quant_diff;
                quant_valid_r <= 1'b1;
            end
        end
    end
    
    logic signed [WIDTH-1:0] dre; 
    assign dre = pred_r + quant_diff_r;
    
    logic signed [WIDTH-1:0] diff_err;
    assign diff_err = (dre > data_r) ? (dre - data_r) : (data_r - dre);
    
    logic is_in_bound;
    assign is_in_bound = (diff_err <= PRECISION);
    
    logic signed [WIDTH-1:0] diff_r;
    logic signed [WIDTH-1:0] diff_r_comb;
    assign diff_r_comb = data_r - pred_r;
    
    always @(posedge clk) begin
        if (!rst_n) begin
            diff_valid_r <= 1'b0;
            diff_r <= '0;
            recon_history <= '0;
        end else begin
            if (diff_ready) begin
                diff_valid_r <= 1'b0;
            end
            if (quant_valid_r && send_output) begin
                diff_valid_r <= 1'b1;
                diff_r <= diff_r_comb;
            
                if (is_quantizable && is_in_bound) begin
                    recon_history <= dre;
                end else begin
                    recon_history <= data_r;
                end
            end
        end
    end
    
    assign lorenzo_diff = diff_r;
    
endmodule
