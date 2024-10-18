// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
//
// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();
//
//   factory NotificationService() {
//     return _instance;
//   }
//
//   NotificationService._internal();
//
//   Future<void> initializeNotifications() async {
//     AwesomeNotifications().initialize(
//       'resource://drawable/res_app_icon', // Replace with your app icon
//       [
//         NotificationChannel(
//           channelKey: 'call_channel',
//           channelName: 'Incoming Call Notifications',
//           channelDescription: 'Channel for incoming call notifications',
//           defaultColor: const Color(0xFF9D50DD),
//           ledColor: Colors.white,
//           importance: NotificationImportance.Max,
//           channelShowBadge: true,
//           locked: true, // Ensures the notification can't be dismissed
//         ),
//       ],
//     );
//
//     // Set listeners for notification actions
//     AwesomeNotifications().setListeners(
//       onActionReceivedMethod: (receivedAction) async {
//         // Call handler for accept/reject buttons
//         handleNotificationAction(receivedAction);
//       },
//     );
//   }
//
//   void showIncomingCallNotification(String roomId, String callType, String userID, String callerName) {
//     AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: 10,
//         channelKey: 'call_channel',
//         title: 'Incoming Call',
//         body: '$callerName is calling...',
//         notificationLayout: NotificationLayout.Default,
//         wakeUpScreen: true,
//         fullScreenIntent: true,
//         category: NotificationCategory.Call,
//         payload: {
//           'roomId': roomId,
//           'callType': callType,
//           'userID': userID,
//         },
//       ),
//       actionButtons: [
//         NotificationActionButton(
//           key: 'ACCEPT_CALL',
//           label: 'Accept',
//           color: Colors.green,
//         ),
//         NotificationActionButton(
//           key: 'REJECT_CALL',
//           label: 'Reject',
//           color: Colors.red,
//         ),
//       ],
//     );
//   }
//
//   void handleNotificationAction(ReceivedAction receivedAction) {
//     String? roomId = receivedAction.payload?['roomId'];
//     String? callType = receivedAction.payload?['callType'];
//     String? userID = receivedAction.payload?['userID'];
//     bool accepted = false;
//
//     if (receivedAction.buttonKeyPressed == 'ACCEPT_CALL') {
//       accepted = true;
//     } else if (receivedAction.buttonKeyPressed == 'REJECT_CALL') {
//       accepted = false;
//     }
//
//     // Perform the callback or business logic for accept/reject
//     if (roomId != null && callType != null && userID != null) {
//       if (accepted) {
//         print('Call accepted: roomId: $roomId, callType: $callType, userID: $userID');
//         // Add logic for accepting the call
//       } else {
//         print('Call rejected');
//         // Add logic for rejecting the call
//       }
//     }
//   }
// }
