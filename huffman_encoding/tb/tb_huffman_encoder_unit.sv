// Unit testbench for huffman_encoder
//
// Self-contained — no external files required.
// Tests 5 cases covering core functionality and back-pressure.
//
// Case 1: 4x code-512 (center code, 5-bit codeword = 0x03)
//   Packed:  0x18 0xC6 | flush byte: 0x30, padding = 4 bits
//
// Case 2: 2x code-0 (outlier marker, 12-bit codeword = 0xC80)
//   Packed:  0xC8 0x0C 0x80 | no flush byte (exact multiple of 8 bits)
//
// Case 3: outlier side-channel
//   code-512 (sample 0), then code-0 (sample 1) with float64 = 3.0
//   Expect: outlier_valid=1, outlier_idx=1, outlier_value=0x4008000000000000
//
// Case 4: byte_ready back-pressure
//   Send 4x code-512 normally; stall byte_ready=0 before the flush byte.
//   Verify the flush byte is held in the output register (not transferred).
//   Release byte_ready=1; verify all 3 bytes emerge correctly.
//   NOTE: We cannot hold byte_ready=0 during send_code tasks — if the pipeline
//   fills and bp_ready falls, code_ready falls and the task deadlocks. Instead
//   we stall at a predictable quiescent point (before flush), which exercises
//   the same byte_valid/byte_ready hold mechanism.
//
// Case 5: outlier_ready back-pressure
//   Hold outlier_ready=0 while code-0 flows through. Verify outlier_valid
//   is held high (AXI-stream hold rule) with stable idx/value. Release and
//   verify outlier_valid deasserts one cycle later.

