import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Function()? _onNotificationTap;

  static Future<void> initialize({Function()? onNotificationTap}) async {
    _onNotificationTap = onNotificationTap;
    
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'recipe_channel',
      'Recipe Notifications',
      description: 'Recipe reminders when you open the app',
      importance: Importance.high,
      playSound: true,
    );
    
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: DarwinInitializationSettings(),
    );
    
    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        print('Notification tapped: ${response.id}');
        if (_onNotificationTap != null) _onNotificationTap!();
      },
    );
    
    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    
    print('✅ Notifications ready (Android 14 blocks scheduling)');
  }

  static Future<void> showWelcomeNotification() async {
    await _notifications.show(
      0,
      '🍽️ Recipe of the Day!',
      'Tap to see a random recipe suggestion',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'recipe_channel',
          'Recipe Notifications',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
      ),
    );
    print('✅ Welcome notification shown');
  }

  
  
}