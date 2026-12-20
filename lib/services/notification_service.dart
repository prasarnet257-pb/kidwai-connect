import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService extends ChangeNotifier {
  String? _fcmToken;

  String? get fcmToken => _fcmToken;

  Future<void> initialize() async {
    try {
      final FirebaseMessaging fcm = FirebaseMessaging.instance;
      NotificationSettings settings = await fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        _fcmToken = await fcm.getToken();
        debugPrint('FCM Token: $_fcmToken');
      }

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('Got a message whilst in the foreground!');
        debugPrint('Message data: ${message.data}');
        if (message.notification != null) {
          debugPrint('Message notification: ${message.notification?.title}');
        }
      });
    } catch (e) {
      debugPrint('Notification setup notice: $e');
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      final FirebaseMessaging fcm = FirebaseMessaging.instance;
      await fcm.subscribeToTopic(topic);
    } catch (_) {}
  }
}
