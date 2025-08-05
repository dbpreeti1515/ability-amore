// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:get/get.dart';
// import 'package:ability_amore/app/commanModels/webrtc_manager.dart';
// import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
// import 'package:ability_amore/app/utils/constants/enums.dart';
//
// class CallController extends GetxController {
//   WebRtcManager webrtcService = WebRtcManager();
//   final RTCVideoRenderer localRenderer = RTCVideoRenderer();
//   final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();
//
//   var isLocalStreamAvailable = false.obs;
//   var isRemoteStreamAvailable = false.obs;
//   var roomId = ''.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     initializeRenderers();
//   }
//
//   Future<void> initializeRenderers() async {
//     await localRenderer.initialize();
//     isLocalStreamAvailable.value = true;
//
//     await remoteRenderer.initialize();
//     isRemoteStreamAvailable.value = true;
//   }
//
//   // Initialize WebRTC
//   void initializeWebRTC(UserModel user, DuringCallStatus? callStatus, String? incomingRoomId) async {
//     webrtcService.onAddRemoteStream = ((stream) {
//       remoteRenderer.srcObject = stream;
//       isRemoteStreamAvailable.value = true;  // Notify when the remote stream is available
//     });
//
//     if (callStatus == DuringCallStatus.calling) {
//       roomId.value = await webrtcService.createRoom(remoteRenderer);
//       print("Room created: ${roomId.value}");
//     } else if (incomingRoomId != null) {
//       joinRoom(incomingRoomId);
//     }
//   }
//
//   void openMedia() async {
//     await webrtcService.openUserMedia(localRenderer, remoteRenderer);
//     isLocalStreamAvailable.value = true;
//   }
//
//   Future<void> createRoom() async {
//     roomId.value = await webrtcService.createRoom(remoteRenderer);
//   }
//
//   Future<void> joinRoom(String roomId) async {
//     await webrtcService.joinRoom(roomId, remoteRenderer);
//   }
//
//   void hangUp() {
//     webrtcService.hangUp(localRenderer);
//   }
//
//   @override
//   void onClose() {
//     localRenderer.dispose();
//     remoteRenderer.dispose();
//     super.onClose();
//   }
// }
//
