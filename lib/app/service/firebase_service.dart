import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'local_notification_service.dart';
import '../utils/notification_router.dart';

class FirebaseService {
  static late FirebaseMessaging _messaging;
  static String? _fcmToken;
  static late LocalNotificationService _notificationService;
  static late NotificationRouter _notificationRouter;

  static Future<void> init() async {
    try {
      await Firebase.initializeApp();
      _messaging = FirebaseMessaging.instance;

      _notificationRouter = NotificationRouter();
      _notificationService = LocalNotificationService(
        onNotificationResponse: _processNotification,
      );

      await _notificationService.initialize();
      await _requestNotificationPermission();
      await _getDeviceToken();
      _setupNotificationHandlers();
    } catch (e) {
      if (kDebugMode) {
        print("Firebase initialization failed: $e");
      }
    }
  }

  static Future<void> _requestNotificationPermission() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static Future<void> _getDeviceToken() async {
    _fcmToken = await _messaging.getToken();
    if (_fcmToken != null) {
      if (kDebugMode) {
        print("FCM Token: $_fcmToken");
      }
    }
  }

  static void _setupNotificationHandlers() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      String title = message.notification?.title ?? "Notification";
      String body = message.notification?.body ?? "";
      String payload = message.data.isNotEmpty ? jsonEncode(message.data) : '';
      _notificationService.showNotification(
          title: title, body: body, payload: payload);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _processNotification(message.data);
    });

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        _processNotification(message.data);
      }
    });
  }

  static void _processNotification(Map<String, dynamic> data) {
    _notificationRouter.route(data);
  }

  static String? get fcmToken => _fcmToken;
}