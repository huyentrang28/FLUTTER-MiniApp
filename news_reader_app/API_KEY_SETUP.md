# Hướng dẫn cấu hình API Key cho News Reader App

## Vấn đề hiện tại
Ứng dụng đang gặp lỗi "ClientException: Failed to fetch" vì API key không hợp lệ hoặc chưa được cấu hình.

## Giải pháp đã áp dụng
✅ **Đã khắc phục**: Ứng dụng hiện tại sẽ hiển thị dữ liệu mẫu khi không có API key hợp lệ
✅ **Đã thêm**: Quyền truy cập internet cho Android và iOS
✅ **Đã cải thiện**: Xử lý lỗi và thông báo người dùng

## Cách lấy API Key từ NewsAPI.org

### Bước 1: Đăng ký tài khoản
1. Truy cập: https://newsapi.org/register
2. Điền thông tin đăng ký
3. Xác nhận email

### Bước 2: Lấy API Key
1. Đăng nhập vào tài khoản
2. Vào phần "API Keys" 
3. Copy API key của bạn

### Bước 3: Cấu hình trong ứng dụng
1. Mở file: `lib/services/news_api_service.dart`
2. Tìm dòng: `static const String apiKey = 'YOUR_API_KEY_HERE';`
3. Thay `YOUR_API_KEY_HERE` bằng API key thực tế của bạn

```dart
static const String apiKey = 'your_actual_api_key_here';
```

## Giới hạn API miễn phí
- **100 requests/day** cho tài khoản miễn phí
- **500 requests/day** cho tài khoản developer ($449/tháng)

## Kiểm tra ứng dụng
Sau khi cấu hình API key:
1. Chạy ứng dụng: `flutter run`
2. Ứng dụng sẽ tự động gọi API thực tế
3. Nếu có lỗi, ứng dụng sẽ fallback về dữ liệu mẫu

## Troubleshooting

### Lỗi "API key không hợp lệ"
- Kiểm tra API key có đúng không
- Đảm bảo đã xác nhận email
- Kiểm tra giới hạn requests

### Lỗi kết nối
- Kiểm tra kết nối internet
- Đảm bảo đã thêm quyền internet trong manifest

### Vẫn hiển thị dữ liệu mẫu
- Kiểm tra console logs để xem lỗi cụ thể
- Đảm bảo API key đã được cập nhật đúng

## Liên hệ hỗ trợ
Nếu vẫn gặp vấn đề, vui lòng kiểm tra:
- Console logs trong terminal
- Network tab trong DevTools
- API key status trên NewsAPI.org
