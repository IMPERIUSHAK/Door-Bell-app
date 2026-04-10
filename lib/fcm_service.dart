import 'dart:developer' as developer;
import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {

  final FirebaseMessaging msg = FirebaseMessaging.instance;

  Future<void> init() async {
    NotificationSettings settings = await msg.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    developer.log('Permission: ${settings.authorizationStatus}');

    String? token = await msg.getToken();
    developer.log('FCM Token: $token');
  }
}