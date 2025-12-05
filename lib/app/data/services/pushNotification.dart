import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static const platform = MethodChannel('com.example.app/notification');
  Rxn<UserModel?> user = Rxn<UserModel?>();

  Future<void> initialize() async {
    print("[DEBUG] Initializing Firebase...");
    await Firebase.initializeApp();
    print("[DEBUG] Firebase initialized.");
    print("[DEBUG] Requesting notification permissions...");
    await _requestPermission();
    print("[DEBUG] Initializing local notifications...");
    await _initializeLocalNotifications();
    print("[DEBUG] Setting up foreground notification handler...");
    setupForegroundNotificationHandler();
    print("[DEBUG] Setting up background notification handler...");
    _setupBackgroundNotificationHandler();
    print("[DEBUG] Setting up token refresh handler...");
    _setupTokenRefreshHandler();
    print("[DEBUG] Handling notifications in terminated state...");
    _handleTerminatedNotification();
    platform.setMethodCallHandler(_handleNotificationMethodCall);
    print("[DEBUG] Notification service initialization complete.");
  }

  Future<void> _handleNotificationMethodCall(MethodCall call) async {
    print("[DEBUG] Method channel call received: ${call.method}");
    BuildContext context = navigatorKey.currentContext!;
    // Handle the call if needed
  }
  Future<void> _requestPermission() async {
    // Request notification permission from the user
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print("[DEBUG] Notification permission status: ${settings.authorizationStatus}");

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("[DEBUG] User accepted notification permissions.");

      // Retrieve the APNs token first
      String? apnsToken = await _firebaseMessaging.getAPNSToken();
      if (apnsToken != null && apnsToken.isNotEmpty) {
        print("[DEBUG] APNs Token: $apnsToken");

        // Now, get the FCM token after getting the APNs token
        String token = await getToken();
        if (token.isNotEmpty) {
          print("[DEBUG] Successfully retrieved FCM token: $token");
        } else {
          print("[DEBUG] Failed to retrieve FCM token.");
        }
      } else {
        print("[DEBUG] Failed to retrieve APNs token.");
      }
    } else {
      print("[DEBUG] User declined or has not yet accepted permissions.");
    }
  }

  // Future<void> _requestPermission() async {
  //   NotificationSettings settings = await _firebaseMessaging.requestPermission(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //   print("[DEBUG] Notification permission status: ${settings.authorizationStatus}");
  //   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  //     print("[DEBUG] User accepted notification permissions. Getting token...");
  //     String token = await getToken(); // <-- Call getToken() here!
  //     if (token.isNotEmpty) {
  //       print("[DEBUG] Successfully retrieved token: $token");
  //     } else {
  //       print("[DEBUG] Failed to retrieve token.");
  //     }
  //   } else {
  //     print("[DEBUG] User declined or has not yet accepted permissions.");
  //   }
  //  await _handleLocationPermission();
  // }

  bool isPermissionGranted = false;

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    isPermissionGranted = false;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings(); // Open location settings
      return false;
    }

    // Check location permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // isGlobalSearchEnabled = true;
      await updateGlobalSearch();
      return false;
    }

    // isGlobalSearchEnabled = false;
    isPermissionGranted = true;
    return true;
  }


  Future<void> updateGlobalSearch() async {
    try {
      String? userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId != null) {
        // Reference to the document in the `match_preferences` collection
        DocumentReference userPreferencesRef = FirebaseFirestore.instance
            .collection('match_preferences')
            .doc(userId);

        // Update the `isGlobalSearch` field to `true`
        await userPreferencesRef.update({'isGlobalSearch': true});

        print("Global search enabled successfully.");
      } else {
        print("Error: User is not logged in.");
      }
    } catch (e) {
      print("Error updating global search: $e");
    }
  }
  // Future<void> _requestPermission() async {
  //   NotificationSettings settings = await _firebaseMessaging.requestPermission(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //   print(
  //       "[DEBUG] Notification permission status: ${settings.authorizationStatus}");
  //   if (settings.authorizationStatus != AuthorizationStatus.authorized) {
  //     print("[DEBUG] User declined or has not accepted permissions.");
  //   }
  // }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    print("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("[DEBUG] Notification tapped: ${response.payload}");
        _handleNotificationTap(response);
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(message.data);
    });
  }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    showNotification(message.data);

    print("[DEBUG] Background notification received: ${message.messageId}");
  }

  Future<void> getOppUser(String userId) async {
    try {
      UserModel? fetchedUser = await UserRepository().getUserById(userId);
      user.value = fetchedUser;
    } catch (e) {
      print("Error fetching user: $e");
    }
  }

  Future<void> showNotification(Map<String, dynamic> message,
      {String? from}) async {
    // Check notification type
    String notificationType = message['notificationType'] ?? 'unknown';
    String userId = message['userId'] ?? 'Unknown User';

    await getOppUser(userId);

    if (notificationType == 'message') {
      String messageContent = message['messageContent'] ?? 'No Content';
      String messageTitle = user.value?.name ?? 'Unknown User';

      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
        'default_channel', // Channel ID
        'Default', // Channel Name
        channelDescription: 'Default notification channel',
        importance: Importance.max,
        priority: Priority.high,
      );

      // Define iOS notification details
      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        sound: "default",
      );

      const NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // Unique ID
        messageTitle, // Notification title
        messageContent, // Notification body
        notificationDetails,
      );
    }
  }

  void _handleNotificationTap(NotificationResponse response) {
    print("[DEBUG] Handling notification tap...");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNotificationScreen();
    });
  }

  void _navigateToNotificationScreen() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      print("[DEBUG] Navigating to the notification screen.");
      // context.push(AppRoutes.NOTIFICATION_SCREEN);
    } else {
      print("[DEBUG] Navigator context is null, cannot navigate.");
    }
  }

// pushNotification.dart
  Future<String> getToken() async {
    try {
      String token = await _firebaseMessaging.getToken() ?? '';
      print("[DEBUG] FCM Token retrieved: $token");
      return token;
    } catch (e) {
      // This is a great addition! It handles the error gracefully.
      print("[DEBUG] Error getting device token: $e");
      return '';
    }
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("[DEBUG] Token refreshed: $newToken");
    });
  }

  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print(
            "[DEBUG] Notification opened from terminated state: ${message.data}");
        _navigateToNotificationScreen();
      }
    });
  }
}

// Future<void> _showNotification(RemoteMessage message) async {
//   // print("[DEBUG] Displaying notification...");
//   // print("[DEBUG] Notification title: ${message.notification?.title}");
//   // print("[DEBUG] Notification body: ${message.notification?.body}");
//   const AndroidNotificationDetails androidDetails =
//   AndroidNotificationDetails(
//     'default_channel',
//     'Default',
//     importance: Importance.max,
//     priority: Priority.high,
//   );
//   const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
//     sound: "default",
//   );
//   const NotificationDetails details = NotificationDetails(
//     android: androidDetails,
//     iOS: iosDetails,
//   );
//   await _flutterLocalNotificationsPlugin.show(
//     message.hashCode,
//     message.notification?.title ?? 'Notification',
//     message.notification?.body ?? '',
//     details,
//   );
// }

