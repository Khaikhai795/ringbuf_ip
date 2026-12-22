#ifndef RINGBUF_IP_H
#define RINGBUF_IP_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#include "xil_types.h"
#include "xil_io.h"
#include "xstatus.h"

/************************** Constant Definitions *****************************/

/** Buffer geometry and default hardware timing */
#define RINGBUF_IP_DEPTH                    256U
#define RINGBUF_IP_DEFAULT_CLK_HZ           100000000U
#define RINGBUF_IP_DEFAULT_PERIOD_CYCLES    10000000U

/** AXI4-Lite Register Offsets (C_S_AXI_ADDR_WIDTH = 5, 8 x 32-bit regs) */
#define RINGBUF_IP_CTRL_OFFSET              0x00U
#define RINGBUF_IP_PERIOD_OFFSET            0x04U
#define RINGBUF_IP_STATUS_OFFSET            0x08U
#define RINGBUF_IP_COUNT_OFFSET             0x0CU
#define RINGBUF_IP_POP_DATA_OFFSET          0x10U
#define RINGBUF_IP_PEEK_IDX_OFFSET          0x14U
#define RINGBUF_IP_PEEK_DATA_OFFSET         0x18U
#define RINGBUF_IP_TOTAL_SAMPLES_OFFSET     0x1CU

/** Standard Xilinx SLV_REG aliases */
#define RINGBUF_IP_S_AXI_SLV_REG0_OFFSET    RINGBUF_IP_CTRL_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG1_OFFSET    RINGBUF_IP_PERIOD_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG2_OFFSET    RINGBUF_IP_STATUS_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG3_OFFSET    RINGBUF_IP_COUNT_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG4_OFFSET    RINGBUF_IP_POP_DATA_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG5_OFFSET    RINGBUF_IP_PEEK_IDX_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG6_OFFSET    RINGBUF_IP_PEEK_DATA_OFFSET
#define RINGBUF_IP_S_AXI_SLV_REG7_OFFSET    RINGBUF_IP_TOTAL_SAMPLES_OFFSET

/** CTRL (0x00) bit definitions (Reset = 0x0000_0004) */
#define RINGBUF_IP_CTRL_EN_SHIFT            0U
#define RINGBUF_IP_CTRL_EN_MASK             0x00000001U
#define RINGBUF_IP_CTRL_CLEAR_SHIFT         1U
#define RINGBUF_IP_CTRL_CLEAR_MASK          0x00000002U
#define RINGBUF_IP_CTRL_OVERWRITE_EN_SHIFT  2U
#define RINGBUF_IP_CTRL_OVERWRITE_EN_MASK   0x00000004U
#define RINGBUF_IP_CTRL_CLR_OVF_SHIFT       3U
#define RINGBUF_IP_CTRL_CLR_OVF_MASK        0x00000008U
#define RINGBUF_IP_CTRL_SOFT_TRIG_SHIFT     4U
#define RINGBUF_IP_CTRL_SOFT_TRIG_MASK      0x00000010U
#define RINGBUF_IP_CTRL_PERSIST_MASK        (RINGBUF_IP_CTRL_EN_MASK | RINGBUF_IP_CTRL_OVERWRITE_EN_MASK)

/** STATUS (0x08, RO) bit definitions (Reset = 0x0000_0001) */
#define RINGBUF_IP_STATUS_EMPTY_SHIFT       0U
#define RINGBUF_IP_STATUS_EMPTY_MASK        0x00000001U
#define RINGBUF_IP_STATUS_FULL_SHIFT        1U
#define RINGBUF_IP_STATUS_FULL_MASK         0x00000002U
#define RINGBUF_IP_STATUS_OVERFLOW_SHIFT    2U
#define RINGBUF_IP_STATUS_OVERFLOW_MASK     0x00000004U
#define RINGBUF_IP_STATUS_RUNNING_SHIFT     3U
#define RINGBUF_IP_STATUS_RUNNING_MASK      0x00000008U
#define RINGBUF_IP_STATUS_WR_PTR_SHIFT      8U
#define RINGBUF_IP_STATUS_WR_PTR_MASK       0x0000FF00U
#define RINGBUF_IP_STATUS_RD_PTR_SHIFT      16U
#define RINGBUF_IP_STATUS_RD_PTR_MASK       0x00FF0000U
#define RINGBUF_IP_STATUS_SW_LIVE_SHIFT     24U
#define RINGBUF_IP_STATUS_SW_LIVE_MASK      0xFF000000U

/** COUNT (0x0C, RO) bit definitions */
#define RINGBUF_IP_COUNT_SHIFT              0U
#define RINGBUF_IP_COUNT_MASK               0x000001FFU
#define RINGBUF_IP_OVF_CNT_SHIFT            16U
#define RINGBUF_IP_OVF_CNT_MASK             0xFFFF0000U

/** POP_DATA (0x10, RO with side-effect) bit definitions */
#define RINGBUF_IP_POP_DATA_SHIFT           0U
#define RINGBUF_IP_POP_DATA_MASK            0x000000FFU
#define RINGBUF_IP_POP_VALID_SHIFT          8U
#define RINGBUF_IP_POP_VALID_MASK           0x00000100U

