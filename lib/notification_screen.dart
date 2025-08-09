import 'package:flutter/material.dart';
import 'package:tutor/model/demo_notification_item.dart';
import 'package:tutor/notification_card_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: const Text('Notification'),
        leading: const Icon(Icons.arrow_back),
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          // প্রতিটি নোটিফিকেশনের জন্য একটি কার্ড তৈরি করা হচ্ছে
          return NotificationCard(item: notification);
        },
        separatorBuilder: (context, index) => Divider(
          height: 1,
          thickness: 1,
          color: Colors.grey.shade200,
          indent: 80, // লেখা বরাবর Divider শুরু করার জন্য
        ),
      ),
    );
  }
}
