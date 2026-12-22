/***************************** Include Files *********************************/
#include <stddef.h>
#include <stdint.h>
#include "ringbuf_ip.h"
#include "xil_printf.h"

/************************** Constant Definitions *****************************/
#define SELFTEST_PERIOD_PATTERN_1   0x00A55A01U
#define SELFTEST_PERIOD_PATTERN_2   0x000186A0U
#define SELFTEST_PEEK_TEST_IDX      0x5AU

/************************** Function Definitions *****************************/

static void RingBuf_SelfTestCleanup(u32 baseaddr, u32 restore_period)
{
    RINGBUF_IP_mWriteReg(baseaddr, RINGBUF_IP_PEEK_IDX_OFFSET, 0U);
    RINGBUF_IP_mWriteReg(baseaddr, RINGBUF_IP_PERIOD_OFFSET, restore_period);
    RINGBUF_IP_mWriteReg(
        baseaddr,
        RINGBUF_IP_CTRL_OFFSET,
        RINGBUF_IP_CTRL_OVERWRITE_EN_MASK | RINGBUF_IP_CTRL_CLEAR_MASK
    );
}

/**
 * Self-test for RINGBUF_IP AXI4-Lite peripheral.
 * Verifies:
 *   1. Initial stop & CLEAR reset state (EMPTY=1, COUNT=0, W1P self-clear)
 *   2. PERIOD register R/W
 *   3. PEEK_IDX register R/W and PEEK_DATA index echo
 *   4. SOFT_TRIG + COUNT/PEEK/POP_DATA roundtrip + empty pop protection
 *   5. CLEAR reset leaving clean hardware state
 *
 * @param   baseaddr_p is the base address of the RINGBUF_IP instance.
 * @return  XST_SUCCESS if all checks pass, otherwise XST_FAILURE.
 */
