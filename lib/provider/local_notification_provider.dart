import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:restaurant_app/data/local/local_notification_service.dart';

import '../utils/notification_state.dart';

class LocalNotificationProvider extends ChangeNotifier {
  final LocalNotificationService localNotificationService;

  LocalNotificationProvider(this.localNotificationService);

  int _notificationId = 0;
  bool? _permission = false;

  bool? get permission => _permission;

  NotificationState _notificationState = NotificationState.enable;

  NotificationState get notificationState => _notificationState;

  set notificationState(NotificationState value) {
    _notificationState = value;
    notifyListeners();
  }

  List<PendingNotificationRequest> pendingNotificationRequests = [];

  static const int lunchReminderId = 1100;

  Future<void> requestPermissions() async {
    _permission = await localNotificationService.requestPermissions();
    notifyListeners();
  }

  Future<void> showNotification() async {
    _notificationId++;
    localNotificationService.showNotification(
      id: _notificationId,
      title: "New Notification",
      body: "This is a new notification with id $_notificationId",
      payload: "This is a payload from notification with id $_notificationId",
    );
  }

  Future<void> scheduleDailyNotification() async {
    localNotificationService.scheduleDailyNotification(
      id: lunchReminderId,
      title: "Daily scheduled notification title",
      body: "This is a body of daily scheduled notification",
    );
  }

  Future<void> checkPendingNotificationRequests(BuildContext context) async {
    pendingNotificationRequests =
    await localNotificationService.pendingNotificationRequests();
    notifyListeners();
  }

  Future<void> cancelNotification(int id) async {
    await localNotificationService.cancelNotification(id);
  }

  Future<void> cancelLunchReminder() async {
    await localNotificationService.cancelNotification(lunchReminderId);
  }
}
