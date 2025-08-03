# Sleep Reminder - Ứng dụng nhắc nhở ngủ

Ứng dụng Android được phát triển bằng Flutter giúp bạn xây dựng thói quen ngủ tốt với khả năng hiển thị nhắc nhở overlay trên các ứng dụng khác.

## Tính năng chính

- **Nhắc nhở ngủ linh hoạt**: Đặt nhiều nhắc nhở với thời gian tùy chỉnh
- **Hiển thị overlay**: Nhắc nhở xuất hiện trên bất kỳ ứng dụng nào đang sử dụng
- **Lặp lại theo tuần**: Chọn các ngày trong tuần để lặp lại nhắc nhở
- **Snooze thông minh**: Hoãn nhắc nhở từ 1-30 phút
- **Thông báo chính xác**: Sử dụng alarm manager để đảm bảo chính xác
- **Giao diện tiếng Việt**: Thiết kế thân thiện với người dùng Việt Nam

## Quyền cần thiết

- **Hiển thị trên các ứng dụng khác**: Để hiển thị overlay nhắc nhở
- **Thông báo**: Gửi thông báo nhắc nhở
- **Đặt báo thức chính xác**: Alarm chính xác cho Android 12+
- **Khởi động cùng hệ thống**: Duy trì nhắc nhở sau khi khởi động lại

## Cấu trúc dự án

```
lib/
├── main.dart                 # Entry point của ứng dụng
├── models/
│   └── reminder_model.dart   # Model dữ liệu nhắc nhở
├── services/
│   ├── notification_service.dart  # Xử lý thông báo và alarm
│   ├── overlay_service.dart       # Xử lý hiển thị overlay
│   └── permission_service.dart    # Quản lý quyền
├── screens/
│   ├── home_screen.dart          # Màn hình chính
│   └── add_reminder_screen.dart  # Màn hình thêm/sửa nhắc nhở
└── widgets/
    ├── reminder_card.dart        # Widget hiển thị nhắc nhở
    └── overlay_widget.dart       # Widget overlay
```

## Build APK

Dự án đã được cấu hình với GitHub Actions để tự động build APK:

1. Push code lên branch `main`
2. GitHub Actions sẽ tự động build và tạo release
3. APK sẽ có sẵn trong phần Releases

## Development

### Yêu cầu

- Flutter 3.22.0+
- Android SDK 21+ (Android 5.0+)
- Java 17

### Chạy ứng dụng

```bash
flutter pub get
flutter run
```

### Build APK thủ công

```bash
flutter build apk --release
```

## Đóng góp

Mọi đóng góp để cải thiện ứng dụng đều được chào đón!