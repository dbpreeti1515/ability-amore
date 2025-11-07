import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import 'package:firebase_messaging/firebase_messaging.dart'; // Firebase for push notifications

class CallServiceInitializer {
  static bool _isInitialized = false; // To prevent re-initialization

  static Future<void> initialize(String userID, String userName,
      {bool forceReinitialize = false}) async {
    if (!forceReinitialize && _isInitialized) {
      print('Call Service already initialized.');
      return;
    }

    if (userID.isEmpty || userName.isEmpty) {
      print('Error: User ID and User Name cannot be empty.');
      return;
    }

    try {
      _initializeService(userID, userName);

      await _registerPushNotifications();
    } catch (e) {
      print('Error during initialization: $e');
    }
  }

  /// Internal method to initialize the Zego service
  static void _initializeService(String userID, String userName) {
    try {

      print('is zego11 initialise');
      ZegoUIKitPrebuiltCallInvitationService().init(
        // appID: 117450759,
        appID: 1112214254,
        // appSign:
        // "57260cdf8b8a22f5fc4cc22b719ae43f32f490025f1ba79cb5e6f4f0fe44222e",
        appSign:
        "51915917fc94f10c6c70447224559b2b026b560cc13153a0dbefb40b0a5348d9",
        userID: userID,
        userName: userName,
        plugins: [ZegoUIKitSignalingPlugin()],
      );

      _isInitialized = true;
      print('Zego Call Invitation Service initialized for user: $userName');
    } catch (e) {
      print('Failed to initialize Zego Call Invitation Service: $e');
    }
  }

  /// Register for push notifications (FCM)
  static Future<void> _registerPushNotifications() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission for iOS (optional, but required for iOS)
    await messaging.requestPermission();

    // Get the device token for FCM
    String? token = await messaging.getToken();
    print('FCM Token: $token');

    // Register the FCM token with your server
    // You need to send this token to your server, where you can then forward it to Zego for push notifications

    // Listen to incoming push notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.data['type'] == 'call_invitation') {
        // Show the call notification with options to accept or reject
        showCallNotification(message);
      }
    });
  }

  /// Show a call notification to the user (interactive notification)
  static void showCallNotification(RemoteMessage message) {
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

    print("^^^^^^^^^TRILOK SHIVHAREEEEEEE");
    var androidDetails = AndroidNotificationDetails(
      'call_channel',
      'Call Notifications',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'ticker',
    );
    var platformDetails = NotificationDetails(android: androidDetails);

    flutterLocalNotificationsPlugin.show(
      0,
      'Incoming Call',
      message.data['caller_name'],
      platformDetails,
      payload: message.data['call_id'],
    );
  }

  /// Reset the initializer for reuse
  static void reset() {
    _isInitialized = false;
    print('Call Service initializer reset.');
  }
}






