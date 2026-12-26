# Ring Buffer IP (256-Byte) — Đề tài 59

**Đề tài 59:** Thiết kế IP bộ đệm vòng (Ring Buffer) dung lượng 256 byte, ghi dữ liệu liên tục từ Switch theo chu kỳ lấy mẫu, tích hợp hệ thống SoC MicroBlaze trên FPGA.

Đề tài môn **Thiết kế hệ thống nhúng** — **Học viện Kỹ thuật Mật mã (KMA)**, Khoa Điện tử - Vi mạch.

- **Sinh viên thực hiện:** Phạm Quang Khải (`DT070223`)
- **Giảng viên hướng dẫn:** ThS. Nguyễn Thanh Ngọc
---

## 📋 Tổng quan

Dự án thiết kế và kiểm chứng một Custom IP (`ringbuf_ip_1.0`) hỗ trợ đọc trạng thái từ các công tắc (Switch) theo chu kỳ lấy mẫu cấu hình được, sau đó lưu trữ tuần hoàn vào bộ đệm vòng 256 byte. Dữ liệu và trạng thái của bộ đệm được đọc/điều khiển bởi vi xử lý mềm **MicroBlaze** thông qua giao tiếp **AXI**.

### Tính năng chính
- Bộ đệm vòng (Ring Buffer) dung lượng **256 byte**.
- Tự động lấy mẫu và ghi liên tục dữ liệu từ **Switch** theo chu kỳ lấy mẫu.
- Giao tiếp chuẩn **AXI** tương thích với hệ thống SoC trên FPGA.
- Kiểm chứng chức năng bằng **AXI Verification IP (AXI VIP)** trước khi tích hợp lên phần cứng.

---

## 📁 Cấu trúc thư mục

| Thư mục | Mô tả |
| :--- | :--- |
| `ip_repo/ringbuf_ip_1.0` | Mã nguồn Custom IP (`ringbuf_ip`) viết bằng VHDL/Verilog và các file đóng gói IP. |
| `01_Vivado_Test_AXI_VIP` | Project Vivado mô phỏng và kiểm chứng hoạt động của IP bằng AXI VIP. |
| `02_Vivado_SoC_MicroBlaze_XSA` | Project Vivado thiết kế khối hệ thống SoC (MicroBlaze + `ringbuf_ip`), tổng hợp bitstream và xuất file phần cứng `.xsa`. |
| `vitis_ws` | Workspace Vitis chứa mã nguồn C/C++ điều khiển, đọc dữ liệu từ Ring Buffer và hiển thị kết quả qua UART/Console. |

---

## 🛠️ Công cụ & Công nghệ

- **Phần cứng / FPGA:** Xilinx FPGA (tích hợp MicroBlaze SoC)
- **Công cụ thiết kế:** Xilinx Vivado & Vitis IDE
- **Ngôn ngữ:** VHDL, Verilog, C/C++, Tcl

---

## 🚀 Hướng dẫn sử dụng

### 1. Mô phỏng IP với AXI VIP
1. Mở project trong thư mục `01_Vivado_Test_AXI_VIP` bằng **Vivado**.
2. Kiểm tra đường dẫn IP Repository đã trỏ đúng về `ip_repo/ringbuf_ip_1.0`.
3. Chạy **Run Simulation → Run Behavioral Simulation** để kiểm tra waveform quá trình lấy mẫu và ghi vòng 256 byte.

### 2. Tổng hợp hệ thống SoC MicroBlaze
1. Mở project trong thư mục `02_Vivado_SoC_MicroBlaze_XSA` bằng **Vivado**.
2. Chạy **Generate Bitstream**.
3. Xuất file phần cứng (**File → Export → Export Hardware**, chọn *Include bitstream*) để tạo file `.xsa`.

### 3. Chạy ứng dụng trên Vitis
1. Mở **Vitis IDE** và trỏ workspace đến thư mục `vitis_ws`.
2. Build project phần mềm (C/C++).
3. Kết nối bo mạch FPGA, nạp bitstream và chạy chương trình (**Run / Debug**) để quan sát dữ liệu bộ đệm vòng đọc về từ Switch.

---

## 👤 Tác giả

- **Khai Pham** — [@Khaikhai795](https://github.com/Khaikhai795)
