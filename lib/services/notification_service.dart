import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const String _icone = 'logo';

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(_icone);

    const settings = InitializationSettings(
      android: androidSettings,
    );

    await notificationsPlugin.initialize(
      settings: settings,
    );
  }

  /// Demande la permission de notification
  static Future<bool> demanderPermission() async {
    final android = notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await android?.requestNotificationsPermission();

    return await permissionAccordee();
  }

  /// Vérifie si la permission est accordée
  static Future<bool> permissionAccordee() async {
    final android = notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    return await android?.areNotificationsEnabled() ?? false;
  }

  static Future<void> showBudgetNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'budget_channel',
      'Budget Notifications',
      channelDescription: 'Notification de budget',
      importance: Importance.max,
      priority: Priority.high,
      icon: _icone,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await notificationsPlugin.show(
      id: 0,
      title: 'Budget dépassé',
      body: 'Vous avez dépassé votre budget mensuel.',
      notificationDetails: notificationDetails,
    );
  }

  static Future<void> show80BudgetNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'budget_channel',
      'Budget Notifications',
      channelDescription: 'Notification de budget',
      importance: Importance.max,
      priority: Priority.high,
      icon: _icone,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await notificationsPlugin.show(
      id: 1,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 80 % de votre budget mensuel.',
      notificationDetails: notificationDetails,
    );
  }

  static Future<void> show50BudgetNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'budget_channel',
      'Budget Notifications',
      channelDescription: 'Notification de budget',
      importance: Importance.max,
      priority: Priority.high,
      icon: _icone,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await notificationsPlugin.show(
      id: 1,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 50 % de votre budget mensuel.',
      notificationDetails: notificationDetails,
    );
  }

  static Future<void> show70BudgetNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'budget_channel',
      'Budget Notifications',
      channelDescription: 'Notification de budget',
      importance: Importance.max,
      priority: Priority.high,
      icon: _icone,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await notificationsPlugin.show(
      id: 1,
      title: 'Attention à votre budget',
      body: 'Vous avez déjà utilisé 70 % de votre budget mensuel.',
      notificationDetails: notificationDetails,
    );
  }
}