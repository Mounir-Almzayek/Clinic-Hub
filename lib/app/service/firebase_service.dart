import 'dart:async';
import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'local_notification_service.dart';
import '../utils/notification_router.dart';

class FirebaseService {
  static late FirebaseMessaging _messaging;
  static String? _fcmToken;
  static late NotificationRouter _notificationRouter;

  static final Map<int, Timer> _repeatingTimers = {};
  static int _notificationIdCounter = 0;

  static Future<void> init(BuildContext context) async {
    try {
      await Firebase.initializeApp();
      _messaging = FirebaseMessaging.instance;

      _notificationRouter = NotificationRouter();
      await LocalNotificationService.initialize(context);
      await _requestNotificationPermission();
      await _getDeviceToken();
      _setupNotificationHandlers(context);
    } catch (e) {
      if (kDebugMode) {
        print("Firebase initialization failed: $e");
      }
    }
  }

  static Future<void> _requestNotificationPermission() async {
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (kDebugMode) {
      print('User granted permission: ${settings.authorizationStatus}');
    }

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      if (kDebugMode) {
        print('User granted push notification permission');
      }
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      if (kDebugMode) {
        print('User granted provisional permission');
      }
    } else {
      if (kDebugMode) {
        print('User declined or has not accepted permission');
      }
    }
  }

  static Future<void> _getDeviceToken() async {
    _fcmToken = await _messaging.getToken();
    if (_fcmToken != null) {
      if (kDebugMode) {
        print("FCM Token: $_fcmToken");
      }
    }
  }

  static void _setupNotificationHandlers(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (kDebugMode) {
        print('Got a message whilst in the foreground!');
        print('Message data: ${message.data}');
        print('Message notification: ${message.notification?.title}');
      }

      final title = message.notification?.title ?? "Notification";
      final body = message.notification?.body ?? "";
      final data = message.data;
      final payload = jsonEncode(data);

      _showRepeatingNotification(title: title, body: body, payload: payload);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (kDebugMode) {
        print('Message clicked!');
        print('Message data: ${message.data}');
      }
      _onNotificationTapped(message.data, context);
    });

    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        if (kDebugMode) {
          print('App opened from terminated state by notification');
          print('Message data: ${message.data}');
        }
        _onNotificationTapped(message.data, context);
      }
    });
  }

  static void _showRepeatingNotification({
    required String title,
    required String body,
    required String payload,
  }) {
    final int id = ++_notificationIdCounter;

    if (kDebugMode) {
      print('Showing notification:');
      print('Title: $title');
      print('Body: $body');
      print('Payload: $payload');
      print('ID: $id');
    }

    LocalNotificationService.showNotification(
      title: title,
      body: body,
      payload: payload,
      id: id,
    );

    Timer timer = Timer.periodic(const Duration(minutes: 5), (_) {
      if (kDebugMode) {
        print('Repeating notification:');
        print('Title: $title');
        print('Body: $body');
        print('Payload: $payload');
        print('ID: $id');
      }

      LocalNotificationService.showNotification(
        title: title,
        body: body,
        payload: payload,
        id: id,
      );
    });

    _repeatingTimers[id] = timer;
  }

  static void _onNotificationTapped(
      Map<String, dynamic> data, BuildContext context) {
    if (data.containsKey('id')) {
      final int id = int.tryParse(data['id'].toString()) ?? -1;
      if (id != -1 && _repeatingTimers.containsKey(id)) {
        _repeatingTimers[id]?.cancel();
        _repeatingTimers.remove(id);
      }
    }

    _notificationRouter.route(data.toString(), context);
  }

  static String? get fcmToken => _fcmToken;
}