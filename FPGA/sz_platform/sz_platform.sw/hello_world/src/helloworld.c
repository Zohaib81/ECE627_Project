/******************************************************************************
 * SZ Compression Accelerator — Full dataset test with golden comparison
 *
 * GPIO flush register mapping:
 *   Channel 1 (output): bit[0] = flush
 *   Channel 2 (input):  bit[0] = flush_done, bits[4:1] = padding_bits
 ******************************************************************************/

#include <stdio.h>
#include <string.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xaxidma.h"
#include "xgpio.h"
#include "xil_cache.h"

#include "test_data.h"
#include "golden_bytes.h"

/* --------------------------------------------------------------------------
 * Hardware address definitions
 * -------------------------------------------------------------------------- */
#define DMA_INPUT_DEV_ID      XPAR_AXI_DMA_INPUT_BASEADDR
#define DMA_BYTE_DEV_ID       XPAR_AXI_DMA_BYTE_BASEADDR
#define DMA_OUTLIER_DEV_ID    XPAR_AXI_DMA_OUTLIER_BASEADDR
#define GPIO_FLUSH_DEV_ID     XPAR_AXI_GPIO_FLUSH_BASEADDR

/* Buffer sizes */
#define INPUT_BUF_BYTES   (NUM_SAMPLES * 16)   /* 128-bit = 16 bytes per sample */
#define BYTE_BUF_BYTES    12288     /* Must be >= GOLDEN_BYTE_COUNT (10863) */
#define OUTLIER_BUF_BYTES 4096      /* 106 outliers * 16 bytes + 1 terminator = 1712 */

/* DMA max transfer = 2^14 - 1 = 16383 bytes (simple mode, 14-bit length register) */
#define DMA_MAX_XFER      16368     /* 1023 samples * 16 bytes, aligned to 16 */

/* DMA register offsets for direct debug reads */
#define XAXIDMA_SR_OFFSET     0x04
#define XAXIDMA_LEN_OFFSET    0x28

/* Buffers — must be cache-line aligned for DMA */
static u8 input_buf[INPUT_BUF_BYTES]   __attribute__((aligned(64)));
static u8 byte_buf[BYTE_BUF_BYTES]     __attribute__((aligned(64)));
static u8 outlier_buf[OUTLIER_BUF_BYTES] __attribute__((aligned(64)));

/* Pack one 64-bit sample + first flag into 128-bit DMA input format */
static void pack_input(u8 *dst, u64 data, int is_first)
{
    u64 lo = data;
    u64 hi = is_first ? 1ULL : 0ULL;
    memcpy(dst,     &lo, 8);
    memcpy(dst + 8, &hi, 8);
}

