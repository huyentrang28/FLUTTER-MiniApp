# News Reader App

Ứng dụng đọc tin tức sử dụng Flutter, fetch dữ liệu từ NewsAPI.org.

## Tính năng

- ✅ Hiển thị danh sách tin tức mới nhất (Top Headlines)
- ✅ Tìm kiếm tin tức theo từ khóa
- ✅ Chi tiết bài viết với thông tin đầy đủ
- ✅ Mở bài viết gốc trên browser
- ✅ Xử lý loading state
- ✅ Xử lý error state với thông báo rõ ràng
- ✅ Pull to refresh
- ✅ Material Design 3

## Cài đặt

### 1. Lấy API Key từ NewsAPI.org

1. Truy cập: https://newsapi.org/
2. Đăng ký tài khoản miễn phí
3. Lấy API key của bạn
4. API key miễn phí có giới hạn: 100 requests/day

### 2. Cấu hình API Key

Mở file `lib/services/news_api_service.dart`:

```dart
static const String apiKey = 'YOUR_API_KEY'; // Thay bằng API key thực tế
```

Thay `YOUR_API_KEY` bằng API key bạn đã lấy được.

### 3. Chạy ứng dụng

```bash
flutter pub get
flutter run
```

## Cấu trúc Project

```
lib/
├── main.dart                           # Entry point
├── models/
│   ├── article.dart                   # Model cho Article và Source
│   └── news_response.dart             # Model cho NewsResponse
├── screens/
│   ├── news_list_screen.dart          # Màn hình danh sách tin tức
│   └── news_detail_screen.dart        # Màn hình chi tiết bài viết
└── services/
    └── news_api_service.dart          # Service để fetch API
```

## Công nghệ sử dụng

- **http**: Để fetch dữ liệu từ REST API
- **intl**: Để format ngày tháng
- **url_launcher**: Để mở URL trên browser
- **FutureBuilder**: Để xử lý async data
- Material Design 3

## Cách sử dụng

1. **Xem tin tức**: Mở ứng dụng để xem danh sách tin tức mới nhất
2. **Tìm kiếm**: Nhấn icon search và nhập từ khóa
3. **Xem chi tiết**: Tap vào bài viết để xem chi tiết
4. **Đọc bài viết gốc**: Nhấn nút "Đọc bài viết đầy đủ" để mở trên browser
5. **Refresh**: Kéo xuống để refresh dữ liệu

## Xử lý lỗi

- **Không có kết nối**: Hiển thị thông báo lỗi với nút "Thử lại"
- **API key không hợp lệ**: Hiển thị thông báo hướng dẫn đăng ký API key
- **Không tìm thấy kết quả**: Hiển thị thông báo phù hợp

## Lưu ý

- Cần có kết nối internet để sử dụng
- API key miễn phí có giới hạn 100 requests/ngày
- Để tăng giới hạn, có thể đăng ký gói trả phí tại newsapi.org

## License

MIT License
