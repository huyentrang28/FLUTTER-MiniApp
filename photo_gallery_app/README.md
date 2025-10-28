# Photo Gallery App

Ứng dụng thư viện ảnh đơn giản được xây dựng bằng Flutter.

## Tính năng

- 📸 **Chụp ảnh từ camera**: Chụp ảnh mới bằng camera của thiết bị
- 🖼️ **Chọn ảnh từ thư viện**: Chọn ảnh có sẵn từ thư viện ảnh
- 💾 **Lưu trữ local**: Lưu ảnh vào bộ nhớ thiết bị
- 🗑️ **Xóa ảnh**: Long press để xóa ảnh
- 🌐 **Đa nền tảng**: Hỗ trợ Android, iOS, Web, Windows, macOS, Linux
- 🎨 **Material Design 3**: Giao diện hiện đại và đẹp mắt

## Cài đặt

### Yêu cầu hệ thống
- Flutter SDK 3.9.2+
- Dart SDK
- Android Studio / VS Code
- Android SDK (cho Android)
- Xcode (cho iOS)

### Cài đặt dependencies
```bash
flutter pub get
```

### Chạy ứng dụng
```bash
# Chạy trên thiết bị được kết nối
flutter run

# Chạy trên web
flutter run -d chrome

# Chạy trên Windows
flutter run -d windows

# Build APK cho Android
flutter build apk

# Build cho iOS
flutter build ios
```

## Permissions

### Android
Ứng dụng yêu cầu các permissions sau:
- `CAMERA`: Để chụp ảnh
- `READ_EXTERNAL_STORAGE`: Để đọc ảnh từ thư viện
- `WRITE_EXTERNAL_STORAGE`: Để lưu ảnh
- `READ_MEDIA_IMAGES`: Cho Android 13+ (API 33+)

### iOS
Ứng dụng yêu cầu các permissions sau:
- `NSCameraUsageDescription`: Để chụp ảnh
- `NSPhotoLibraryUsageDescription`: Để truy cập thư viện ảnh

## Cách sử dụng

1. **Thêm ảnh mới**:
   - Nhấn nút "+" ở góc dưới bên phải
   - Chọn "Take Photo" để chụp ảnh mới
   - Hoặc chọn "Choose from Gallery" để chọn ảnh có sẵn

2. **Xem ảnh**:
   - Ảnh được hiển thị dưới dạng grid
   - Tap vào ảnh để xem chi tiết

3. **Xóa ảnh**:
   - Long press (giữ lâu) vào ảnh muốn xóa
   - Xác nhận xóa trong dialog

## Cấu trúc project

```
lib/
├── main.dart          # File chính chứa toàn bộ logic ứng dụng
test/
├── widget_test.dart   # Test file
android/               # Cấu hình Android
ios/                   # Cấu hình iOS
web/                   # Cấu hình Web
windows/               # Cấu hình Windows
macos/                 # Cấu hình macOS
linux/                 # Cấu hình Linux
```

## Dependencies

- `image_picker: ^1.0.4` - Chụp ảnh và chọn ảnh từ thư viện
- `permission_handler: ^12.0.1` - Quản lý permissions
- `path_provider: ^2.1.1` - Truy cập thư mục hệ thống
- `path: ^1.8.3` - Xử lý đường dẫn file

## Troubleshooting

### Lỗi "Camera permission denied"
- Kiểm tra permissions trong Settings của thiết bị
- Đảm bảo AndroidManifest.xml có đầy đủ permissions
- Đảm bảo Info.plist có đầy đủ usage descriptions

### Lỗi "Storage permission denied"
- Kiểm tra permissions trong Settings
- Đối với Android 13+, sử dụng READ_MEDIA_IMAGES thay vì storage permission

### Lỗi trên Web
- Camera không khả dụng trên web, sử dụng "Choose from Gallery" thay thế
- Ảnh được lưu trong memory thay vì file system

## Phát triển

### Thêm tính năng mới
1. Fork repository
2. Tạo feature branch
3. Commit changes
4. Push to branch
5. Tạo Pull Request

### Testing
```bash
# Chạy tests
flutter test

# Chạy integration tests
flutter drive --target=test_driver/app.dart
```

## License

MIT License - Xem file LICENSE để biết thêm chi tiết.