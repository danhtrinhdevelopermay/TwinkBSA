# Sleep Reminder App Documentation

## Overview

Ứng dụng Android nhắc nhở ngủ được phát triển bằng Flutter với khả năng hiển thị overlay trên các ứng dụng khác. Ứng dụng giúp người dùng xây dựng thói quen ngủ tốt thông qua hệ thống nhắc nhở linh hoạt và thông minh.

## User Preferences

Preferred communication style: Simple, everyday language.
Language: Vietnamese (Tiếng Việt)

## System Architecture

### Mobile Application Architecture
- **Framework**: Flutter 3.22.0+
- **Language**: Dart
- **Platform**: Android (API level 21+)
- **Architecture Pattern**: Service-oriented với separation of concerns

### Core Services
- **NotificationService**: Quản lý thông báo và alarm scheduling
- **OverlayService**: Xử lý hiển thị overlay trên các ứng dụng khác
- **PermissionService**: Quản lý các quyền hệ thống cần thiết

### Data Storage
- **Local Storage**: SharedPreferences để lưu trữ dữ liệu nhắc nhở
- **Data Model**: ReminderModel với JSON serialization
- **Persistence**: Automatic save/load của danh sách nhắc nhở

### Key Features
- Multiple sleep reminders với custom time
- Overlay notifications hiển thị trên mọi ứng dụng
- Weekly recurring schedules
- Snooze functionality (1-30 minutes)
- Vietnamese UI/UX
- Android system permissions handling

## External Dependencies

### Flutter Packages
- `flutter_local_notifications`: Hệ thống thông báo
- `android_alarm_manager_plus`: Alarm scheduling chính xác
- `flutter_overlay_window`: Hiển thị overlay
- `permission_handler`: Quản lý quyền hệ thống
- `shared_preferences`: Local data storage

### Development Dependencies
- GitHub Actions workflow cho automated APK building
- Gradle build system với Android SDK 33
- Java 17 compatibility

### Permissions Required
- SYSTEM_ALERT_WINDOW: Hiển thị overlay
- POST_NOTIFICATIONS: Gửi thông báo
- SCHEDULE_EXACT_ALARM: Alarm chính xác Android 12+
- WAKE_LOCK: Đánh thức thiết bị
- RECEIVE_BOOT_COMPLETED: Khởi động cùng hệ thống

## Recent Changes (Date: August 3, 2025)
- ✓ Tạo complete Flutter project structure
- ✓ Implement overlay service với flutter_overlay_window
- ✓ Setup notification system với exact alarms
- ✓ Create Vietnamese UI với Material 3 design
- ✓ Configure GitHub Actions cho automated APK building
- ✓ Setup Android permissions và manifest configuration
- ✓ Implement data persistence với SharedPreferences