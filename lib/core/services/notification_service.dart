import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_file/open_file.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    final initSettings = InitializationSettings(
      android: androidInit,
      iOS: DarwinInitializationSettings(),
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) async {
        final payload = response.payload;

        if (response.actionId == 'cancel_download' && payload != null) {
          final id = int.tryParse(payload);
        } else if (response.actionId == 'view_file' && payload != null) {
          await OpenFile.open(payload);
        }
      },
    );
  }

  Future<void> showProgressNotification({
    required int id,
    required int progress,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'download_channel',
      'Downloads',
      channelDescription: 'Simulated multiple downloads',
      importance: Importance.high,
      priority: Priority.high,
      showProgress: true,
      maxProgress: 100,
      progress: progress,
      onlyAlertOnce: true,
      actions: [
        AndroidNotificationAction(
          'cancel_download',
          'Cancel',
          showsUserInterface: true,
          cancelNotification: true,
        )
      ],
    );

    final details = NotificationDetails(android: androidDetails);
    await _plugin.show(id, 'Downloading file $id', '$progress%', details, payload: '$id');
  }

  Future<void> showCompletedNotification({
    required int id,
    required String filePath,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'download_channel',
      'Downloads',
      channelDescription: 'Completed downloads',
      importance: Importance.high,
      priority: Priority.high,
      actions: [
        AndroidNotificationAction(
          'view_file',
          'View',
          showsUserInterface: true,
          cancelNotification: false,
        )
      ],
    );

    final details = NotificationDetails(android: androidDetails);
    await _plugin.show(id, 'Download Complete', 'Tap "View" to open the file', details, payload: filePath);
  }

  Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
  }
}


