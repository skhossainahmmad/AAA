import 'package:flutter/material.dart';

class NotificationItem {
  final String title;
  final String description;
  final DateTime timestamp;
  final IconData icon;
  final Color iconBackgroundColor;
  final bool isNew;
  final bool isUnread; // লাল ডট দেখানোর জন্য

  NotificationItem({
    required this.title,
    required this.description,
    required this.timestamp,
    required this.icon,
    required this.iconBackgroundColor,
    this.isNew = false,
    this.isUnread = false, // ডিফল্টভাবে false
  });
}
