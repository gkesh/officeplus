import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class Notifications {
  final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> initNotification() async {
    AndroidInitializationSettings androidInitializationSettings = const AndroidInitializationSettings('officeplus_icon');
    var iosInitializationSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      onDidReceiveLocalNotification: (int id, String? title, String? body, String? payload) async {}
    );

    var initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings
    );

    await notificationsPlugin.initialize(initializationSettings, onDidReceiveNotificationResponse: (NotificationResponse notificationResponse) async {});
  }

  Future<void> showNotification(
      {int id = 0, String? title, String? body, String? payload}) async {
    return await notificationsPlugin.show(id, title, body, const NotificationDetails(
      android: AndroidNotificationDetails('OFFICEPLUS', 'OFFICEPLUS', importance: Importance.max),
      iOS: DarwinNotificationDetails()
    ));
  }

  Future<void> scheduleNotification(
      {int id = 0, Duration triggerDuration = const Duration(seconds: 0), String? title, String? body, String? payload}) async {
    return await notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.now(tz.local).add(triggerDuration),
        const NotificationDetails(
            android: AndroidNotificationDetails('OFFICEPLUS', 'OFFICEPLUS', importance: Importance.max),
            iOS: DarwinNotificationDetails()
        ),
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime);
  }
}