XStatus RINGBUF_IP_Reg_SelfTest(void *baseaddr_p)
{
    u32 baseaddr;
    u32 orig_period;
    u32 val;
    u32 status;
    u8 peeked;
    u8 popped = 0U;

    if (baseaddr_p == NULL) {
        xil_printf("[RINGBUF SELFTEST] FAIL: NULL base address\r\n");
        return XST_FAILURE;
    }

    baseaddr = (u32)(uintptr_t)baseaddr_p;
    orig_period = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PERIOD_OFFSET);
    if (orig_period == 0U) {
        orig_period = RINGBUF_IP_DEFAULT_PERIOD_CYCLES;
    }

    xil_printf("[RINGBUF SELFTEST] Running register & datapath test at 0x%08X...\r\n",
               (unsigned int)baseaddr);

    /* Step 1: Stop sampling and clear buffer/counters */
    RINGBUF_IP_mWriteReg(
        baseaddr,
        RINGBUF_IP_CTRL_OFFSET,
        RINGBUF_IP_CTRL_OVERWRITE_EN_MASK | RINGBUF_IP_CTRL_CLEAR_MASK
    );

    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_CTRL_OFFSET);
    if ((val & (RINGBUF_IP_CTRL_CLEAR_MASK | RINGBUF_IP_CTRL_CLR_OVF_MASK | RINGBUF_IP_CTRL_SOFT_TRIG_MASK)) != 0U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: CTRL W1P bits did not self-clear (CTRL=0x%08X)\r\n",
                   (unsigned int)val);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    status = RingBuf_GetStatus(baseaddr);
    if (!RINGBUF_IP_STATUS_IS_EMPTY(status) || (RingBuf_GetCount(baseaddr) != 0U) ||
        (RingBuf_GetTotalSamples(baseaddr) != 0U)) {
        xil_printf("[RINGBUF SELFTEST] FAIL: Initial CLEAR state invalid (STATUS=0x%08X, CNT=%u)\r\n",
                   (unsigned int)status, (unsigned int)RingBuf_GetCount(baseaddr));
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Step 2: PERIOD register R/W test */
    RingBuf_SetPeriodCycles(baseaddr, SELFTEST_PERIOD_PATTERN_1);
    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PERIOD_OFFSET);
    if (val != SELFTEST_PERIOD_PATTERN_1) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PERIOD pattern 1 mismatch (got 0x%08X, exp 0x%08X)\r\n",
                   (unsigned int)val, (unsigned int)SELFTEST_PERIOD_PATTERN_1);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    RingBuf_SetPeriodCycles(baseaddr, SELFTEST_PERIOD_PATTERN_2);
    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PERIOD_OFFSET);
    if (val != SELFTEST_PERIOD_PATTERN_2) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PERIOD pattern 2 mismatch (got 0x%08X, exp 0x%08X)\r\n",
                   (unsigned int)val, (unsigned int)SELFTEST_PERIOD_PATTERN_2);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Step 3: PEEK_IDX register R/W and PEEK_DATA echo check */
    RINGBUF_IP_mWriteReg(baseaddr, RINGBUF_IP_PEEK_IDX_OFFSET, SELFTEST_PEEK_TEST_IDX);
    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PEEK_IDX_OFFSET) & RINGBUF_IP_PEEK_IDX_MASK;
    if (val != SELFTEST_PEEK_TEST_IDX) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PEEK_IDX mismatch (got 0x%02X, exp 0x%02X)\r\n",
                   (unsigned int)val, (unsigned int)SELFTEST_PEEK_TEST_IDX);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PEEK_DATA_OFFSET);
    if (RINGBUF_IP_PEEK_GET_ECHO_IDX(val) != SELFTEST_PEEK_TEST_IDX) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PEEK_DATA echo index mismatch (got 0x%02X, exp 0x%02X)\r\n",
                   (unsigned int)RINGBUF_IP_PEEK_GET_ECHO_IDX(val),
                   (unsigned int)SELFTEST_PEEK_TEST_IDX);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    RINGBUF_IP_mWriteReg(baseaddr, RINGBUF_IP_PEEK_IDX_OFFSET, 0U);
    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_PEEK_IDX_OFFSET) & RINGBUF_IP_PEEK_IDX_MASK;
    if (val != 0U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PEEK_IDX clear failed (got 0x%02X)\r\n",
                   (unsigned int)val);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Step 4: SOFT_TRIG + COUNT + PEEK + POP_DATA roundtrip */
    RingBuf_SoftTrigger(baseaddr);

    val = RINGBUF_IP_mReadReg(baseaddr, RINGBUF_IP_CTRL_OFFSET);
    if ((val & RINGBUF_IP_CTRL_SOFT_TRIG_MASK) != 0U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: SOFT_TRIG did not self-clear\r\n");
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    if ((RingBuf_GetCount(baseaddr) != 1U) || (RingBuf_GetTotalSamples(baseaddr) != 1U)) {
        xil_printf("[RINGBUF SELFTEST] FAIL: SOFT_TRIG count/total mismatch (CNT=%u, TOT=%u)\r\n",
                   (unsigned int)RingBuf_GetCount(baseaddr),
                   (unsigned int)RingBuf_GetTotalSamples(baseaddr));
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    peeked = RingBuf_Peek(baseaddr, 0U);
    if (RingBuf_GetCount(baseaddr) != 1U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: PEEK modified COUNT\r\n");
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    if (RingBuf_Pop(baseaddr, &popped) != 1) {
        xil_printf("[RINGBUF SELFTEST] FAIL: POP returned invalid on non-empty buffer\r\n");
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    if (popped != peeked) {
        xil_printf("[RINGBUF SELFTEST] FAIL: POP data 0x%02X != PEEK data 0x%02X\r\n",
                   (unsigned int)popped, (unsigned int)peeked);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    if (RingBuf_GetCount(baseaddr) != 0U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: COUNT != 0 after POP\r\n");
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Verify empty POP does not underflow */
    if (RingBuf_Pop(baseaddr, &popped) != 0) {
        xil_printf("[RINGBUF SELFTEST] FAIL: Empty POP returned VALID=1\r\n");
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    if (RingBuf_GetCount(baseaddr) != 0U) {
        xil_printf("[RINGBUF SELFTEST] FAIL: Empty POP corrupted COUNT (%u)\r\n",
                   (unsigned int)RingBuf_GetCount(baseaddr));
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Step 5: Verify CLEAR resets buffer and counters cleanly */
    RingBuf_SoftTrigger(baseaddr);
    RingBuf_Reset(baseaddr);

    status = RingBuf_GetStatus(baseaddr);
    if (!RINGBUF_IP_STATUS_IS_EMPTY(status) ||
        (RINGBUF_IP_STATUS_GET_WR_PTR(status) != 0U) ||
        (RINGBUF_IP_STATUS_GET_RD_PTR(status) != 0U) ||
        RINGBUF_IP_STATUS_IS_OVERFLOW(status) ||
        (RingBuf_GetCount(baseaddr) != 0U) ||
        (RingBuf_GetOverflowCount(baseaddr) != 0U) ||
        (RingBuf_GetTotalSamples(baseaddr) != 0U)) {
        xil_printf("[RINGBUF SELFTEST] FAIL: CLEAR did not reset state cleanly (STATUS=0x%08X)\r\n",
                   (unsigned int)status);
        RingBuf_SelfTestCleanup(baseaddr, orig_period);
        return XST_FAILURE;
    }

    /* Restore clean idle state */
    RingBuf_SelfTestCleanup(baseaddr, orig_period);

    xil_printf("[RINGBUF SELFTEST] PASS: All register, trigger, peek, pop, and clear checks OK.\r\n");
    return XST_SUCCESS;
}
