import 'package:ability_amore/app/data/services/pushNotification.dart';
import 'package:ability_amore/app/data/services/userPrefrences.dart';
import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import 'app/routes/app_pages.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   // Initialize Firebase if it's not already initialized
//   await Firebase.initializeApp();
//   log('Handling a background message: ${message.messageId}');
//
//   print("Handling a background message: ${message.messageId}");
//
//   // Check if there is data to process (indicating a data-only message)
//   if (message.data.isNotEmpty) {
//     // Initialize NotificationServices and call showNotification
//     // final NotificationServices notificationServices = NotificationServices();
//     // await notificationServices.showNotification(message.data,from: 'back');
//   }
// }
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  final notificationService = NotificationService();
  notificationService.initialize();
  notificationService.showNotification(message.data);
  final context = navigatorKey.currentContext; // Access the context
  if (context != null) {
    // context.push(AppRoutes.NOTIFICATION_SCREEN);
  }
}

Future<void> initializeSharedPreferences() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
}

FirebaseAnalytics analytics = FirebaseAnalytics.instance;
final ValueNotifier<double> globalTextScaleFactor =
    ValueNotifier(1.0); // Global textScaleFactor
Future<void> loadTextScaleFactor() async {
  double? savedValue = await UserPreferenceStorage.getTextScaleFactor();
  if (savedValue != null) {
    globalTextScaleFactor.value = savedValue;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await initializeSharedPreferences();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  final notificationService = NotificationService();
  notificationService.initialize();
  notificationService.getToken();
  loadTextScaleFactor();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    Get.put(SignUpScreenController());
    runApp(
      ValueListenableBuilder<double>(
        valueListenable: globalTextScaleFactor,
        builder: (context, scaleFactor, child) {
          return GetMaterialApp(
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            navigatorObservers: [
              FirebaseAnalyticsObserver(analytics: analytics),
            ],
            theme: theme,
            title: "Application",
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaleFactor: scaleFactor),
                child: child!,
              );
            },
          );
        },
      ),
    );
    // Delay the initialization of Zego to avoid conflicts
    Future.delayed(const Duration(milliseconds: 500), () {
      ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
      ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
        [ZegoUIKitSignalingPlugin()],
      );
    });
  });
}

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   await initializeSharedPreferences();
//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   final notificationService = NotificationService();
//   notificationService.initialize();
//   notificationService.getToken();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]).then((_) {
//     runApp(
//       GetMaterialApp(
//         navigatorKey: navigatorKey,
//         debugShowCheckedModeBanner: false,
//         navigatorObservers: [
//           FirebaseAnalyticsObserver(analytics: analytics),
//         ],
//         theme: theme,
//         title: "Application",
//         initialRoute: AppPages.INITIAL,
//         getPages: AppPages.routes,
//       ),
//     );
//
//
//     // Delay the initialization of Zego to avoid conflicts
//     Future.delayed(Duration(milliseconds: 500), () {
//       ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
//       ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
//         [ZegoUIKitSignalingPlugin()],
//       );
//     });
//   });
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   await initializeSharedPreferences();
//
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]).then((_) {
//     runApp(
//       GetMaterialApp(
//         navigatorKey: navigatorKey,
//         debugShowCheckedModeBanner: false,
//         navigatorObservers: [
//           FirebaseAnalyticsObserver(analytics: analytics),
//         ],
//         theme: theme,
//         title: "Application",
//         initialRoute: AppPages.INITIAL,
//         getPages: AppPages.routes,
//       ),
//     );
//
//     // Initialize Zego plugins after the app starts
//     ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
//     ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
//       [ZegoUIKitSignalingPlugin()],
//     );
//   });
// }

//
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   // Initialize Firebase if it's not already initialized
//   await Firebase.initializeApp();
//   log('Handling a background message: ${message.messageId}');
//
//   print("Handling a background message: ${message.messageId}");
//
//   // Check if there is data to process (indicating a data-only message)
//   if (message.data.isNotEmpty) {
//     // Initialize NotificationServices and call showNotification
//     final NotificationServices notificationServices = NotificationServices();
//     await notificationServices.showNotification(message.data,from: 'back');
//   }
// }
//
// Future<void> initializeSharedPreferences() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   // Use prefs as needed
// }
//
//
// FirebaseAnalytics analytics = FirebaseAnalytics.instance;
//
//
//   void main() async {
//     WidgetsFlutterBinding.ensureInitialized();
//     ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
//     ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
//       [ZegoUIKitSignalingPlugin()],
//     );
//     await Firebase.initializeApp();
//     // final NotificationServices notificationServices = NotificationServices();
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     await initializeSharedPreferences();
//     // createNotificationChannel();
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]).then((_) {
//       runApp(
//         GetMaterialApp(
//           navigatorKey: navigatorKey,
//           debugShowCheckedModeBanner: false,
//           navigatorObservers: [
//             FirebaseAnalyticsObserver(analytics: analytics),
//           ],
//           theme: theme,
//           title: "Application",
//           initialRoute: AppPages.INITIAL,
//           getPages: AppPages.routes,
//         ),
//       );
//     });
//   }
