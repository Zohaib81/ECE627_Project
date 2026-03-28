// Vivado-style testbench for sz_encoder_top
//
// Loads 9357 Q8.55 fixed-point samples from c6h6_q8_55_data.mem,
// drives the DUT through the DMA-compatible AXI-Stream interface,
// collects compressed byte output and outlier output, and reports statistics.
//
// Usage (Vivado):
//   Add this file as simulation source.
//   Set MEM_FILE path to point to the .mem file (absolute or relative to sim dir).

`timescale 1ns/1ps

module tb_sz_encoder_top;

    // ---- Parameters (must match DUT) ----
    localparam WIDTH     = 64;
    localparam FRAC_BITS = 55;
    localparam K         = 6;
    localparam RADIUS    = 512;
    localparam NUM_SAMPLES = 9357;

    // ---- DUT signals ----
    logic        clk, rst_n;

    // Input AXI-Stream
    logic [127:0] s_axis_tdata;
    logic [15:0]  s_axis_tkeep;
    logic         s_axis_tlast;
    logic         s_axis_tvalid;
    logic         s_axis_tready;

    // Byte output AXI-Stream
    logic [7:0]   m_axis_byte_tdata;
    logic [0:0]   m_axis_byte_tkeep;
    logic         m_axis_byte_tvalid;
    logic         m_axis_byte_tlast;
    logic         m_axis_byte_tready;

    // Outlier output AXI-Stream
    logic [127:0] m_axis_outlier_tdata;
    logic [15:0]  m_axis_outlier_tkeep;
    logic         m_axis_outlier_tvalid;
    logic         m_axis_outlier_tlast;
    logic         m_axis_outlier_tready;

    // Flush control
    logic         flush;
    logic         flush_done;
    logic [3:0]   padding_bits;

    // ---- DUT instantiation ----
    sz_encoder_top #(
        .WIDTH     (WIDTH),
        .FRAC_BITS (FRAC_BITS),
        .K         (K),
        .RADIUS    (RADIUS)
    ) dut (
        .clk                 (clk),
        .rst_n               (rst_n),
        .s_axis_tdata        (s_axis_tdata),
        .s_axis_tkeep        (s_axis_tkeep),
        .s_axis_tlast        (s_axis_tlast),
        .s_axis_tvalid       (s_axis_tvalid),
        .s_axis_tready       (s_axis_tready),
        .m_axis_byte_tdata   (m_axis_byte_tdata),
        .m_axis_byte_tkeep   (m_axis_byte_tkeep),
        .m_axis_byte_tvalid  (m_axis_byte_tvalid),
        .m_axis_byte_tlast   (m_axis_byte_tlast),
        .m_axis_byte_tready  (m_axis_byte_tready),
        .m_axis_outlier_tdata  (m_axis_outlier_tdata),
        .m_axis_outlier_tkeep  (m_axis_outlier_tkeep),
        .m_axis_outlier_tvalid (m_axis_outlier_tvalid),
        .m_axis_outlier_tlast  (m_axis_outlier_tlast),
        .m_axis_outlier_tready (m_axis_outlier_tready),
        .flush               (flush),
        .flush_done          (flush_done),
        .padding_bits        (padding_bits)
    );

    // ---- Clock generation: 100 MHz ----
    initial clk = 0;
    always #5 clk = ~clk;

    // ---- Test data memory ----
    logic [63:0] test_data [0:NUM_SAMPLES-1];

    initial begin
        $readmemh("inputs/c6h6_q8_55_data.mem", test_data);
    end

    // ---- Byte collection ----
    logic [7:0] byte_collected [0:15999];
    int         byte_cnt;
    integer     byte_fd;

    always @(posedge clk) begin
        if (m_axis_byte_tvalid && m_axis_byte_tready) begin
            byte_collected[byte_cnt] = m_axis_byte_tdata;
            byte_cnt = byte_cnt + 1;
        end
    end

    // ---- Outlier collection ----
    logic [63:0] outlier_values [0:999];
    logic [31:0] outlier_idxs   [0:999];
    int          outlier_cnt;

    always @(posedge clk) begin
        if (m_axis_outlier_tvalid && m_axis_outlier_tready) begin
            outlier_values[outlier_cnt] = m_axis_outlier_tdata[63:0];
            outlier_idxs[outlier_cnt]   = m_axis_outlier_tdata[95:64];
            outlier_cnt = outlier_cnt + 1;
        end
    end

    // ---- send_sample task ----
    // Packs data into 128-bit tdata: [63:0]=data, [64]=first flag
    // Performs AXI-Stream handshake (valid held until ready)
    task automatic send_sample(input logic [63:0] data, input logic is_first);
        @(posedge clk); #1;
        s_axis_tvalid = 1'b1;
        s_axis_tdata  = {63'd0, is_first, data};
        s_axis_tkeep  = 16'hFFFF;
        s_axis_tlast  = 1'b0;
        @(posedge clk);
        while (!s_axis_tready) @(posedge clk);
        #1;
        s_axis_tvalid = 1'b0;
        s_axis_tdata  = '0;
        s_axis_tkeep  = '0;
        s_axis_tlast  = 1'b0;
    endtask

    // ---- wait_flush task ----
    task wait_flush;
        integer i;
        @(posedge clk); #1;
        flush = 1'b1;
        for (i = 0; i < 200; i = i + 1) begin
            @(posedge clk); #1;
            if (flush_done) begin
                flush = 1'b0;
                i = 300; // break
            end
        end
        if (flush) begin
            $display("  ERROR: flush_done timeout after 200 cycles");
            flush = 1'b0;
        end
    endtask

    // ---- Main test sequence ----
    int sample_idx;

    initial begin
        // ---- Init ----
        rst_n               = 1'b0;
        s_axis_tvalid       = 1'b0;
        s_axis_tdata        = '0;
        s_axis_tkeep        = '0;
        s_axis_tlast        = 1'b0;
        m_axis_byte_tready  = 1'b1;   // downstream always ready
        m_axis_outlier_tready = 1'b1; // outlier consumer always ready
        flush               = 1'b0;
        byte_cnt            = 0;
        outlier_cnt         = 0;

        // ---- Reset ----
        repeat (5) @(posedge clk); #1;
        rst_n = 1'b1;
        repeat (2) @(posedge clk); #1;

        $display("============================================================");
        $display("SZ Encoder Top — Full Dataset Test");
        $display("  Samples  : %0d", NUM_SAMPLES);
        $display("  WIDTH    : %0d", WIDTH);
        $display("  FRAC_BITS: %0d", FRAC_BITS);
        $display("  K        : %0d", K);
        $display("  RADIUS   : %0d", RADIUS);
        $display("============================================================");

        // ---- Feed all samples ----
        for (sample_idx = 0; sample_idx < NUM_SAMPLES; sample_idx = sample_idx + 1) begin
            send_sample(test_data[sample_idx], (sample_idx == 0) ? 1'b1 : 1'b0);
            if ((sample_idx % 1000) == 0)
                $display("  Fed sample %0d / %0d ...", sample_idx, NUM_SAMPLES);
        end
        $display("  All %0d samples fed.", NUM_SAMPLES);

        // ---- Drain pipeline ----
        repeat (50) @(posedge clk);

        // ---- Flush ----
        wait_flush();

        // Let any final bytes settle
        repeat (10) @(posedge clk);

        // ---- Open output file and dump bytes ----
        byte_fd = $fopen("tb_byte_output.txt", "w");
        if (byte_fd != 0) begin
            for (int i = 0; i < byte_cnt; i++)
                $fdisplay(byte_fd, "%02x", byte_collected[i]);
            $fclose(byte_fd);
            $display("  Byte output written to tb_byte_output.txt");
        end

        // ---- Report ----
        $display("");
        $display("============================================================");
        $display("RESULTS:");
        $display("  Bytes emitted   : %0d", byte_cnt);
        $display("  Outliers emitted: %0d", outlier_cnt);
        $display("  Padding bits    : %0d", padding_bits);
        $display("============================================================");

        // ---- Golden byte-by-byte comparison ----
        begin
            integer golden_fd;
            integer scan_ret;
            logic [7:0] golden_byte;
            int pass_cnt, fail_cnt, first_fail_idx;
            int gi;

            golden_fd = $fopen("inputs/golden_bytes.txt", "r");
            if (golden_fd == 0) begin
                $display("  WARNING: cannot open inputs/golden_bytes.txt — skipping golden comparison");
            end else begin
                pass_cnt       = 0;
                fail_cnt       = 0;
                first_fail_idx = -1;
                gi             = 0;

                scan_ret = $fscanf(golden_fd, "%h", golden_byte);
                while (scan_ret == 1) begin
                    if (gi < byte_cnt) begin
                        if (byte_collected[gi] === golden_byte) begin
                            pass_cnt = pass_cnt + 1;
                        end else begin
                            fail_cnt = fail_cnt + 1;
                            if (first_fail_idx < 0) begin
                                first_fail_idx = gi;
                                $display("  MISMATCH at byte[%0d]: expected=0x%02X got=0x%02X",
                                         gi, golden_byte, byte_collected[gi]);
                            end
                        end
                    end else begin
                        fail_cnt = fail_cnt + 1;
                        if (first_fail_idx < 0) begin
                            first_fail_idx = gi;
                            $display("  MISMATCH: byte[%0d] in golden but not emitted by RTL", gi);
                        end
                    end
                    gi = gi + 1;
                    scan_ret = $fscanf(golden_fd, "%h", golden_byte);
                end
                $fclose(golden_fd);

                // Check if RTL emitted extra bytes beyond golden
                if (byte_cnt > gi) begin
                    $display("  WARNING: RTL emitted %0d extra bytes beyond %0d golden bytes",
                             byte_cnt - gi, gi);
                end

                $display("");
                $display("  Golden comparison: %0d golden bytes checked", gi);
                $display("    PASS: %0d", pass_cnt);
                $display("    FAIL: %0d", fail_cnt);

                if (fail_cnt == 0 && byte_cnt == gi)
                    $display("  >> ALL %0d BYTES MATCH GOLDEN <<", pass_cnt);
            end
        end

        // ---- Padding check ----
        $display("");
        $display("  Padding bits: %0d (expected 3)", padding_bits);
        if (padding_bits === 4'd3)
            $display("  >> PADDING CORRECT <<");
        else
            $display("  >> PADDING MISMATCH: got %0d, expected 3 <<", padding_bits);

        // Print first few outliers for debugging
        if (outlier_cnt > 0) begin
            $display("");
            $display("  First outliers (up to 10):");
            for (int i = 0; i < outlier_cnt && i < 10; i++)
                $display("    outlier[%0d]: idx=%0d value=0x%016X",
                         i, outlier_idxs[i], outlier_values[i]);
        end

        // Print first 32 bytes for debugging
        $display("");
        $display("  First 32 output bytes:");
        for (int i = 0; i < 32 && i < byte_cnt; i = i + 8) begin
            $write("    [%4d]: ", i);
            for (int j = 0; j < 8 && (i+j) < byte_cnt; j++)
                $write("%02x ", byte_collected[i+j]);
            $write("\n");
        end

        // ---- Final verdict ----
        $display("");
        $display("============================================================");
        if (byte_cnt == 0) begin
            $display("RESULT: FAIL — No bytes emitted!");
        end else begin
            $display("  Compression ratio: %.1f%% of raw (%0d bytes / %0d raw bytes)",
                     100.0 * byte_cnt / (NUM_SAMPLES * 8.0), byte_cnt, NUM_SAMPLES * 8);
        end
        $display("============================================================");
        $finish;
    end

    // ---- Simulation timeout ----
    initial begin
        #(NUM_SAMPLES * 200 * 10); // generous timeout
        $display("ERROR: Simulation timeout!");
        $finish;
    end

endmodule
