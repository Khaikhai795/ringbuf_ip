/******************************************************************************
 * De tai 59 (TKHTN): RINGBUF_IP - 256-Byte Circular Switch Sampling Buffer
 * Sinh vien: Pham Quang Khai - DT070223 - Lop L02
 * Target:    Digilent Arty A7 (MicroBlaze + AXI UARTLite + ringbuf_ip_0)
 *****************************************************************************/

#include <stdint.h>
#include "platform.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xuartlite_l.h"
#include "ringbuf_ip.h"

/************************** Configuration Fallbacks **************************/

#if defined(XPAR_RINGBUF_IP_0_BASEADDR) && (XPAR_RINGBUF_IP_0_BASEADDR != 0)
#define RINGBUF_BASEADDR                    ((u32)XPAR_RINGBUF_IP_0_BASEADDR)
#elif defined(XPAR_RINGBUF_IP_0_S_AXI_BASEADDR) && (XPAR_RINGBUF_IP_0_S_AXI_BASEADDR != 0)
#define RINGBUF_BASEADDR                    ((u32)XPAR_RINGBUF_IP_0_S_AXI_BASEADDR)
#else
/* Fallback matching 02_Vivado_SoC_MicroBlaze_XSA design_1.hwh C_BASEADDR */
#define RINGBUF_BASEADDR                    0x00010000U
#endif

#if defined(XPAR_AXI_UARTLITE_0_BASEADDR)
#define UART_BASEADDR                       XPAR_AXI_UARTLITE_0_BASEADDR
#elif defined(STDIN_BASEADDRESS)
#define UART_BASEADDR                       STDIN_BASEADDRESS
#else
#define UART_BASEADDR                       0x40600000U
#endif

#if defined(XPAR_CPU_CORE_CLOCK_FREQ_HZ)
#define SYS_CLK_HZ                          XPAR_CPU_CORE_CLOCK_FREQ_HZ
#else
#define SYS_CLK_HZ                          100000000U
#endif

#define DEFAULT_PERIOD_MS                   250U
#define POLL_STEP_US                        10000U   /* 10 ms UART poll tick */
#define LIVE_STATUS_INTERVAL_TICKS          100U     /* 1.0 s periodic status */

/************************** Helper Functions *********************************/

static void PrintBanner(void)
{
    xil_printf("\r\n");
    xil_printf("==============================================================\r\n");
    xil_printf("  DE TAI 59 - RINGBUF_IP 256-BYTE DEMO\r\n");
    xil_printf("  Bo dem vong 256 byte ghi lien tuc tu Switch (Arty A7)\r\n");
    xil_printf("  SV: Pham Quang Khai - DT070223 - Lop L02\r\n");
    xil_printf("==============================================================\r\n");
}

static void PrintHelpMenu(void)
{
    xil_printf("\r\n--- UART COMMAND MENU ---\r\n");
    xil_printf("  [s] Toggle Start / Pause continuous sampling\r\n");
    xil_printf("  [c] Clear buffer & all counters\r\n");
    xil_printf("  [p] Pop & print all unread samples (hex + SW3..SW0 bin)\r\n");
    xil_printf("  [d] Non-destructive 256-byte hex dump (16x16 grid)\r\n");
    xil_printf("  [t] Soft-trigger 1 immediate sample\r\n");
    xil_printf("  [i] Print full register & status details\r\n");
    xil_printf("  [1] Period =  100 ms   [2] Period =  250 ms\r\n");
    xil_printf("  [3] Period =  500 ms   [4] Period = 1000 ms\r\n");
    xil_printf("  [m] Toggle Overwrite vs Freeze-on-Full mode\r\n");
    xil_printf("  [o] Clear sticky OVERFLOW flag & overflow counter\r\n");
    xil_printf("  [h] Show this help menu\r\n");
    xil_printf("-------------------------\r\n");
}

static void PrintSw4Bin(u8 sw_val)
{
    xil_printf("%d%d%d%d",
               (sw_val & 0x08U) ? 1 : 0,
               (sw_val & 0x04U) ? 1 : 0,
               (sw_val & 0x02U) ? 1 : 0,
               (sw_val & 0x01U) ? 1 : 0);
}

