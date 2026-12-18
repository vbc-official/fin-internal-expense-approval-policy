# Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Kho độc lập:** `vbc-official/fin-internal-expense-approval-policy` | **Giấy phép:** MIT

Soạn thảo Quy chế chi tiêu nội bộ (Internal Expense Policy) và Ma trận phân quyền phê duyệt (DOA - Delegation of Authority) rõ ràng, giúp kiểm soát chặt ngân sách, minh bạch định mức công tác phí/tiếp khách và tăng tốc độ giải ngân.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp mở rộng quy mô nhân sự, mọi khoản chi lớn nhỏ đều phải chờ Giám đốc duyệt tay gây tắc nghẽn vận hành.
- Chi phí tiếp khách, công tác phí, mua sắm nhỏ lẻ tăng bất thường, thiếu định mức rõ ràng dẫn đến tranh cãi khi quyết toán.
- Cần chuẩn hóa quy trình phê duyệt chi tiêu để đáp ứng yêu cầu kiểm toán độc lập hoặc chuẩn bị gọi vốn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fin-internal-expense-approval-policy` để thực hiện: Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp 2020 và Điều lệ công ty về thẩm quyền quyết định giao dịch, hợp đồng của Đại hội đồng cổ đông, HĐQT và Tổng Giám đốc.
- Luật Thuế TNDN và Thông tư 96/2015/TT-BTC (quy định về chi phí được trừ, hóa đơn hợp lệ, chứng từ thanh toán không dùng tiền mặt từ 20 triệu đồng trở lên - hoặc ngưỡng theo Luật Thuế GTGT mới).
- Chuẩn mực kiểm soát nội bộ COSO về phân tách nhiệm vụ (Segregation of Duties) và ma trận phân quyền DOA.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sơ đồ tổ chức & Cấp bậc nhân sự** | Các cấp quản lý (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CFO, CEO, Chủ tịch HĐQT). |
| **Danh mục các nhóm chi phí thường xuyên** | Công tác phí (vé máy bay, khách sạn, phụ cấp), tiếp khách, mua sắm tài sản/CCDC, marketing, thuê dịch vụ ngoài. |
| **Mức ngân sách & Quy mô giao dịch** | Giá trị đơn hàng trung bình và mức độ rủi ro mà từng cấp quản lý được phép tự quyết. |
| **Yêu cầu chứng từ kế toán thuế** | Quy định hóa đơn điện tử, hợp đồng, biên bản nghiệm thu, bảng kê để đảm bảo chi phí hợp lệ về thuế. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sơ đồ tổ chức & Cấp bậc nhân sự": "<Các cấp quản lý (Trưởng nhóm, Trưởng phòng, Giám>",
  "Danh mục các nhóm chi phí thường xuyên": "<Công tác phí (vé máy bay, khách sạn, phụ cấp), t>",
  "Mức ngân sách & Quy mô giao dịch": "<Giá trị đơn hàng trung bình và mức độ rủi ro mà >",
  "Yêu cầu chứng từ kế toán thuế": "<Quy định hóa đơn điện tử, hợp đồng, biên bản ngh>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại các nhóm chi phí và thiết lập Định mức chi tiêu chuẩn
  - Xây dựng bảng định mức cụ thể theo cấp bậc nhân sự cho Công tác phí (hạng vé, định mức phòng khách sạn theo tỉnh/thành, tiền ăn/ngày), Tiếp khách và Cước điện thoại/xăng xe.
  - Quy định rõ các khoản chi KHÔNG được hoàn ứng (chi phí cá nhân, phạt vi phạm giao thông, chi không có chứng từ hợp lệ).

### Bước 2: Thiết kế Ma trận phân quyền phê duyệt (DOA Matrix)
  - Phân chia ngưỡng giá trị phê duyệt (ví dụ: < 5 triệu, 5-30 triệu, 30-200 triệu, > 200 triệu) gắn với từng chức danh ký duyệt.
  - Tách biệt 2 luồng: Khoản chi ĐÃ nằm trong ngân sách năm được duyệt (duyệt nhanh) và Khoản chi NGOÀI ngân sách (cần CFO/CEO phê duyệt bổ sung).

### Bước 3: Chuẩn hóa quy trình Tạm ứng - Thanh toán - Hoàn ứng (P2P)
  - Quy định thời hạn hoàn ứng bắt buộc (ví dụ: trong vòng 5-7 ngày làm việc sau khi kết thúc công tác) và chặn tạm ứng mới nếu chưa hoàn ứng cũ.
  - Quy định bộ chứng từ tối thiểu cho từng loại chi phí (Đề nghị thanh toán, PO/Hợp đồng, Biên bản bàn giao, Hóa đơn GTGT).

### Bước 4: Thiết lập nguyên tắc kiểm soát chống lách ngưỡng
  - Đưa điều khoản cấm chia nhỏ hóa đơn hoặc tách một hợp đồng lớn thành nhiều đơn hàng nhỏ để lách hạn mức phê duyệt.
  - Áp dụng quy tắc phân tách nhiệm vụ: Người đề xuất chi, Người phê duyệt, Người giữ tiền/chuyển khoản và Người hạch toán không được là cùng một người.

### Bước 5: Ban hành, đào tạo nội bộ và số hóa luồng duyệt
  - Trình cấp có thẩm quyền ký ban hành Quy chế và phổ biến đến toàn bộ nhân viên kèm biểu mẫu chuẩn.
  - Cấu hình ma trận duyệt lên phần mềm (ERP, Base, Lark hoặc Google Form/Sheet) kèm SLA thời gian xử lý thanh toán cố định.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 3 khớp khi duyệt chi: Khớp Ngân sách (hoặc có duyệt vượt) + Khớp Thẩm quyền DOA + Khớp Chứng từ thực tế.
- Giới hạn tạm ứng: Mỗi cá nhân không giữ quá 2 khoản tạm ứng chưa hoàn hoặc quá hạn 15 ngày.
- Thanh toán qua ngân hàng: Bắt buộc chuyển khoản từ tài khoản công ty cho hóa đơn từ ngưỡng luật định trở lên để được khấu trừ thuế GTGT và tính chi phí được trừ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Dồn mọi chữ ký lên Tổng Giám đốc (kể cả mua văn phòng phẩm vài trăm nghìn), khiến sếp quá tải và quy trình đình trệ.
- [!] Quy định định mức công tác phí quá chung chung ('chi theo thực tế hợp lý'), tạo kẽ hở chi tiêu xa hoa và tranh cãi khi quyết toán.
- [!] Nhân viên giữ tiền tạm ứng hàng tháng trời không hoàn ứng, đến cuối năm dồn đống hóa đơn không hợp lệ.

### Checklist đầu ra bắt buộc
- [ ] Văn bản Quy chế chi tiêu nội bộ hoàn chỉnh (có hiệu lực thi hành).
- [ ] Bảng Ma trận phân quyền phê duyệt (DOA Matrix) theo ngưỡng tiền và loại chi phí.
- [ ] Bảng Định mức công tác phí, tiếp khách và phụ cấp theo cấp bậc.
- [ ] Bộ biểu mẫu chuẩn (Đề nghị tạm ứng, Thanh toán, Hoàn ứng) và Checklist chứng từ hợp lệ.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fin-internal-expense-approval-policy.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fin-internal-expense-approval-policy` (Windows) hoặc `~/.gemini/config/plugins/fin-internal-expense-approval-policy` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fin-internal-expense-approval-policy/` vào `.agents/skills/fin-internal-expense-approval-policy` hoặc `.claude/skills/fin-internal-expense-approval-policy`.

### Cấu trúc tệp trong Repository
```text
fin-internal-expense-approval-policy/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fin-internal-expense-approval-policy/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
