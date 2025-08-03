import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';

class PermissionService {
  static Future<void> requestPermissions() async {
    // Request notification permission
    await Permission.notification.request();
    
    // Request system alert window permission (overlay)
    await Permission.systemAlertWindow.request();
    
    // Request schedule exact alarm permission (Android 12+)
    if (await Permission.scheduleExactAlarm.isDenied) {
      await Permission.scheduleExactAlarm.request();
    }
  }

  static Future<bool> hasOverlayPermission() async {
    return await Permission.systemAlertWindow.isGranted;
  }

  static Future<bool> hasNotificationPermission() async {
    return await Permission.notification.isGranted;
  }

  static Future<void> requestOverlayPermission() async {
    if (!await hasOverlayPermission()) {
      await Permission.systemAlertWindow.request();
    }
  }

  static Future<void> openAppSettings() async {
    await openAppSettings();
  }

  static Future<bool> checkAllPermissions() async {
    final overlay = await hasOverlayPermission();
    final notification = await hasNotificationPermission();
    return overlay && notification;
  }

  static void showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cần cấp quyền'),
        content: const Text(
          'Để ứng dụng hoạt động đúng cách, vui lòng cấp quyền:\n\n'
          '• Hiển thị trên các ứng dụng khác\n'
          '• Gửi thông báo\n'
          '• Đặt báo thức chính xác',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Để sau'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text('Mở cài đặt'),
          ),
        ],
      ),
    );
  }
}