# Chat UI Clone

Ứng dụng Chat UI Clone được thiết kế để mô phỏng giao diện chat của Messenger và WhatsApp với các tính năng phức tạp về layout và scrolling.

## Tính năng chính

### 🎨 Giao diện người dùng
- **Danh sách cuộc trò chuyện**: Hiển thị danh sách các cuộc trò chuyện với thông tin người dùng, tin nhắn cuối và thời gian
- **Màn hình chat**: Giao diện chat với bubble tin nhắn động
- **Thanh trạng thái**: Hiển thị số lượng tin nhắn, tin nhắn chưa đọc và người đang hoạt động
- **AppBar tùy chỉnh**: Với avatar, tên người dùng và các nút chức năng

### 💬 Tính năng chat
- **Bubble tin nhắn động**: Tin nhắn được hiển thị dưới dạng bubble với màu sắc khác nhau cho người gửi và người nhận
- **Avatar người dùng**: Hiển thị avatar hoặc chữ cái đầu của tên
- **Thời gian tin nhắn**: Format thời gian thông minh (hôm nay, hôm qua, ngày/tháng)
- **Tin nhắn tự động**: Simulate tin nhắn phản hồi tự động sau 2 giây
- **Scroll tự động**: Tự động scroll xuống tin nhắn mới nhất

### 🎯 Công nghệ sử dụng
- **ListView**: Để hiển thị danh sách cuộc trò chuyện và tin nhắn
- **Row & Column**: Layout phức tạp cho bubble tin nhắn và giao diện
- **Container**: Tạo bubble tin nhắn với border radius và shadow
- **ScrollController**: Điều khiển scroll behavior
- **StatefulWidget**: Quản lý state của ứng dụng

## Cấu trúc dự án

```
lib/
├── main.dart                 # Entry point của ứng dụng
├── models/
│   └── message.dart         # Model cho tin nhắn
├── screens/
│   ├── chat_list_screen.dart # Màn hình danh sách chat
│   └── chat_screen.dart     # Màn hình chat chính
└── widgets/
    └── message_bubble.dart  # Widget bubble tin nhắn
```

## Cách chạy ứng dụng

1. **Cài đặt dependencies**:
   ```bash
   flutter pub get
   ```

2. **Chạy ứng dụng**:
   ```bash
   flutter run
   ```

3. **Chạy trên web**:
   ```bash
   flutter run -d chrome
   ```

## Tính năng đã implement

### ✅ Hoàn thành
- [x] Tạo project Flutter mới
- [x] Cấu hình dependencies
- [x] Tạo model Message với JSON serialization
- [x] Tạo widget MessageBubble với styling động
- [x] Tạo màn hình ChatScreen với ListView
- [x] Thêm ô nhập tin nhắn và nút gửi
- [x] Styling giao diện giống Messenger/WhatsApp
- [x] Màn hình danh sách cuộc trò chuyện
- [x] Thanh trạng thái với thống kê
- [x] Navigation giữa các màn hình

### 🎨 UI Components
- **MessageBubble**: Bubble tin nhắn với avatar, thời gian và styling động
- **ChatListScreen**: Danh sách cuộc trò chuyện với search và status bar
- **ChatScreen**: Màn hình chat với input field và auto-reply
- **Custom AppBar**: Với avatar, tên và các action buttons

### 📱 Responsive Design
- Bubble tin nhắn tự động điều chỉnh kích thước
- Layout responsive cho các kích thước màn hình khác nhau
- Scroll behavior mượt mà với animation

## Mở rộng trong tương lai

- [ ] Tích hợp Firebase cho real-time messaging
- [ ] Thêm tính năng gửi hình ảnh và file
- [ ] Voice messages
- [ ] Group chat
- [ ] Push notifications
- [ ] Dark mode
- [ ] Emoji picker
- [ ] Message reactions

## Screenshots

Ứng dụng bao gồm:
1. **Màn hình chính**: Danh sách cuộc trò chuyện với status bar
2. **Màn hình chat**: Giao diện chat với bubble tin nhắn động
3. **Responsive design**: Tối ưu cho mobile và web

## Yêu cầu hệ thống

- Flutter SDK 3.9.2+
- Dart 3.0+
- Android Studio / VS Code
- Chrome (cho web development)

## Tác giả

Dự án được phát triển như một bài tập học Flutter với focus vào:
- Complex layouts với Row, Column, Container
- Dynamic UI components
- ListView và scrolling behavior
- State management
- Custom styling và theming