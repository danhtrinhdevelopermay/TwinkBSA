# Hướng dẫn Build Sleep Reminder App

## Tự động build với GitHub Actions

Dự án đã được cấu hình sẵn GitHub Actions workflow để tự động build APK:

1. **Push code lên GitHub**: 
   ```bash
   git add .
   git commit -m "Initial Sleep Reminder App"
   git push origin main
   ```

2. **GitHub Actions sẽ tự động**:
   - Setup Flutter 3.22.0
   - Setup Android SDK
   - Build APK release
   - Tạo GitHub release với APK

3. **Tải APK**: Vào phần Releases để tải file APK

## Build thủ công (nếu có Flutter)

### Yêu cầu hệ thống
- Flutter 3.22.0+
- Android SDK (API 21+)
- Java 17

### Các bước build

1. **Cài dependencies**:
   ```bash
   flutter pub get
   ```

2. **Kiểm tra setup**:
   ```bash
   flutter doctor
   ```

3. **Build APK**:
   ```bash
   flutter build apk --release
   ```

4. **APK sẽ có tại**: `build/app/outputs/flutter-apk/app-release.apk`

## Tính năng ứng dụng

✅ **Hoàn thành**:
- Nhắc nhở ngủ với thời gian tùy chỉnh
- Hiển thị overlay trên tất cả ứng dụng
- Lặp lại theo ngày trong tuần
- Snooze 1-30 phút
- Thông báo chính xác với alarm manager
- Giao diện tiếng Việt
- Quản lý quyền tự động
- Material 3 design

## Quyền cần thiết

App sẽ tự động yêu cầu các quyền sau:
- **Hiển thị trên ứng dụng khác**: Cho overlay
- **Thông báo**: Gửi nhắc nhở
- **Báo thức chính xác**: Android 12+
- **Khởi động cùng hệ thống**: Duy trì nhắc nhở

## Cấu trúc project

```
sleep_reminder/
├── lib/                 # Flutter source code
│   ├── main.dart       # Entry point
│   ├── models/         # Data models
│   ├── services/       # Core services
│   ├── screens/        # UI screens
│   └── widgets/        # Custom widgets
├── android/            # Android configuration
├── .github/workflows/  # GitHub Actions
└── pubspec.yaml       # Dependencies
```