---
name: reb-ehsmt-analysis-compliance
description: >-
  Kích hoạt khi: Ngay khi tải được E-HSMT của một gói thầu xây lắp, hàng hóa, tư vấn hoặc phi tư vấn trên Hệ thống mạng đấu thầu quốc gia. Đọc hiểu, phân tích toàn diện Hồ sơ mời thầu điện tử (E-HSMT) theo Thông tư 06/2024/TT-BKHĐT, trích xuất mọi tiêu chí đánh giá (Tư cách hợp lệ, Năng lực kinh nghiệm, Kỹ thuật, Tài chính) và lập Bảng kiểm tuân thủ (Compliance Matrix) để tránh bị loại đáng tiếc. Đầu ra: Báo cáo phân tích E-HSMT và đề xuất quyết định Go / No-Go.
---

# Phân tích Hồ sơ mời thầu (E-HSMT) và lập bảng kiểm tiêu chí đánh giá

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Repository:** `vbc-official/reb-ehsmt-analysis-compliance`

## 1. Khi nào kích hoạt
- Ngay khi tải được E-HSMT của một gói thầu xây lắp, hàng hóa, tư vấn hoặc phi tư vấn trên Hệ thống mạng đấu thầu quốc gia.
- Khi Ban giám đốc cần đánh giá nhanh cơ hội trúng thầu (Go / No-Go Decision) trước khi đầu tư nguồn lực làm E-HSDT.
- Khi cần phát hiện các điều kiện bất hợp lý, hạn chế cạnh tranh trong E-HSMT để kịp thời gửi văn bản làm rõ.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Đấu thầu số 22/2023/QH15 và Nghị định 24/2024/NĐ-CP.
- Thông tư 06/2024/TT-BKHĐT (các mẫu E-HSMT cho gói thầu xây lắp, mua sắm hàng hóa, dịch vụ tư vấn, phi tư vấn).
- Quy định về các hành vi bị cấm và tiêu chí đánh giá không được gây hạn chế cạnh tranh (Điều 16, Điều 44 Luật Đấu thầu 2023).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Toàn văn E-HSMT và phụ lục** | Bảng dữ liệu đấu thầu (BDL), Tiêu chuẩn đánh giá (Chương III), Yêu cầu kỹ thuật/Bản vẽ (Chương V) và Điều kiện hợp đồng. |
| **Thông báo mời thầu (TBMT)** | Thời điểm đóng thầu, mở thầu, giá gói thầu, bảo đảm dự thầu, hình thức hợp đồng và thời gian thực hiện. |
| **Hồ sơ năng lực hiện có của nhà thầu** | Doanh thu bình quân 3 năm, hợp đồng tương tự, nhân sự chủ chốt, thiết bị và hạn mức tín dụng hiện có. |
| **Quy mô liên danh dự kiến (nếu có)** | Nhu cầu liên danh với đối tác hoặc sử dụng thầu phụ để bù đắp phần năng lực/kinh nghiệm còn thiếu. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Trích xuất thông số cốt lõi từ Thông báo mời thầu & Bảng dữ liệu (BDL)
  - Ghi nhận chính xác: Mã TBMT, Thời điểm đóng thầu, Giá gói thầu, Giá trị và thời hạn hiệu lực Bảo đảm dự thầu, Thời gian hiệu lực E-HSDT.
  - Kiểm tra phương pháp đánh giá (Giá thấp nhất, Giá đánh giá hay Kết hợp kỹ thuật và giá) và loại hợp đồng (Trọn gói, Đơn giá cố định, Đơn giá điều chỉnh).

### Bước 2: Phân tích Tiêu chuẩn đánh giá Năng lực và Kinh nghiệm (Chương III)
  - Kiểm tra yêu cầu doanh thu bình quân hàng năm, giá trị tài sản ròng, nghĩa vụ thuế và số lượng/giá trị Hợp đồng tương tự.
  - Rà soát yêu cầu về nhân sự chủ chốt (bằng cấp, chứng chỉ hành nghề, số năm kinh nghiệm, kinh nghiệm trong công việc tương tự) và thiết bị thi công chủ yếu.

