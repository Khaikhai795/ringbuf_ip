# Ring Buffer IP (256-Byte) — Đề tài 59 (`ringbuf_ip`)

**Đề tài 59:** Thiết kế IP bộ đệm vòng (Ring Buffer) dung lượng 256 byte, ghi dữ liệu liên tục từ Switch theo chu kỳ lấy mẫu, tích hợp hệ thống MicroBlaze SoC trên FPGA.

Học phần **Thiết kế Hệ thống Nhúng** — **Học viện Kỹ thuật Mật mã (KMA)**, Khoa Điện tử Vi mạch.

- **Sinh viên thực hiện:** Phạm Quang Khải (`DT070223` — Lớp `L02`)
- **Giảng viên hướng dẫn:** ThS. Nguyễn Thanh Ngọc
- **Báo cáo cuối kỳ (PDF):** [DT070223_Phạm Quang Khải.pdf](./DT070223_Ph%E1%BA%A1m%20Quang%20Kh%E1%BA%A3i.pdf)
- **Video demo thực nghiệm (YouTube):** [Xem video Full HD — TH1–TH6 trên Digilent Arty A7-35T](https://youtu.be/BPEoBAW7Bls)

---

## 📋 Tổng quan

Dự án thiết kế, kiểm chứng mô phỏng và triển khai thực tế một Custom IP (`ringbuf_ip_1.0`) viết bằng **VHDL** (chuẩn IEEE 1076-2008) giao tiếp **AXI4-Lite Slave 32-bit** trên bo mạch **Digilent Arty A7-35T**. Khối lấy mẫu hoạt động đồng bộ theo xung nhịp hệ thống `100 MHz` và độc lập với CPU MicroBlaze; dữ liệu Switch được ghi vào bộ đệm vòng 256 byte theo chu kỳ `PERIOD` đã cấu hình hoặc theo lệnh `SOFT_TRIG`.

### Tính năng chính
- **Bộ đệm vòng 256×8-bit bằng Distributed LUTRAM** (`ram_style = "distributed"`): hỗ trợ ghi đồng bộ, đọc tổ hợp không chu kỳ chờ (`zero-wait read`) cho cả hai cổng `POP_DATA` và `PEEK_DATA`.
- **Đồng bộ hóa 2 tầng Flip-Flop (`ASYNC_REG = "TRUE"`):** giảm xác suất lan truyền siêu ổn định (metastability) cho công tắc bất đồng bộ (`SW_WIDTH = 4` mặc định cho `SW[3:0]`, mở rộng được lên `8-bit`).
- **Bộ tạo chu kỳ lấy mẫu 32-bit có kẹp an toàn:** ghi `PERIOD = 0` được phần cứng tự kẹp về `1` chu kỳ; hỗ trợ hai chế độ **`OVERWRITE`** (ghi đè vòng) và **`FREEZE-ON-FULL`** (dừng ghi khi đầy), xử lý đồng thời ghi + đọc tại `COUNT = 256` không báo tràn giả.
- **Chống lỗi AXI4-Lite Read Backpressure:** khóa `axi_arready` theo `axi_rvalid = '0'`, chỉ phát xung `pop_en` đúng 1 chu kỳ tại bắt tay kênh `AR`, đảm bảo không bị pop lặp khi `S_AXI_RREADY = 0`.
- **Hiển thị trạng thái trực quan qua 4 LED xanh:** `LD4` (`RUNNING`), `LD5` (`!EMPTY`), `LD6` (`FULL`), `LD7` (`OVERFLOW`).

---

## 📁 Cấu trúc thư mục

| Đường dẫn | Mô tả |
| :--- | :--- |
| [`DT070223_Phạm Quang Khải.pdf`](./DT070223_Ph%E1%BA%A1m%20Quang%20Kh%E1%BA%A3i.pdf) | Báo cáo kết thúc học phần hoàn chỉnh (bản PDF). |
| [`images/`](./images/) | 11 ảnh sơ đồ Block Design, dạng sóng mô phỏng AXI VIP, bo mạch Arty A7-35T và kết quả chạy thực tế qua UART. |
| [`ip_repo/ringbuf_ip_1.0/`](./ip_repo/ringbuf_ip_1.0/) | Mã nguồn RTL VHDL (`ringbuf_core`, `S_AXI`, top-level), gói IP (`component.xml`) và driver Vitis C (`Makefile` đã sửa lỗi Windows, `ringbuf_ip.tcl` dùng `C_BASEADDR`/`C_HIGHADDR`). |
| [`01_Vivado_Test_AXI_VIP/`](./01_Vivado_Test_AXI_VIP/) | Project Vivado 2022.2 kiểm chứng IP bằng Xilinx AXI VIP chuẩn Lab 8 (`BaseAddr = 0xC000_0000`). |
| [`02_Vivado_SoC_MicroBlaze_XSA/`](./02_Vivado_SoC_MicroBlaze_XSA/) | Project Vivado 2022.2 MicroBlaze SoC (`ringbuf_ip_0` tại `0x0001_0000`, `axi_uartlite_0` tại `0x4060_0000`, 64 KB BRAM tại `0x0000_0000`) để sinh bitstream và xuất `.xsa`. |
| [`vitis_ws/`](./vitis_ws/) | Workspace Vitis 2022.2 chứa ứng dụng C điều khiển tương tác qua UART (`115200 bps, 8N1`). |

---

## 🗺️ Bản đồ thanh ghi AXI4-Lite (`0x00..0x1C`)

| Offset | Thanh ghi | Quyền | Reset | Mô tả chính |
| :---: | :--- | :---: | :---: | :--- |
| `0x00` | `CTRL` | R/W | `0x0000_0004` | `[0] EN`, `[1] CLEAR` (W1P), `[2] OVERWRITE_EN`, `[3] CLR_OVF` (W1P), `[4] SOFT_TRIG` (W1P). |
| `0x04` | `PERIOD` | R/W | `0x0098_9680` | Chu kỳ lấy mẫu tính theo clock (`10 000 000` = `100 ms` @ `100 MHz`; `0` tự kẹp về `1`). |
| `0x08` | `STATUS` | RO | `0x0000_0001` | `EMPTY`, `FULL`, `OVERFLOW` (sticky), `RUNNING`, `WR_PTR`, `RD_PTR`, `SW_LIVE`. |
| `0x0C` | `COUNT` | RO | `0x0000_0000` | `[8:0] COUNT` (`0..256`), `[31:16] OVF_CNT` (bão hòa tại `0xFFFF`). |
| `0x10` | `POP_DATA` | RO\* | `0x0000_0000` | `[7:0] DATA`, `[8] VALID`; đọc thanh ghi tự tăng `rd_ptr` và giảm `count` khi `count > 0`. |
| `0x14` | `PEEK_IDX` | R/W | `0x0000_0000` | `[7:0]` Chỉ số ô nhớ (`0..255`) phục vụ đọc không phá hủy. |
| `0x18` | `PEEK_DATA` | RO | `0x0000_0000` | `[7:0] DATA` tại `mem[PEEK_IDX]`, `[15:8] ECHO_IDX`. |
| `0x1C` | `TOTAL_SAMPLES` | RO | `0x0000_0000` | Tổng số mẫu đã ghi kể từ lần reset hoặc `CLEAR`. |

### Kết nối chân trên Digilent Arty A7-35T (`LVCMOS33`, tương thích chân Arty A7-100T)
- `sys_clock` = `E3` (`100 MHz`), `reset` = `C2` (`CK_RST`, active-low).
- `sw_in[3:0]` (`SW3..SW0`) = `A10, C10, C11, A8`.
- `led_out[3:0]` (`LD7..LD4`) = `T10, T9, J5, H5` (`OVERFLOW, FULL, !EMPTY, RUNNING`).
- `usb_uart_rxd` = `A9` (FTDI TXD → FPGA RX), `usb_uart_txd` = `D10` (FPGA TX → FTDI RXD).

---

## ✅ Kết quả kiểm chứng & tổng hợp phần cứng

### Mô phỏng tự động trên Vivado 2022.2 XSIM

| Testbench | Thời gian | Nội dung kiểm chứng chính | Kết quả |
| :--- | :---: | :--- | :---: |
| `tb_ringbuf_core.vhd` | `31 347 ns` | Reset, 2-FF sync (`SW_WIDTH=8/4`), kẹp `PERIOD=0`, ghi vòng 300 byte, `FREEZE`, ghi+đọc đồng thời tại `0/10/256`. | **PASS   (0 lỗi)** |
| `tb_ringbuf_axi.sv` | `77 740 ns` | Thanh ghi R/W/RO/W1P, đọc rỗng `POP_DATA`, ghi vòng 270 mẫu, `PEEK`, backpressure `RREADY=0` (5 & 3 chu kỳ). | **PASS   (0 lỗi)** |
| `tb_ringbuf_vip.sv` | `14 145 ns` | Kiểm thử chuẩn Lab 8 với Xilinx AXI VIP (`0xC000_0000`, reset 20 chu kỳ), `TOTAL=277, OVF=21, LED=4'b1110`. | **PASS   (0 lỗi)** |

### Tài nguyên tổng hợp riêng IP `ringbuf_ip_v1_0` (`xc7a35ticsg324-1L`)
- **Slice LUTs:** `246 / 20 800` (**1,18%**)
- **Slice Registers (FF):** `203 / 41 600` (**0,49%**)
- **CARRY4:** `34 / 5 200` (**0,65%**)
- **Distributed RAM (LUTRAM):** `8 RAM64M + 8 RAM64X1D`
- **Block RAM / DSP48E1 / Latch:** **`0 / 0 / 0`** *(BRAM của chip được dành cho 64 KB bộ nhớ cục bộ của MicroBlaze trong SoC)*

---

## 🎬 Video demo thực nghiệm

[![Video Demo ringbuf_ip trên Digilent Arty A7-35T](https://img.youtube.com/vi/BPEoBAW7Bls/hqdefault.jpg)](https://youtu.be/BPEoBAW7Bls)

> **Xem trực tiếp trên YouTube (Full HD 1080p, 07:17):** https://youtu.be/BPEoBAW7Bls

| Mốc thời gian | Nội dung |
| :---: | :--- |
| [`00:00`](https://youtu.be/BPEoBAW7Bls?t=0s) | Giới thiệu đề tài 59 (`ringbuf_ip`) |
| [`00:04`](https://youtu.be/BPEoBAW7Bls?t=4s) | Tổng quan & Kho mã nguồn GitHub |
| [`00:55`](https://youtu.be/BPEoBAW7Bls?t=55s) | **TH1:** Khởi động & `SelfTest PASS` |
| [`01:42`](https://youtu.be/BPEoBAW7Bls?t=102s) | **TH2:** `SOFT_TRIG`, `PEEK` & `POP` FIFO |
| [`02:49`](https://youtu.be/BPEoBAW7Bls?t=169s) | **TH3:** Lấy mẫu liên tục theo chu kỳ |
| [`03:55`](https://youtu.be/BPEoBAW7Bls?t=235s) | **TH4:** Đầy 256 byte & Ghi đè vòng `OVERWRITE` |
| [`05:31`](https://youtu.be/BPEoBAW7Bls?t=331s) | **TH5 & TH6:** `FREEZE-ON-FULL`, `CLR_OVF` & `CLEAR` |
| [`07:01`](https://youtu.be/BPEoBAW7Bls?t=421s) | **TH6:** `CLR_OVF`, `CLEAR` & bảo vệ đọc rỗng (tiếp) |
| [`07:13`](https://youtu.be/BPEoBAW7Bls?t=433s) | Tổng kết & Liên kết GitHub |

---

## 🖼️ Hình ảnh hệ thống & kết quả thực nghiệm

### 1. Sơ đồ khối MicroBlaze SoC (`design_1` — `02_Vivado_SoC_MicroBlaze_XSA`)
![Block Design MicroBlaze SoC](./images/BD.png)

### 2. Kiểm thử AXI VIP (`01_Vivado_Test_AXI_VIP`, `BaseAddr = 0xC000_0000`)
| Block Design AXI VIP | Dạng sóng mô phỏng XSIM (`err_cnt = 0`) |
| :---: | :---: |
| ![Block Design AXI VIP](./images/bd_axi_vip.png) | ![Waveform AXI VIP](./images/sim_axi_vip_wave.png) |

### 3. Kit Digilent Arty A7-35T & kết quả chạy thực tế qua UART (`COM17`, `115200 bps`)
![Kit Digilent Arty A7-35T](./images/kit_arty_a7_35t.png)

| TH1 — Khởi động & `SelfTest PASS` (`0x00010000`) | TH4–TH5 — Tràn vòng (`OVF=50, TOT=306`) & `FREEZE` |
| :---: | :---: |
| ![TH1 Boot and SelfTest](./images/start.png) | ![TH4 Overflow and Freeze](./images/TH4.png) |

<details>
<summary><b>Xem thêm ảnh kết quả TH2, TH3 và TH5–TH6</b></summary>

| TH2a — `SOFT_TRIG` & hex dump `PEEK` | TH2b — `POP` 78 mẫu về `COUNT = 0` |
| :---: | :---: |
| ![TH2 Soft Trigger and Hex Dump](./images/TH2.png) | ![TH2 Pop 78 Samples](./images/TH2_pop.png) |

| TH3a — Lấy mẫu liên tục (`COUNT = 143`) | TH3b — `POP` biên `0x0A → 0x0F` |
| :---: | :---: |
| ![TH3 Continuous Dump](./images/TH3.png) | ![TH3 Pop Boundary](./images/TH3_pop.png) |

**TH5–TH6 — `CLR_OVF`, `CLEAR`, chạy `100 ms FREEZE` và dump `d` tại `0x37` không gián đoạn:**

![TH5-TH6 Clear Overflow and Clear Buffer](./images/TH5.png)

</details>

---

## 🛠️ Công cụ & Công nghệ

- **Phần cứng:** Digilent Arty A7-35T (`xc7a35ticsg324-1L`, tương thích chân Arty A7-100T)
- **Công cụ:** Xilinx Vivado Design Suite 2022.2 & Xilinx Vitis IDE 2022.2
- **Ngôn ngữ:** VHDL, SystemVerilog, C, Tcl

---

## 🚀 Hướng dẫn chạy nhanh

### 1. Mô phỏng IP với AXI VIP
1. Mở project trong `01_Vivado_Test_AXI_VIP/` bằng **Vivado 2022.2**.
2. Kiểm tra IP Repository trỏ về `ip_repo/ringbuf_ip_1.0`.
3. Chọn **Run Simulation → Run Behavioral Simulation** và gõ `run all` trên Tcl Console để xác nhận `ALL AXI VIP TESTS PASSED (0 errors)`.

### 2. Tổng hợp MicroBlaze SoC & xuất `.xsa`
1. Mở project trong `02_Vivado_SoC_MicroBlaze_XSA/` bằng **Vivado 2022.2**.
2. Chạy **Generate Bitstream**.
3. Chọn **File → Export → Export Hardware...** (tích *Include bitstream*) để xuất `design_1_wrapper.xsa`.

### 3. Nạp kit & điều khiển qua UART trên Vitis
1. Mở **Vitis IDE 2022.2** với workspace `vitis_ws` và build project ứng dụng (`Ctrl+B`).
2. Nạp bitstream (**Xilinx → Program Device**) và chạy **Run As → Launch Hardware (Single Application Debug)**.
3. Mở **Vitis Serial Terminal** (hoặc Tera Term/PuTTY) tại cổng `COM` tương ứng (`115200 bps, 8N1`):
   - `s`: Start / Pause lấy mẫu (tự dừng in `[LIVE]` khi tạm dừng)
   - `c`: Xóa sạch bộ đệm & bộ đếm (`CLEAR`)
   - `p`: Pop & in toàn bộ mẫu FIFO (`hex` + nhị phân `SW3..SW0`)
   - `d`: Hex dump 256 byte không phá hủy (`16×16`)
   - `t`: Ép lấy ngay 1 mẫu (`SOFT_TRIG`)
   - `i`: In chi tiết trạng thái các thanh ghi
   - `1 / 2 / 3 / 4`: Đổi chu kỳ lấy mẫu (`100 / 250 / 500 / 1000 ms`)
   - `m`: Chuyển chế độ `OVERWRITE` ↔ `FREEZE-ON-FULL`
   - `o`: Xóa cờ `OVERFLOW` & `OVF_CNT` (`CLR_OVF`)
   - `h`: Hiển thị lại menu lệnh

---

## 👤 Tác giả

- **Phạm Quang Khải** (`DT070223`) — [@Khaikhai795](https://github.com/Khaikhai795)
