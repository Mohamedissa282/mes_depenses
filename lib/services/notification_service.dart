import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const String _icone = 'logo';

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(_icone);

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await notificationsPlugin.initialize(
      settings: settings,
    );
  }

  /// Demande la permission de notification (Android + iOS)
  static Future<bool> demanderPermission() async {
    if (Platform.isAndroid) {
      final android = notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
    } else if (Platform.isIOS) {
      final ios = notificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      await ios?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }

    return await permissionAccordee();
  }

  /// Vérifie si la permission est accordée (Android + iOS)
  static Future<bool> permissionAccordee() async {
    if (Platform.isAndroid) {
      final android = notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      return await android?.areNotificationsEnabled() ?? false;
    } else if (Platform.isIOS) {
      final ios = notificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      final settings = await ios?.checkPermissions();
      return settings?.isEnabled ?? false;
    }

    return false;
  }

  static NotificationDetails _buildNotificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      'budget_channel',
      'Budget Notifications',
      channelDescription: 'Notification de budget',
      importance: Importance.max,
      priority: Priority.high,
      icon: _icone,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    return const NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
  }

  static Future<void> showBudgetNotification() async {
    await notificationsPlugin.show(
      id: 0,
      title: 'Budget dépassé',
      body: 'Vous avez dépassé votre budget mensuel.',
      notificationDetails: _buildNotificationDetails(),
    );
  }

  static Future<void> show50BudgetNotification() async {
    await notificationsPlugin.show(
      id: 1,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 50 % de votre budget mensuel.',
      notificationDetails: _buildNotificationDetails(),
    );
  }

  static Future<void> show70BudgetNotification() async {
    await notificationsPlugin.show(
      id: 2,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 70 % de votre budget mensuel.',
      notificationDetails: _buildNotificationDetails(),
    );
  }

  static Future<void> show80BudgetNotification() async {
    await notificationsPlugin.show(
      id: 3,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 80 % de votre budget mensuel.',
      notificationDetails: _buildNotificationDetails(),
    );
  }
}