### Bước 3: Phân tích Tiêu chuẩn đánh giá Kỹ thuật và Yêu cầu kỹ thuật (Chương V)
  - Tách riêng các tiêu chí Đạt/Không đạt (tiêu chí tiên quyết) và các tiêu chí chấm điểm (nếu đánh giá theo thang điểm, lưu ý điểm tối thiểu từng mục và tổng điểm tối thiểu).
  - Kiểm tra các yêu cầu đặc thù về nhãn hiệu, xuất xứ hàng hóa, chứng chỉ ISO, giải pháp kỹ thuật, tiến độ thi công và cam kết bảo hành.

### Bước 4: Rà soát bất cập trong E-HSMT và đánh giá Go / No-Go
  - So sánh năng lực thực tế của công ty với từng yêu cầu của E-HSMT để xác định khoảng trống (Gap) cần liên danh, thuê thiết bị hoặc tuyển/huy động nhân sự.
  - Phát hiện các điều khoản có dấu hiệu định hướng/hạn chế nhà thầu (như nêu đích danh nhãn hiệu mà không có cụm từ 'hoặc tương đương', yêu cầu nhân sự có đóng BHXH tại địa phương) để gửi yêu cầu làm rõ trước hạn.

### Bước 5: Lập Ma trận tuân thủ (Compliance Matrix) và phân công nhiệm vụ
  - Lập bảng checklist từng đầu mục tài liệu phải chuẩn bị (Webform trên hệ thống và file đính kèm) gắn người chịu trách nhiệm và deadline hoàn thành.
  - Chốt mốc hoàn thành nháp E-HSDT trước ngày đóng thầu tối thiểu 48 giờ để rà soát chéo.

## 5. Công thức & Quy tắc kiểm soát
- Nguyên tắc đánh giá Hợp đồng tương tự (Thông tư 06/2024): Thông thường yêu cầu tối thiểu N hợp đồng có tính chất tương tự và giá trị mỗi hợp đồng >= 50% (hoặc 70% tùy gói thầu) giá trị công việc tương ứng trong gói thầu đang xét.
- Doanh thu bình quân hàng năm yêu cầu thường = (Giá gói thầu / Thời gian thực hiện gói thầu tính theo năm) x Hệ số k (thường k = 1,5).
- Nếu nhà thầu không đáp ứng chỉ 01 tiêu chí tiên quyết (Tính hợp lệ hoặc Năng lực kinh nghiệm bắt buộc), E-HSDT sẽ bị loại ở bước đánh giá sơ bộ mà không được xét đến giá dự thầu.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Chỉ đọc lướt Bảng dữ liệu mà bỏ qua các yêu cầu ẩn trong Chương V (Yêu cầu kỹ thuật) hoặc Điều kiện cụ thể của hợp đồng.
- [!] Tính sai thời hạn hiệu lực của Bảo đảm dự thầu (phải >= thời gian hiệu lực E-HSDT + 30 ngày theo quy định).
- [!] Bỏ lỡ thời hạn gửi văn bản yêu cầu làm rõ E-HSMT (tối thiểu 03 ngày làm việc trước ngày có thời điểm đóng thầu).

### Checklist đầu ra bắt buộc
- [ ] Báo cáo phân tích E-HSMT và đề xuất quyết định Go / No-Go.
- [ ] Bảng kiểm Ma trận tuân thủ (Compliance Matrix) cho toàn bộ tiêu chí Hợp lệ - Năng lực - Kỹ thuật - Tài chính.
- [ ] Danh sách các điểm cần làm rõ E-HSMT (nếu có) gửi Bên mời thầu.
- [ ] Kế hoạch tiến độ lập E-HSDT kèm phân công nhân sự phụ trách từng phần.
