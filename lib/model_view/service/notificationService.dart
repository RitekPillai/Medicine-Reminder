import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static Future<void> init() async {
    await AwesomeNotifications().initialize(null, [
      NotificationChannel(
        channelGroupKey: 'medicine_group',
        channelKey: 'medicine_channel',
        channelName: 'Medicine Reminders',
        channelDescription: 'Notification channel for medicine alerts',
        defaultColor: const Color(0xFF9D50BB),
        ledColor: Colors.white,
        importance: NotificationImportance.Max,
        criticalAlerts: true,
      ),
    ]);

    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  }

  static Future<void> setNotification(int id, String name, String time) async {
    final parts = time.split(':');
    int hour = int.parse(parts[0]);
    int minute = int.parse(parts[1]);

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: 'medicine_channel',
        title: '💊 Medicine Time!',
        body: 'Time to take your $name',

        notificationLayout: NotificationLayout.Default,
        category: NotificationCategory.Alarm,
      ),
      schedule: NotificationCalendar(
        hour: hour,
        minute: minute,
        preciseAlarm: true,
        allowWhileIdle: true,
      ),
    );
    debugPrint("Notification set for $name at $hour:$minute");
  }

  static Future<void> cancelNotification(int id) async {
    await AwesomeNotifications().cancel(id);
    debugPrint("Scheduled alarm for ID $id has been removed.");
  }
}