static void PrintCompactLiveStatus(u32 period_ms, int overwrite_en)
{
    u32 status  = RingBuf_GetStatus(RINGBUF_BASEADDR);
    u32 count   = RingBuf_GetCount(RINGBUF_BASEADDR);
    u32 ovf_cnt = RingBuf_GetOverflowCount(RINGBUF_BASEADDR);
    u32 total   = RingBuf_GetTotalSamples(RINGBUF_BASEADDR);
    u8  sw_live = RINGBUF_IP_STATUS_GET_SW_LIVE(status);

    xil_printf("[LIVE] SW=0x%02X (", (unsigned int)sw_live);
    PrintSw4Bin(sw_live);
    xil_printf(") | RUN=%d FULL=%d OVF=%d(%u) | CNT=%3u/256 WR=%3u RD=%3u TOT=%u | %ums %s\r\n",
               RINGBUF_IP_STATUS_IS_RUNNING(status) ? 1 : 0,
               RINGBUF_IP_STATUS_IS_FULL(status) ? 1 : 0,
               RINGBUF_IP_STATUS_IS_OVERFLOW(status) ? 1 : 0,
               (unsigned int)ovf_cnt,
               (unsigned int)count,
               (unsigned int)RINGBUF_IP_STATUS_GET_WR_PTR(status),
               (unsigned int)RINGBUF_IP_STATUS_GET_RD_PTR(status),
               (unsigned int)total,
               (unsigned int)period_ms,
               overwrite_en ? "OVERWRITE" : "FREEZE");
}

static void PrintFullStatus(u32 period_ms, int overwrite_en)
{
    u32 ctrl    = RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_CTRL_OFFSET);
    u32 period  = RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET);
    u32 status  = RingBuf_GetStatus(RINGBUF_BASEADDR);
    u32 count   = RingBuf_GetCount(RINGBUF_BASEADDR);
    u32 ovf_cnt = RingBuf_GetOverflowCount(RINGBUF_BASEADDR);
    u32 total   = RingBuf_GetTotalSamples(RINGBUF_BASEADDR);
    u8  sw_live = RINGBUF_IP_STATUS_GET_SW_LIVE(status);

    xil_printf("\r\n=== RINGBUF_IP FULL STATUS ===\r\n");
    xil_printf("  BaseAddr      : 0x%08X\r\n", (unsigned int)RINGBUF_BASEADDR);
    xil_printf("  CTRL          : 0x%08X (EN=%d, MODE=%s)\r\n",
               (unsigned int)ctrl,
               ((ctrl & RINGBUF_IP_CTRL_EN_MASK) != 0U) ? 1 : 0,
               overwrite_en ? "OVERWRITE" : "FREEZE-ON-FULL");
    xil_printf("  PERIOD        : %u cycles (%u ms @ %u Hz)\r\n",
               (unsigned int)period,
               (unsigned int)period_ms,
               (unsigned int)SYS_CLK_HZ);
    xil_printf("  RUNNING       : %d\r\n", RINGBUF_IP_STATUS_IS_RUNNING(status) ? 1 : 0);
    xil_printf("  EMPTY         : %d\r\n", RINGBUF_IP_STATUS_IS_EMPTY(status) ? 1 : 0);
    xil_printf("  FULL          : %d\r\n", RINGBUF_IP_STATUS_IS_FULL(status) ? 1 : 0);
    xil_printf("  OVERFLOW      : %d\r\n", RINGBUF_IP_STATUS_IS_OVERFLOW(status) ? 1 : 0);
    xil_printf("  SW_LIVE       : 0x%02X (SW3..SW0 = ", (unsigned int)sw_live);
    PrintSw4Bin(sw_live);
    xil_printf(")\r\n");
    xil_printf("  WR_PTR        : %u (0x%02X)\r\n",
               (unsigned int)RINGBUF_IP_STATUS_GET_WR_PTR(status),
               (unsigned int)RINGBUF_IP_STATUS_GET_WR_PTR(status));
    xil_printf("  RD_PTR        : %u (0x%02X)\r\n",
               (unsigned int)RINGBUF_IP_STATUS_GET_RD_PTR(status),
               (unsigned int)RINGBUF_IP_STATUS_GET_RD_PTR(status));
    xil_printf("  COUNT         : %u / 256\r\n", (unsigned int)count);
    xil_printf("  OVF_CNT       : %u\r\n", (unsigned int)ovf_cnt);
    xil_printf("  TOTAL_SAMPLES : %u\r\n", (unsigned int)total);
    xil_printf("==============================\r\n");
}

