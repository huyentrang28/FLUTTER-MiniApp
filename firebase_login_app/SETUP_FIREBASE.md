# Hướng dẫn cấu hình Firebase

## Vấn đề hiện tại
Ứng dụng đang gặp lỗi khi tạo tài khoản vì Firebase chưa được cấu hình đúng cách.

## Các bước để khắc phục:

### 1. Tạo dự án Firebase
1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Nhấn "Tạo dự án" (Create project)
3. Đặt tên dự án (ví dụ: "firebase-login-app")
4. Chọn tài khoản Google của bạn
5. Bật Google Analytics (tùy chọn)
6. Nhấn "Tạo dự án"

### 2. Bật Authentication
1. Trong Firebase Console, chọn dự án vừa tạo
2. Nhấn vào "Authentication" ở menu bên trái
3. Nhấn "Bắt đầu" (Get started)
4. Chọn tab "Sign-in method"
5. Bật "Email/Password" provider
6. Nhấn "Lưu" (Save)

### 3. Thêm ứng dụng Flutter
1. Trong Firebase Console, nhấn biểu tượng web (</>) để thêm ứng dụng web
2. Đặt tên ứng dụng (ví dụ: "firebase-login-app-web")
3. Bỏ tick "Also set up Firebase Hosting" nếu không cần
4. Nhấn "Đăng ký ứng dụng" (Register app)

### 4. Lấy thông tin cấu hình
Sau khi đăng ký ứng dụng, bạn sẽ thấy thông tin cấu hình như:

```javascript
const firebaseConfig = {
  apiKey: "AIzaSyC...",
  authDomain: "your-project-id.firebaseapp.com",
  projectId: "your-project-id",
  storageBucket: "your-project-id.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef..."
};
```

### 5. Cập nhật firebase_options.dart
Mở file `lib/firebase_options.dart` và thay thế các giá trị demo bằng thông tin thực từ Firebase Console:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSyC...', // Thay bằng API key thực
  appId: '1:123456789:web:abcdef...', // Thay bằng App ID thực
  messagingSenderId: '123456789', // Thay bằng Sender ID thực
  projectId: 'your-project-id', // Thay bằng Project ID thực
  authDomain: 'your-project-id.firebaseapp.com', // Thay bằng Auth Domain thực
  storageBucket: 'your-project-id.appspot.com', // Thay bằng Storage Bucket thực
);
```

### 6. Khởi động lại ứng dụng
```bash
flutter run -d chrome
```

## Kiểm tra cấu hình
Sau khi cấu hình xong, thử tạo tài khoản mới:
- Email: test@gmail.com
- Password: 123456

Nếu thành công, bạn sẽ thấy màn hình thông tin người dùng.

## Lưu ý quan trọng
- Đảm bảo Authentication đã được bật trong Firebase Console
- Kiểm tra rằng tất cả thông tin cấu hình đã được cập nhật đúng
- Nếu vẫn gặp lỗi, kiểm tra Console của trình duyệt để xem lỗi chi tiết

