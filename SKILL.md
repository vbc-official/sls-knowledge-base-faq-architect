---
name: sls-knowledge-base-faq-architect
description: >-
  Kích hoạt khi: Đội ngũ CSKH mất quá nhiều thời gian trả lời lặp đi lặp lại những câu hỏi cơ bản như cách đặt hàng, chính sách ship, hướng dẫn sử dụng, quên mật khẩu. Thiết kế cấu trúc Kho tri thức khách hàng (Knowledge Base / Help Center) và bộ câu hỏi thường gặp (FAQ) chuẩn hóa, dễ tìm kiếm bằng ngôn ngữ đời thường, giúp khách hàng tự giải quyết vấn đề nhanh chóng (Self-service) và giảm tải 30-50% lượng ticket cho đội CSKH. Đầu ra: Sơ đồ cấu trúc danh mục Kho tri thức (Knowledge Base Taxonomy).
---

# Xây dựng Kho câu hỏi thường gặp (FAQ) và tài liệu tự phục vụ khách hàng

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Repository:** `vbc-official/sls-knowledge-base-faq-architect`

## 1. Khi nào kích hoạt
- Đội ngũ CSKH mất quá nhiều thời gian trả lời lặp đi lặp lại những câu hỏi cơ bản như cách đặt hàng, chính sách ship, hướng dẫn sử dụng, quên mật khẩu.
- Khách hàng gặp khó khăn không tìm thấy hướng dẫn cần thiết trên website/app nên buộc phải gọi Hotline gây quá tải tổng đài.
- Doanh nghiệp chuẩn bị triển khai Chatbot AI hoặc Help Center và cần nguồn dữ liệu tri thức chuẩn xác, có cấu trúc.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Kiến trúc thông tin Help Center (Information Architecture): Phân nhóm theo Hành trình/Chủ đề (Getting Started, Billing, Troubleshooting, Policies).
- Nguyên tắc viết tài liệu hỗ trợ (Technical Writing for Customers): Ngắn gọn, mỗi bài giải quyết 1 vấn đề, dùng hình ảnh/GIF minh họa bước làm.
- Chỉ số Self-service Deflection Rate (Tỷ lệ giảm tải ticket nhờ tự phục vụ) và Article Helpfulness Score.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Lịch sử 200-500 ticket/tin nhắn gần nhất** | Dữ liệu các câu hỏi lặp lại nhiều nhất từ Hotline, Chat và Email trong 3 tháng qua. |
| **Tài liệu sản phẩm & Chính sách nội bộ** | Hướng dẫn sử dụng, quy định bảo hành, thanh toán, giao nhận mới nhất. |
| **Nền tảng lưu trữ Help Center** | Website FAQ, Notion public, Zendesk Guide, Intercom Articles hoặc dữ liệu nạp cho Chatbot AI. |
| **Ngôn ngữ thương hiệu (Tone of Voice)** | Văn phong thân thiện, dễ hiểu, nhất quán với khách hàng mục tiêu. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Khai thác dữ liệu câu hỏi thực tế (Top 20% Drivers)
  - Phân loại 200-500 yêu cầu hỗ trợ gần nhất để tìm ra Top 20-30 câu hỏi chiếm 70-80% tổng lưu lượng hỏi đáp.
  - Ghi nhận chính xác các từ khóa tự nhiên mà khách hàng hay gõ/nói thay vì dùng thuật ngữ kỹ thuật nội bộ.

### Bước 2: Thiết kế Cấu trúc danh mục (Taxonomy) trực quan
  - Chia cây thư mục tối đa 2-3 cấp (Ví dụ: Bắt đầu sử dụng -> Thanh toán & Hóa đơn -> Giao nhận & Đổi trả -> Xử lý sự cố).
  - Đặt thanh tìm kiếm (Search Bar) nổi bật và ghim 5-6 câu hỏi phổ biến nhất ngay trang chủ Help Center.

### Bước 3: Biên soạn bài viết hướng dẫn chuẩn (Article Template)
  - Đặt tiêu đề bài viết dưới dạng câu hỏi hoặc hành động cụ thể (ví dụ: 'Làm thế nào để xuất hóa đơn GTGT?').
  - Trình bày câu trả lời theo từng bước đánh số (1, 2, 3), in đậm tên nút bấm, chèn ảnh chụp màn hình có khoanh đỏ hoặc video ngắn <= 60 giây.

### Bước 4: Tích hợp nút đánh giá hữu ích và lối thoát liên hệ nhân viên
  - Đặt nút phản hồi 'Bài viết này có hữu ích không? (Có / Không)' ở cuối mỗi bài để đo chất lượng nội dung.
  - Luôn cung cấp nút 'Liên hệ hỗ trợ' rõ ràng nếu bài viết chưa giải quyết được vấn đề, tránh bẫy khách hàng trong vòng lặp tự động.

### Bước 5: Thiết lập quy trình cập nhật đồng bộ với sản phẩm mới
  - Quy định mỗi khi ra tính năng mới hoặc đổi chính sách, tài liệu FAQ phải được cập nhật trước hoặc chậm nhất trong ngày phát hành.
  - Rà soát các từ khóa khách tìm kiếm nhưng trả về '0 kết quả' hàng tháng để bổ sung bài viết mới.

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc 3 cú nhấp (3-Click Rule): Khách hàng phải tìm thấy câu trả lời mình cần trong tối đa 3 lần nhấp chuột hoặc 1 lần tìm kiếm.
- Tỷ lệ hữu ích mục tiêu (Article Helpfulness): >= 80% lượt đánh giá 'Có'; bài viết nào dưới 60% phải được viết lại ngay.
- Chuẩn độ dài bài FAQ: Trả lời trực diện ngay 2 dòng đầu tiên, toàn bài lý tưởng trong 150-400 từ.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Viết FAQ bằng ngôn ngữ pháp lý khô khan hoặc thuật ngữ kỹ thuật nội bộ mà khách hàng phổ thông không hiểu.
- [!] Không cập nhật khi giao diện phần mềm hoặc chính sách giá thay đổi, dẫn đến ảnh hướng dẫn sai lệch khiến khách làm theo bị lỗi.
- [!] Giấu kín nút liên hệ nhân viên để ép khách dùng FAQ/Chatbot, gây ức chế tột độ khi gặp sự cố khẩn cấp.

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ cấu trúc danh mục Kho tri thức (Knowledge Base Taxonomy).
- [ ] Bộ mẫu chuẩn bài viết FAQ & Hướng dẫn từng bước (Standard Article Template).
- [ ] Danh sách 20-30 bài viết FAQ ưu tiên giải quyết 70-80% câu hỏi lặp lại.
- [ ] Quy trình bảo trì, đo lường Helpfulness Score và đồng bộ dữ liệu cho Chatbot/CSKH.