static void PopAndPrintAll(void)
{
    u32 initial_cnt = RingBuf_GetCount(RINGBUF_BASEADDR);
    u32 idx = 0U;
    u8  sample = 0U;

    xil_printf("\r\n--- POP ALL UNREAD SAMPLES (initial COUNT = %u) ---\r\n",
               (unsigned int)initial_cnt);

    if (initial_cnt == 0U) {
        xil_printf("  (Buffer is EMPTY)\r\n");
        return;
    }

    while ((idx < RINGBUF_IP_DEPTH) && (RingBuf_Pop(RINGBUF_BASEADDR, &sample) != 0)) {
        xil_printf("  [%3u] 0x%02X  SW3..SW0=", (unsigned int)idx, (unsigned int)sample);
        PrintSw4Bin(sample);
        xil_printf("\r\n");
        idx++;
    }

    xil_printf("--- Popped %u sample(s); remaining COUNT = %u ---\r\n",
               (unsigned int)idx,
               (unsigned int)RingBuf_GetCount(RINGBUF_BASEADDR));
}

static void DumpBuffer256(void)
{
    u32 status = RingBuf_GetStatus(RINGBUF_BASEADDR);
    u32 count  = RingBuf_GetCount(RINGBUF_BASEADDR);
    u8  wr_ptr = RINGBUF_IP_STATUS_GET_WR_PTR(status);
    u8  rd_ptr = RINGBUF_IP_STATUS_GET_RD_PTR(status);
    u32 row;
    u32 col;

    xil_printf("\r\n--- 256-BYTE NON-DESTRUCTIVE HEX DUMP ---\r\n");
    xil_printf("  WR_PTR=%u (0x%02X)  RD_PTR=%u (0x%02X)  COUNT=%u  FULL=%d  OVF=%d\r\n",
               (unsigned int)wr_ptr, (unsigned int)wr_ptr,
               (unsigned int)rd_ptr, (unsigned int)rd_ptr,
               (unsigned int)count,
               RINGBUF_IP_STATUS_IS_FULL(status) ? 1 : 0,
               RINGBUF_IP_STATUS_IS_OVERFLOW(status) ? 1 : 0);
    xil_printf("  Markers: [*]=WR&RD, [W]=WR_PTR, [R]=RD_PTR\r\n");
    xil_printf("      00   01   02   03   04   05   06   07   08   09   0A   0B   0C   0D   0E   0F\r\n");

    for (row = 0U; row < 16U; row++) {
        xil_printf("  %02X: ", (unsigned int)(row << 4U));
        for (col = 0U; col < 16U; col++) {
            u8 idx = (u8)((row << 4U) | col);
            u8 val = RingBuf_Peek(RINGBUF_BASEADDR, idx);
            char mark = ' ';

            if ((idx == wr_ptr) && (idx == rd_ptr)) {
                mark = '*';
            } else if (idx == wr_ptr) {
                mark = 'W';
            } else if (idx == rd_ptr) {
                mark = 'R';
            }

            xil_printf("%02X%c  ", (unsigned int)val, mark);
        }
        xil_printf("\r\n");
    }
    xil_printf("-----------------------------------------\r\n");
}

static void ApplyCtrlState(int is_running, int overwrite_en)
{
    if (is_running != 0) {
        RingBuf_Start(RINGBUF_BASEADDR, overwrite_en);
    } else {
        u32 ctrl = (overwrite_en != 0) ? RINGBUF_IP_CTRL_OVERWRITE_EN_MASK : 0U;
        RINGBUF_IP_mWriteReg(RINGBUF_BASEADDR, RINGBUF_IP_CTRL_OFFSET, ctrl);
    }
}

/************************** Main Application *********************************/

