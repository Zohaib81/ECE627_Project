// Full-dataset testbench for huffman_encoder
//
// Reads 9357 codes from tb/inputs/codes.txt, drives the DUT,
// collects the emitted byte stream, and compares byte-by-byte
// against tb/golden/golden_bytes.txt — all in simulation.
// Writes DUT output to tb/rtl_output.txt.
//
// Expected: 10863 bytes, padding_bits = 3.
// Pass criterion: all bytes match golden; first mismatch is reported.

`timescale 1ns/1ps

module tb_huffman_encoder_full;

    // ---- DUT ports ----
    logic        clk, rst_n;
    logic        code_valid;
    logic [9:0]  code;
    logic        code_ready;
    logic [63:0] outlier_data_in;
    logic        outlier_valid;
    logic [31:0] outlier_idx;
    logic [63:0] outlier_value;
    logic        outlier_ready;
    logic        byte_valid;
    logic [7:0]  byte_out;
    logic        byte_ready;
    logic        flush;
    logic        flush_done;
    logic [3:0]  padding_bits;

    huffman_encoder dut (.*);

    initial clk = 0;
    always #5 clk = ~clk;

    // ---- Byte collection ----
    // Collect up to 12000 bytes (10863 expected)
    logic [7:0] collected [0:11999];
    int         col_cnt;
    integer     out_fd;

    always @(posedge clk) begin
        if (byte_valid) begin
            collected[col_cnt] = byte_out;
            col_cnt = col_cnt + 1;
            $fdisplay(out_fd, "%02x", byte_out);
        end
    end

    // ---- send_code task ----
    // Keeps code_valid=1 until code_ready=1 at posedge (AXI-stream handshake).
    // code_ready is checked AT the posedge (pre-NBA), matching the DUT's
    // sampling domain.  Checking after #1 (post-NBA) is wrong: lut_valid_r
    // NBA updates can pull code_ready low even though the DUT just accepted,
    // causing the task to miss the exit and double-count the transfer.
    task automatic send_code(input logic [9:0] c);
        @(posedge clk); #1;
        code_valid      = 1'b1;
        code            = c;
        outlier_data_in = 64'b0;
        @(posedge clk);
        while (!code_ready) @(posedge clk);
        #1;
        code_valid = 1'b0;
    endtask

    // ---- wait_flush task ----
    task wait_flush;
        integer i;
        @(posedge clk); #1;
        flush = 1'b1;
        for (i = 0; i < 50; i = i + 1) begin
            @(posedge clk); #1;
            if (flush_done) begin
                flush = 1'b0;
                i = 100; // exit
            end
        end
        if (flush) begin
            $display("  ERROR: flush_done timeout after 50 cycles");
            flush = 1'b0;
        end
    endtask

    // ---- Main test ----
    integer  code_fd;
    integer  golden_fd;
    integer  scan_ret;
    integer  code_val;
    int      n_codes;
    logic [7:0] golden_byte;
    int      pass_cnt, fail_cnt, first_fail;
    string   golden_line;
    int      gi;

    initial begin
        $dumpfile("tb/sim_huffman_encoder_full.vcd");
        $dumpvars(0, tb_huffman_encoder_full);

        // ---- Open files ----
        out_fd = $fopen("tb/rtl_output.txt", "w");
        if (out_fd == 0) begin $display("ERROR: cannot open tb/rtl_output.txt"); $finish; end

        code_fd = $fopen("tb/inputs/codes.txt", "r");
        if (code_fd == 0) begin $display("ERROR: cannot open tb/inputs/codes.txt"); $finish; end

        // ---- Reset ----
        rst_n           = 1'b0;
        code_valid      = 1'b0;
        code            = '0;
        outlier_data_in = '0;
        flush           = 1'b0;
        byte_ready      = 1'b1;   // default: downstream always ready
        outlier_ready   = 1'b1;   // default: outlier consumer always ready
        col_cnt         = 0;
        repeat (3) @(posedge clk); #1;
        rst_n = 1'b1;
        @(posedge clk); #1;

        // ---- Feed all codes ----
        n_codes = 0;
        scan_ret = $fscanf(code_fd, "%d", code_val);
        while (scan_ret == 1) begin
            send_code(10'(code_val));
            n_codes = n_codes + 1;
            scan_ret = $fscanf(code_fd, "%d", code_val);
        end
        $fclose(code_fd);

        // ---- Drain pipeline ----
        repeat (10) @(posedge clk);

        // ---- Flush ----
        wait_flush();
        $fclose(out_fd);

        // ---- Report byte count ----
        $display("Codes fed     : %0d", n_codes);
        $display("Bytes emitted : %0d (expected 10863)", col_cnt);
        if (col_cnt !== 10863)
            $display("  MISMATCH: byte count %0d != 10863", col_cnt);
        else
            $display("  OK: byte count correct");

        // ---- Report padding ----
        $display("Padding bits  : %0d (expected 3)", padding_bits);
        if (padding_bits !== 4'd3)
            $display("  MISMATCH: padding %0d != 3", padding_bits);
        else
            $display("  OK: padding correct");

        // ---- Compare byte-by-byte against golden ----
        golden_fd = $fopen("tb/golden/golden_bytes.txt", "r");
        if (golden_fd == 0) begin $display("ERROR: cannot open tb/golden/golden_bytes.txt"); $finish; end

        pass_cnt   = 0;
        fail_cnt   = 0;
        first_fail = -1;
        gi = 0;

        scan_ret = $fscanf(golden_fd, "%h", golden_byte);
        while (scan_ret == 1) begin
            if (gi < col_cnt) begin
                if (collected[gi] === golden_byte) begin
                    pass_cnt = pass_cnt + 1;
                end else begin
                    fail_cnt = fail_cnt + 1;
                    if (first_fail < 0) begin
                        first_fail = gi;
                        $display("  First mismatch at byte[%0d]: expected=0x%02X got=0x%02X",
                                 gi, golden_byte, collected[gi]);
                    end
                end
            end else begin
                fail_cnt = fail_cnt + 1;
                if (first_fail < 0) begin
                    first_fail = gi;
                    $display("  Byte[%0d] in golden but not emitted by RTL", gi);
                end
            end
            gi = gi + 1;
            scan_ret = $fscanf(golden_fd, "%h", golden_byte);
        end
        $fclose(golden_fd);

        // ---- Final summary ----
        $display("\n============================================================");
        if (fail_cnt == 0 && col_cnt === 10863 && padding_bits === 4'd3)
            $display("RESULT: PASS — %0d/%0d bytes match, padding=3", pass_cnt, gi);
        else
            $display("RESULT: FAIL — %0d PASS, %0d FAIL (of %0d golden bytes)", pass_cnt, fail_cnt, gi);
        $display("============================================================");

        $finish;
    end

endmodule
