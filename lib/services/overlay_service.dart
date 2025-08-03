import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import '../widgets/overlay_widget.dart';

class OverlayService {
  static bool _isOverlayActive = false;

  static Future<void> showReminderOverlay(String title, String message, int id) async {
    if (_isOverlayActive) return;
    
    try {
      _isOverlayActive = true;
      
      await FlutterOverlayWindow.showOverlay(
        enableDrag: true,
        overlayTitle: "Sleep Reminder",
        overlayContent: 'Reminder: $title - $message',
        flag: OverlayFlag.defaultFlag,
        visibility: NotificationVisibility.visibilityPublic,
        positionGravity: PositionGravity.center,
        width: 350,
        height: 200,
      );
    } catch (e) {
      print('Error showing overlay: $e');
      _isOverlayActive = false;
    }
  }

  static Future<void> closeOverlay() async {
    try {
      await FlutterOverlayWindow.closeOverlay();
      _isOverlayActive = false;
    } catch (e) {
      print('Error closing overlay: $e');
    }
  }

  static bool get isOverlayActive => _isOverlayActive;

  static Future<bool> isOverlayPermissionGranted() async {
    try {
      return await FlutterOverlayWindow.isPermissionGranted();
    } catch (e) {
      return false;
    }
  }

  static Future<bool> requestOverlayPermission() async {
    try {
      return await FlutterOverlayWindow.requestPermission();
    } catch (e) {
      return false;
    }
  }
}