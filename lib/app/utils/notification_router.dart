import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'dart:convert';

enum NotificationType {
  appointmentReminder,
  medicationReminder,
  appointmentCancelled,
}

abstract class NotificationAction {
  void execute(Map<String, dynamic> data, BuildContext context);
}

class AppointmentReminderAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data, BuildContext context) {
    if (data.containsKey('appointmentId')) {
      context.push('/appointment/${data['appointmentId']}');
    }
  }
}

class MedicationReminderAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data, BuildContext context) {
    if (data.containsKey('medicationId')) {
      context.push('/medication/${data['medicationId']}');
    }
  }
}

class AppointmentCancelledAction implements NotificationAction {
  @override
  void execute(Map<String, dynamic> data, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(data['reason'] ?? 'تم إلغاء الموعد'),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

class NotificationRouter {
  NotificationType _getNotificationType(String type) {
    switch (type) {
      case 'appointment_reminder':
        return NotificationType.appointmentReminder;
      case 'medication_reminder':
        return NotificationType.medicationReminder;
      case 'appointment_cancelled':
        return NotificationType.appointmentCancelled;
      default:
        return NotificationType.appointmentReminder;
    }
  }

  NotificationAction _getAction(NotificationType type) {
    switch (type) {
      case NotificationType.appointmentReminder:
        return AppointmentReminderAction();
      case NotificationType.medicationReminder:
        return MedicationReminderAction();
      case NotificationType.appointmentCancelled:
        return AppointmentCancelledAction();
    }
  }

  void route(String payload, BuildContext context) {
    try {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      final type = _getNotificationType(data['type'] as String);
      final action = _getAction(type);
      action.execute(data, context);
    } catch (e) {
      debugPrint('Error routing notification: $e');
    }
  }
}