//   Future<void> showNotification(Map<String, dynamic> message,{String? from}) async {
//   print("+++++++++++++++++++++++ Showing Notification");
//
//   // Check notification type
//   String notificationType = message['notificationType'] ?? 'unknown';
//   String userId = message['userId'] ?? 'Unknown User';
//   print(notificationType);
//   print(userId);
// await  getOppUser(userId);
//
//   if (notificationType == 'message') {
//     String messageContent = message['messageContent'] ?? 'No Content';
//     String messageTitle = user.value?.name ?? 'Unknown User';
//     print(messageContent);
//     print(user.value!.name);
//     // Use your custom notification handling for messages
//     // await _createMessageNotification(
//     //   messageTitle,
//     //   messageContent,
//     //   profileImageUrl,
//     // );
//   }
//
//   // Removed Call Notification Handling
//
//
//
//
//
//   // Fetch the user's details
//   // await getOppUser(userId);
//   //
//   // String? profileImageUrl = user.value?.profilePhotoUrls[0] ??
//   //     'https://your-default-image-url.com/default_avatar.png';
//
//   // if (notificationType == 'message') {
//   //   String messageContent = message['messageContent'] ?? 'No Content';
//   //   String messageTitle = user.value?.name ?? 'Unknown User';
//   //
//   //   // Use Awesome Notifications to show the notification
//   //   await _createMessageNotification(
//   //     messageTitle,
//   //     messageContent,
//   //     profileImageUrl,
//   //   );
//   // } else if (notificationType == 'call') {
//   //   String roomId = message['roomId'] ?? 'No Room ID';
//   //   String callType = message['callType'] ?? 'audio';
//   //   String callTitle = user.value?.name ?? 'Unknown Caller';
//   //   String callBody = callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//   //
//   //   bool isOnCall = await UserRepository().getIsOnCallStatusForCurrentUser();
//   //
//   //
//   //
//   //
//   //
//   //
//   //   print('))))))))))))))))))');
//   //   print(from);
//   //   if (!isOnCall && from == null) {
//   //     // Only show call notification if user is not already on a call
//   //     Get.to(
//   //       CallAcceptDeclinePage(
//   //         user: user.value!,
//   //         callType: callType == 'video' ? CallType.video : CallType.audio,
//   //         callStatus: DuringCallStatus.ringing,
//   //         roomId: roomId,
//   //       ),
//   //     );
//   //     await UserRepository().updateIsOnCall(user.value!.uid, true);
//   //   }
//   //   else if(isOnCall  || from == 'back'){
//   //     await _createCallNotification(
//   //       roomId,
//   //       userId,
//   //       callType,
//   //       callTitle,
//   //       callBody,
//   //       profileImageUrl,
//   //     );
//   //
//   //   }
//   // }
// }

// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   bool _isInitialized = false;
//   final AudioPlayer player = AudioPlayer();
//   Rxn<UserModel?> user = Rxn<UserModel?>();
//
//   Future<void> initNotifications(BuildContext context) async {
//     if (_isInitialized) return;
//
//     try {
//       // Initialize ZegoCloud or other notification services if needed
//       _isInitialized = true;
//       print("+++++++++++++++++++++++ Notifications Initialized");
//     } catch (e) {
//       print('Error initializing notifications: $e');
//     }
//   }
//
//   // Handle permission denial and navigate to settings
//   void _showPermissionDeniedDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Permission Denied"),
//           content: Text(
//               "Notification permission is denied. Please enable notifications in the app settings."),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 AwesomeNotifications().requestPermissionToSendNotifications();
//                 Navigator.pop(context);
//               },
//               child: Text("Request Permission"),
//             ),
//             TextButton(
//               onPressed: () {
//                 _openAppSettings();
//                 Navigator.pop(context);
//               },
//               child: Text("Go to Settings"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   // Open App Settings (Android/iOS)
//   void _openAppSettings() {
//     AppSettings.openAppSettings();
//   }
//
//   // Fetch opponent user data from Firestore
//   Future<void> getOppUser(String userId) async {
//     try {
//       print(
//           "+++++++++++++++++++++++ Fetching Opponent User Data for ID: $userId");
//       UserModel? fetchedUser = await UserRepository().getUserById(userId);
//       user.value = fetchedUser;
//       if (user.value != null) {
//         print(
//             "+++++++++++++++++++++++ Opponent User Data Fetched Successfully: ${user.value}");
//       } else {
//         print(
//             "+++++++++++++++++++++++ Failed to Fetch Opponent User Data: User is Null");
//       }
//     } catch (e) {
//       print("Error fetching user: $e");
//     }
//   }
//
//   // Retrieve device token
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     if (token == null) throw 'Failed to get device token';
//     print("+++++++++++++++++++++++ Device Token Fetched: $token");
//     return token;
//   }
//
//   Future<void> showNotification(Map<String, dynamic> message,{String? from}) async {
//     print("+++++++++++++++++++++++ Showing Notification");
//
//     // Check notification type
//     String notificationType = message['notificationType'] ?? 'unknown';
//     String userId = message['userId'] ?? 'Unknown User';
//
//     // Fetch the user's details
//     await getOppUser(userId);
//
//     String? profileImageUrl = user.value?.profilePhotoUrls[0] ??
//         'https://your-default-image-url.com/default_avatar.png';
//
//     if (notificationType == 'message') {
//       String messageContent = message['messageContent'] ?? 'No Content';
//       String messageTitle = user.value?.name ?? 'Unknown User';
//
//       // Use your custom notification handling for messages
//       await _createMessageNotification(
//         messageTitle,
//         messageContent,
//         profileImageUrl,
//       );
//     }
//     // Removed Call Notification Handling
//   }
//
//   Future<void> _createMessageNotification(
//       String title, String body, String? imageUrl) async {
//     print("Showing message notification with title: $title and body: $body");
//
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       bool granted = await AwesomeNotifications().requestPermissionToSendNotifications();
//       if (!granted) {
//         print("Notification permission not granted");
//         return;
//       }
//     }
//
//     // Use a unique ID to avoid duplicate notifications
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
//         channelKey: 'message_channel',
//         title: title,
//         body: body,
//         largeIcon: imageUrl,
//         notificationLayout: NotificationLayout.BigPicture,
//         displayOnForeground: true,
//       ),
//     );
//   }
//
//   // Setup Firebase Messaging listeners (if still using Firebase for other notifications)
//   void setUpFirebaseNotifications(BuildContext context) {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("+++++++++++++++++++++++ Firebase OnMessage Triggered");
//       showNotification(message.data);
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print("+++++++++++++++++++++++ Firebase OnMessageOpenedApp Triggered");
//       handleMessage(context, message.data);
//     });
//
//     FirebaseMessaging.instance
//         .getInitialMessage()
//         .then((RemoteMessage? message) {
//       if (message != null) {
//         print("+++++++++++++++++++++++ Firebase Initial Message Triggered");
//         handleMessage(context, message.data);
//       }
//     });
//   }
//
//   // Reintroduce the handleMessage method to handle message notifications
//   void handleMessage(BuildContext context, Map<String, dynamic>? payload,
//       {String action = ''}) async {
//     if (payload != null) {
//       String? roomId = payload['roomId'];
//       String? callType = payload['callType'];
//
//       print("+++++++++++++++++++++++ Handle Message with Action: $action");
//
//       // Stop vibration and ringtone
//       Vibration.cancel();
//       player.stop();
//
//       if (action == 'accept') {
//         print("+++++++++++++++++++++++ Accept Call Action Triggered");
//         Navigator.pushNamed(
//             context, callType == 'video' ? '/videoCallPage' : '/audioCallPage',
//             arguments: roomId);
//       } else if (action == 'reject') {
//         print("+++++++++++++++++++++++ Reject Call Action Triggered");
//         AwesomeNotifications().dismiss(1);
//       }
//     }
//   }
// }

// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   bool _isInitialized = false;
//   final AudioPlayer player = AudioPlayer();
//   Rxn<UserModel?> user = Rxn<UserModel?>();
//
//   Future<void> initNotifications(BuildContext context) async {
//     if (_isInitialized) return;
//
//     try {
//       await _initializeAwesomeNotifications();
//       // setUpFirebaseNotifications(context);
//       _isInitialized = true;
//       print("+++++++++++++++++++++++ Notifications Initialized");
//     } catch (e) {
//       print('Error initializing notifications: $e');
//     }
//   }
//
//   // Initialize Awesome Notifications
//   // Initialize Awesome Notifications
//   Future<void> _initializeAwesomeNotifications() async {
//     // Check if notifications are allowed
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//
//     // If permission is not granted, request it
//     if (!isAllowed) {
//       bool granted =
//       await AwesomeNotifications().requestPermissionToSendNotifications();
//
//       // If the user still denies permission, show a dialog to guide them to app settings
//       if (!granted) {
//         _showPermissionDeniedDialog(Get.context!);
//       } else {
//         print("Notifications Permission Granted");
//       }
//     }
//
//     // bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     // if (!isAllowed) {
//     //   _showPermissionDeniedDialog(Get.context!);
//     //   return;
//     // }
//     AwesomeNotifications().initialize(
//       'resource://mipmap/ic_launcher',
//       [
//         NotificationChannel(
//           channelKey: 'call_channel',
//           channelName: 'Call Notifications',
//           channelDescription: 'Notification channel for call actions',
//           defaultColor: const Color(0xFF9D50DD),
//           ledColor: Colors.white,
//           importance: NotificationImportance.Max,
//           channelShowBadge: true,
//           playSound: false,
//         ),
//         NotificationChannel(
//           channelKey: 'message_channel',
//           channelName: 'Message Notifications',
//           channelDescription: 'Notification channel for messages',
//           defaultColor: const Color(0xFF1E88E5),
//           ledColor: Colors.blue,
//           importance: NotificationImportance.High,
//           channelShowBadge: true,
//           playSound: true,
//         ),
//       ],
//     );
//
//     // Set up listeners for notification actions
//     AwesomeNotifications().setListeners(
//       onActionReceivedMethod: (receivedAction) async {
//         print('+++++++++++++++++++++++ Notification Action Received');
//         print('Received action: ${receivedAction.buttonKeyPressed}');
//         // Log the payload to make sure it's correct
//         print('Payload: ${receivedAction.payload}');
//         String? roomId = receivedAction.payload?['roomId'];
//         String? callerId = receivedAction.payload?['callerId'];
//         String? callType = receivedAction.payload?['callType'];
//         // Stop ringtone and vibration when accepting or rejecting
//
//         player.stop();
//         Vibration.cancel();
//         print(callerId);
//         print('________________________');
//         if (callerId != null) {
//           await getOppUser(callerId);
//         }
//         if (receivedAction.buttonKeyPressed == 'ACCEPT_CALL') {
//           print('+++++++++++++++++++++++ ACCEPT_CALL Button Pressed');
//           if (user.value != null) {
//             // Get.to(
//             //   CallAcceptDeclinePage(
//             //     user: user.value!,
//             //     callType: callType == 'video' ? CallType.video : CallType.audio,
//             //     callStatus: DuringCallStatus.accepted,
//             //     roomId: roomId!,
//             //   ),
//             //   // arguments: {
//             //   //   'user': user.value!,      // Pass the user model
//             //   //   'callType': callType == 'video'?CallType.video:CallType.audio,     // or CallType.audio based on your requirement
//             //   //   'callStatus': DuringCallStatus.accepted, // Set call status
//             //   //   'roomId': roomId!,  // If joining an existing room
//             //   // },
//             // );
//
//
//
//
//
//
//
//
//
//             Get.to(
//               CallAcceptDeclinePage(
//                 user: user.value!,
//                 callType: callType == 'video' ? CallType.video : CallType.audio,
//                 callStatus: DuringCallStatus.accepted,
//                 roomId: roomId,
//               ),
//             );
//             // Navigator.push(
//             //   Get.context!,
//             //   MaterialPageRoute(
//             //     builder: (context) => CallAcceptDeclinePage(
//             //       user: user.value!,
//             //       callStatus: DuringCallStatus.accepted,
//             //       roomId: roomId!,
//             //       callType:
//             //           callType == 'video' ? CallType.video : CallType.audio,
//             //     ),
//             //   ),
//             // );
//             print(
//                 '+++++++++++++++++++++++ Call Accepted, Dismissing Notification');
//             AwesomeNotifications().dismiss(receivedAction.id!);
//           } else {
//             print(
//                 '+++++++++++++++++++++++ User data is null, cannot accept call');
//           }
//         } else if (receivedAction.buttonKeyPressed == 'REJECT_CALL') {
//           print('+++++++++++++++++++++++ REJECT_CALL Button Pressed');
//           await rejectCall(roomId!);
//           AwesomeNotifications().dismiss(receivedAction.id!);
//         }
//       },
//     );
//   }
//
//   // Handle permission denial and navigate to settings
//   void _showPermissionDeniedDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Permission Denied"),
//           content: Text(
//               "Notification permission is denied. Please enable notifications in the app settings to receive calls."),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 AwesomeNotifications().requestPermissionToSendNotifications();
//                 Navigator.pop(context);
//               },
//               child: Text("Request Permission"),
//             ),
//             TextButton(
//               onPressed: () {
//                 // Navigate to app settings
//                 _openAppSettings();
//                 Navigator.pop(context);
//               },
//               child: Text("Go to Settings"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   // Open App Settings (Android/iOS)
//   void _openAppSettings() {
//     AppSettings.openAppSettings();
//   }
//
//   Future<void> rejectCall(String roomId) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);
//     try {
//       await roomRef.update({
//         'callEnded': true,
//       });
//       print('Updated room with callEnded = true');
//     } catch (e) {
//       print('Error updating room to end call: $e');
//     }
//   }
//
//   void listenToCallStatus(String roomId) {
//     print('______________________________________________');
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);
//     roomRef.snapshots().listen((snapshot) {
//       if (!snapshot.exists || snapshot.data() == null) {
//         print('Room document no longer exists or is null');
//         return;
//       }
//
//       if (!snapshot.exists) return;
//       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
//       // Check if the call has ended
//
//       // Check if call ended
//       if (data['callEnded'] == true) {
//         print('The other user has ended the call');
//         // await hangUp(remoteRenderer);
//         Vibration.cancel();
//         player.stop();
//         // AwesomeNotifications().dismiss(1); // Assuming the notification ID is 1
//         print("+++++++++++++++++++++++ Call Ended, Dismissing Notification");
//
//         // End the call on the current device
//       }
//     });
//   }
//
//   // Fetch opponent user data from Firestore
//   Future<void> getOppUser(String userId) async {
//     try {
//       print(
//           "+++++++++++++++++++++++ Fetching Opponent User Data for ID: $userId");
//       UserModel? fetchedUser = await UserRepository().getUserById(userId);
//       user.value = fetchedUser;
//       if (user.value != null) {
//         print(
//             "+++++++++++++++++++++++ Opponent User Data Fetched Successfully: ${user
//                 .value}");
//       } else {
//         print(
//             "+++++++++++++++++++++++ Failed to Fetch Opponent User Data: User is Null");
//       }
//     } catch (e) {
//       print("Error fetching user: $e");
//     }
//   }
//
//   // Retrieve device token
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     if (token == null) throw 'Failed to get device token';
//     print("+++++++++++++++++++++++ Device Token Fetched: $token");
//     return token;
//   }
//
//   Future<void> showNotification(Map<String, dynamic> message,{String? from}) async {
//     print("+++++++++++++++++++++++ Showing Notification");
//
//     // Check notification type
//     String notificationType = message['notificationType'] ?? 'unknown';
//     String userId = message['userId'] ?? 'Unknown User';
//
//     // Fetch the user's details
//     await getOppUser(userId);
//
//     String? profileImageUrl = user.value?.profilePhotoUrls[0] ??
//         'https://your-default-image-url.com/default_avatar.png';
//
//     if (notificationType == 'message') {
//       String messageContent = message['messageContent'] ?? 'No Content';
//       String messageTitle = user.value?.name ?? 'Unknown User';
//
//       // Use Awesome Notifications to show the notification
//       await _createMessageNotification(
//         messageTitle,
//         messageContent,
//         profileImageUrl,
//       );
//     } else if (notificationType == 'call') {
//       String roomId = message['roomId'] ?? 'No Room ID';
//       String callType = message['callType'] ?? 'audio';
//       String callTitle = user.value?.name ?? 'Unknown Caller';
//       String callBody = callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//
//       bool isOnCall = await UserRepository().getIsOnCallStatusForCurrentUser();
//
//
//
//
//
//
//       print('))))))))))))))))))');
//       print(from);
//       if (!isOnCall && from == null) {
//         // Only show call notification if user is not already on a call
//         Get.to(
//           CallAcceptDeclinePage(
//             user: user.value!,
//             callType: callType == 'video' ? CallType.video : CallType.audio,
//             callStatus: DuringCallStatus.ringing,
//             roomId: roomId,
//           ),
//         );
//         await UserRepository().updateIsOnCall(user.value!.uid, true);
//       }
//       else if(isOnCall  || from == 'back'){
//         await _createCallNotification(
//           roomId,
//           userId,
//           callType,
//           callTitle,
//           callBody,
//           profileImageUrl,
//         );
//
//       }
//     }
//   }
//
//   Future<void> _createMessageNotification(
//       String title, String body, String? imageUrl) async {
//     print("Showing message notification with title: $title and body: $body");
//
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       bool granted = await AwesomeNotifications().requestPermissionToSendNotifications();
//       if (!granted) {
//         print("Notification permission not granted");
//         return;
//       }
//     }
//
//     // Use a unique ID to avoid duplicate notifications
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
//         channelKey: 'message_channel',
//         title: title,
//         body: body,
//         largeIcon: imageUrl,
//         notificationLayout: NotificationLayout.BigPicture,
//         displayOnForeground: true,
//       ),
//     );
//   }
//
//
//   Future<void> _createCallNotification(
//       String roomId,
//       String callerId,
//       String callType,
//       String callTitle,
//       String callBody,
//       String profileImageUrl) async {
//     print("Creating Custom Call Notification");
//
//     // Ensure unique ID for the call notification
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
//         channelKey: 'call_channel',
//         title: callTitle,
//         body: callBody,
//         category: NotificationCategory.Call,
//         payload: {
//           'roomId': roomId,
//           'callerId': callerId,
//           'callType': callType,
//         },
//         notificationLayout: NotificationLayout.BigPicture,
//         autoDismissible: false,
//         locked: true,
//         color: Colors.deepPurple,
//         backgroundColor: Colors.white,
//       ),
//       actionButtons: [
//         NotificationActionButton(
//           key: 'ACCEPT_CALL',
//           label: 'Accept',
//           autoDismissible: false,
//           showInCompactView: true,
//         ),
//         NotificationActionButton(
//           key: 'REJECT_CALL',
//           label: 'Reject',
//           autoDismissible: true,
//           showInCompactView: true,
//         ),
//       ],
//     );
//   }
//
//
//   Future<void> _playRingtoneAndVibrate() async {
//     print("+++++++++++++++++++++++ Playing Ringtone and Vibration");
//     if ((await Vibration.hasVibrator()) ?? false) {
//       Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
//     }
//     await player.setAsset('assets/rington/rington.mp3');
//     player.play();
//   }
//
//
//   void handleMessage(BuildContext context, Map<String, dynamic>? payload,
//       {String action = ''}) async {
//     if (payload != null) {
//       String? roomId = payload['roomId'];
//       String? callType = payload['callType'];
//
//       print("+++++++++++++++++++++++ Handle Message with Action: $action");
//
//       // Stop vibration and ringtone
//       Vibration.cancel();
//       player.stop();
//
//       if (action == 'accept') {
//         print("+++++++++++++++++++++++ Accept Call Action Triggered");
//         Navigator.pushNamed(
//             context, callType == 'video' ? '/videoCallPage' : '/audioCallPage',
//             arguments: roomId);
//       } else if (action == 'reject') {
//         print("+++++++++++++++++++++++ Reject Call Action Triggered");
//         AwesomeNotifications().dismiss(1);
//       }
//     }
//   }
//
//   // Setup Firebase Messaging listeners
//   void setUpFirebaseNotifications(BuildContext context) {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("+++++++++++++++++++++++ Firebase OnMessage Triggered");
//       showNotification(message.data);
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print("+++++++++++++++++++++++ Firebase OnMessageOpenedApp Triggered");
//       handleMessage(context, message.data);
//     });
//
//
//
//
//
//     FirebaseMessaging.instance
//         .getInitialMessage()
//         .then((RemoteMessage? message) {
//       if (message != null) {
//         print("+++++++++++++++++++++++ Firebase Initial Message Triggered");
//         handleMessage(context, message.data);
//       }
//     });
//
//     // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }
// }
//   Future<void> _createMessageNotification(
//       String title, String body, String? imageUrl) async {
//     print("Showing message notification with title: $title and body: $body");
//
//     // Check if notification permission is granted
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       // Request permission to send notifications
//       bool granted = await AwesomeNotifications().requestPermissionToSendNotifications();
//       if (!granted) {
//         print("Notification permission not granted");
//         return;
//       }
//     }
//
//     // Create and display the message notification
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: 20,  // A unique ID for this notification
//         channelKey: 'message_channel',  // Use the message channel key
//         title: title,
//         body: body,
//         largeIcon: imageUrl,  // Set the user's profile picture, if available
//         notificationLayout: NotificationLayout.BigPicture,  // Use BigPicture style for larger icons
//         displayOnForeground: true,  // Display notification even when the app is in the foreground
//       ),
//     );
//   }
//
// // Custom Call Notification with Profile Picture
//   Future<void> _createCallNotification(
//       String roomId,
//       String callerId,
//       String callType,
//       String callTitle,
//       String callBody,
//       String profileImageUrl) async {
//     print("+++++++++++++++++++++++ Creating Custom Call Notification");
//     AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: 1,
//         // Unique notification ID
//         channelKey: 'call_channel',
//         title: callTitle,
//         // User's name
//         body: callBody,
//         // Call type: audio or video
//         category: NotificationCategory.Call,
//         // Important for call notifications
//         payload: {
//           'roomId': roomId,
//           'callerId': callerId,
//           'callType': callType,
//         },
//         notificationLayout: NotificationLayout.BigPicture,
//         // Custom layout with image
//         // bigPicture: profileImageUrl,
//         // Profile picture of the caller
//         autoDismissible: false,
//         // Cannot be dismissed manually
//         locked: true,
//         // Prevent swiping away the notification
//         color: Colors.deepPurple,
//         // Custom color for the notification
//         backgroundColor: Colors.white,
//         // Background color for contrast
//         // largeIcon: profileImageUrl, // Profile image as large icon
//         // soundSource: 'resource://raw/custom_ringtone', // Custom ringtone file
//       ),
//       actionButtons: [
//         NotificationActionButton(
//           key: 'ACCEPT_CALL',
//           label: 'Accept',
//           autoDismissible: false,
//           // Keeps notification even after action
//           showInCompactView: true,
//           // Displays in compact view (like in a call)
//           // buttonType: ActionButtonType.InputField, // You can customize button types if needed
//           // icon: 'resource://drawable/ic_accept_call',
//           // Custom accept icon
//         ),
//
//         NotificationActionButton(
//           key: 'REJECT_CALL',
//           label: 'Reject',
//           autoDismissible: true,
//           // Dismiss after reject action
//           showInCompactView: true,
//           // Compact view support
//           // icon: 'resource://drawable/ic_reject_call', // Custom reject icon
//         ),
//       ],
//     );
//   }

