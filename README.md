# Máng Cáp Lab

Đây là ứng dụng web tĩnh dạng PWA, có thể cài lên Màn hình chính iPhone.

## Mở trên máy tính

Mở `index.html` bằng trình duyệt. Nếu trình duyệt mở trực tiếp bằng `file://`, các phép tính vẫn chạy; cài đặt PWA và lưu ngoại tuyến cần chạy trên HTTPS hoặc localhost.

## Cài trên iPhone

1. Đưa toàn bộ thư mục lên một máy chủ HTTPS; giữ nguyên `index.html`, `manifest.webmanifest`, `service-worker.js` và các tệp icon cùng thư mục.
2. Mở địa chỉ HTTPS bằng Safari trên iPhone.
3. Chọn **Chia sẻ → Thêm vào Màn hình chính**.

Giao diện co giãn theo chiều rộng màn hình, có chừa vùng an toàn cho tai thỏ/Dynamic Island và hỗ trợ mở độc lập, lưu bộ khung để dùng lại khi mất mạng.

## Bản iOS native

Thư mục này chưa phải dự án Xcode và không tạo tệp `.ipa`. Muốn phát hành App Store hoặc cài tệp native cần đóng gói bằng Xcode trên macOS, cùng bước ký ứng dụng của Apple.