int main(void)
{
    XStatus status;
    int is_running   = 1;
    int overwrite_en = 1;
    u32 period_ms    = DEFAULT_PERIOD_MS;
    u32 idle_ticks   = 0U;

    init_platform();
    PrintBanner();

    /* 1. Run hardware self-test */
    status = RINGBUF_IP_Reg_SelfTest((void *)(uintptr_t)RINGBUF_BASEADDR);
    if (status != XST_SUCCESS) {
        xil_printf("[ERROR] Self-test FAILED! Check Vivado address map / bitstream.\r\n");
    }

    /* 2. Configure default 250 ms period @ 100 MHz (25,000,000 cycles) & start */
    RingBuf_Reset(RINGBUF_BASEADDR);
    RingBuf_SetPeriodMs(RINGBUF_BASEADDR, period_ms, SYS_CLK_HZ);
    RingBuf_Start(RINGBUF_BASEADDR, overwrite_en);

    xil_printf("\r\n[INIT] Started continuous sampling: period = %u ms (%u cycles), mode = OVERWRITE.\r\n",
               (unsigned int)period_ms,
               (unsigned int)RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET));

    PrintHelpMenu();
    PrintCompactLiveStatus(period_ms, overwrite_en);

    /* 3. Interactive UART command loop + periodic live status updates */
    while (1) {
        if (!XUartLite_IsReceiveEmpty(UART_BASEADDR)) {
            u8 ch = XUartLite_RecvByte(UART_BASEADDR);

            if ((ch == '\r') || (ch == '\n')) {
                continue;
            }

            /* Convert uppercase ASCII to lowercase */
            if ((ch >= 'A') && (ch <= 'Z')) {
                ch = (u8)(ch - 'A' + 'a');
            }

            idle_ticks = 0U;

            switch (ch) {
                case 's':
                    is_running = !is_running;
                    if (is_running) {
                        RingBuf_Start(RINGBUF_BASEADDR, overwrite_en);
                        xil_printf("\r\n[CMD] Sampling STARTED (%u ms, %s).\r\n",
                                   (unsigned int)period_ms,
                                   overwrite_en ? "OVERWRITE" : "FREEZE");
                    } else {
                        RingBuf_Stop(RINGBUF_BASEADDR);
                        xil_printf("\r\n[CMD] Sampling PAUSED (auto [LIVE] stopped; press 's' to resume).\r\n");
                        PrintCompactLiveStatus(period_ms, overwrite_en);
                    }
                    break;

                case 'c':
                    RingBuf_Reset(RINGBUF_BASEADDR);
                    xil_printf("\r\n[CMD] Buffer & counters CLEARED.\r\n");
                    break;

                case 'p':
                    PopAndPrintAll();
                    break;

                case 'd':
                    DumpBuffer256();
                    break;

                case 't':
                    RingBuf_SoftTrigger(RINGBUF_BASEADDR);
                    xil_printf("\r\n[CMD] Soft-triggered 1 sample (COUNT=%u, TOTAL=%u).\r\n",
                               (unsigned int)RingBuf_GetCount(RINGBUF_BASEADDR),
                               (unsigned int)RingBuf_GetTotalSamples(RINGBUF_BASEADDR));
                    break;

                case 'i':
                    PrintFullStatus(period_ms, overwrite_en);
                    break;

                case '1':
                    period_ms = 100U;
                    RingBuf_SetPeriodMs(RINGBUF_BASEADDR, period_ms, SYS_CLK_HZ);
                    xil_printf("\r\n[CMD] Sampling period set to 100 ms (%u cycles).\r\n",
                               (unsigned int)RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET));
                    break;

                case '2':
                    period_ms = 250U;
                    RingBuf_SetPeriodMs(RINGBUF_BASEADDR, period_ms, SYS_CLK_HZ);
                    xil_printf("\r\n[CMD] Sampling period set to 250 ms (%u cycles).\r\n",
                               (unsigned int)RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET));
                    break;

                case '3':
                    period_ms = 500U;
                    RingBuf_SetPeriodMs(RINGBUF_BASEADDR, period_ms, SYS_CLK_HZ);
                    xil_printf("\r\n[CMD] Sampling period set to 500 ms (%u cycles).\r\n",
                               (unsigned int)RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET));
                    break;

                case '4':
                    period_ms = 1000U;
                    RingBuf_SetPeriodMs(RINGBUF_BASEADDR, period_ms, SYS_CLK_HZ);
                    xil_printf("\r\n[CMD] Sampling period set to 1000 ms (%u cycles).\r\n",
                               (unsigned int)RINGBUF_IP_mReadReg(RINGBUF_BASEADDR, RINGBUF_IP_PERIOD_OFFSET));
                    break;

                case 'm':
                    overwrite_en = !overwrite_en;
                    ApplyCtrlState(is_running, overwrite_en);
                    xil_printf("\r\n[CMD] Buffer mode set to %s.\r\n",
                               overwrite_en ? "OVERWRITE (circular)" : "FREEZE-ON-FULL");
                    break;

                case 'o':
                    RingBuf_ClearOverflow(RINGBUF_BASEADDR);
                    xil_printf("\r\n[CMD] Sticky OVERFLOW flag & OVF_CNT cleared.\r\n");
                    break;

                case 'h':
                    PrintHelpMenu();
                    break;

                default:
                    xil_printf("\r\n[CMD] Unknown key '%c'. Press 'h' for help.\r\n", (char)ch);
                    break;
            }
        } else {
            usleep(POLL_STEP_US);
            if (is_running) {
                idle_ticks++;
                if (idle_ticks >= LIVE_STATUS_INTERVAL_TICKS) {
                    idle_ticks = 0U;
                    PrintCompactLiveStatus(period_ms, overwrite_en);
                }
            }
        }
    }

    cleanup_platform();
    return 0;
}
