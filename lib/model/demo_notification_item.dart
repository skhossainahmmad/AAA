import 'package:flutter/material.dart';
import 'package:tutor/model/notification_item.dart';

final List<NotificationItem> notifications = [
  NotificationItem(
    title: 'Booking Successful!',
    description:
        'Congratulations! You have successfully booked Robert Smith. Enjoy your learning!',
    timestamp: DateTime(2023, 8, 25, 20, 40),
    icon: Icons.calendar_today,
    iconBackgroundColor: Colors.teal.shade50,
    isNew: true,
  ),
  NotificationItem(
    title: 'Booking Successful!',
    description:
        'Congratulations! You have successfully booked Jenny Wilson. Enjoy your learning!',
    timestamp: DateTime(2023, 8, 24, 15, 15),
    icon: Icons.calendar_today,
    iconBackgroundColor: Colors.teal.shade50,
    isNew: true,
  ),
  NotificationItem(
    title: 'Payment Method Added!',
    description:
        'Your payment method has been successfully added to your account.',
    timestamp: DateTime(2023, 8, 24, 10, 20),
    icon: Icons.account_balance_wallet_outlined,
    iconBackgroundColor: Colors.blue.shade50,
    isUnread: true, // এই নোটিফিকেশনে লাল ডট দেখানো হবে
  ),
  NotificationItem(
    title: 'Password Reset!',
    description:
        'Your password has been successfully reset. Your account is secure now.',
    timestamp: DateTime(2023, 8, 24, 10, 20),
    icon: Icons.vpn_key_outlined,
    iconBackgroundColor: Colors.purple.shade50,
  ),
  NotificationItem(
    title: 'Account Setup Done!',
    description:
        'Your account creation is successful. You can now experience a good learning platform.',
    timestamp: DateTime(2023, 8, 24, 10, 20),
    icon: Icons.person_outline,
    iconBackgroundColor: Colors.orange.shade50,
  ),
];
