import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin
  _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  static Future<void> init() async {
    tz.initializeTimeZones();
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );
    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        if (response.payload != null) {
          debugPrint('notification payload: ${response.payload}');
        }
      },
    );
  }

  static Future<bool> requestAndroidPermissions() async {
    PermissionStatus exactAlarmStatus =
        await Permission.scheduleExactAlarm.status;
    if (exactAlarmStatus.isDenied || exactAlarmStatus.isLimited) {
      exactAlarmStatus = await Permission.scheduleExactAlarm.request();
    }
    if (exactAlarmStatus.isPermanentlyDenied) {
      log(
        'Android: Разрешение на точные будильники постоянно отклонено. Открываем настройки приложения.',
      );
      openAppSettings();
      return false;
    }
    PermissionStatus notificationStatus = await Permission.notification.status;
    if (notificationStatus.isDenied || notificationStatus.isLimited) {
      notificationStatus = await Permission.notification.request();
    }
    if (notificationStatus.isPermanentlyDenied) {
      log(
        'Android: Разрешение на уведомления постоянно отклонено. Открываем настройки приложения.',
      );
      openAppSettings();
      return false;
    }
    return notificationStatus.isGranted && exactAlarmStatus.isGranted;
  }

  static Future<bool> requestIOSPermissions() async {
    PermissionStatus notificationStatus = await Permission.notification.status;
    if (notificationStatus.isDenied || notificationStatus.isLimited) {
      notificationStatus = await Permission.notification.request();
    }
    if (notificationStatus.isPermanentlyDenied) {
      log(
        'iOS: Разрешение на уведомления постоянно отклонено. Открываем настройки приложения.',
      );
      openAppSettings();
      return false;
    }
    return notificationStatus.isGranted;
  }

  static Future<bool> requestNotificationPermissions() async {
    if (Platform.isAndroid) {
      return await requestAndroidPermissions();
    } else if (Platform.isIOS || Platform.isMacOS) {
      await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
      PermissionStatus status = await Permission.notification.status;
      if (status.isPermanentlyDenied) {
        log(
          'iOS/macOS: Разрешение на уведомления постоянно отклонено. Открываем настройки приложения.',
        );
        openAppSettings();
        return false;
      }
      return status.isGranted;
    }
    log('Платформа не поддерживается для запроса разрешений уведомлений.');
    return false;
  }

  static Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'push',
          'Уведомления',
          channelDescription: 'Уведомление',
          importance: Importance.max,
          priority: Priority.high,
          ticker: 'ticker',
          fullScreenIntent: false,
          showWhen: false,
        );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    await _flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      platformChannelSpecifics,
      payload: payload,
    );
  }
}
