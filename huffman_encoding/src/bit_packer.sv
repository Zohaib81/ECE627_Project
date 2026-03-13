// Bit Packer — variable-length bit packing into byte stream
//
// Python equivalent: huffman_encode() lines 433-443 in sz_advanced.py
//
// Key design:
//  - 19-bit shift register (worst case: 7 leftover + 12 new = 19 bits)
//  - 1 byte emitted per cycle normally; S_PEND emits a 2nd byte when cnt>=16
//  - All variable-length shifts are in continuous assigns (not inside always_*)
//    to work around iverilog's "constant selects in always_*" limitation.

`timescale 1ns/1ps

module bit_packer (
    input  logic        clk,
    input  logic        rst_n,

    input  logic        in_valid,
    input  logic [11:0] codeword,
    input  logic [3:0]  length,
    input  logic        flush,

    output logic        byte_valid,
    output logic [7:0]  byte_out,
    input  logic        byte_ready,       // downstream back-pressure
    output logic        flush_done,
    output logic [3:0]  padding_bits,
    output logic        ready
);

    // ---- Registered state ----
    typedef enum logic [1:0] {S_RUN, S_PEND, S_DONE} state_t;
    state_t      state_r;
    logic [18:0] buf_r;
    logic [4:0]  cnt_r;
    logic [7:0]  pend_r;

    // ---- Mask: zero out upper garbage bits above cnt_r ----
    // cnt_r is always 0-7 when in S_RUN (we drain aggressively).
    // Use a case-function so iverilog sees only constant part-selects.
    function automatic logic [18:0] mask7(input logic [2:0] n);
        case (n)
            3'd0: mask7 = 19'h00000;
            3'd1: mask7 = 19'h00001;
            3'd2: mask7 = 19'h00003;
            3'd3: mask7 = 19'h00007;
            3'd4: mask7 = 19'h0000F;
            3'd5: mask7 = 19'h0001F;
            3'd6: mask7 = 19'h0003F;
            3'd7: mask7 = 19'h0007F;
        endcase
    endfunction

    // ---- Continuous assigns: ALL variable shifts live here ----
    // (iverilog can't handle variable shifts inside always_* processes)

    wire [18:0] buf_clean;      // buf_r with upper garbage zeroed
    assign buf_clean = buf_r & mask7(cnt_r[2:0]);

    wire [18:0] buf_acc;        // new accumulator after shifting in codeword
    assign buf_acc = (buf_clean << length) | {7'b0, codeword};

    wire [4:0]  cnt_acc;        // new bit count after shifting in codeword
    assign cnt_acc = cnt_r + {1'b0, length};

    // Byte extractions (right-shift to bring target byte to [7:0]).
    // These signals are valid only when cnt_acc >= 8 or >= 16 respectively.
    wire [18:0] byte1_shr;      // buf_acc >> (cnt_acc - 8)
    wire [18:0] byte2_shr;      // buf_acc >> (cnt_acc - 16)
    wire [18:0] flush_shl;      // buf_clean << (8 - cnt_r)  [left-align residual]

    assign byte1_shr = buf_acc >> (cnt_acc - 5'd8);
    assign byte2_shr = buf_acc >> (cnt_acc - 5'd16);
    assign flush_shl = buf_clean << (5'd8 - cnt_r);

    // ---- Combinational next-state (uses only static [7:0] selects) ----
    state_t      state_n;
    logic [18:0] buf_n;
    logic [4:0]  cnt_n;
    logic [7:0]  pend_n;
    logic        byte_valid_c, flush_done_c;
    logic [7:0]  byte_out_c;
    logic [3:0]  padding_c;

    // Stall when downstream cannot accept the current output byte.
    // byte_valid is registered, so this is combinational with no loop.
    wire stall = byte_valid & ~byte_ready;

    assign ready = (state_r == S_RUN) & ~stall;

    always @(*) begin
        state_n      = state_r;
        buf_n        = buf_r;
        cnt_n        = cnt_r;
        pend_n       = pend_r;
        byte_valid_c = 1'b0;
        byte_out_c   = 8'h00;
        flush_done_c = 1'b0;
        padding_c    = 4'h0;

        case (state_r)

            S_RUN: begin
                if (in_valid) begin
                    buf_n = buf_acc;
                    cnt_n = cnt_acc;

                    if (cnt_acc >= 5'd16) begin
                        byte_valid_c = 1'b1;
                        byte_out_c   = byte1_shr[7:0];   // static [7:0] select ✓
                        pend_n       = byte2_shr[7:0];
                        cnt_n        = cnt_acc - 5'd16;
                        state_n      = S_PEND;

                    end else if (cnt_acc >= 5'd8) begin
                        byte_valid_c = 1'b1;
                        byte_out_c   = byte1_shr[7:0];
                        cnt_n        = cnt_acc - 5'd8;
                    end

                end else if (flush) begin
                    if (cnt_r > 5'd0) begin
                        byte_valid_c = 1'b1;
                        byte_out_c   = flush_shl[7:0];   // static [7:0] select ✓
                        padding_c    = cnt_r[3:0];
                        buf_n        = 19'b0;
                        cnt_n        = 5'b0;
                        state_n      = S_DONE;
                    end else begin
                        flush_done_c = 1'b1;
                    end
                end
            end

            S_PEND: begin
                byte_valid_c = 1'b1;
                byte_out_c   = pend_r;
                state_n      = S_RUN;
            end

            S_DONE: begin
                flush_done_c = 1'b1;
                state_n      = S_RUN;
            end

            default: state_n = S_RUN;

        endcase
    end

    // ---- Registers ----
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_r      <= S_RUN;
            buf_r        <= 19'b0;
            cnt_r        <= 5'b0;
            pend_r       <= 8'h00;
            byte_valid   <= 1'b0;
            byte_out     <= 8'h00;
            flush_done   <= 1'b0;
            padding_bits <= 4'h0;
        end else if (!stall) begin
            // Only advance state when downstream is ready (or no byte pending).
            state_r      <= state_n;
            buf_r        <= buf_n;
            cnt_r        <= cnt_n;
            pend_r       <= pend_n;
            byte_valid   <= byte_valid_c;
            byte_out     <= byte_out_c;
            flush_done   <= flush_done_c;
            // Hold padding_bits after flush — only update when a real value arrives.
            // This way the TB can read it after flush_done without a race.
            if (padding_c != 4'h0) padding_bits <= padding_c;
        end
        // else: stall — hold all outputs stable until byte_ready=1
    end

endmodule
