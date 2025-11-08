import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _local = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _local.initialize(const InitializationSettings(android: android, iOS: ios));
  }

  static Future<void> showNotification(int id, String title, String body) async {
    const androidDetails = AndroidNotificationDetails('default', 'Default', channelDescription: 'General', importance: Importance.max, priority: Priority.high);
    const iosDetails = DarwinNotificationDetails();
    await _local.show(id, title, body, const NotificationDetails(android: androidDetails, iOS: iosDetails));
  }
}
