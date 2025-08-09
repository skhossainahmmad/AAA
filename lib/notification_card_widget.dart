import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tutor/model/notification_item.dart';

class NotificationCard extends StatelessWidget {
  final NotificationItem item;

  const NotificationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // বাম দিকের আইকন
          CircleAvatar(
            radius: 24,
            backgroundColor: item.iconBackgroundColor,
            child: Icon(item.icon, color: Colors.black87, size: 22),
          ),
          const SizedBox(width: 16.0),
          // ডান দিকের টেক্সট কন্টেন্ট
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // টাইটেল এবং "New" ট্যাগ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    if (item.isNew)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade300,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'New',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                // তারিখ এবং সময়
                Text(
                  DateFormat('d MMM, yyyy | hh:mm a').format(item.timestamp),
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 8),
                // বর্ণনা এবং লাল ডট
                buildDescriptionWithUnreadDot(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // বর্ণনা এবং লাল ডট দেখানোর জন্য এই ফাংশনটি তৈরি করা হয়েছে
  Widget buildDescriptionWithUnreadDot() {
    // যদি isUnread=true হয় এবং লেখার মাঝে ডট বসাতে হয়
    if (item.isUnread && item.description.contains('added')) {
      final parts = item.description.split('added');
      return RichText(
        text: TextSpan(
          style: TextStyle(
            color: Colors.grey.shade800,
            fontSize: 14,
            fontFamily: 'Roboto',
          ),
          children: [
            TextSpan(text: '${parts[0]}added'), // ডটের আগের অংশ
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            TextSpan(text: parts[1]), // ডটের পরের অংশ
          ],
        ),
      );
    }

    // স্বাভাবিক বর্ণনা
    return Text(
      item.description,
      style: TextStyle(color: Colors.grey.shade800, fontSize: 14),
    );
  }
}