// Future<void> showCallNotification(
//     BuildContext context, Map<String, dynamic> message) async {
//   print("+++++++++++++++++++++++ Showing Call Notification");
//   String roomId = message['roomId'] ?? 'No Room ID';
//   String callerName = message['userId'] ?? 'Unknown Caller';
//   await getOppUser(callerName);
//
//   String callType = message['callType'] ?? 'audio';
//   String callTitle = user.value!.name;
//   String callBody =
//       callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//   // String callBody = 'Incoming ${callType == 'video' ? 'Video' : 'Audio'} call from ${user.value!.name}';
//
//   _playRingtoneAndVibrate();
//   listenToCallStatus(roomId);
//
//   // Show notification
//   await _createCallNotification(
//       roomId, callerName, callType, callTitle, callBody);
// }

// Play ringtone and vibrate the phone
// Create call notification
// Future<void> _createCallNotification(String roomId, String callerName,
//     String callType, String callTitle, String callBody) async {
//   print("+++++++++++++++++++++++ Creating Call Notification");
//   AwesomeNotifications().createNotification(
//     content: NotificationContent(
//       id: 1,
//       // Unique notification ID
//       channelKey: 'call_channel',
//       title: callTitle,
//       // 'Incoming Video Call' or 'Incoming Audio Call'
//       body: callBody,
//       // 'Incoming call from [Caller]'
//       category: NotificationCategory.Call,
//
//       payload: {
//         'roomId': roomId,
//         'callerName': callerName,
//         'callType': callType,
//       },
//
//       backgroundColor: Colors.white,
//       displayOnBackground: true,
//       wakeUpScreen: true,
//
//       notificationLayout: NotificationLayout.BigText,
//       // or Default
//       autoDismissible: false,
//       // Not dismissible manually
//       locked: true, // Locked to prevent dismissing
//     ),
//     actionButtons: [
//       NotificationActionButton(
//         key: 'ACCEPT_CALL',
//         label: 'Accept',
//         color: Colors.green,
//         autoDismissible: true,
//         // Ensures notification stays even after action
//         showInCompactView: true, // Displays in compact view like call UI
//       ),
//       NotificationActionButton(
//         key: 'REJECT_CALL',
//         label: 'Reject',
//         color: Colors.red,
//         autoDismissible: true,
//         // Allows dismissing after rejecting the call
//         showInCompactView: true,
//       ),
//     ],
//   );
//
//   // AwesomeNotifications().createNotification(
//   //   content: NotificationContent(
//   //     id: 1,
//   //     channelKey: 'call_channel',
//   //     title: callTitle,
//   //     body: callBody,
//   //     category: NotificationCategory.Call,
//   //     payload: {
//   //       'roomId': roomId,
//   //       'callerName': callerName,
//   //       'callType': callType,
//   //     },
//   //     notificationLayout: NotificationLayout.BigPicture,
//   //     autoDismissible: false,
//   //     locked: true,
//   //   ),
//   //   actionButtons: [
//   //     NotificationActionButton(
//   //       key: 'ACCEPT_CALL',
//   //       label: 'Accept',
//   //       autoDismissible: false,
//   //       showInCompactView: true,
//   //     ),
//   //     NotificationActionButton(
//   //       key: 'REJECT_CALL',
//   //       label: 'Reject',
//   //       autoDismissible: true,
//   //       showInCompactView: true,
//   //     ),
//   //   ],
//   // );
// }