`timescale 1ns/1ps

module tb_huffman_encoder_unit;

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

    // ---- Byte collection (shared, reset between cases) ----
    // AXI-stream rule: transfer occurs only when both valid AND ready are high.
    // Collecting on byte_valid alone would double-count bytes held by back-pressure.
    logic [7:0] collected [0:63];
    int         col_cnt;

    always @(posedge clk)
        if (byte_valid && byte_ready) collected[col_cnt++] = byte_out;

    // ---- Outlier capture ----
    logic        got_outlier_valid;
    logic [31:0] got_outlier_idx;
    logic [63:0] got_outlier_value;

    always @(posedge clk) begin
        if (outlier_valid) begin
            got_outlier_valid = 1'b1;
            got_outlier_idx   = outlier_idx;
            got_outlier_value = outlier_value;
        end
    end

    int pass_count, fail_count;

    // ---- Tasks ----

    task automatic send_code(input logic [9:0] c, input logic [63:0] ol = 64'b0);
        // Drive outputs just after a posedge (Inactive region) so DUT sees
        // them cleanly at the NEXT posedge.
        @(posedge clk); #1;
        code_valid      = 1'b1;
        code            = c;
        outlier_data_in = ol;
        // Check code_ready AT the posedge (Active region, pre-NBA) — same
        // timing domain the DUT uses.  Checking after #1 (post-NBA) is wrong:
        // lut_valid_r updates via NBA can pull code_ready low even though the
        // DUT just accepted the code, causing the task to miss the handshake
        // and keep code_valid=1 until code_ready rises again — double acceptance.
        @(posedge clk);
        while (!code_ready) @(posedge clk);
        // Accepted at this posedge. Deassert after #1 so next posedge is clean.
        #1;
        code_valid = 1'b0;
    endtask

    task wait_flush;
        integer i;
        @(posedge clk); #1;
        flush = 1'b1;
        for (i = 0; i < 30; i = i + 1) begin
            @(posedge clk); #1;
            if (flush_done) begin
                flush = 1'b0;
                i = 100;
            end
        end
        if (flush) begin
            $display("  FAIL [flush_done]: timeout");
            fail_count = fail_count + 1;
            flush = 1'b0;
        end
    endtask

    task reset_dut;
        rst_n             = 1'b0;
        code_valid        = 1'b0;
        code              = '0;
        outlier_data_in   = '0;
        flush             = 1'b0;
        byte_ready        = 1'b1;   // default: downstream always ready
        outlier_ready     = 1'b1;   // default: outlier consumer always ready
        col_cnt           = 0;
        got_outlier_valid = 1'b0;
        got_outlier_idx   = '0;
        got_outlier_value = '0;
        repeat (3) @(posedge clk); #1;
        rst_n = 1'b1;
        @(posedge clk); #1;
    endtask

    task check_byte(input int idx, input logic [7:0] exp, input string lbl);
        if (idx < col_cnt) begin
            if (collected[idx] === exp) begin
                $display("  PASS [%s] byte[%0d] = 0x%02X", lbl, idx, collected[idx]);
                pass_count = pass_count + 1;
            end else begin
                $display("  FAIL [%s] byte[%0d]: expected=0x%02X got=0x%02X",
                         lbl, idx, exp, collected[idx]);
                fail_count = fail_count + 1;
            end
        end else begin
            $display("  FAIL [%s] byte[%0d]: not collected (%0d seen)", lbl, idx, col_cnt);
            fail_count = fail_count + 1;
        end
    endtask

    // ---- Main ----
    initial begin
        $dumpfile("tb/sim_huffman_encoder_unit.vcd");
        $dumpvars(0, tb_huffman_encoder_unit);
        pass_count = 0;
        fail_count = 0;

        // ── Case 1: 4x code-512 ──────────────────────────────────────────
        $display("\n=== Case 1: 4x code-512  (expect 0x18 0xC6; flush 0x30 pad=4) ===");
        reset_dut();
        send_code(10'd512);
        send_code(10'd512);
        send_code(10'd512);
        send_code(10'd512);
        repeat (6) @(posedge clk);
        check_byte(0, 8'h18, "c1");
        check_byte(1, 8'hC6, "c1");
        wait_flush();
        #1;
        if (padding_bits === 4'd4) begin
            $display("  PASS [padding_bits]: %0d", padding_bits);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [padding_bits]: expected=4 got=%0d", padding_bits);
            fail_count = fail_count + 1;
        end
        check_byte(2, 8'h30, "c1_flush");

        // ── Case 2: 2x code-0 (outlier marker, 12-bit codeword) ─────────
        $display("\n=== Case 2: 2x code-0  (expect 0xC8 0x0C 0x80; no flush byte) ===");
        reset_dut();
        send_code(10'd0, 64'hDEADBEEFCAFEF00D);
        send_code(10'd0, 64'h0123456789ABCDEF);
        repeat (6) @(posedge clk);
        check_byte(0, 8'hC8, "c2");
        check_byte(1, 8'h0C, "c2");
        check_byte(2, 8'h80, "c2");
        wait_flush();
        if (col_cnt === 3) begin
            $display("  PASS [no flush byte]: col_cnt=%0d", col_cnt);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [byte count]: expected=3 got=%0d", col_cnt);
            fail_count = fail_count + 1;
        end

        // ── Case 3: outlier side-channel ─────────────────────────────────
        // code-512 (sample 0), code-0 (sample 1) with float64=3.0
        $display("\n=== Case 3: outlier side-channel (code-512 then code-0) ===");
        reset_dut();
        send_code(10'd512, 64'b0);
        send_code(10'd0,   64'h4008000000000000);  // 3.0 as IEEE 754 float64
        repeat (8) @(posedge clk);

        if (got_outlier_valid) begin
            $display("  PASS [outlier_valid]: asserted");
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [outlier_valid]: never seen");
            fail_count = fail_count + 1;
        end

        if (got_outlier_idx === 32'd1) begin
            $display("  PASS [outlier_idx]:   %0d", got_outlier_idx);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [outlier_idx]:   expected=1 got=%0d", got_outlier_idx);
            fail_count = fail_count + 1;
        end

        if (got_outlier_value === 64'h4008000000000000) begin
            $display("  PASS [outlier_value]: 0x%016X", got_outlier_value);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [outlier_value]: expected=0x4008000000000000 got=0x%016X",
                     got_outlier_value);
            fail_count = fail_count + 1;
        end

        // ── Case 4: byte_ready mid-stream back-pressure ──────────────────
        //
        // Simulates a downstream DMA that goes busy mid-transfer.
        // Uses fork/join (blocking) with two truly parallel threads:
        //
        //   Thread 1 (sender)   — drives 4x code-512 via AXI-stream handshake.
        //                         When code_ready falls (due to stall) the
        //                         send_code while-loop blocks — correct behaviour.
        //
        //   Thread 2 (DMA model)— independently toggles byte_ready:
        //                         4 clk ready, 8 clk busy, 40 clk ready.
        //                         Releases stall regardless of sender state.
        //
        // fork/join blocks until BOTH threads finish — no race with Case 5.
        //
        // Pass criteria:
        //   1. Exactly 3 bytes — no loss, no duplication across the stall
        //   2. Bytes match Case 1: 0x18, 0xC6, 0x30 (bitstream integrity)
        //   3. padding_bits = 4
        $display("\n=== Case 4: byte_ready mid-stream back-pressure (DMA-busy simulation) ===");
        reset_dut();

        fork
            // ── Thread 1: upstream sender ──────────────────────────────
            begin
                send_code(10'd512);
                send_code(10'd512);
                send_code(10'd512);
                send_code(10'd512);
            end

            // ── Thread 2: DMA model — byte_ready toggling ───────────────
            // Runs independently of Thread 1. When byte_ready=0, Thread 1
            // stalls (code_ready=0 back-pressures all the way to input).
            // Thread 2 runs 4+8+40=52 clk — long enough for Thread 1 to
            // complete after the stall is released at cycle 12.
            begin
                repeat (4)  @(posedge clk); #1;
                byte_ready = 1'b0;
                $display("  [t=%0t] byte_ready=0 (DMA busy)", $time);
                repeat (8)  @(posedge clk); #1;
                byte_ready = 1'b1;
                $display("  [t=%0t] byte_ready=1 (DMA ready)", $time);
                repeat (40) @(posedge clk);   // stay ready; outlast Thread 1
            end
        join   // ← blocking: wait for BOTH threads to complete

        repeat (10) @(posedge clk);
        wait_flush();
        #1;

        // Integrity checks: same result as Case 1, despite mid-stream stall
        if (col_cnt === 3) begin
            $display("  PASS [byte count]: %0d bytes — no loss or duplication", col_cnt);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [byte count]: expected=3 got=%0d", col_cnt);
            fail_count = fail_count + 1;
        end
        check_byte(0, 8'h18, "c4");
        check_byte(1, 8'hC6, "c4");
        check_byte(2, 8'h30, "c4_flush");
        if (padding_bits === 4'd4) begin
            $display("  PASS [padding_bits]: %0d — bitstream integrity preserved", padding_bits);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [padding_bits]: expected=4 got=%0d", padding_bits);
            fail_count = fail_count + 1;
        end

        // ── Case 5: outlier_ready back-pressure ──────────────────────────
        //
        // Hold outlier_ready=0. code-512 flows through fine (no outlier).
        // code-0 is consumed from stage-1 (out_busy=0 at time of consumption
        // since outlier_valid is still 0). outlier_valid registers as 1.
        // From that point out_busy=1 so the pipeline stalls on any further
        // codes — but we only sent 2 so there's nothing stuck upstream.
        // We verify outlier_valid is held high with stable data, then release.
        $display("\n=== Case 5: outlier_ready back-pressure (outlier held until ready) ===");
        reset_dut();
        outlier_ready = 1'b0;   // stall the outlier channel from the start
        send_code(10'd512, 64'b0);
        send_code(10'd0,   64'h4008000000000000);
        repeat (10) @(posedge clk); #1;

        // outlier_valid must be held high since outlier_ready=0
        if (outlier_valid === 1'b1) begin
            $display("  PASS [outlier held]: outlier_valid=1 while outlier_ready=0");
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [outlier held]: outlier_valid=%0b (expected 1)", outlier_valid);
            fail_count = fail_count + 1;
        end

        // Data must be stable (correct values despite multi-cycle hold)
        if (outlier_idx === 32'd1 && outlier_value === 64'h4008000000000000) begin
            $display("  PASS [data stable]: idx=%0d value=0x%016X stable during hold",
                     outlier_idx, outlier_value);
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [data stable]: idx=%0d (exp=1), value=0x%016X (exp=0x4008000000000000)",
                     outlier_idx, outlier_value);
            fail_count = fail_count + 1;
        end

        // Release — outlier_valid must deassert within one clock after handshake
        @(posedge clk); #1;
        outlier_ready = 1'b1;   // handshake fires at next posedge
        @(posedge clk); #1;     // posedge: outlier accepted, outlier_valid_c→0
        @(posedge clk); #1;     // posedge: outlier_valid register updates to 0
        if (outlier_valid === 1'b0) begin
            $display("  PASS [outlier cleared]: outlier_valid=0 after outlier_ready=1");
            pass_count = pass_count + 1;
        end else begin
            $display("  FAIL [outlier cleared]: outlier_valid still=%0b after release",
                     outlier_valid);
            fail_count = fail_count + 1;
        end

        // ── Summary ──────────────────────────────────────────────────────
        $display("\n============================================================");
        $display("Results: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display("============================================================");
        $finish;
    end

endmodule