/** PEEK_IDX (0x14, R/W) bit definitions */
#define RINGBUF_IP_PEEK_IDX_SHIFT           0U
#define RINGBUF_IP_PEEK_IDX_MASK            0x000000FFU

/** PEEK_DATA (0x18, RO) bit definitions */
#define RINGBUF_IP_PEEK_DATA_SHIFT          0U
#define RINGBUF_IP_PEEK_DATA_MASK           0x000000FFU
#define RINGBUF_IP_PEEK_ECHO_IDX_SHIFT      8U
#define RINGBUF_IP_PEEK_ECHO_IDX_MASK       0x0000FF00U

/**************************** Type Definitions *******************************/

/**
 * Low-level AXI4-Lite register write macro.
 *
 * @param   BaseAddress is the base address of the RINGBUF_IP device.
 * @param   RegOffset is the byte offset of the register.
 * @param   Data is the 32-bit value to write to the register.
 */
#define RINGBUF_IP_mWriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

/**
 * Low-level AXI4-Lite register read macro.
 *
 * @param   BaseAddress is the base address of the RINGBUF_IP device.
 * @param   RegOffset is the byte offset of the register.
 * @return  The 32-bit register value read from the device.
 */
#define RINGBUF_IP_mReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

/** Bitfield extraction helper macros */
#define RINGBUF_IP_STATUS_IS_EMPTY(status) \
    ((((u32)(status)) & RINGBUF_IP_STATUS_EMPTY_MASK) != 0U)

#define RINGBUF_IP_STATUS_IS_FULL(status) \
    ((((u32)(status)) & RINGBUF_IP_STATUS_FULL_MASK) != 0U)

#define RINGBUF_IP_STATUS_IS_OVERFLOW(status) \
    ((((u32)(status)) & RINGBUF_IP_STATUS_OVERFLOW_MASK) != 0U)

#define RINGBUF_IP_STATUS_IS_RUNNING(status) \
    ((((u32)(status)) & RINGBUF_IP_STATUS_RUNNING_MASK) != 0U)

#define RINGBUF_IP_STATUS_GET_WR_PTR(status) \
    ((u8)((((u32)(status)) & RINGBUF_IP_STATUS_WR_PTR_MASK) >> RINGBUF_IP_STATUS_WR_PTR_SHIFT))

#define RINGBUF_IP_STATUS_GET_RD_PTR(status) \
    ((u8)((((u32)(status)) & RINGBUF_IP_STATUS_RD_PTR_MASK) >> RINGBUF_IP_STATUS_RD_PTR_SHIFT))

#define RINGBUF_IP_STATUS_GET_SW_LIVE(status) \
    ((u8)((((u32)(status)) & RINGBUF_IP_STATUS_SW_LIVE_MASK) >> RINGBUF_IP_STATUS_SW_LIVE_SHIFT))

#define RINGBUF_IP_COUNT_GET_COUNT(reg) \
    ((((u32)(reg)) & RINGBUF_IP_COUNT_MASK) >> RINGBUF_IP_COUNT_SHIFT)

#define RINGBUF_IP_COUNT_GET_OVF_CNT(reg) \
    ((((u32)(reg)) & RINGBUF_IP_OVF_CNT_MASK) >> RINGBUF_IP_OVF_CNT_SHIFT)

#define RINGBUF_IP_POP_IS_VALID(reg) \
    ((((u32)(reg)) & RINGBUF_IP_POP_VALID_MASK) != 0U)

#define RINGBUF_IP_POP_GET_DATA(reg) \
    ((u8)((((u32)(reg)) & RINGBUF_IP_POP_DATA_MASK) >> RINGBUF_IP_POP_DATA_SHIFT))

#define RINGBUF_IP_PEEK_GET_DATA(reg) \
    ((u8)((((u32)(reg)) & RINGBUF_IP_PEEK_DATA_MASK) >> RINGBUF_IP_PEEK_DATA_SHIFT))

#define RINGBUF_IP_PEEK_GET_ECHO_IDX(reg) \
    ((u8)((((u32)(reg)) & RINGBUF_IP_PEEK_ECHO_IDX_MASK) >> RINGBUF_IP_PEEK_ECHO_IDX_SHIFT))

/************************** Function Prototypes ******************************/

void RingBuf_Reset(u32 BaseAddr);
void RingBuf_SetPeriodCycles(u32 BaseAddr, u32 Cycles);
void RingBuf_SetPeriodMs(u32 BaseAddr, u32 PeriodMs, u32 ClkHz);
void RingBuf_Start(u32 BaseAddr, int OverwriteEn);
void RingBuf_Stop(u32 BaseAddr);
void RingBuf_SoftTrigger(u32 BaseAddr);
void RingBuf_ClearOverflow(u32 BaseAddr);
u32 RingBuf_GetStatus(u32 BaseAddr);
u32 RingBuf_GetCount(u32 BaseAddr);
u32 RingBuf_GetOverflowCount(u32 BaseAddr);
u32 RingBuf_GetTotalSamples(u32 BaseAddr);
int RingBuf_Pop(u32 BaseAddr, u8 *OutByte);
u8 RingBuf_Peek(u32 BaseAddr, u8 Index);
XStatus RINGBUF_IP_Reg_SelfTest(void *baseaddr_p);

#ifdef __cplusplus
}
#endif

#endif /* RINGBUF_IP_H */