// Handle notification actions
// Future<void> showNotification( Map<String, dynamic> message) async {
//   print("+++++++++++++++++++++++ Showing Notification");
//
//   String notificationType = message['notificationType'] ?? 'unknown';
//   String userId = message['userId'] ?? 'Unknown User';
//
//   // Fetch the opponent user's details (such as name and profile picture)
//   await getOppUser(userId);
//
//   String? profileImageUrl = user.value?.profilePhotoUrls[0] ??
//       'https://your-default-image-url.com/default_avatar.png';
//
//   if (notificationType == 'message') {
//     String messageContent = message['messageContent'] ?? 'No Content';
//     String messageTitle = user.value?.name ?? 'Unknown User';
//
//     // Create a message notification
//     await _createMessageNotification(
//       messageTitle,
//       messageContent,
//       profileImageUrl,
//     );
//   } else if (notificationType == 'call') {
//     String roomId = message['roomId'] ?? 'No Room ID';
//     String callType = message['callType'] ?? 'audio';
//     String callTitle = user.value?.name ?? 'Unknown Caller';
//     String callBody =
//     callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//
//     bool isOnCall = await UserRepository().getIsOnCallStatusForCurrentUser();
//
//     if (!isOnCall) {
//       // Navigate to CallAcceptDeclinePage if not already on call
//       Get.to(
//         CallAcceptDeclinePage(
//           user: user.value!,
//           callType: callType == 'video' ? CallType.video : CallType.audio,
//           callStatus: DuringCallStatus.ringing,
//           roomId: roomId,
//         ),
//       );
//       await UserRepository().updateIsOnCall(user.value!.uid, true);
//     } else {
//       // If already on a call, just show a call notification
//       await _createCallNotification(
//         roomId,
//         userId,
//         callType,
//         callTitle,
//         callBody,
//         profileImageUrl,
//       );
//     }
//   } else {
//     print("Unknown notification type");
//   }
// }

