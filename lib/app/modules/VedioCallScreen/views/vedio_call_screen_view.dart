// import 'package:ability_amore/app/modules/VedioCallScreen/controllers/vedio_call_screen_controller.dart';
// import 'package:ability_amore/app/commanModels/userModel.dart';
// import 'package:ability_amore/app/repository/userRepository.dart';
// import 'package:ability_amore/app/utils/constants/enums.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:ability_amore/app/widgets/custom_circular_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:get/get.dart';
//
// class CallAcceptDeclinePage extends StatelessWidget {
//   final UserModel user;
//   final DuringCallStatus? callStatus;
//   final String? roomId;
//   final CallType callType;
//
//   CallAcceptDeclinePage(
//       {Key? key,
//       required this.user,
//       this.callStatus,
//       this.roomId,
//       required this.callType})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     CallController controller = Get.put(CallController(
//         user: user,
//         callType: callType,
//         initialCallStatus: callStatus,
//         initialRoomId: roomId));
//     // controller.user = user;
//     // if(callStatus != null ){
//     //   controller.callStatus= callStatus!;
//     // }
//     // if(roomId != null){
//     //   controller.roomId = roomId!;
//     // }
//     // controller.callType = callType;
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//
//     return WillPopScope(
// onWillPop: ()async{
//
//   if(controller.isCallEnded.value){
//     return true;
//   }
//   else{
//     print("*//////////////////////////////*////////");
//     return false;
//   }
//
// },
//       child: Scaffold(
//         backgroundColor: Colors.black,
//         body: SafeArea(
//           child: InkWell(
//             onTap: () {
//               if (controller.isCallRinging.value) {
//                 controller.isBottomViewShow.value =
//                     !controller.isBottomViewShow.value;
//               }
//             },
//             child: Stack(
//               children: [
//                 controller.callType == CallType.audio
//                     ? getBody(context, controller)
//                     : Obx(() {
//                         return Stack(
//                           children: [
//                             controller.isCallRinging.value
//                                 ? RTCVideoView(
//                                     controller.isOppViewBig.value
//                                         ? controller.remoteRenderer
//                                         : controller.localRenderer,
//                                     objectFit: RTCVideoViewObjectFit
//                                         .RTCVideoViewObjectFitCover,
//                                   )
//                                 : RTCVideoView(
//                                     controller.localRenderer,
//                                     objectFit: RTCVideoViewObjectFit
//                                         .RTCVideoViewObjectFitCover,
//                                   ),
//                             controller.isCallRinging.value
//                                 ? Positioned(
//                                     top:
//                                         controller.floatingVideoPosition.value.dy,
//                                     left:
//                                         controller.floatingVideoPosition.value.dx,
//                                     child: GestureDetector(
//                                       onPanUpdate: (details) {
//                                         controller.updateFloatingVideoPosition(
//                                             details.delta);
//                                       },
//                                       child: InkWell(
//                                         onTap: controller.toggleVideoSize,
//                                         child: Container(
//                                           width: controller.floatingVideoWidth,
//                                           height: controller.floatingVideoHeight,
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.05),
//                                             // border: Border.all(
//                                             //     color: Colors.white, width: 2),
//                                           ),
//                                           child: ClipRRect(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.05),
//                                             child: RTCVideoView(
//                                               controller.isOppViewBig.value
//                                                   ? controller.localRenderer
//                                                   : controller.remoteRenderer,
//                                               objectFit: RTCVideoViewObjectFit
//                                                   .RTCVideoViewObjectFitCover,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   )
//                                 : SizedBox(),
//                             Obx(() {
//                               return controller.isBottomViewShow.value
//                                   ? getVideoCallBody(context, controller)
//                                   : SizedBox();
//                             })
//                           ],
//                         );
//                       }),
//
//                 // Obx(() {
//                 //   return
//                 // }),
//
//                 Obx(() {
//                   return controller.isCallRinging.value == false &&
//                           controller.callStatus == DuringCallStatus.ringing
//                       ? Align(
//                           alignment: Alignment.bottomCenter,
//                           child: Padding(
//                             padding:  EdgeInsets.only(bottom: height*0.12),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 circularIconButton(
//                                   icon: Icons.call_end,
//                                   backgroundColor: Colors.red,
//                                   iconColor: Colors.white,
//                                   size: width,
//                                   // Set dynamic size
//                                   onPressed: () async {
//                                     print("__________________********************_");
//                                      controller.rejectCall();
//                                     // controller.stopCallTimer();
//                                     // await controller.webrtcService
//                                     //     .hangUp(controller.localRenderer);
//                                   },
//                                 ),
//                                 // Mic Button
//                                 circularIconButton(
//                                   icon: Icons.call_sharp,
//                                   backgroundColor: Colors.green,
//                                   iconColor: Colors.white,
//                                   size: width,
//                                   // Set dynamic size
//                                   onPressed: () async {
//                                     await controller.acceptCall(context);
//                                   },
//                                 ),
//                                 // Switch Camera Button
//                                 // Hang Up Button
//                               ],
//                             ),
//                           ),
//                         )
//                       : controller.isBottomViewShow.value
//                           ? Align(
//                               alignment: Alignment.bottomCenter,
//                               child: Padding(
//                                 padding:
//                                     const EdgeInsets.symmetric(vertical: 20.0),
//                                 child: Obx(() {
//                                   return Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       circularIconButton(
//                                         icon: controller.isSpeakerEnabled.value
//                                             ? Icons.volume_up
//                                             : Icons.volume_down,
//                                         backgroundColor:
//                                             controller.isSpeakerEnabled.value
//                                                 ? Colors.blue
//                                                 : Colors.grey[800]!,
//                                         iconColor: Colors.white,
//                                         size: width,
//                                         onPressed: controller.toggleSpeaker,
//                                       ),
//                                       circularIconButton(
//                                         icon: controller.isMicMuted.value
//                                             ? Icons.mic_off
//                                             : Icons.mic,
//                                         backgroundColor:
//                                             controller.isMicMuted.value
//                                                 ? Colors.red
//                                                 : Colors.grey[800]!,
//                                         iconColor: Colors.white,
//                                         size: width,
//                                         // Set dynamic size
//                                         onPressed: controller.toggleMic,
//                                       ),
//
//                                       // Switch Camera Button
//
//                                       if (controller.callType != CallType.audio)
//                                         circularIconButton(
//                                           icon: Icons.cameraswitch_outlined,
//                                           backgroundColor: Colors.grey[800]!,
//                                           iconColor: Colors.white,
//                                           size: width,
//                                           // Set dynamic size
//                                           onPressed: controller.switchCamera,
//                                         ),
//                                       // Hang Up Button
//                                       circularIconButton(
//                                         icon: Icons.call_end,
//                                         backgroundColor: Colors.red,
//                                         iconColor: Colors.white,
//                                         size: width,
//                                         // Set dynamic size
//                                         onPressed: () async {
//                                           controller.isCallEnded.value = true;
//                                           controller.stopCallTimer();
//                                           await controller.webrtcService
//                                               .hangUp(controller.localRenderer);
//                                           UserRepository().updateIsOnCall(user.uid, false);
//                                           UserRepository().updateIsOnCall(controller.currentUser!.uid, false);
//                                         },
//                                       ),
//                                     ],
//                                   );
//                                 }),
//                               ),
//                             )
//                           : SizedBox();
//                 })
//
//                 // Align(
//                 //   alignment: Alignment.bottomCenter,
//                 //   child: Padding(
//                 //     padding: const EdgeInsets.symmetric(vertical: 20.0),
//                 //     child: Obx(() {
//                 //       return Row(
//                 //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 //         children: [
//                 //           FloatingActionButton(
//                 //             backgroundColor: controller.isSpeakerEnabled.value
//                 //                 ? Colors.blue
//                 //                 : Colors.grey[800],
//                 //             onPressed: controller.toggleSpeaker,
//                 //             child: Icon(
//                 //               controller.isSpeakerEnabled.value
//                 //                   ? Icons.volume_up
//                 //                   : Icons.volume_down,
//                 //               color: Colors.white,
//                 //             ),
//                 //           ),
//                 //           FloatingActionButton(
//                 //             backgroundColor: controller.isMicMuted.value
//                 //                 ? Colors.red
//                 //                 : Colors.grey[800],
//                 //             onPressed: controller.toggleMic,
//                 //             child: Icon(
//                 //               controller.isMicMuted.value
//                 //                   ? Icons.mic_off
//                 //                   : Icons.mic,
//                 //               color: Colors.white,
//                 //             ),
//                 //           ),
//                 //           FloatingActionButton(
//                 //             backgroundColor: Colors.grey[800],
//                 //             onPressed: controller.switchCamera,
//                 //             child: Icon(
//                 //               Icons.switch_camera,
//                 //               color: Colors.white,
//                 //             ),
//                 //           ),
//                 //           FloatingActionButton(
//                 //             backgroundColor: Colors.red,
//                 //             onPressed: () async {
//                 //               controller.stopCallTimer();
//                 //               await controller.webrtcService
//                 //                   .hangUp(controller.localRenderer);
//                 //             },
//                 //             child: Icon(Icons.call_end, color: Colors.white),
//                 //           ),
//                 //         ],
//                 //       );
//                 //     }),
//                 //   ),
//                 // ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget circularIconButton({
//     required IconData icon,
//     required Color backgroundColor,
//     required Color iconColor,
//     required double size,
//     required VoidCallback onPressed,
//   }) {
//     return Container(
//       width: size * 0.15,
//       height: size * 0.15,
//       decoration: BoxDecoration(
//         color: backgroundColor,
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 4,
//           ),
//         ],
//       ),
//       child: IconButton(
//         icon: Icon(icon, color: iconColor),
//         onPressed: onPressed,
//       ),
//     );
//   }
//
//   Widget getBody(BuildContext context, var controller) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       return !controller.isCallRinging.value
//           ? Center(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: height * 0.1,
//                   ),
//                   Column(
//                     children: [
//                       CustomCircularImage(
//                           size: width * 0.4, user: controller.user),
//                       SizedBox(
//                         height: height * 0.02,
//                       ),
//                       Text(
//                         controller.user.name,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: width * 0.07,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(
//                         height: height * 0.01,
//                       ),
//                       Text(
//                         "Calling...",
//                         style: TextStyle(
//                           color: Colors.white,
//                           shadows: [
//                             BoxShadow(color: Colors.black, blurRadius: 3),
//                           ],
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             )
//           : Center(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: height * 0.1,
//                   ),
//                   Column(
//                     children: [
//                       CustomCircularImage(
//                           size: width * 0.4, user: controller.user),
//                       SizedBox(
//                         height: height * 0.02,
//                       ),
//                       Text(
//                         controller.user.name,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: width * 0.07,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(
//                         height: height * 0.01,
//                       ),
//                       Text(
//                         controller.formatDuration(controller.seconds.value),
//                         style: TextStyle(
//                           color: Colors.white,
//                           shadows: [
//                             BoxShadow(color: Colors.black, blurRadius: 3),
//                           ],
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//     });
//   }
//
//   Widget getVideoCallBody(BuildContext context, var controller) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       return !controller.isCallRinging.value
//           ? Center(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: height * 0.1,
//                   ),
//                   Column(
//                     children: [
//                       CustomCircularImage(
//                           size: width * 0.4, user: controller.user),
//                       SizedBox(
//                         height: height * 0.02,
//                       ),
//                       Text(
//                         controller.user.name,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: width * 0.07,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(
//                         height: height * 0.01,
//                       ),
//                       Text(
//                         "Calling...",
//                         style: TextStyle(
//                           color: Colors.white,
//                           shadows: [
//                             BoxShadow(color: Colors.black, blurRadius: 3),
//                           ],
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             )
//           : Center(
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: height * 0.1,
//                   ),
//                   Column(
//                     children: [
//                       SizedBox(
//                         height: height * 0.02,
//                       ),
//                       Text(
//                         controller.user.name,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: width * 0.07,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(
//                         height: height * 0.01,
//                       ),
//                       Text(
//                         controller.formatDuration(controller.seconds.value),
//                         style: TextStyle(
//                           color: Colors.white,
//                           shadows: [
//                             BoxShadow(color: Colors.black, blurRadius: 3),
//                           ],
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//     });
//   }
// }
//
// // import 'package:ability_amore/app/utils/customeText/myText.dart';
// // import 'package:flutter/material.dart';
// //
// // import 'package:get/get.dart';
// //
// // import '../controllers/vedio_call_screen_controller.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:flutter_webrtc/flutter_webrtc.dart';
// //
// // class VideoCallScreen extends StatelessWidget {
// //   final String currentUserId;
// //   final String chatId;
// //   final String receiverUserId;
// //   final bool isCaller;
// //
// //   VideoCallScreen({
// //     required this.currentUserId,
// //     required this.chatId,
// //     required this.receiverUserId,
// //     required this.isCaller,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final CallController callController = Get.put(
// //       CallController(
// //         currentUserId: currentUserId,
// //         chatId: chatId,
// //         receiverUserId: receiverUserId,
// //         isCaller: isCaller,
// //       ),
// //     );
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Video Call'),
// //         actions: [
// //           IconButton(
// //             icon: Icon(Icons.call_end, color: Colors.red),
// //             onPressed: () => callController.endCall(),  // End the call
// //           ),
// //         ],
// //       ),
// //       body: Obx(
// //             () => Stack(
// //           children: [
// //             Positioned.fill(
// //               child: RTCVideoView(callController.remoteRenderer),
// //             ),
// //             Positioned(
// //               right: 20,
// //               bottom: 20,
// //               width: 120,
// //               height: 160,
// //               child: RTCVideoView(callController.localRenderer, mirror: true),
// //             ),
// //             if (!callController.isCallAccepted.value)
// //               Center(
// //                 child: ElevatedButton(
// //                   onPressed: () => callController.acceptCall(callController.offer!),  // Accept the call
// //                   child: Text('Accept Call'),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // // class VedioCallScreenView extends GetView<VedioCallScreenController> {
// // //   const VedioCallScreenView({super.key});
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     double width = MediaQuery.of(context).size.width;
// // //     double height = MediaQuery.of(context).size.height;
// // //
// // //     return Scaffold(
// // //       body: Stack(
// // //         children: [
// // //           // Background image
// // //           Container(
// // //             width: width,
// // //             height: height,
// // //             decoration: BoxDecoration(
// // //               image: DecorationImage(
// // //                 image: NetworkImage(
// // //                     'https://images.unsplash.com/photo-1599566150163-29194dcaad36'), // Replace with your background image URL
// // //                 fit: BoxFit.cover,
// // //               ),
// // //             ),
// // //           ),
// // //           // Name and call duration
// // //           Positioned(
// // //             top: height * 0.1,
// // //             left: width * 0.1,
// // //             right: width * 0.1,
// // //             child: Column(
// // //               children: [
// // //
// // //                 MySubHeadingText(text: 'Margaret',fontSize: width*.05,fontWeight: FontWeight.w600,),
// // //                 SizedBox(height: height*0.005),
// // //
// // //                 MySubHeadingText(text: '06:25',fontSize: width*.038,),
// // //
// // //               ],
// // //             ),
// // //           ),
// // //           // Caller thumbnail image
// // //           Positioned(
// // //             bottom: height * 0.15,
// // //             right: width * 0.05,
// // //             child: Container(
// // //               width: width * 0.25,
// // //               height: height * 0.18,
// // //               decoration: BoxDecoration(
// // //                 borderRadius: BorderRadius.circular(12),
// // //                 image: DecorationImage(
// // //                   image: NetworkImage(
// // //                       'https://images.unsplash.com/photo-1599566150163-29194dcaad36'), // Replace with your thumbnail image URL
// // //                   fit: BoxFit.cover,
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //           // Call control buttons
// // //           Positioned(
// // //             bottom: height * 0.05,
// // //             left: 0,
// // //             right: 0,
// // //             child: Row(
// // //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //               children: [
// // //                 // Mute audio button
// // //                 CircleAvatar(
// // //                   backgroundColor: Colors.black54,
// // //                   radius: 30,
// // //                   child: IconButton(
// // //                     icon: Icon(
// // //                       Icons.volume_up,
// // //                       color: Colors.white,
// // //                     ),
// // //                     onPressed: () {
// // //                       // Handle mute audio
// // //                     },
// // //                   ),
// // //                 ),
// // //                 // Toggle camera button
// // //                 CircleAvatar(
// // //                   backgroundColor: Colors.black54,
// // //                   radius: 30,
// // //                   child: IconButton(
// // //                     icon: Icon(
// // //                       Icons.videocam,
// // //                       color: Colors.white,
// // //                     ),
// // //                     onPressed: () {
// // //                       // Handle toggle camera
// // //                     },
// // //                   ),
// // //                 ),
// // //                 // Mute microphone button
// // //                 CircleAvatar(
// // //                   backgroundColor: Colors.black54,
// // //                   radius: 30,
// // //                   child: IconButton(
// // //                     icon: Icon(
// // //                       Icons.mic_off,
// // //                       color: Colors.white,
// // //                     ),
// // //                     onPressed: () {
// // //                       // Handle mute microphone
// // //                     },
// // //                   ),
// // //                 ),
// // //                 // End call button
// // //                 CircleAvatar(
// // //                   backgroundColor: Colors.red,
// // //                   radius: 30,
// // //                   child: IconButton(
// // //                     icon: Icon(
// // //                       Icons.call_end,
// // //                       color: Colors.white,
// // //                     ),
// // //                     onPressed: () {
// // //                       Get.back();
// // //                       // Handle end call
// // //                     },
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
