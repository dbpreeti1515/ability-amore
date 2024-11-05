
import 'package:ability_amore/app/data/services/pushNotification.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

@pragma('vm:entry-point')

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Initialize Firebase if it's not already initialized
  await Firebase.initializeApp();

  print("Handling a background message: ${message.messageId}");

  // Check if there is data to process (indicating a data-only message)
  if (message.data.isNotEmpty) {
    // Initialize NotificationServices and call showNotification
    final NotificationServices notificationServices = NotificationServices();
    await notificationServices.showNotification(message.data,from: 'back');
  }
}




FirebaseAnalytics analytics = FirebaseAnalytics.instance;


  void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    // final NotificationServices notificationServices = NotificationServices();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);




    // createNotificationChannel();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]).then((_) {
      runApp(
        GetMaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorObservers: [
            FirebaseAnalyticsObserver(analytics: analytics),
          ],
          theme: theme,
          title: "Application",
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
        ),
      );
    });
  }
