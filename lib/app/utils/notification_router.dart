import 'package:flutter/foundation.dart';

//TODO
enum NotificationType { test, category, unknown }

abstract class NotificationAction {
  void execute(Map<String, dynamic> data);
}

class TestNotificationAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data) {
    //TODO
  }
}

class CategoryNotificationAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data) {
    //TODO
  }
}

class UnknownNotificationAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data) {
    if (kDebugMode) {
      print("Unknown notification type. Data: $data");
    }
  }
}

class NotificationRouter {
  NotificationType _getNotificationType(Map<String, dynamic> data) {
    switch (data['type']) {
      case 'test':
        return NotificationType.test;
      case 'category':
        return NotificationType.category;
      default:
        return NotificationType.unknown;
    }
  }

  NotificationAction _getAction(NotificationType type) {
    switch (type) {
      case NotificationType.test:
        return TestNotificationAction();
      case NotificationType.category:
        return CategoryNotificationAction();
      default:
        return UnknownNotificationAction();
    }
  }

  void route(Map<String, dynamic> data) {
    final type = _getNotificationType(data);
    final action = _getAction(type);
    action.execute(data);
  }
}