int main()
{
    XAxiDma dma_input, dma_byte, dma_outlier;
    XAxiDma_Config *cfg;
    XGpio gpio_flush;
    int status;
    u32 gpio_val;

    init_platform();
    xil_printf("\r\n========================================\r\n");
    xil_printf("SZ Compression — Full Dataset Test\r\n");
    xil_printf("  Samples       : %d\r\n", NUM_SAMPLES);
    xil_printf("  Input buf     : %d bytes\r\n", INPUT_BUF_BYTES);
    xil_printf("  DMA max xfer  : %d bytes\r\n", DMA_MAX_XFER);
    xil_printf("  Byte buf      : %d bytes\r\n", BYTE_BUF_BYTES);
    xil_printf("  Outlier buf   : %d bytes\r\n", OUTLIER_BUF_BYTES);
    xil_printf("  Golden bytes  : %d\r\n", GOLDEN_BYTE_COUNT);
    xil_printf("========================================\r\n");

    /* ---- Initialize DMAs ---- */
    cfg = XAxiDma_LookupConfig(DMA_INPUT_DEV_ID);
    if (!cfg) { xil_printf("ERROR: DMA input lookup failed\r\n"); return -1; }
    xil_printf("  DMA input config: base=0x%08x\r\n", (unsigned)cfg->BaseAddr);
    status = XAxiDma_CfgInitialize(&dma_input, cfg);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DMA input init failed (%d)\r\n", status);
        return -1;
    }
    XAxiDma_IntrDisable(&dma_input, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);
    xil_printf("  DMA input init OK\r\n");

    cfg = XAxiDma_LookupConfig(DMA_BYTE_DEV_ID);
    if (!cfg) { xil_printf("ERROR: DMA byte lookup failed\r\n"); return -1; }
    xil_printf("  DMA byte config: base=0x%08x\r\n", (unsigned)cfg->BaseAddr);
    status = XAxiDma_CfgInitialize(&dma_byte, cfg);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DMA byte init failed (%d)\r\n", status);
        return -1;
    }
    XAxiDma_IntrDisable(&dma_byte, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
    xil_printf("  DMA byte init OK\r\n");

    cfg = XAxiDma_LookupConfig(DMA_OUTLIER_DEV_ID);
    if (!cfg) { xil_printf("ERROR: DMA outlier lookup failed\r\n"); return -1; }
    xil_printf("  DMA outlier config: base=0x%08x\r\n", (unsigned)cfg->BaseAddr);
    status = XAxiDma_CfgInitialize(&dma_outlier, cfg);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DMA outlier init failed (%d)\r\n", status);
        return -1;
    }
    XAxiDma_IntrDisable(&dma_outlier, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
    xil_printf("  DMA outlier init OK\r\n");

    /* ---- Initialize GPIO ---- */
    XGpio_Initialize(&gpio_flush, GPIO_FLUSH_DEV_ID);
    XGpio_SetDataDirection(&gpio_flush, 1, 0x00);
    XGpio_SetDataDirection(&gpio_flush, 2, 0x1F);
    XGpio_DiscreteWrite(&gpio_flush, 1, 0x00);
    xil_printf("  GPIO init OK\r\n");

    /* ---- Prepare input buffer ---- */
    xil_printf("  Packing %d samples...\r\n", NUM_SAMPLES);
    memset(input_buf, 0, INPUT_BUF_BYTES);
    for (int i = 0; i < NUM_SAMPLES; i++) {
        pack_input(&input_buf[i * 16], test_samples[i], (i == 0) ? 1 : 0);
    }
    Xil_DCacheFlushRange((UINTPTR)input_buf, INPUT_BUF_BYTES);
    xil_printf("  Input buffer ready.\r\n");

    /* ---- Prepare output buffers ---- */
    memset(byte_buf, 0xFF, BYTE_BUF_BYTES);
    memset(outlier_buf, 0xFF, OUTLIER_BUF_BYTES);
    Xil_DCacheFlushRange((UINTPTR)byte_buf, BYTE_BUF_BYTES);
    Xil_DCacheFlushRange((UINTPTR)outlier_buf, OUTLIER_BUF_BYTES);

    /* ---- Start S2MM (receive) DMAs first ---- */
    status = XAxiDma_SimpleTransfer(&dma_byte,
                (UINTPTR)byte_buf, BYTE_BUF_BYTES, XAXIDMA_DEVICE_TO_DMA);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DMA byte S2MM start failed (%d)\r\n", status);
        return -1;
    }
    xil_printf("  Byte S2MM started (%d bytes)\r\n", BYTE_BUF_BYTES);

    status = XAxiDma_SimpleTransfer(&dma_outlier,
                (UINTPTR)outlier_buf, OUTLIER_BUF_BYTES, XAXIDMA_DEVICE_TO_DMA);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DMA outlier S2MM start failed (%d)\r\n", status);
        return -1;
    }
    xil_printf("  Outlier S2MM started (%d bytes)\r\n", OUTLIER_BUF_BYTES);

    /* ---- Send input data in chunks (DMA max = 16383 bytes) ---- */
    int total_sent = 0;
    int chunk_num = 0;
    while (total_sent < INPUT_BUF_BYTES) {
        int remaining = INPUT_BUF_BYTES - total_sent;
        int chunk_size = (remaining > DMA_MAX_XFER) ? DMA_MAX_XFER : remaining;

        status = XAxiDma_SimpleTransfer(&dma_input,
                    (UINTPTR)(input_buf + total_sent), chunk_size,
                    XAXIDMA_DMA_TO_DEVICE);
        if (status != XST_SUCCESS) {
            xil_printf("ERROR: DMA input chunk %d failed (%d), offset=%d size=%d\r\n",
                       chunk_num, status, total_sent, chunk_size);
            return -1;
        }

        /* Wait for this chunk to complete */
        while (XAxiDma_Busy(&dma_input, XAXIDMA_DMA_TO_DEVICE));
        total_sent += chunk_size;
        chunk_num++;

        if (chunk_num % 3 == 0 || total_sent >= INPUT_BUF_BYTES) {
            xil_printf("  Input chunk %d done: %d / %d bytes sent\r\n",
                       chunk_num, total_sent, INPUT_BUF_BYTES);
        }
    }
    xil_printf("  All input sent: %d bytes in %d chunks.\r\n", total_sent, chunk_num);

    /* ---- Small delay for pipeline to process ---- */
    for (volatile int d = 0; d < 100000; d++);

    /* ---- Assert flush via GPIO ---- */
    XGpio_DiscreteWrite(&gpio_flush, 1, 0x01);
    xil_printf("  Flush asserted.\r\n");

    /* ---- Poll for flush_done ---- */
    int flush_timeout = 10000000;
    do {
        gpio_val = XGpio_DiscreteRead(&gpio_flush, 2);
    } while ((gpio_val & 0x01) == 0 && --flush_timeout > 0);

    if (flush_timeout <= 0) {
        xil_printf("  ERROR: flush_done timeout!\r\n");
    }

    u32 padding_bits = (gpio_val >> 1) & 0x0F;
    xil_printf("  Flush done! Padding bits: %d\r\n", (int)padding_bits);

    /* ---- Deassert flush ---- */
    XGpio_DiscreteWrite(&gpio_flush, 1, 0x00);

    /* ---- Wait for byte output DMA to finish ---- */
    xil_printf("  Waiting for byte DMA...\r\n");
    int timeout = 10000000;
    while (XAxiDma_Busy(&dma_byte, XAXIDMA_DEVICE_TO_DMA) && --timeout > 0);
    if (timeout <= 0)
        xil_printf("  WARNING: byte DMA timeout\r\n");

    /* ---- Wait for outlier DMA to finish (has terminator beat with tlast) ---- */
    xil_printf("  Waiting for outlier DMA...\r\n");
    timeout = 10000000;
    while (XAxiDma_Busy(&dma_outlier, XAXIDMA_DEVICE_TO_DMA) && --timeout > 0);
    if (timeout <= 0)
        xil_printf("  WARNING: outlier DMA timeout\r\n");

    /* ---- Read DMA status ---- */
    u32 s2mm_byte_sr = Xil_In32(dma_byte.RegBase + 0x30 + XAXIDMA_SR_OFFSET);
    u32 s2mm_byte_len = Xil_In32(dma_byte.RegBase + 0x30 + XAXIDMA_LEN_OFFSET);
    u32 s2mm_out_sr = Xil_In32(dma_outlier.RegBase + 0x30 + XAXIDMA_SR_OFFSET);
    u32 s2mm_out_len = Xil_In32(dma_outlier.RegBase + 0x30 + XAXIDMA_LEN_OFFSET);

    xil_printf("  DMA byte   S2MM SR=0x%08x LEN=%d\r\n",
               (unsigned)s2mm_byte_sr, (unsigned)s2mm_byte_len);
    xil_printf("  DMA outlier S2MM SR=0x%08x LEN=%d\r\n",
               (unsigned)s2mm_out_sr, (unsigned)s2mm_out_len);

    /* ---- Invalidate cache to read DMA results ---- */
    Xil_DCacheInvalidateRange((UINTPTR)byte_buf, BYTE_BUF_BYTES);
    Xil_DCacheInvalidateRange((UINTPTR)outlier_buf, OUTLIER_BUF_BYTES);

    int bytes_received = (int)s2mm_byte_len;
    int outlier_bytes = (int)s2mm_out_len;
    int outlier_count = outlier_bytes / 16;  /* includes 1 terminator */

    /* ---- Report ---- */
    xil_printf("\r\n========================================\r\n");
    xil_printf("RESULTS:\r\n");
    xil_printf("  Bytes received  : %d\r\n", bytes_received);
    xil_printf("  Expected (golden): %d\r\n", GOLDEN_BYTE_COUNT);
    xil_printf("  Padding bits    : %d (expected 3)\r\n", (int)padding_bits);
    xil_printf("  Outlier beats   : %d (includes terminator)\r\n", outlier_count);
    xil_printf("  Raw data size   : %d bytes\r\n", NUM_SAMPLES * 8);
    xil_printf("========================================\r\n");

    /* ---- Golden byte-by-byte comparison ---- */
    int pass_cnt = 0, fail_cnt = 0;
    int first_fail = -1;
    int cmp_len = bytes_received < GOLDEN_BYTE_COUNT ? bytes_received : GOLDEN_BYTE_COUNT;

    for (int i = 0; i < cmp_len; i++) {
        if (byte_buf[i] == golden_bytes[i]) {
            pass_cnt++;
        } else {
            fail_cnt++;
            if (first_fail < 0) {
                first_fail = i;
                xil_printf("  MISMATCH at byte[%d]: expected=0x%02X got=0x%02X\r\n",
                           i, golden_bytes[i], byte_buf[i]);
            }
        }
    }

    if (bytes_received != GOLDEN_BYTE_COUNT) {
        xil_printf("  LENGTH MISMATCH: got %d, expected %d\r\n",
                   bytes_received, GOLDEN_BYTE_COUNT);
    }

    xil_printf("\r\n  Golden comparison (%d bytes checked):\r\n", cmp_len);
    xil_printf("    PASS: %d\r\n", pass_cnt);
    xil_printf("    FAIL: %d\r\n", fail_cnt);

    if (fail_cnt == 0 && bytes_received == GOLDEN_BYTE_COUNT && padding_bits == 3)
        xil_printf("\r\n  >> ALL %d BYTES MATCH GOLDEN — TEST PASSED <<\r\n", pass_cnt);
    else
        xil_printf("\r\n  >> TEST FAILED <<\r\n");

    /* Print first 32 bytes for visual check */
    xil_printf("\r\n  First 32 output bytes:\r\n");
    for (int i = 0; i < 32; i += 8) {
        xil_printf("    [%3d]: ", i);
        for (int j = 0; j < 8; j++)
            xil_printf("%02x ", byte_buf[i + j]);
        xil_printf("\r\n");
    }

    xil_printf("\r\n  First 32 golden bytes:\r\n");
    for (int i = 0; i < 32; i += 8) {
        xil_printf("    [%3d]: ", i);
        for (int j = 0; j < 8; j++)
            xil_printf("%02x ", golden_bytes[i + j]);
        xil_printf("\r\n");
    }

    xil_printf("\r\n========================================\r\n");
    cleanup_platform();
    return 0;
}
