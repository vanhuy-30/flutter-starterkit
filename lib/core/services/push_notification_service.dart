import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class PushNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    final NotificationSettings settings = await _messaging.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const settings = InitializationSettings(
        android: android,
        iOS: DarwinInitializationSettings(),
      );
      await _localNotificationsPlugin.initialize(settings: settings);

      FirebaseMessaging.onMessage.listen(_showNotification);
    }
  }

  Future<void> _showNotification(RemoteMessage message) async {
    const android = AndroidNotificationDetails(
      'default_channel',
      'Default',
      importance: Importance.max,
      priority: Priority.high,
    );
    const platform = NotificationDetails(android: android);

    await _localNotificationsPlugin.show(
      id: 0,
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      notificationDetails: platform,
    );
  }
}
