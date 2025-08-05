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
      ZegoUIKitPrebuiltCallInvitationService().init(
        // appID: 117450759,
        appID: 716280145,
        // appSign:
        // "57260cdf8b8a22f5fc4cc22b719ae43f32f490025f1ba79cb5e6f4f0fe44222e",
        appSign:
            "37a20077fe9e319a95b21821cb1bec3e41e4b84c400eb48cde0d3da9f47b277e",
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

// class CallServiceInitializer {
//   static bool _isInitialized = false; // To prevent re-initialization
//
//   /// Initialize the call invitation service
//   static Future<void> initialize(String userID, String userName,{bool forceReinitialize = false}) async {
//     // if (_isInitialized) {
//     //   print('Call Service already initialized.');
//     //   return;
//     // }
//     if (!forceReinitialize && _isInitialized) {
//       print('Call Service already initialized.');
//       return;
//     }
//
//     if (userID.isEmpty || userName.isEmpty) {
//       print('Error: User ID and User Name cannot be empty.');
//       return;
//     }
//
//     try {
//       bool hasOverlayPermission = await checkOverlayPermission();
//
//       if (hasOverlayPermission) {
//         _initializeService(userID, userName);
//       } else {
//         print('Overlay permission denied. Requesting permission...');
//         await _requestOverlayPermission();
//
//         bool grantedAfterRequest = await checkOverlayPermission();
//         if (grantedAfterRequest) {
//           _initializeService(userID, userName);
//         } else {
//           _showPermissionExplanationDialog(Get.context!);
//         }
//       }
//     } catch (e) {
//       print('Error during initialization: $e');
//     }
//   }
//
//   /// Internal method to initialize the Zego service
//   static void _initializeService(String userID, String userName) {
//     try {
//       ZegoUIKitPrebuiltCallInvitationService().init(
//         appID: 1611486029,
//         appSign:
//         "ea6c0e8835e63a51f11c6878d93d3ff398b873081490ec1bd4cb581fe3589c8a",
//         userID: userID,
//         userName: userName,
//         plugins: [ZegoUIKitSignalingPlugin()],
//       );
//
//       _isInitialized = true;
//       print('Zego Call Invitation Service initialized for user: $userName');
//     } catch (e) {
//       print('Failed to initialize Zego Call Invitation Service: $e');
//     }
//   }
//   /// Check if overlay permission is granted
//   static Future<bool> checkOverlayPermission() async {
//     return await Permission.systemAlertWindow.isGranted;
//   }
//   /// Request overlay permission if not granted
//   static Future<void> _requestOverlayPermission() async {
//     try {
//       PermissionStatus status = await Permission.systemAlertWindow.request();
//       if (status.isGranted) {
//         print('Overlay permission granted.');
//       } else {
//         print('Overlay permission denied.');
//       }
//     } catch (e) {
//       print('Error requesting overlay permission: $e');
//     }
//   }
//
//   /// Open app settings to allow users to grant permissions manually
//   static Future<void> openAppSettingsToGrantPermission() async {
//     bool isOpened = await openAppSettings();
//     if (isOpened) {
//       print("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
//       print('Opened app settings successfully.');
//     } else {
//       print('Failed to open app settings.');
//     }
//   }
//
//   /// Show a dialog explaining why overlay permission is needed
//   static void _showPermissionExplanationDialog(BuildContext context) {
//     if (context == null) {
//       print('Context is null. Cannot show permission dialog.');
//       return;
//     }
//
//     showDialog(
//       context: context,
//       barrierDismissible: false, // Prevent dismissing the dialog accidentally
//       builder: (context) => AlertDialog(
//         title: Text('Permission Required'),
//         content: Text(
//             'We need "Display Over Other Apps" permission to show call invitations over other apps. Without this permission, you might miss call notifications.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               openAppSettingsToGrantPermission();
//             },
//             child: Text('Grant Permission'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// Reset the initializer for reuse
//   static void reset() {
//     _isInitialized = false;
//     print('Call Service initializer reset.');
//   }
// }

// class CallServiceInitializer {
//   static Future<void> initialize(
//     String userID,
//     String userName,
//   ) async {
//     bool hasOverlayPermission = await _checkOverlayPermission();
//
//     if (hasOverlayPermission) {
//       // Initialize the call invitation service with the signaling plugin
//       ZegoUIKitPrebuiltCallInvitationService().init(
//         appID: 1611486029,
//         appSign:
//             "ea6c0e8835e63a51f11c6878d93d3ff398b873081490ec1bd4cb581fe3589c8a",
//         userID: userID,
//         userName: userName ?? 'Guest',
//         plugins: [ZegoUIKitSignalingPlugin()],
//       );
//
//       print('Zego Call Invitation Service initialized for user: $userName');
//     } else {
//       // Handle the case when permission is denied
//       print(
//           'Overlay permission denied. Initializing without floating call invitation.');
//       _showPermissionExplanationDialog(Get.context!);
//     }
//   }
//
//   // Check for overlay permission
//   static Future<bool> _checkOverlayPermission() async {
//     return await Permission.systemAlertWindow.isGranted;
//   }
//
//   // Open app settings to grant permission
//   static Future<void> openAppSettingsToGrantPermission() async {
//     bool isOpened = await openAppSettings();
//     if (isOpened) {
//       print('Opened app settings successfully.');
//     } else {
//       print('Failed to open app settings.');
//     }
//   }
//
//   // Show a dialog explaining why the permission is needed
//   static void _showPermissionExplanationDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Permission Required'),
//         content: Text(
//             'We need "Display Over Other Apps" permission to show call invitations over other apps. Without this permission, you might miss call notifications.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               openAppSettingsToGrantPermission();
//             },
//             child: Text('Grant Permission'),
//           ),
//         ],
//       ),
//     );
//   }
// }
