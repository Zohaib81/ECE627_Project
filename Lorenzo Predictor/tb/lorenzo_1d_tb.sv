`timescale 1ns/1ps

module lorenzo_1d_tb();
    localparam CLK_PERIOD = 10;
    localparam WIDTH = 64;
    
    logic clk, rst, first, i_valid, i_ready, i_recon_valid, i_recon_ready;
    logic o_valid, o_ready, o_recon_valid, o_recon_ready;
    logic signed [WIDTH-1:0] data, reconstructed_f, diff, pred;
    
    logic sim_failed;

    lorenzo_1d #(.WIDTH(WIDTH)) 
        dut (
        .clk(clk),
        .rst(rst),
        .first(first),
        .i_valid(i_valid),
        .i_ready(i_ready),
        .i_recon_valid(i_recon_valid),
        .i_recon_ready(i_recon_ready),
        .o_valid(o_valid),
        .o_ready(o_ready),
        .o_recon_valid(o_recon_valid),
        .o_recon_ready(o_recon_ready),
        .data(data),
        .reconstructed_f(reconstructed_f),
        .diff(diff),
        .pred(pred)
        
        );
    
        logic [WIDTH-1:0] test_data [0:4] = '{
        64'h05F0DC50B5FF9B80,
        64'h04B2D64C91EFAC00,
        64'h047FB87696DF7100,
        64'h049D49337DB16B00,
        64'h034255273757E140
    };
    
    // Generate clock
    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end
    

    logic [WIDTH-1:0] data_at_sample;
    // when o_valid is high, this means we have a valid output to the Quantizer
    always @(posedge clk) begin
        /* "can_proceed" gate that ensures we have valid reconstructed
            feedback and Quantizer is ready to accept data
            Catch data input here and display it along with outputs
        */
        if (i_valid && (first || i_recon_valid) && o_ready) begin
            data_at_sample <= data;
        end

        if (o_valid) begin
            $display("OUT | Time=%0t | Data=%h | Pred=%h | Diff=%h", 
                     $time, data_at_sample, pred, diff);
        end
    end

    initial begin
        // Initialize control signals
        rst = 1; first = 0; i_valid = 0; i_ready = 1; 
        i_recon_valid = 0; i_recon_ready = 1; data = 0; reconstructed_f = 0;
        sim_failed = 1'b0;
        #20 
        rst = 0;

        // First data sample (set first and i_valid high to start processing data)
        @(posedge clk);
        i_valid = 1; first = 1; data = test_data[0];
        wait(o_ready); // Always check o_ready before moving
        @(posedge clk);
        i_valid = 0; first = 0;

        // Test if Lorenzo correctly stalls when feedback is not ready
        // We present the data, but NOT the reconstruction feedback yet.
        repeat (2) @(posedge clk); 
        /* Feed data and set i_valid high and i_recon_valid low. Since
        first is low (second sample), we cannot proceed as we must wait for
        the reconstructed feedback
        */
        i_valid = 1; 
        data = test_data[1];
        i_recon_valid = 0; 

        // Since we don't have any feedback, o_ready should remain 0
        repeat (4) @(posedge clk) begin
            if (o_ready == 0) 
                $display("TEST | Time=%0t | o_ready=%b | o_ready is low. Lorenzo working as expected", $time, o_ready);
            else begin
                $display("TEST | Time=%0t | o_ready=%b | o_ready is high. Simulation failed", $time, o_ready);
                sim_failed = 1'b1;
            end
        end
        
        // Set i_recon_valid high now (now able to use feedback)
        i_recon_valid = 1;
        reconstructed_f = test_data[0];
        
        // Lorenzo should now pull o_ready high. We wait for the handshake.
        wait(o_ready); 
        @(posedge clk);
        i_valid = 0;
        i_recon_valid = 0;

        // Check next data sample
        repeat (3) @(posedge clk);
        i_valid = 1;
        data = test_data[2];
        i_recon_valid = 1;
        reconstructed_f = test_data[1];
        wait(o_ready);
        @(posedge clk);
        i_valid = 0;
        i_recon_valid = 0;

        #100;
        if (!sim_failed)
            $display("Simulation Complete with no errors.");
        else
            $display("Simulation failed!");
        $finish;
    end
endmodule