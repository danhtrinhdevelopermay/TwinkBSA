import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:timezone/timezone.dart' as tz;
import '../models/reminder_model.dart';
import 'overlay_service.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    await AndroidAlarmManager.initialize();
    
    const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _notifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _handleNotificationTap(response);
      },
    );
  }

  static void _handleNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null) {
      // Handle notification tap
      print('Notification tapped with payload: $payload');
    }
  }

  static Future<void> scheduleReminder(ReminderModel reminder) async {
    await cancelReminder(reminder.id);
    
    if (!reminder.isEnabled) return;

    final now = DateTime.now();
    
    if (reminder.days.isEmpty) {
      // One-time reminder
      final scheduledDate = DateTime(
        now.year,
        now.month,
        now.day,
        reminder.time.hour,
        reminder.time.minute,
      );
      
      if (scheduledDate.isBefore(now)) {
        // Schedule for tomorrow if time has passed today
        final tomorrow = scheduledDate.add(const Duration(days: 1));
        await _scheduleNotification(reminder, tomorrow);
      } else {
        await _scheduleNotification(reminder, scheduledDate);
      }
    } else {
      // Recurring reminder
      for (final day in reminder.days) {
        final weekday = day == 6 ? 7 : day + 1; // Convert to DateTime weekday
        final daysUntilTarget = (weekday - now.weekday) % 7;
        
        var targetDate = DateTime(
          now.year,
          now.month,
          now.day + daysUntilTarget,
          reminder.time.hour,
          reminder.time.minute,
        );
        
        if (targetDate.isBefore(now) || (targetDate.day == now.day && daysUntilTarget == 0)) {
          targetDate = targetDate.add(const Duration(days: 7));
        }
        
        await AndroidAlarmManager.periodic(
          const Duration(days: 7),
          reminder.id * 10 + day,
          _alarmCallback,
          startAt: targetDate,
          exact: true,
          wakeup: true,
          params: {
            'id': reminder.id,
            'title': reminder.title,
            'message': reminder.message,
            'useOverlay': reminder.useOverlay,
          },
        );
      }
    }
  }

  static Future<void> _scheduleNotification(ReminderModel reminder, DateTime scheduledDate) async {
    const androidDetails = AndroidNotificationDetails(
      'sleep_reminder_channel',
      'Sleep Reminders',
      channelDescription: 'Notifications for sleep reminders',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
      enableVibration: true,
      playSound: true,
      actions: [
        AndroidNotificationAction(
          'snooze',
          'Snooze',
          icon: DrawableResourceAndroidBitmap('@drawable/ic_snooze'),
        ),
        AndroidNotificationAction(
          'dismiss',
          'Dismiss',
          icon: DrawableResourceAndroidBitmap('@drawable/ic_dismiss'),
        ),
      ],
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      reminder.id,
      reminder.title,
      reminder.message,
      tz.TZDateTime.from(scheduledDate, tz.local),
      notificationDetails,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: reminder.id.toString(),
    );
  }

  @pragma('vm:entry-point')
  static void _alarmCallback(int id, Map<String, dynamic> params) {
    final reminderId = params['id'];
    final title = params['title'];
    final message = params['message'];
    final useOverlay = params['useOverlay'] ?? true;

    // Show notification
    _notifications.show(
      reminderId,
      title,
      message,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'sleep_reminder_channel',
          'Sleep Reminders',
          channelDescription: 'Notifications for sleep reminders',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: true,
          enableVibration: true,
          playSound: true,
        ),
      ),
    );

    // Show overlay if enabled
    if (useOverlay) {
      OverlayService.showReminderOverlay(title, message, reminderId);
    }
  }

  static Future<void> cancelReminder(int id) async {
    await _notifications.cancel(id);
    
    // Cancel all related alarms for recurring reminders
    for (int i = 0; i < 7; i++) {
      await AndroidAlarmManager.cancel(id * 10 + i);
    }
  }

  static Future<void> snoozeReminder(int id, int minutes) async {
    final snoozeTime = DateTime.now().add(Duration(minutes: minutes));
    
    const androidDetails = AndroidNotificationDetails(
      'sleep_reminder_channel',
      'Sleep Reminders',
      channelDescription: 'Snoozed sleep reminders',
      importance: Importance.max,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      id + 1000, // Different ID for snooze
      'Nhắc nhở ngủ (Snooze)',
      'Đã đến giờ ngủ rồi!',
      tz.TZDateTime.from(snoozeTime, tz.local),
      notificationDetails,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}