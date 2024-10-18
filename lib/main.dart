import 'package:ability_amore/app/data/noti.dart';
import 'package:ability_amore/app/data/pushNotification.dart';
import 'package:ability_amore/app/modules/VedioCallScreen/views/vedio_call_screen_view.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {


  Get.toNamed(Routes.AUDIO_CALL_SCREEN);
  // Get.to(
  //     CallAcceptDeclinePage(
  //       user: user.value!,
  //       callType: callType == 'video' ? CallType.video : CallType.audio,
  //       callStatus: DuringCallStatus.ringing,
  //       roomId: roomId!,
  //     ),
  await Firebase.initializeApp();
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
