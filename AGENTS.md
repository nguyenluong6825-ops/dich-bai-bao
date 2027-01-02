# Bàn giao cho người / AI làm tiếp

## Quy tắc (bắt buộc)
1. Trước khi làm: đọc file này và `git log --oneline -10`.
2. Nhận việc mới: ghi vào "Đang làm" (yêu cầu, các bước) **rồi commit + push trước khi sửa code**.
3. Xong mỗi bước nhỏ: cập nhật file này, commit + push. Không đợi sắp hết token mới ghi.
4. Nếu thấy bất kỳ dấu hiệu sắp hết token / hạn mức / ngữ cảnh: **ngưng làm tiếp**, ghi ngay vào "Đang làm" (đã xong gì, còn gì, bước kế tiếp), commit + push.
5. Việc dở dang thì push lên nhánh riêng, ghi tên nhánh ở đây (trên main). Chỉ gộp vào main khi chủ repo đồng ý.

## Dự án
- App web dịch bài báo khoa học Anh → Việt. Toàn bộ code nằm trong `index.html`, không cần build.
- Chủ dự án dùng tiếng Việt. Yêu cầu: miễn phí, không cần API key, không dùng chatbot/AI tạo sinh.

## Đang làm
- "Nghe bài" đang đọc cả cột lề trước phần chính. Sửa trong `Reader` (`index.html`), nhánh `bo-qua-cot-le`. Bước: sửa → thử bằng PDF có cột lề và PDF 2 cột → hỏi chủ repo rồi mới gộp.

## Đã xong (2027-01-02, đã ở main)
- Nút "Nghe bài": đọc to cả bài bằng Web Speech API (`Reader` trong `index.html`).
- Sách scan: tự nhận dạng chữ chạy nền (`ensureText`, `autoOcr`).
- Ghi chú kiểu Excel (`showNoteEditor`, `showTip`); sửa lỗi khung ghi chú bị đóng ngay khi mở.

## Cần kiểm tra
- Chủ dự án báo không ghi chú được (21:16, 2027-01-02). Lúc đó main chưa có bản sửa. Đã gộp, **chưa được xác nhận là chạy**.
- Mới thử bằng trình duyệt giả lập (giọng đọc, bộ dịch là giả), chưa thử trên máy thật.

## Cách thử
Playwright + Chromium, chặn request để nạp thư viện từ npm (`pdfjs-dist@3.11.174`, `tesseract.js@5.1.1`). Phục vụ trang qua `https://` giả vì `crypto.subtle` cần secure context.
