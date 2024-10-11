// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'dart:convert';
// import 'dart:io';
//
// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   // Android and iOS notification settings
//   AndroidInitializationSettings androidInitializationSettings =
//   const AndroidInitializationSettings('@mipmap/ic_launcher');
//   DarwinInitializationSettings iosInitializationSettings =
//   const DarwinInitializationSettings();
//   bool _isInitialized = false;
//
//   // Initialize local notifications
//   Future<void> initLocalNotifications(BuildContext context) async {
//     if (_isInitialized) return;
//
//     var initializationSettings = InitializationSettings(
//       android: androidInitializationSettings,
//       iOS: iosInitializationSettings,
//     );
//
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (notificationResponse) {
//         // Handle interaction when notification is tapped
//         handleMessage(context, notificationResponse.payload);
//       },
//     );
//
//     _isInitialized = true;
//   }
//
//   // Request notification permission
//   Future<void> requestNotificationPermission() async {
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('User granted permission');
//     } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
//       print('User granted provisional permission');
//     } else {
//       print('User denied permission');
//     }
//   }
//
//   // Firebase Initialization and Notification Listener
//   void firebaseInit(BuildContext context) {
//     initLocalNotifications(context);
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       RemoteNotification? notification = message.notification;
//       AndroidNotification? android = message.notification?.android;
//
//       if (notification != null && android != null) {
//         print("Notification title: ${notification.title}");
//         print("Notification body: ${notification.body}");
//         print('Data: ${message.data}');
//
//         if (Platform.isAndroid) {
//           showCallNotification(context, message);
//         } else if (Platform.isIOS) {
//           foregroundMessage();
//         }
//       }
//     });
//
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     setupInteractMessage(context);
//   }
//
//   // Handle background messages
//   static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//     print('Handling a background message: ${message.messageId}');
//   }
//
//   // Show notification with Accept/Reject buttons
//   Future<void> showCallNotification(BuildContext context, RemoteMessage message) async {
//     String roomId = message.data['roomId'] ?? 'No Room ID';
//     String callerName = message.data['callerName'] ?? 'Unknown Caller';
//
//     AndroidNotificationDetails androidNotificationDetails =
//     AndroidNotificationDetails(
//       'call_channel',
//       'Call Notifications',
//       channelDescription: 'Notification channel for call actions',
//       importance: Importance.max,
//       priority: Priority.high,
//       playSound: true,
//       ticker: 'ticker',
//       styleInformation: BigTextStyleInformation(
//         'Incoming call from $callerName',
//         contentTitle: 'Incoming Call',
//         htmlFormatContent: true,
//         htmlFormatContentTitle: true,
//       ),
//       autoCancel: true,
//       enableLights: true,
//       enableVibration: true,
//       actions: <AndroidNotificationAction>[
//         AndroidNotificationAction(
//           'ACCEPT_CALL',
//           'Accept',
//           // icon: '@drawable/ic_accept_call',
//         ),
//         AndroidNotificationAction(
//           'REJECT_CALL',
//           'Reject',
//           // icon: '@drawable/ic_reject_call',
//         ),
//       ],
//     );
//
//     NotificationDetails notificationDetails = NotificationDetails(
//       android: androidNotificationDetails,
//     );
//
//     await _flutterLocalNotificationsPlugin.show(
//       0,
//       'Incoming Call',
//       'Incoming call from $callerName',
//       notificationDetails,
//       payload: jsonEncode({
//         'roomId': roomId,
//         'callerName': callerName,
//       }),
//     );
//   }
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     if (token == null) {
//       return Future.error('Failed to get device token');
//     }
//     return token;
//   }
//   // Setup handling of notification taps (background and terminated state)
//   Future<void> setupInteractMessage(BuildContext context) async {
//     // Handle app terminated state
//     RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {
//       handleMessage(context, jsonEncode(initialMessage.data));
//     }
//
//     // Handle app in background
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       handleMessage(context, jsonEncode(message.data));
//     });
//   }
//
//   // Handle incoming message based on its data
//   void handleMessage(BuildContext context, String? payload) {
//     if (payload != null) {
//       Map<String, dynamic> data = jsonDecode(payload);
//       String? roomId = data['roomId'];
//       String? action = data['action'];
//
//       if (action == 'ACCEPT_CALL') {
//         // Navigate to the call page with roomId and accepted status
//         Navigator.pushNamed(context, '/callPage', arguments: {
//           'roomId': roomId,
//           'callStatus': 'accepted',
//         });
//       } else if (action == 'REJECT_CALL') {
//         // Handle the rejection of the call
//         print('Call Rejected');
//       }
//     }
//   }
//
//   // Enable foreground notification display for iOS
//   Future<void> foregroundMessage() async {
//     if (Platform.isIOS) {
//       await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }
// }
