// import 'dart:async';
// import 'package:ability_amore/app/repository/auth_repository.dart';
// import 'package:ability_amore/app/repository/userRepository.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:get/get.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:ability_amore/app/data/services/webrtc_manager.dart';
// import 'package:ability_amore/app/commanModels/userModel.dart';
// import 'package:ability_amore/app/utils/constants/enums.dart';
// import 'package:proximity_sensor/proximity_sensor.dart';
// import 'package:rxdart/rxdart.dart';
//
// import 'package:vibration/vibration.dart';
// import 'package:wakelock_plus/wakelock_plus.dart';
//
// class CallController extends GetxController {
//   late DuringCallStatus callStatus;
//   var isCallRinging = false.obs;
//   var isOppViewBig = true.obs;
//   var isMicMuted = false.obs;
//   var isFrontCamera = true.obs;
//   var isSpeakerEnabled = false.obs;
//   var isCallEnded = false.obs;
//   var isBottomViewShow = true.obs;
//   var isCallActive = false.obs;
//   var floatingVideoPosition = Offset(25, 25).obs;
//   var seconds = 0.obs;
//
//   Timer? timer;
//   final double floatingVideoWidth = Get.width * 0.37;
//   final double floatingVideoHeight = Get.height * 0.25;
//   final double buttonHeight = Get.height * 0.15;
//   final AudioPlayer player = AudioPlayer();
//   late StreamSubscription<int> _proximitySubscription;
//
//   String? roomId;
//   User? currentUser;
//   WebRtcManager webrtcService = WebRtcManager();
//   final RTCVideoRenderer localRenderer = RTCVideoRenderer();
//   final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();
//
//   final UserModel user;
//   final CallType callType;
//   final DuringCallStatus? initialCallStatus;
//   final String? initialRoomId;
//
//   CallController({
//     required this.user,
//     this.initialCallStatus,
//     required this.callType,
//     this.initialRoomId,
//   }) {
//     callStatus = initialCallStatus ?? DuringCallStatus.calling;
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     _initializeController();
//   }
//
//   Future<void> _initializeController() async {
//     await getCurrentUser();
//     callStatus = initialCallStatus ?? DuringCallStatus.calling;
//     await _checkAndRequestPermissions();
//     _listenToProximitySensor();
//   }
//
//   Future<void> getCurrentUser() async {
//     try {
//       currentUser = await FirebaseAuthService().getCurrentUser();
//     } catch (e) {
//       print("Error getting current user: $e");
//     }
//   }
//
//   void _listenToProximitySensor() {
//     _proximitySubscription = ProximitySensor.events
//         .debounceTime(Duration(milliseconds: 500))
//         .listen((event) {
//       if (event > 0) {
//         WakelockPlus.disable();
//       } else {
//         WakelockPlus.enable();
//       }
//     });
//   }
//
//   @override
//   void onClose() {
//     _disposeResources();
//     super.onClose();
//   }
//
//   void _disposeResources() {
//     if (!isCallEnded.value) {
//       isCallEnded.value = true;
//       webrtcService.hangUp(localRenderer);
//       timer?.cancel();
//       localRenderer.dispose();
//       remoteRenderer.dispose();
//       _proximitySubscription.cancel();
//     }
//   }
//
//   Future<void> _checkAndRequestPermissions() async {
//     List<Permission> permissionsRequired = callType == CallType.audio
//         ? [Permission.microphone]
//         : [Permission.camera, Permission.microphone];
//
//     Map<Permission, PermissionStatus> statuses =
//         await permissionsRequired.request();
//     bool allGranted = statuses.values.every((status) => status.isGranted);
//
//     if (allGranted) {
//       await _initializeWebRTC();
//     } else {
//       _showPermissionDeniedDialog(
//         permanentlyDenied:
//             statuses.values.any((status) => status.isPermanentlyDenied),
//       );
//     }
//   }
//
//   void _showPermissionDeniedDialog({required bool permanentlyDenied}) {
//     showDialog(
//       context: Get.context!,
//       builder: (context) {
//         return AlertDialog(
//           title: Text('Permissions Required'),
//           content: Text(permanentlyDenied
//               ? 'Please enable the necessary permissions in the app settings to use this feature.'
//               : 'This feature requires access to your camera and microphone. Please allow the permissions.'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 if (permanentlyDenied) {
//                   openAppSettings();
//                 }
//                 Get.back();
//               },
//               child: Text(permanentlyDenied ? 'Open Settings' : 'Retry'),
//             ),
//             TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
//           ],
//         );
//       },
//     );
//   }
//
//   Future<void> _initializeWebRTC() async {
//     await _initializeRenderers();
//     await _setupMediaBasedOnCallType();
//
//     if (callStatus == DuringCallStatus.calling) {
//       await _handleOutgoingCall();
//     } else if (callStatus == DuringCallStatus.ringing) {
//       // _playRingtoneAndVibrate();
//     } else if (callStatus == DuringCallStatus.accepted) {
//       await _joinRoom();
//     }
//
//
//     listenToCallStatus(roomId!);
//   }
//
//   Future<void> _initializeRenderers() async {
//     await localRenderer.initialize();
//     await remoteRenderer.initialize();
//   }
//
//   Future<void> _setupMediaBasedOnCallType() async {
//     if (callType == CallType.audio) {
//       await webrtcService.openMicrophoneOnly(localRenderer, remoteRenderer);
//       toggleSpeaker();
//     } else {
//       await webrtcService.openUserMedia(localRenderer, remoteRenderer);
//       toggleSpeaker();
//     }
//   }
//
//   Future<void> _handleOutgoingCall() async {
//     roomId = await webrtcService.createRoom(remoteRenderer, Get.context!);
//     await getCurrentUser();
//     if (currentUser != null && user.fcmToken.isNotEmpty) {
//       sendNotification(
//         fcmToken: user.fcmToken,
//         roomId: roomId!,
//         userId: currentUser!.uid,
//         callType: callType == CallType.video ? 'video' : 'audio',
//       );
//     }
//   }
//
//   Future<void> _joinRoom() async {
//     roomId = initialRoomId;
//     await webrtcService.joinRoom(roomId!, remoteRenderer, Get.context!);
//   }
//
//   void listenToCallStatus(String roomId) {
//     FirebaseFirestore.instance
//         .collection('rooms')
//         .doc(roomId)
//         .snapshots()
//         .listen((snapshot) {
//       if (!snapshot.exists || snapshot.data()?['callEnded'] == true) {
//         isCallEnded.value = true;
//         Get.back();
//         Vibration.cancel();
//         player.stop();
//       }
//     });
//   }
//
//   // Future<void> _playRingtoneAndVibrate() async {
//   //   try {
//   //     RingerModeStatus ringerStatus = await SoundMode.ringerModeStatus;
//   //     if (ringerStatus == RingerModeStatus.normal) {
//   //       await player.setAsset('assets/rington/rington.mp3');
//   //       player.play();
//   //     }
//   //     bool? hasVibrator = await Vibration.hasVibrator();
//   //     if (ringerStatus != RingerModeStatus.silent && hasVibrator == true) {
//   //       Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
//   //     }
//   //   } catch (e) {
//   //     print("Error playing ringtone: $e");
//   //   }
//   // }
//
//   Future<void> acceptCall(BuildContext context) async {
//     try {
//       callStatus = DuringCallStatus.accepted;
//       roomId = initialRoomId;
//
//       Vibration.cancel();
//       player.stop();
//
//       await webrtcService.joinRoom(roomId!, remoteRenderer, context);
//     } catch (e) {
//       print("Error accepting call: $e");
//     }
//   }
//
//   Future<void> rejectCall() async {
//     isCallEnded.value = true;
//     DocumentReference roomRef =
//         FirebaseFirestore.instance.collection('rooms').doc(initialRoomId);
//     try {
//       await roomRef.update({'callEnded': true}).then((value) => Get.back());
//       UserRepository().updateIsOnCall(user.uid, false);
//       UserRepository().updateIsOnCall(currentUser!.uid, false);
//     } catch (e) {
//       print("Error rejecting call: $e");
//     }
//   }
//
//   void toggleMic() {
//     isMicMuted.value = !isMicMuted.value;
//     webrtcService.localStream?.getAudioTracks().forEach((track) {
//       track.enabled = !isMicMuted.value;
//     });
//   }
//
//   void switchCamera() {
//     localRenderer.srcObject?.getVideoTracks().forEach((track) {
//       Helper.switchCamera(track);
//       isFrontCamera.value = !isFrontCamera.value;
//     });
//   }
//
//   void toggleSpeaker() {
//     isSpeakerEnabled.value = !isSpeakerEnabled.value;
//     Helper.setSpeakerphoneOn(isSpeakerEnabled.value);
//   }
//
//   Future<void> sendNotification({
//     required String fcmToken,
//     required String roomId,
//     required String userId,
//     required String callType,
//   }) async {
//     if (fcmToken.isEmpty) return;
//     try {
//       var headers = {'Content-Type': 'application/json'};
//       var request = http.Request(
//           'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));
//       request.body = json.encode({
//         "token": fcmToken,
//         "roomId": roomId,
//         "userId": userId,
//         "callType": callType,
//         "notificationType": "call",
//       });
//       request.headers.addAll(headers);
//
//       var response = await request.send();
//       if (response.statusCode != 200) print(response.reasonPhrase);
//     } catch (e) {
//       print("Error sending notification: $e");
//     }
//   }
//
//   void startCallTimer() {
//     isCallActive.value = true;
//     timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       seconds.value++;
//     });
//   }
//
//   void stopCallTimer() {
//     isCallActive.value = false;
//     timer?.cancel();
//   }
//
//   String formatDuration(int seconds) {
//     int hours = seconds ~/ 3600;
//     int minutes = (seconds % 3600) ~/ 60;
//     int secs = seconds % 60;
//     return [if (hours > 0) hours, minutes, secs]
//         .map((segment) => segment.toString().padLeft(2, '0'))
//         .join(':');
//   }
//
//   void updateFloatingVideoPosition(Offset delta) {
//     double newDx = floatingVideoPosition.value.dx + delta.dx;
//     double newDy = floatingVideoPosition.value.dy + delta.dy;
//     newDx = newDx.clamp(0, Get.width - floatingVideoWidth);
//     newDy = newDy.clamp(0, Get.height - floatingVideoHeight - buttonHeight);
//     floatingVideoPosition.value = Offset(newDx, newDy);
//   }
//
//   void toggleVideoSize() {
//     isOppViewBig.value = !isOppViewBig.value;
//   }
// }
//
// // class CallController extends GetxController {
// //   late DuringCallStatus callStatus;
// //   var isCallRinging = false.obs;
// //   var isOppViewBig = true.obs;
// //   var isMicMuted = false.obs;
// //   var isFrontCamera = true.obs;
// //   var isSpeakerEnabled = false.obs;
// //   var isCallEnded = false.obs;
// //   Timer? timer;
// //   var isBottomViewShow = true.obs;
// //   var seconds = 0.obs;
// //   var isCallActive = false.obs;
// //   var floatingVideoPosition = Offset(25, 25).obs;
// //   final double floatingVideoWidth = width * 0.37;
// //   final double floatingVideoHeight = height * 0.25;
// //   final double buttonHeight = Get.height * 0.15;
// //   final AudioPlayer player = AudioPlayer();
// //   late StreamSubscription<int> _proximitySubscription;
// //
// //   String? roomId;
// //   User? currentUser;
// //   WebRtcManager webrtcService = WebRtcManager();
// //   final RTCVideoRenderer localRenderer = RTCVideoRenderer();
// //   final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();
// //
// //   UserModel user;
// //   DuringCallStatus? initialCallStatus;
// //   CallType callType;
// //   String? initialRoomId;
// //   Future getCurrentUser() async {
// //     try {
// //       FirebaseAuthService().getCurrentUser().then((value) {
// //         currentUser = value;
// //       });
// //     } catch (e) {}
// //   }
// //
// //
// //   CallController({
// //     required this.user,
// //     this.initialCallStatus,
// //     required this.callType,
// //     this.initialRoomId,
// //   });
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     getCurrentUser();
// //     callStatus = initialCallStatus ?? DuringCallStatus.calling;
// //     checkAndRequestPermissions();
// //     _listenToProximitySensor();
// //   }
// //
// //   void _listenToProximitySensor() {
// //     _proximitySubscription = ProximitySensor.events.listen((event) {
// //       if (event > 0) {
// //         WakelockPlus.disable();
// //       } else {
// //         WakelockPlus.enable();
// //       }
// //     });
// //   }
// //
// //
// //   @override
// //   void onClose() {
// //     if (!isCallEnded.value) {
// //       isCallEnded.value = true;
// //       webrtcService.hangUp(localRenderer);
// //       timer?.cancel();
// //       localRenderer.dispose();
// //       remoteRenderer.dispose();
// //     }
// //     _proximitySubscription.cancel();
// //
// //     super.onClose();
// //   }
// //
// //
// //
// //
// //
// //   void listenToCallStatus(String roomId) {
// //     print('______________________________________________');
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc(roomId);
// //     roomRef.snapshots().listen((snapshot) {
// //       if (!snapshot.exists || snapshot.data() == null) {
// //         print('Room document no longer exists or is null');
// //         return;
// //       }
// //       if (!snapshot.exists) return;
// //       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
// //       // Check if the call has ended
// //       // Check if call ended
// //       if (data['callEnded'] == true) {
// //         print('The other user has ended the call');
// //         // await hangUp(remoteRenderer);
// //         isCallEnded.value = true;
// //         Get.back();
// //         Vibration.cancel();
// //         player.stop();
// //         // AwesomeNotifications().dismiss(1); // Assuming the notification ID is 1
// //         print("+++++++++++++++++++++++ Call Ended, Dismissing Notification");
// //
// //         // End the call on the current device
// //       }
// //     });
// //   }
// //
// //   Future<void> _playRingtoneAndVibrate() async {
// //     try {
// //       RingerModeStatus ringerStatus = await SoundMode.ringerModeStatus;
// //       print("Current ringer mode: $ringerStatus");
// //
// //       if (ringerStatus == RingerModeStatus.silent) {
// //         // If the phone is in silent mode, do nothing
// //         print("Phone is in silent mode, not playing any sound or vibration.");
// //         return;
// //       }
// //
// //       if (ringerStatus == RingerModeStatus.vibrate) {
// //         // If the phone is in vibration mode, only play vibration
// //         if ((await Vibration.hasVibrator()) ?? false) {
// //           Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
// //           print("Phone is in vibrate mode, playing vibration.");
// //         }
// //       } else if (ringerStatus == RingerModeStatus.normal) {
// //         // If the phone is in normal mode, play both ringtone and vibration
// //         if ((await Vibration.hasVibrator()) ?? false) {
// //           Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
// //           print("Phone is in normal mode, playing vibration.");
// //         }
// //         // Play the ringtone
// //         await player.setAsset('assets/rington/rington.mp3');
// //         player.play();
// //         print("Phone is in normal mode, playing ringtone.");
// //       }
// //     } catch (e) {
// //       print("Error checking ringer mode: $e");
// //     }
// //   }
// //
// //   Future<void> checkAndRequestPermissions() async {
// //     List<Permission> permissionsRequired = [];
// //
// //     // Determine the required permissions based on the call type
// //     if (callType == CallType.audio) {
// //       permissionsRequired.add(Permission.microphone);
// //     } else if (callType == CallType.video) {
// //       permissionsRequired.addAll([Permission.camera, Permission.microphone]);
// //     }
// //
// //     // Request the permissions
// //     Map<Permission, PermissionStatus> statuses = await permissionsRequired.request();
// //
// //     // Check if all permissions are granted
// //     bool allGranted = statuses.values.every((status) => status.isGranted);
// //
// //     if (allGranted) {
// //       initializeWebRTC(); // Proceed with initializing WebRTC
// //     } else {
// //       // Check if any permissions are permanently denied
// //       bool anyPermanentlyDenied = statuses.values.any((status) => status.isPermanentlyDenied);
// //
// //       if (anyPermanentlyDenied) {
// //         // Show a dialog directing the user to app settings
// //         _showPermissionDeniedDialog(permanentlyDenied: true);
// //       } else {
// //         // Show a dialog explaining why the permissions are needed and retry
// //         _showPermissionDeniedDialog(permanentlyDenied: false);
// //       }
// //     }
// //   }
// //
// // // Helper method to show permission denied dialog
// //   void _showPermissionDeniedDialog({required bool permanentlyDenied}) {
// //     showDialog(
// //       context: Get.context!,
// //       builder: (context) {
// //         return AlertDialog(
// //           title: Text('Permissions Required'),
// //           content: Text(
// //             permanentlyDenied
// //                 ? 'Please enable the necessary permissions in the app settings to use this feature.'
// //                 : 'This feature requires access to your camera and microphone. Please allow the permissions.',
// //           ),
// //           actions: [
// //             if (permanentlyDenied)
// //               TextButton(
// //                 onPressed: () {
// //                   openAppSettings(); // Navigate to app settings
// //                   Get.back();
// //                 },
// //                 child: Text('Open Settings'),
// //               ),
// //             if (!permanentlyDenied)
// //               TextButton(
// //                 onPressed: () async {
// //                   Get.back();
// //                   // Retry requesting permissions
// //                   await checkAndRequestPermissions();
// //                 },
// //                 child: Text('Retry'),
// //               ),
// //             TextButton(
// //               onPressed: () {
// //                 Get.back();
// //                 Get.back();
// //               },
// //               child: Text('Cancel'),
// //             ),
// //           ],
// //
// //         );
// //       },
// //     );
// //   }
// //
// //   Future<void> initializeWebRTC() async {
// //     try {
// //       await localRenderer.initialize();
// //       await remoteRenderer.initialize();
// //       print('||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||');
// //       webrtcService.onAddRemoteStream = (MediaStream stream) {
// //         remoteRenderer.srcObject = stream;
// //         isCallRinging.value = true;
// //         startCallTimer();
// //       };
// //       if (callType == CallType.audio) {
// //         // Open only the microphone for audio calls
// //         await webrtcService.openMicrophoneOnly(localRenderer, remoteRenderer);
// //         isSpeakerEnabled.value = true;
// //         toggleSpeaker();
// //       }
// //       else if (callType == CallType.video) {
// //         // Open both the camera and microphone for video calls
// //         await webrtcService.openUserMedia(localRenderer, remoteRenderer);
// //         isSpeakerEnabled.value = false;
// //         toggleSpeaker();
// //       }
// //       // await webrtcService.openUserMedia(localRenderer, remoteRenderer);
// //       localRenderer.srcObject = webrtcService.localStream;
// //       isCallRinging.value = false;
// //       if (callStatus == DuringCallStatus.calling) {
// //         roomId = await webrtcService.createRoom(remoteRenderer, Get.context!);
// //         await getCurrentUser();
// //         print(user.uid);
// //         print(currentUser!.uid);
// //         UserRepository().updateIsOnCall(currentUser!.uid, true);
// //         print('***////////////////////************************//////////////');
// //         if (currentUser != null && user.fcmToken.isNotEmpty) {
// //           print("{{{{{{{{{{{{{{{{))))))))))))))))))))))))))}}}}}}}}}}}}}}}}");
// //           sendNotification(
// //               fcmToken: user.fcmToken,
// //               roomId: roomId!,
// //               userId: currentUser!.uid,
// //               callType: callType == CallType.video ? 'video' : 'audio');
// //         } else {}
// //       } else if (callStatus == DuringCallStatus.ringing) {
// //
// //         roomId = initialRoomId;
// //         _playRingtoneAndVibrate();
// //
// //       }
// //
// //
// //       else if(callStatus == DuringCallStatus.accepted){
// //         roomId = initialRoomId;
// //
// //         await webrtcService.joinRoom(roomId!, remoteRenderer, Get.context!);
// //
// //
// //       }
// //
// //
// //
// //       listenToCallStatus(roomId!);
// //
// //
// //     } catch (e) {
// //       print("Error during WebRTC initialization: $e");
// //     }
// //   }
// //   Future acceptCall(BuildContext context) async {
// //     try {
// //       callStatus = DuringCallStatus.accepted;
// //       roomId = initialRoomId;
// //
// //       Vibration.cancel();
// //       player.stop();
// //
// //
// //       await webrtcService.joinRoom(roomId!, remoteRenderer, context);
// //     } catch (e) {}
// //   }
// //   Future<void> rejectCall() async {
// //     print("____________________");
// //     isCallEnded.value = true;
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc(initialRoomId);
// //     try {
// //       // Update the room to set callEnded to true
// //       await roomRef.update({
// //         'callEnded': true,
// //       }).then((value) {
// //         Get.back();
// //       });
// //       UserRepository().updateIsOnCall(user.uid, false);
// //       UserRepository().updateIsOnCall(currentUser!.uid, false);
// //       print('************************************');
// //       print('Updated room with callEnded = true');
// //     } catch (e) {
// //       print('Error updating room to end call: $e');
// //     }
// //   }
// //
// //   void toggleMic() {
// //     isMicMuted.value = !isMicMuted.value;
// //     webrtcService.localStream?.getAudioTracks().forEach((track) {
// //       track.enabled = !isMicMuted.value;
// //     });
// //   }
// //
// //   void switchCamera() {
// //     localRenderer.srcObject?.getVideoTracks().forEach((track) {
// //       Helper.switchCamera(track);
// //       isFrontCamera.value = !isFrontCamera.value;
// //     });
// //   }
// //
// //   void toggleSpeaker() {
// //     isSpeakerEnabled.value = !isSpeakerEnabled.value;
// //     Helper.setSpeakerphoneOn(isSpeakerEnabled.value);
// //   }
// //
// //   Future sendNotification(
// //       {required String fcmToken,
// //       required String roomId,
// //       required String userId,
// //       required String callType}) async {
// //     try {
// //       if (fcmToken.isEmpty) {
// //         print("FCM token is empty, skipping notification.");
// //         return;
// //       }
// //       var headers = {'Content-Type': 'application/json'};
// //       var request = http.Request(
// //           'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));
// //
// //       print('__________/////////////////////////***************');
// //
// //       request.body = json.encode({
// //         "token": fcmToken,
// //         "roomId": roomId,
// //         "userId": userId,
// //         "callType": callType,
// //         "notificationType": "call",
// //       });
// //
// //
// //
// //       request.headers.addAll(headers);
// //       print("22222222222222222");
// //
// //       http.StreamedResponse response = await request.send();
// //       print("-----------------------------++++++++++++++++++");
// //
// //       if (response.statusCode == 200) {
// //         print(await response.stream.bytesToString());
// //       } else {
// //         print(response.reasonPhrase);
// //       }
// //     } catch (e) {
// //       print(e.toString());
// //       print(
// //           '{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{P}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}');
// //     }
// //   }
// //
// //
// //
// //   void startCallTimer() {
// //     isCallActive.value = true;
// //     timer = Timer.periodic(Duration(seconds: 1), (timer) {
// //       seconds.value++;
// //     });
// //   }
// //
// //   void stopCallTimer() {
// //     isCallActive.value = false;
// //     timer?.cancel();
// //   }
// //
// //   String formatDuration(int seconds) {
// //     int hours = seconds ~/ 3600;
// //     int minutes = (seconds % 3600) ~/ 60;
// //     int secs = seconds % 60;
// //     return [if (hours > 0) hours, minutes, secs]
// //         .map((segment) => segment.toString().padLeft(2, '0'))
// //         .join(':');
// //   }
// //
// //   void updateFloatingVideoPosition(Offset delta) {
// //     double newDx = floatingVideoPosition.value.dx + delta.dx;
// //     double newDy = floatingVideoPosition.value.dy + delta.dy;
// //
// //     if (newDx < 0) newDx = 0;
// //     if (newDy < 0) newDy = 0;
// //     if (newDx > Get.width - floatingVideoWidth)
// //       newDx = Get.width - floatingVideoWidth;
// //     if (newDy > Get.height - floatingVideoHeight - buttonHeight)
// //       newDy = Get.height - floatingVideoHeight - buttonHeight;
// //
// //     floatingVideoPosition.value = Offset(newDx, newDy);
// //   }
// //
// //   // Toggle between large and small video views
// //   void toggleVideoSize() {
// //     isOppViewBig.value = !isOppViewBig.value;
// //   }
// // }
//
// // Future<void> _playRingtoneAndVibrate() async {
// //   print("+++++++++++++++++++++++ Playing Ringtone and Vibration");
// //   if ((await Vibration.hasVibrator()) ?? false) {
// //     Vibration.vibrate(pattern: [500, 1000, 500, 2000], repeat: 0);
// //   }
// //   await player.setAsset('assets/rington/rington.mp3');
// //   player.play();
// // }
//
// // Future<void> checkAndRequestPermissions() async {
// //   var statusCamera = await Permission.camera.status;
// //   var statusMic = await Permission.microphone.status;
// //
// //   if (!statusCamera.isGranted) await Permission.camera.request();
// //   if (!statusMic.isGranted) await Permission.microphone.request();
// //
// //   if (await Permission.camera.isGranted && await Permission.microphone.isGranted) {
// //     initializeWebRTC();
// //   } else {
// //     print('Permissions are required to use this feature.');
// //   }
// // }
//
// // Future<void> checkAndRequestPermissions() async {
// //   // Check call type to determine what permissions are needed
// //   if (callType == CallType.audio) {
// //     // Only microphone permission is required for audio calls
// //     var statusMic = await Permission.microphone.status;
// //     if (!statusMic.isGranted) await Permission.microphone.request();
// //     if (await Permission.microphone.isGranted) {
// //       initializeWebRTC(); // Proceed with initializing WebRTC for audio
// //     } else {
// //       print('Microphone permission is required to use this feature.');
// //     }
// //   } else if (callType == CallType.video) {
// //     // Both camera and microphone permissions are required for video calls
// //     var statusCamera = await Permission.camera.status;
// //     var statusMic = await Permission.microphone.status;
// //     if (!statusCamera.isGranted) await Permission.camera.request();
// //     if (!statusMic.isGranted) await Permission.microphone.request();
// //     if (await Permission.camera.isGranted &&
// //         await Permission.microphone.isGranted) {
// //       initializeWebRTC(); // Proceed with initializing WebRTC for video
// //     } else {
// //       print(
// //           'Camera and microphone permissions are required to use this feature.');
// //     }
// //   }
// // }
//
// // else if (initialRoomId != null) {
// //   roomId = initialRoomId;
// //   await webrtcService.joinRoom(roomId!, remoteRenderer, Get.context!);
// // }
// // FirebaseFirestore db = FirebaseFirestore.instance;
// // DocumentReference roomRef = db.collection('rooms').doc(initialRoomId);
// //
// //   // Update the room to set callEnded to true
// //   await roomRef.update({
// //     'callEnded': false,
// //   });
// //   print('************************************');
// //   print('Updated room with callEnded = true');
// // request.body = json.encode({
// //   "token": fcmToken,
// //   "roomId": roomId,
// //   "userId": userId,
// //   "callType": callType
// // });
//
// // Future<void> sendNotification({
// //   required String fcmToken,
// //   required String roomId,
// //   required String userId,
// //   required String callType,
// // }) async {
// //   var headers = {'Content-Type': 'application/json'};
// //   var request = http.Request(
// //       'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));
// //   request.body = json.encode({
// //     "token": fcmToken,
// //     "roomId": roomId,
// //     "userId": userId,
// //     "callType": callType
// //   });
// //   request.headers.addAll(headers);
// //   http.StreamedResponse response = await request.send();
// //   if (response.statusCode == 200) {
// //     print(await response.stream.bytesToString());
// //   } else {
// //     print(response.reasonPhrase);
// //   }
// // }
// // @override
// // void onClose() {
// //   localRenderer.dispose();
// //   remoteRenderer.dispose();
// //   webrtcService.hangUp(localRenderer);
// //   timer?.cancel();
// //   super.onClose();
// // }
// //
//
// // import 'package:get/get.dart';
// // import 'package:flutter_webrtc/flutter_webrtc.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:flutter_webrtc/flutter_webrtc.dart' as webrtc;
// // import 'package:get/get.dart';
// //
// // import 'package:get/get.dart';
// // import 'package:flutter_webrtc/flutter_webrtc.dart' as webrtc;
// // import 'package:cloud_firestore/cloud_firestore.dart';
// //
// // class CallController extends GetxController {
// //   final String currentUserId;
// //   final String chatId;
// //   final String receiverUserId;
// //   final bool isCaller;
// //
// //   CallController({
// //     required this.currentUserId,
// //     required this.chatId,
// //     required this.receiverUserId,
// //     required this.isCaller,
// //   });
// //
// //   Map<String, dynamic>? offer; // Store the offer here
// //
// //   var isCallAccepted = false.obs;
// //   var iceCandidateBuffer = <RTCIceCandidate>[].obs;
// //   RTCPeerConnection? peerConnection;
// //   webrtc.MediaStream? localStream;
// //   webrtc.RTCVideoRenderer localRenderer = webrtc.RTCVideoRenderer();
// //   webrtc.RTCVideoRenderer remoteRenderer = webrtc.RTCVideoRenderer();
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     initializeRenderers();
// //     if (isCaller) {
// //       startCall();
// //     } else {
// //       listenForCall();
// //     }
// //   }
// //
// //   Future<void> initializeRenderers() async {
// //     await localRenderer.initialize();
// //     await remoteRenderer.initialize();
// //   }
// //
// //   Future<void> startCall() async {
// //     peerConnection = await webrtc.createPeerConnection({
// //       'iceServers': [
// //         {'urls': 'stun:stun.l.google.com:19302'}
// //       ]
// //     });
// //
// //     peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //       FirebaseFirestore.instance.collection('calls').doc(chatId).update({
// //         'callerCandidates': FieldValue.arrayUnion([candidate.toMap()])
// //       });
// //     };
// //
// //     peerConnection!.onTrack = (webrtc.RTCTrackEvent event) {
// //       if (event.streams.isNotEmpty) {
// //         remoteRenderer.srcObject = event.streams[0];
// //       }
// //     };
// //
// //     // Start local camera and mic stream using the webrtc navigator alias
// //     localStream = await webrtc.navigator.mediaDevices.getUserMedia({
// //       'audio': true,
// //       'video': true,
// //     });
// //     localRenderer.srcObject = localStream;
// //
// //     localStream!.getTracks().forEach((track) {
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     webrtc.RTCSessionDescription offer = await peerConnection!.createOffer();
// //     await peerConnection!.setLocalDescription(offer);
// //
// //     FirebaseFirestore.instance.collection('calls').doc(chatId).set({
// //       'offer': {'type': offer.type, 'sdp': offer.sdp},
// //       'callEnded': false,
// //       'createdAt': FieldValue.serverTimestamp(),
// //     });
// //   }
// //
// //   Future<void> listenForCall() async {
// //     FirebaseFirestore.instance
// //         .collection('calls')
// //         .doc(chatId)
// //         .snapshots()
// //         .listen((snapshot) async {
// //       if (!snapshot.exists) return;
// //       var data = snapshot.data()!;
// //       if (data['offer'] != null && !isCallAccepted.value) {
// //         offer = data['offer']; // Store the offer in the controller
// //
// //         await acceptCall(data['offer']);
// //       }
// //
// //       if (data['callerCandidates'] != null &&
// //           data['callerCandidates'].isNotEmpty) {
// //         for (var candidate in data['callerCandidates']) {
// //           _handleIceCandidate(webrtc.RTCIceCandidate(
// //             candidate['candidate'],
// //             candidate['sdpMid'],
// //             candidate['sdpMLineIndex'],
// //           ));
// //         }
// //       }
// //     });
// //   }
// //
// //   Future<void> acceptCall(Map<String, dynamic> offer) async {
// //     webrtc.RTCSessionDescription remoteOffer =
// //         webrtc.RTCSessionDescription(offer['sdp'], offer['type']);
// //     peerConnection = await webrtc.createPeerConnection({
// //       'iceServers': [
// //         {'urls': 'stun:stun.l.google.com:19302'}
// //       ]
// //     });
// //
// //     await peerConnection!.setRemoteDescription(remoteOffer);
// //     webrtc.RTCSessionDescription answer = await peerConnection!.createAnswer();
// //     await peerConnection!.setLocalDescription(answer);
// //
// //     FirebaseFirestore.instance.collection('calls').doc(chatId).update({
// //       'answer': {'type': answer.type, 'sdp': answer.sdp}
// //     });
// //
// //     isCallAccepted.value = true;
// //     for (var candidate in iceCandidateBuffer) {
// //       peerConnection?.addCandidate(candidate);
// //     }
// //     iceCandidateBuffer.clear();
// //   }
// //
// //   void _handleIceCandidate(webrtc.RTCIceCandidate candidate) {
// //     if (!isCallAccepted.value) {
// //       iceCandidateBuffer.add(candidate); // Buffer ICE candidates
// //     } else {
// //       peerConnection
// //           ?.addCandidate(candidate); // Add candidate once the call is accepted
// //     }
// //   }
// //
// //   Future<void> endCall() async {
// //     peerConnection?.close();
// //     localStream?.dispose();
// //     localRenderer.dispose();
// //     remoteRenderer.dispose();
// //     FirebaseFirestore.instance.collection('calls').doc(chatId).update({
// //       'callEnded': true,
// //     });
// //   }
// //
// //   @override
// //   void onClose() {
// //     endCall();
// //     super.onClose();
// //   }
// // }
//
// // import 'package:get/get.dart';
// //
// // class VedioCallScreenController extends GetxController {
// //   //TODO: Implement VedioCallScreenController
// //
// //   final count = 0.obs;
// //   @override
// //   void onInit() {
// //     super.onInit();
// //   }
// //
// //   @override
// //   void onReady() {
// //     super.onReady();
// //   }
// //
// //   @override
// //   void onClose() {
// //     super.onClose();
// //   }
// //
// //   void increment() => count.value++;
// // }