// Show incoming call notification
//
//   Future<void> showCallNotification(
//       BuildContext context, Map<String, dynamic> message) async {
//
//
//
//
//
//
//     print("+++++++++++++++++++++++ Showing Call Notification");
//     String roomId = message['roomId'] ?? 'No Room ID';
//     String callerId = message['userId'] ?? 'Unknown Caller';
//
//     // Fetch the opponent user's details (such as name and profile picture)
//     await getOppUser(callerId);
//
//     String callType = message['callType'] ?? 'audio';
//     String callTitle = user.value?.name ?? 'Unknown Caller';
//     String callBody =
//         callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//
//     // Customization: Profile picture and caller's details
//     String? profileImageUrl = user.value?.profilePhotoUrls[0] ??
//         'https://your-default-image-url.com/default_avatar.png';
//
//
//   bool isOnCall =   await UserRepository().getIsOnCallStatusForCurrentUser();
//
//     // Play ringtone and vibrate for the call notification
//     // _playRingtoneAndVibrate();
//     //
//     // // Listen to call status for updates
//     // listenToCallStatus(roomId);
//
//     // bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     //
//     // // If permission is not granted, request it
//     // if (!isAllowed) {
//     //   bool granted =
//     //       await AwesomeNotifications().requestPermissionToSendNotifications();
//     //   // If the user still denies permission, show a dialog to guide them to app settings
//     //   if (!granted) {
//     //     _showPermissionDeniedDialog(Get.context!);
//     //   } else {
//     //     print("Notifications Permission Granted");
//     //   }
//     // }
//
//
//
// if(!isOnCall) {
//   Get.to(
//       CallAcceptDeclinePage(
//         user: user.value!,
//         callType: callType == 'video' ? CallType.video : CallType.audio,
//         callStatus: DuringCallStatus.ringing,
//         roomId: roomId!,
//       )
//     // arguments: {
//     //   'user': user.value!,      // Pass the user model
//     //   'callType': callType == 'video'?CallType.video:CallType.audio,     // or CallType.audio based on your requirement
//     //   'callStatus': DuringCallStatus.accepted, // Set call status
//     //   'roomId': roomId!,  // If joining an existing room
//     // },
//   );
//   await UserRepository().updateIsOnCall(user.value!.uid, true);
// }
// else{
//   await _createCallNotification(
//       roomId,
//       callerId,
//       callType,
//       callTitle,
//       callBody,
//       profileImageUrl
//   );}

// Show customized call notification
// Get.toNamed(Routes.AUDIO_CALL_SCREEN);

// await _createCallNotification(
//     roomId,
//     callerId,
//     callType,
//     callTitle,
//     callBody,
//     profileImageUrl
// );
// }

// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   bool _isInitialized = false;
//   final AudioPlayer player = AudioPlayer();
//   Rxn<UserModel?> user = Rxn<UserModel?>(); // Reactive variable for user
//
//   // Initialize notifications
//   Future<void> initLocalNotifications(BuildContext context) async {
//     if (_isInitialized) return;
//
//     // Initialize Awesome Notifications
//     AwesomeNotifications().initialize(
//       'resource://mipmap/ic_launcher',
//       [
//         NotificationChannel(
//           channelKey: 'call_channel',
//           channelName: 'Call Notifications',
//           channelDescription: 'Notification channel for call actions',
//           defaultColor: const Color(0xFF9D50DD),
//           ledColor: Colors.white,
//           importance: NotificationImportance.Max,
//           channelShowBadge: true,
//           playSound: true,
//         ),
//       ],
//     );
//
//     _isInitialized = true;
//
//     // Listening for notification action taps
//     AwesomeNotifications().setListeners(
//       onActionReceivedMethod: (receivedAction) async {
//         String? roomId = receivedAction.payload?['roomId'];
//         String? callerId = receivedAction.payload?['userId'];
//         String? callType = receivedAction.payload?['callType'];
//
//
//         // Fetch opponent user data before navigating to the call screen
//         if (callerId != null) {
//           await getOppUser(callerId);
//         }
//
//         if (receivedAction.buttonKeyPressed == 'ACCEPT_CALL' && user.value != null) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => CallAcceptDeclinePage(
//                 user: user.value!,
//                 callStatus: DuringCallStatus.accepted,
//                 roomId: roomId!,
//                 callType: callType == 'video' ? CallType.video : CallType.audio,
//               ),
//             ),
//           );
//           AwesomeNotifications().dismiss(receivedAction.id!);
//
//         } else if (receivedAction.buttonKeyPressed == 'REJECT_CALL') {
//           AwesomeNotifications().dismiss(receivedAction.id!);
//         }
//       },
//     );
//   }
//
//   // Fetch user from Firestore and update the observable
//   Future<void> getOppUser(String userId) async {
//     print("Fetching Opponent User Data: $userId");
//     UserModel? fetchedUser = await UserRepository().getUserById(userId);
//     user.value = fetchedUser;
//     print("Opponent User Data Fetched: ${user.value}");
//   }
//
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     if (token == null) {
//       throw 'Failed to get device token';
//     }
//     return token;
//   }
//
//   // Show call notification
//   Future<void> showCallNotification(
//       BuildContext context, Map<String, dynamic> message) async {
//     String roomId = message['roomId'] ?? 'No Room ID';
//     String callerName = message['userId'] ?? 'Unknown Caller';
//     String callType = message['callType'] ?? 'audio';
//
//
//     print('O)))))))))))))))))))))))))))))))))))))))');
//     print(callerName);
//
//     String callTitle = callType == 'video'
//         ? 'Incoming Video Call'
//         : 'Incoming Audio Call';
//     String callBody = 'Incoming ${callType == 'video' ? 'Video' : 'Audio'} call from $callerName';
//
//     // Vibrate the phone
//     if ((await Vibration.hasVibrator()) ?? false) {
//       Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
//     }
//
//     // Play ringtone
//     await player.setAsset('assets/rington/rington.mp3');
//     player.play();
//
//     // Show persistent call notification
//     AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: 1,
//         channelKey: 'call_channel',
//         title: callTitle,
//         body: callBody,
//         category: NotificationCategory.Call,
//         payload: {
//           'roomId': roomId,
//           'callerName': callerName,
//           'callType': callType,
//         },
//         notificationLayout: NotificationLayout.Default,
//         autoDismissible: false,
//         locked: true,
//       ),
//       actionButtons: [
//         NotificationActionButton(
//           key: 'ACCEPT_CALL',
//           label: 'Accept',
//           autoDismissible: false,
//           showInCompactView: true,
//         ),
//         NotificationActionButton(
//           key: 'REJECT_CALL',
//           label: 'Reject',
//           autoDismissible: true,
//           showInCompactView: true,
//         ),
//       ],
//     );
//   }
//
//   // Handle notification actions
//   void handleMessage(BuildContext context, Map<String, dynamic>? payload,
//       {String action = ''}) async {
//     if (payload != null) {
//       String? roomId = payload['roomId'];
//       String? callType = payload['callType'];
//
//       // Stop vibration and ringtone
//       Vibration.cancel();
//       player.stop();
//
//       if (action == 'accept') {
//         // Navigate to call screen based on the call type
//         if (callType == 'video') {
//           Navigator.pushNamed(context, '/videoCallPage', arguments: roomId);
//         } else {
//           Navigator.pushNamed(context, '/audioCallPage', arguments: roomId);
//         }
//       } else if (action == 'reject') {
//         AwesomeNotifications().dismiss(1);
//       }
//     }
//   }
//
//   // Background and Foreground Notification Handlers
//   void setUpFirebaseNotifications(BuildContext context) {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       showCallNotification(context, message.data);
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       handleMessage(context, message.data);
//     });
//
//     FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//       if (message != null) {
//         handleMessage(context, message.data);
//       }
//     });
//
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }
// }
//
// // Background message handler
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print("Handling a background message: ${message.messageId}");
//   // You can call showCallNotification here if needed
// }

// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   final player = AudioPlayer();  // Ringtone player
//   AndroidInitializationSettings androidInitializationSettings =
//   const AndroidInitializationSettings('@mipmap/ic_launcher');
//   DarwinInitializationSettings iosInitializationSettings =
//   const DarwinInitializationSettings();
//   bool _isInitialized = false;
//
//   // Initialize local notifications
//   Future<void> initLocalNotifications(BuildContext context) async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Initialize Local Notifications Called");
//     if (_isInitialized) return;
//
//     var initializationSettings = InitializationSettings(
//       android: androidInitializationSettings,
//       iOS: iosInitializationSettings,
//     );
//
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse notificationResponse) {
//         print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ onDidReceiveNotificationResponse Triggered");
//         // Handle notification tap interaction
//         String? action = notificationResponse.actionId;
//         print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Action Received: $action");
//         if (action == 'ACCEPT_CALL') {
//           print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Call Accepted");
//           handleMessage(context, notificationResponse.payload, action: 'accept');
//         } else if (action == 'REJECT_CALL') {
//           print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Call Rejected");
//           handleMessage(context, notificationResponse.payload, action: 'reject');
//         }
//       },
//     );
//
//     _isInitialized = true;
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Local Notifications Initialized");
//   }
//
//   // Request notification permission
//   Future<void> requestNotificationPermission() async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Request Notification Permission");
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{ User granted permission');
//     } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
//       print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{ User granted provisional permission');
//     } else {
//       print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{ User denied permission');
//     }
//   }
//
//   // Firebase Initialization and Notification Listener
//   void firebaseInit(BuildContext context) {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Firebase Initialization Called");
//     initLocalNotifications(context);
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Message Received: ${message.data}");
//       if (Platform.isAndroid) {
//         showCallNotification(context, message);
//       } else if (Platform.isIOS) {
//         foregroundMessage();
//       }
//     });
//
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     setupInteractMessage(context);
//   }
//
//   static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//     print('Handling a background message: ${message.messageId}');
//   }
//
//
//
//   Future<void> showCallNotification(BuildContext context, RemoteMessage message) async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Show Call Notification Triggered");
//     String roomId = message.data['roomId'] ?? 'No Room ID';
//     String callerName = message.data['callerName'] ?? 'Unknown Caller';
//     String callType = message.data['callType'] ?? 'audio';  // Either 'audio' or 'video'
//
//     String callTitle = callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//     String callBody = 'Incoming ${callType == 'video' ? 'Video' : 'Audio'} call from $callerName';
//
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Call Details - roomId: $roomId, callerName: $callerName, callType: $callType");
//
//     // Vibrate the phone
//     if ((await Vibration.hasVibrator()) ?? false) {
//       print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Vibrating Phone");
//       // Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);  // Vibrate pattern
//       Vibration.cancel();
//       player.stop();
//     }
//
//     // Play ringtone
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Playing Ringtone");
//     await player.setAsset('assets/rington/rington.mp3'); // Replace with your ringtone asset
//     player.play();
//
//     // Define Android notification with actions
//     AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
//       'call_channel',
//       'Call Notifications',
//       channelDescription: 'Notification channel for call actions',
//       importance: Importance.max,
//       priority: Priority.high,
//       playSound: true,
//       ticker: 'ticker',
//       styleInformation: BigTextStyleInformation(
//         callBody,
//         contentTitle: callTitle,
//         htmlFormatContent: true,
//         htmlFormatContentTitle: true,
//       ),
//       autoCancel: false,  // Prevent auto-dismiss on tap
//       ongoing: true,  // Keep notification visible
//       enableLights: true,
//       enableVibration: true,
//       actions: <AndroidNotificationAction>[
//         AndroidNotificationAction('ACCEPT_CALL', 'Accept'),
//         AndroidNotificationAction('REJECT_CALL', 'Reject'),
//       ],
//     );
//
//     NotificationDetails notificationDetails = NotificationDetails(
//       android: androidNotificationDetails,
//     );
//
//
//
//
//
//     // Show persistent notification
//     await _flutterLocalNotificationsPlugin.show(
//       0,
//       callTitle,
//       callBody,
//       notificationDetails,
//
//       payload: jsonEncode({
//         'roomId': roomId,
//         'callerName': callerName,
//         'callType': callType,
//         'action': 'ACCEPT_CALL',
//       }),
//     );
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Call Notification Displayed");
//   }
//
//
//   Rxn<UserModel?> user = Rxn<UserModel?>();
//
//   // Fetch user from Firestore and update the observable
//   Future<void> getOppUser(String userId) async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Fetching Opponent User Data: $userId");
//     UserModel? fetchedUser = await UserRepository().getUserById(userId);
//     user.value = fetchedUser;
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Opponent User Data Fetched: ${user.value}");
//   }
//
//   // Handle actions from the notification (Accept/Reject)
//   void handleMessage(BuildContext context, String? payload, {String action = ''}) async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Handle Message Triggered: Action - $action, Payload - $payload");
//     if (payload != null) {
//       Map<String, dynamic> data = jsonDecode(payload);
//       String? roomId = data['roomId'];
//       String? callType = data['callType'];
//
//       // Stop vibration and ringtone
//       Vibration.cancel();
//       player.stop();
//       print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Vibration and Ringtone Stopped");
//
//       if (action == 'accept') {
//         // Handle Accept Call
//         await getOppUser('USER_ID');
//         if (callType == 'video') {
//           print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Navigating to Video Call Page");
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => CallAcceptDeclinePage(
//                 user: user.value!,
//                 callType: CallType.video,
//                 callStatus: DuringCallStatus.accepted,
//                 roomId: roomId,
//               ),
//             ),
//           );
//         } else {
//           print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Navigating to Audio Call Page");
//           Navigator.pushNamed(context, '/audioCallPage', arguments: {
//             'roomId': roomId,
//             'callStatus': 'accepted',
//           });
//         }
//       } else if (action == 'reject') {
//         // Handle Reject Call
//         print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Call Rejected, Canceling Notification");
//         _flutterLocalNotificationsPlugin.cancel(0);  // Dismiss the notification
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
//
//   Future<void> setupInteractMessage(BuildContext context) async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Setup Interaction Message");
//     RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {
//       handleMessage(context, jsonEncode(initialMessage.data));
//     }
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Message Opened From Background");
//       handleMessage(context, jsonEncode(message.data));
//     });
//   }
//
//   // Get device token for Firebase messaging
//   Future<String> getDeviceToken() async {
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Fetching Device Token");
//     String? token = await messaging.getToken();
//     if (token == null) {
//       return Future.error('Failed to get device token');
//     }
//     print("{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Device Token Fetched: $token");
//     return token;
//   }
// }

// import 'package:ability_amore/app/modules/chateDetailScreen/views/calling_page.dart';
// import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
// import 'package:ability_amore/app/repository/userRepository.dart';
// import 'package:ability_amore/app/utils/constants/enums.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:get/get.dart';
// import 'package:vibration/vibration.dart';
// import 'package:just_audio/just_audio.dart'; // For playing ringtone
// import 'dart:convert';
// import 'dart:io';
//
// class NotificationServices {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   final player = AudioPlayer();  // Ringtone player
//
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
//         // Handle notification tap interaction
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
//   static Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     print('Handling a background message: ${message.messageId}');
//   }
//
//
//   // Show call notification with vibration and ringtone
//   Future<void> showCallNotification(BuildContext context, RemoteMessage message) async {
//     print('_____________________________________________');
//     print(message.data);
//     String roomId = message.data['roomId'] ?? 'No Room ID';
//     String callerName = message.data['userId'] ?? 'Unknown Caller';
//     String callType = message.data['callType'] ?? 'audio';  // Either 'audio' or 'video'
//     String callTitle = callType == 'video' ? 'Incoming Video Call' : 'Incoming Audio Call';
//     String callBody = 'Incoming ${callType == 'video' ? 'Video' : 'Audio'} call from $callerName';
//    print(roomId);
//    print(callerName);
//    print(callType);
//    print(callTitle);
//    print(callBody);
//
//     // Vibrate the phone
//     if ((await Vibration.hasVibrator()) ?? false) {
//       Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);  // Vibrate pattern
//     }
//
//     // Play ringtone
//     await player.setAsset('assets/rington/rington.mp3'); // Replace with your ringtone asset
//     player.play();
//
//     // Define Android notification with actions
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
//         callBody,
//         contentTitle: callTitle,
//         htmlFormatContent: true,
//         htmlFormatContentTitle: true,
//       ),
//       autoCancel: false,  // Prevent auto-dismiss on tap
//       ongoing: true,  // Keep notification visible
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
//     // Show persistent notification
//     await _flutterLocalNotificationsPlugin.show(
//       0,
//       callTitle,
//       callBody,
//       notificationDetails,
//       payload: jsonEncode({
//         'roomId': roomId,
//         'callerName': callerName,
//         'callType': callType,
//         'action': 'incoming_call',
//       }),
//     );
//   }
//   Rxn<UserModel?> user = Rxn<UserModel?>();
//
//   // Fetch user from Firestore and update the observable
//   Future<void> getOppUser(String userId) async {
//     UserModel? fetchedUser = await UserRepository().getUserById(userId);
//     user.value = fetchedUser;
//   }
//
//   // Handle actions from the notification (Accept/Reject)
//   void handleMessage(BuildContext context, String? payload) async{
//     if (payload != null) {
//       Map<String, dynamic> data = jsonDecode(payload);
//       String? roomId = data['roomId'];
//       String? action = data['action'];
//       String? callType = data['callType'];  // Determine if it's audio or video
//       // Stop vibration and ringtone
//       Vibration.cancel();
//       player.stop();
//       print("_+++++++++++++++++++++++++++++++++");
//
//       if (action == 'ACCEPT_CALL') {
//
//
//   await getOppUser('0LO87bepK0g37UMa76UWYolgzoH3');
//         // Navigate to the appropriate call page based on call type
//         if (callType == 'video') {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => CallAcceptDeclinePage(
//                 user: user.value!,
//                 callType: CallType.video,
//                 callStatus: DuringCallStatus.accepted,
//                 roomId: roomId,
//                 // Optional, if you want to handle it
//               ),
//             ),
//           );
//
//         } else {
//           Navigator.pushNamed(context, '/audioCallPage', arguments: {
//             'roomId': roomId,
//             'callStatus': 'accepted',
//           });
//         }
//       } else if (action == 'REJECT_CALL') {
//         // Handle rejection of the call
//         print('Call Rejected');
//         // Stop the notification
//         _flutterLocalNotificationsPlugin.cancel(0);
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
//
//   Future<void> setupInteractMessage(BuildContext context) async {
//     RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {
//       handleMessage(context, jsonEncode(initialMessage.data));
//     }
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       handleMessage(context, jsonEncode(message.data));
//     });
//   }
//
//   // Get device token for Firebase messaging
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     if (token == null) {
//       return Future.error('Failed to get device token');
//     }
//     return token;
//   }
// }
