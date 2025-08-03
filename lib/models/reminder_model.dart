import 'package:flutter/material.dart';

class ReminderModel {
  final int id;
  final String title;
  final String message;
  final TimeOfDay time;
  final List<int> days; // 0-6 (Monday-Sunday)
  final bool isEnabled;
  final bool useOverlay;
  final int snoozeMinutes;

  ReminderModel({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.days,
    this.isEnabled = true,
    this.useOverlay = true,
    this.snoozeMinutes = 5,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'hour': time.hour,
      'minute': time.minute,
      'days': days,
      'isEnabled': isEnabled,
      'useOverlay': useOverlay,
      'snoozeMinutes': snoozeMinutes,
    };
  }

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'],
      title: json['title'],
      message: json['message'],
      time: TimeOfDay(hour: json['hour'], minute: json['minute']),
      days: List<int>.from(json['days']),
      isEnabled: json['isEnabled'] ?? true,
      useOverlay: json['useOverlay'] ?? true,
      snoozeMinutes: json['snoozeMinutes'] ?? 5,
    );
  }

  ReminderModel copyWith({
    int? id,
    String? title,
    String? message,
    TimeOfDay? time,
    List<int>? days,
    bool? isEnabled,
    bool? useOverlay,
    int? snoozeMinutes,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      days: days ?? this.days,
      isEnabled: isEnabled ?? this.isEnabled,
      useOverlay: useOverlay ?? this.useOverlay,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    );
  }

  String get formattedTime {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String get daysText {
    if (days.length == 7) return 'Hàng ngày';
    if (days.isEmpty) return 'Không lặp lại';
    
    const dayNames = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    return days.map((day) => dayNames[day]).join(', ');
  }
}