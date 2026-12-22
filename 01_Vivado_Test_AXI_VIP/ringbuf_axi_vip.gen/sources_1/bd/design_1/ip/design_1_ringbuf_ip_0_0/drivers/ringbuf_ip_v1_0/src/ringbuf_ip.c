/***************************** Include Files *********************************/
#include <stddef.h>
#include <stdint.h>
#include "ringbuf_ip.h"

/************************** Function Definitions *****************************/

/**
 * Trigger hardware CLEAR pulse (W1P) to reset wr_ptr, rd_ptr, count,
 * overflow flag, overflow counter, total_samples, and tick counter.
 * Preserves the current EN and OVERWRITE_EN bits in CTRL.
 */
void RingBuf_Reset(u32 BaseAddr)
{
    u32 ctrl = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET);
    ctrl &= RINGBUF_IP_CTRL_PERSIST_MASK;
    ctrl |= RINGBUF_IP_CTRL_CLEAR_MASK;
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET, ctrl);
}

/**
 * Set the sampling period in s_axi_aclk clock cycles.
 * Note: Hardware clamps 0 to 1 cycle internally.
 */
void RingBuf_SetPeriodCycles(u32 BaseAddr, u32 Cycles)
{
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_PERIOD_OFFSET, Cycles);
}

/**
 * Set the sampling period in milliseconds given the system clock frequency
 * in Hz. Uses 64-bit intermediate math to prevent 32-bit overflow and clamps
 * the resulting cycle count to [1, 0xFFFFFFFF].
 */
void RingBuf_SetPeriodMs(u32 BaseAddr, u32 PeriodMs, u32 ClkHz)
{
    uint64_t cycles64;
    u32 cycles;

    if ((PeriodMs == 0U) || (ClkHz == 0U)) {
        cycles = 1U;
    } else {
        u32 cycles_per_ms = ClkHz / 1000U;
        u32 rem_hz        = ClkHz % 1000U;

        cycles64 = (uint64_t)cycles_per_ms * (uint64_t)PeriodMs;
        if (rem_hz != 0U) {
            cycles64 += ((uint64_t)rem_hz * (uint64_t)PeriodMs) / 1000ULL;
        }

        if (cycles64 == 0ULL) {
            cycles = 1U;
        } else if (cycles64 > 0xFFFFFFFFULL) {
            cycles = 0xFFFFFFFFU;
        } else {
            cycles = (u32)cycles64;
        }
    }

    RingBuf_SetPeriodCycles(BaseAddr, cycles);
}

/**
 * Start continuous periodic sampling.
 *
 * @param   BaseAddr is the base address of the RINGBUF_IP instance.
 * @param   OverwriteEn non-zero enables circular overwrite on full;
 *          zero enables freeze-on-full mode.
 */
void RingBuf_Start(u32 BaseAddr, int OverwriteEn)
{
    u32 ctrl = RINGBUF_IP_CTRL_EN_MASK;
    if (OverwriteEn != 0) {
        ctrl |= RINGBUF_IP_CTRL_OVERWRITE_EN_MASK;
    }
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET, ctrl);
}

/**
 * Pause continuous periodic sampling while preserving OVERWRITE_EN.
 */
void RingBuf_Stop(u32 BaseAddr)
{
    u32 ctrl = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET);
    ctrl &= RINGBUF_IP_CTRL_OVERWRITE_EN_MASK;
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET, ctrl);
}

/**
 * Trigger one immediate switch sample via the SOFT_TRIG W1P control bit.
 * Preserves current EN and OVERWRITE_EN bits.
 */
void RingBuf_SoftTrigger(u32 BaseAddr)
{
    u32 ctrl = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET);
    ctrl &= RINGBUF_IP_CTRL_PERSIST_MASK;
    ctrl |= RINGBUF_IP_CTRL_SOFT_TRIG_MASK;
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET, ctrl);
}

/**
 * Clear the sticky OVERFLOW status flag and OVF_CNT counter via CLR_OVF W1P.
 * Preserves current EN and OVERWRITE_EN bits.
 */
void RingBuf_ClearOverflow(u32 BaseAddr)
{
    u32 ctrl = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET);
    ctrl &= RINGBUF_IP_CTRL_PERSIST_MASK;
    ctrl |= RINGBUF_IP_CTRL_CLR_OVF_MASK;
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_CTRL_OFFSET, ctrl);
}

/**
 * Read the raw 32-bit STATUS register.
 */
u32 RingBuf_GetStatus(u32 BaseAddr)
{
    return RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_STATUS_OFFSET);
}

/**
 * Read the number of unread valid bytes currently stored (0..256).
 */
u32 RingBuf_GetCount(u32 BaseAddr)
{
    u32 reg = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_COUNT_OFFSET);
    return RINGBUF_IP_COUNT_GET_COUNT(reg);
}

/**
 * Read the saturating 16-bit overflow counter (0..65535).
 */
u32 RingBuf_GetOverflowCount(u32 BaseAddr)
{
    u32 reg = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_COUNT_OFFSET);
    return RINGBUF_IP_COUNT_GET_OVF_CNT(reg);
}

/**
 * Read the 32-bit total number of samples written since reset/CLEAR.
 */
u32 RingBuf_GetTotalSamples(u32 BaseAddr)
{
    return RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_TOTAL_SAMPLES_OFFSET);
}

/**
 * Pop the oldest unread byte from the ring buffer.
 *
 * @param   BaseAddr is the base address of the RINGBUF_IP instance.
 * @param   OutByte receives the popped byte if non-NULL and buffer non-empty.
 * @return  1 if a valid byte was popped, 0 if the buffer was empty.
 */
int RingBuf_Pop(u32 BaseAddr, u8 *OutByte)
{
    u32 raw = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_POP_DATA_OFFSET);
    if (RINGBUF_IP_POP_IS_VALID(raw)) {
        if (OutByte != NULL) {
            *OutByte = RINGBUF_IP_POP_GET_DATA(raw);
        }
        return 1;
    }
    return 0;
}

/**
 * Non-destructively read the byte at physical buffer index (0..255).
 * Does not modify rd_ptr or count.
 */
u8 RingBuf_Peek(u32 BaseAddr, u8 Index)
{
    u32 raw;
    RINGBUF_IP_mWriteReg(BaseAddr, RINGBUF_IP_PEEK_IDX_OFFSET, (u32)Index);
    raw = RINGBUF_IP_mReadReg(BaseAddr, RINGBUF_IP_PEEK_DATA_OFFSET);
    return RINGBUF_IP_PEEK_GET_DATA(raw);
}
