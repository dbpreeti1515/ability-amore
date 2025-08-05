// import 'dart:async';
// import 'dart:convert';
// import 'dart:ui';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
// import 'package:ability_amore/app/utils/constants/enums.dart';
// import 'package:ability_amore/app/widgets/custom_circular_image.dart';
// import 'package:ability_amore/app/data/services/webrtc_manager.dart';
// import 'package:flutter/foundation.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:http/http.dart' as http;

// class CallAcceptDeclinePage extends StatefulWidget {
//   final UserModel user;
//   final DuringCallStatus? callStatus;
//   final String? roomId;
//   final CallType callType;
//
//   const CallAcceptDeclinePage(
//       {Key? key,
//       required this.user,
//       this.callStatus,
//       this.roomId,
//       required this.callType})
//       : super(key: key);
//
//   @override
//   _CallAcceptDeclinePageState createState() => _CallAcceptDeclinePageState();
// }
//
// class _CallAcceptDeclinePageState extends State<CallAcceptDeclinePage> {
//   late DuringCallStatus callStatus;
//
//   bool isCallRinging = false;
//   bool isOppViewBig = true;
//   bool _isMicMuted = false; // Variable to track mic mute status
//   bool _isFrontCamera = true;
//   bool _isSpeakerEnabled = false; // Track speakerphone state
//   Timer? _timer;
//   int _seconds = 0;
//   bool _isCallActive = false;
//   // Variable to track which camera is in use
//   List<IconData> bottomSheetIcons = [
//     Icons.volume_down,
//     Icons.bluetooth,
//     Icons.video_call,
//     Icons.mic,
//     Icons.phone,
//   ];
//   Offset _floatingVideoPosition =
//       Offset(20, 20); // Initial position for the floating video
//   final double _floatingVideoWidth = 120;
//   final double _floatingVideoHeight = 160;
//   final double _buttonHeight =
//       150; // Height of the buttons at the bottom including padding
//   // Future<void> listenForCallEnd() async {
//   //   if (roomId != null) {
//   //     FirebaseFirestore db = FirebaseFirestore.instance;
//   //     DocumentReference roomRef = db.collection('rooms').doc(roomId);
//   //
//   //     roomRef.snapshots().listen((snapshot) async {
//   //       if (!snapshot.exists) return;
//   //
//   //       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
//   //       if (data['callEnded'] == true) {
//   //         print('The other user has ended the call');
//   //         await webrtcService.hangUp(_localRenderer);  // End the call on this device
//   //         Navigator.pop(context);  // Navigate back when the call ends
//   //       }
//   //     });
//   //   }
//   // }
//
//   void _toggleMic() {
//     setState(() {
//       _isMicMuted = !_isMicMuted; // Toggle the mute state
//     });
//
//     // Mute/unmute the microphone (toggle enabled state of audio tracks)
//     webrtcService.localStream?.getAudioTracks().forEach((track) {
//       track.enabled = !_isMicMuted;
//     });
//   }
//
//   // Switch between front and back camera
//   void _switchCamera() {
//     _localRenderer.srcObject?.getVideoTracks().forEach((track) {
//       Helper.switchCamera(track);
//       setState(() {
//         _isFrontCamera = !_isFrontCamera; // Update camera state
//       });
//     });
//   }
//
//   void _toggleSpeaker() {
//     setState(() {
//       _isSpeakerEnabled = !_isSpeakerEnabled;
//     });
//
//     // Use `flutter_webrtc` to enable/disable the speakerphone
//     if (_isSpeakerEnabled) {
//       Helper.setSpeakerphoneOn(true); // Enable speakerphone
//     } else {
//       Helper.setSpeakerphoneOn(false); // Switch to earpiece
//     }
//   }
//
//   Future<void> checkAndRequestPermissions() async {
//     var statusCamera = await Permission.camera.status;
//     var statusMic = await Permission.microphone.status;
//     if (!statusCamera.isGranted) {
//       await Permission.camera.request();
//     }
//     if (!statusMic.isGranted) {
//       await Permission.microphone.request();
//     }
//     if (await Permission.camera.isGranted &&
//         await Permission.microphone.isGranted) {
//       // Proceed with WebRTC initialization
//       initializeWebRTC();
//     } else {
//       // Show a dialog or some message asking the user to grant permissions
//       print('Permissions are required to use this feature.');
//     }
//   }
//
//   WebRtcManager webrtcService = WebRtcManager();
//   final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   String? roomId;
//
//   Future<void> initializeWebRTC() async {
//     try {
//       // Initialize the local and remote video renderers
//       await _localRenderer.initialize();
//       await _remoteRenderer.initialize();
//
//       // Set a callback for when the remote stream is added
//       webrtcService.onAddRemoteStream = (MediaStream stream) {
//         setState(() {
//           _remoteRenderer.srcObject = stream;
//           isCallRinging = true;
//           print("Remote stream received.");
//           _startCallTimer();
//         });
//       };
//       // Open the user media (camera and microphone)
//       await webrtcService.openUserMedia(_localRenderer, _remoteRenderer);
//
//       // Set the local renderer to display the local stream
//       setState(() {
//         _localRenderer.srcObject = webrtcService.localStream;
//         print("Local stream set to the local renderer.");
//       });
//       print("User media opened.");
//       // Handle the call status and room creation/joining
//       if (callStatus == DuringCallStatus.calling) {
//         // Create a new room and set the roomId
//         roomId = await webrtcService.createRoom(_remoteRenderer, context);
//         debugPrint("Room ID: $roomId");
//         if (widget.user.fcmToken.isNotEmpty) {
//           String callType = '';
//           if (widget.callType == CallType.video) {
//             callType = 'video';
//           } else {
//             callType = 'audio';
//           }
//           sendNotification(
//               fcmToken: widget.user.fcmToken,
//               roomId: roomId!,
//               userId: widget.user.uid,
//               callType: callType);
//         } else {
//           print(
//               "No Fcm Found________________________________________________________");
//         }
//         print("New room created with ID: $roomId");
//       } else {
//         // Join an existing room with the provided roomId
//         roomId = widget.roomId;
//         if (roomId != null) {
//           await webrtcService.joinRoom(roomId!, _remoteRenderer, context);
//           print("Joined room with ID: $roomId");
//         } else {
//           throw "Room ID is null. Cannot join room.";
//         }
//       }
//       if (kDebugMode) {
//         print("WebRTC initialization completed successfully.");
//       }
//     } catch (e) {
//       // Handle any errors during WebRTC initialization
//       print("Error during WebRTC initialization: $e");
//     }
//   }
//
//   Future sendNotification(
//       {required String fcmToken,
//       required String roomId,
//       required String userId,
//       required String callType}) async {
//     var headers = {'Content-Type': 'application/json'};
//     var request = http.Request(
//         'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));
//     request.body = json.encode({
//       "token": fcmToken,
//       "roomId": roomId,
//       "userId": userId,
//       "callType": callType
//     });
//     request.headers.addAll(headers);
//
//     http.StreamedResponse response = await request.send();
//
//     if (response.statusCode == 200) {
//       print(await response.stream.bytesToString());
//     } else {
//       print(response.reasonPhrase);
//     }
//   }
//
//   // initializeWebRTC() async {
//   //   await _localRenderer.initialize();
//   //   await _remoteRenderer.initialize();
//   //   webrtcService.onAddRemoteStream = ((stream) {
//   //     _remoteRenderer.srcObject = stream;
//   //     setState(() {
//   //       print("print+{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{");
//   //     });
//   //   });
//   //   webrtcService.openUserMedia(_localRenderer, _remoteRenderer);
//   //   if (callStatus == DuringCallStatus.calling) {
//   //     roomId = await webrtcService.createRoom(_remoteRenderer);
//   //     debugPrint("roomID: $roomId");
//   //     print("{{{{{{____________________________________________}}}}}}");
//   //     print(roomId);
//   //
//   //
//   //   } else {
//   //     roomId = widget.roomId;
//   //     webrtcService.joinRoom(
//   //       roomId!,
//   //       _remoteRenderer,
//   //     );
//   //   }
//   //
//   //   if (kDebugMode) {
//   //     print("connected successfully");
//   //   }
//   // }
//
//   @override
//   void initState() {
//     super.initState();
//     callStatus = widget.callStatus ?? DuringCallStatus.calling;
//     checkAndRequestPermissions(); // Call this instead of initializing directly
// // listenForCallEnd();
//   }
//
//   @override
//   void dispose() {
//     _localRenderer.dispose();
//     _remoteRenderer.dispose();
//     webrtcService.hangUp(_localRenderer);
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   void _startCallTimer() {
//     _isCallActive = true;
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       setState(() {
//         _seconds++;
//       });
//     });
//   }
//
//   void _stopCallTimer() {
//     _isCallActive = false;
//     _timer?.cancel();
//   }
//
//   String _formatDuration(int seconds) {
//     int hours = seconds ~/ 3600;
//     int minutes = (seconds % 3600) ~/ 60;
//     int secs = seconds % 60;
//     return [if (hours > 0) hours, minutes, secs]
//         .map((segment) => segment.toString().padLeft(2, '0'))
//         .join(':');
//   }
//
//   Widget getBody() {
//     // Get screen width and height
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//
//     return !isCallRinging
//         ? Center(
//       child: Column(
//         children: [
//           SizedBox(
//             height: height * 0.1, // Adjust the height based on screen size
//           ),
//           Column(
//             children: [
//               // Use MediaQuery for size of the circular image
//               CustomCircularImage(size: width * 0.4, user: widget.user),
//               SizedBox(
//                 height: height * 0.02, // Adjust vertical spacing
//               ),
//               Text(
//                 widget.user.name,
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: width * 0.07, // Adjust font size
//                     fontWeight: FontWeight.bold),
//               ),
//               SizedBox(
//                 height: height * 0.01, // Adjust vertical spacing
//               ),
//               Text(
//                 "Calling...",
//                 style: TextStyle(
//                   color: Colors.white,
//                   shadows: [
//                     BoxShadow(color: Colors.black, blurRadius: 3),
//                   ],
//                   fontSize: width * 0.04, // Adjust font size
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     )
//         : Center(
//       child: Column(
//         children: [
//           SizedBox(
//             height: height * 0.1, // Adjust the height based on screen size
//           ),
//           Column(
//             children: [
//               // Use MediaQuery for size of the circular image
//               CustomCircularImage(size: width * 0.4, user: widget.user),
//               SizedBox(
//                 height: height * 0.02, // Adjust vertical spacing
//               ),
//               Text(
//                 widget.user.name,
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: width * 0.07, // Adjust font size
//                     fontWeight: FontWeight.bold),
//               ),
//               SizedBox(
//                 height: height * 0.01, // Adjust vertical spacing
//               ),
//               Text(
//                 _formatDuration(_seconds),
//                 style: TextStyle(
//                   color: Colors.white,
//                   shadows: [
//                     BoxShadow(color: Colors.black, blurRadius: 3),
//                   ],
//                   fontSize: width * 0.04, // Adjust font size
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//   // switch (callStatus) {
//   //   case DuringCallStatus.calling:
//   //     return Center(
//   //       child: Column(
//   //         children: [
//   //           const SizedBox(
//   //             height: 100,
//   //           ),
//   //           Column(
//   //             children: [
//   //               CustomCircularImage(size: 150, user: widget.user),
//   //               const SizedBox(
//   //                 height: 16,
//   //               ),
//   //               Text(
//   //                 widget.user.name,
//   //                 style: const TextStyle(
//   //                     color: Colors.white,
//   //                     fontSize: 26,
//   //                     fontWeight: FontWeight.bold),
//   //               ),
//   //               const SizedBox(
//   //                 height: 8,
//   //               ),
//   //               const Text(
//   //                 "Calling...",
//   //                 style: TextStyle(
//   //                     color: Colors.white,
//   //                     shadows: [
//   //                       BoxShadow(color: Colors.black, blurRadius: 3)
//   //                     ],
//   //                     fontSize: 16),
//   //               )
//   //             ],
//   //           ),
//   //         ],
//   //       ),
//   //     );
//   //   case DuringCallStatus.accepted:
//   //     return Center(
//   //       child: Column(
//   //         children: [
//   //           const SizedBox(
//   //             height: 100,
//   //           ),
//   //           Column(
//   //             children: [
//   //               CustomCircularImage(size: 150, user: widget.user),
//   //               const SizedBox(
//   //                 height: 16,
//   //               ),
//   //               Text(
//   //                 widget.user.name,
//   //                 style: const TextStyle(
//   //                     color: Colors.white,
//   //                     fontSize: 26,
//   //                     fontWeight: FontWeight.bold),
//   //               ),
//   //               const SizedBox(
//   //                 height: 8,
//   //               ),
//   //               const CountDownDialer(
//   //                 style: TextStyle(
//   //                     color: Colors.white,
//   //                     shadows: [
//   //                       BoxShadow(color: Colors.black, blurRadius: 3)
//   //                     ],
//   //                     fontSize: 16),
//   //               ),
//   //             ],
//   //           ),
//   //         ],
//   //       ),
//   //     );
//   //   case DuringCallStatus.ringing:
//   //     return Column(
//   //       children: [
//   //         const Spacer(),
//   //         Column(
//   //           children: [
//   //             CustomCircularImage(size: 150, user: widget.user),
//   //             const SizedBox(
//   //               height: 16,
//   //             ),
//   //             Text(
//   //               widget.user.name,
//   //               style: const TextStyle(
//   //                   color: Colors.white,
//   //                   fontSize: 26,
//   //                   fontWeight: FontWeight.bold),
//   //             ),
//   //             const SizedBox(
//   //               height: 8,
//   //             ),
//   //             const Text(
//   //               "Calling...",
//   //               style: TextStyle(
//   //                   color: Colors.white,
//   //                   shadows: [BoxShadow(color: Colors.black, blurRadius: 3)],
//   //                   fontSize: 16),
//   //             )
//   //           ],
//   //         ),
//   //         const SizedBox(
//   //           height: 60,
//   //         ),
//   //         Row(
//   //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//   //           children: [
//   //             Column(
//   //               children: [
//   //                 Container(
//   //                   width: 70,
//   //                   height: 70,
//   //                   decoration: BoxDecoration(
//   //                       color: Colors.green, shape: BoxShape.circle),
//   //                   child: const Icon(Icons.phone, color: Colors.white),
//   //                 ),
//   //                 const SizedBox(
//   //                   height: 8,
//   //                 ),
//   //                 const Text(
//   //                   "Accept",
//   //                   style: TextStyle(color: Colors.white),
//   //                 )
//   //               ],
//   //             ),
//   //             Column(
//   //               children: [
//   //                 Container(
//   //                   width: 70,
//   //                   height: 70,
//   //                   decoration: const BoxDecoration(
//   //                       color: Colors.redAccent, shape: BoxShape.circle),
//   //                   child: const Icon(Icons.phone_disabled_sharp,
//   //                       color: Colors.white),
//   //                 ),
//   //                 const SizedBox(
//   //                   height: 8,
//   //                 ),
//   //                 const Text(
//   //                   "Decline",
//   //                   style: TextStyle(color: Colors.white),
//   //                 )
//   //               ],
//   //             ),
//   //           ],
//   //         ),
//   //         const SizedBox(
//   //           height: 60,
//   //         ),
//   //         const Text(
//   //           "Decline & Send Message",
//   //           style: TextStyle(color: Colors.white60, fontSize: 14),
//   //         ),
//   //         const SizedBox(
//   //           height: 10,
//   //         ),
//   //         ClipRect(
//   //           child: BackdropFilter(
//   //             filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 1.0),
//   //             child: Container(
//   //               width: 50,
//   //               decoration: BoxDecoration(
//   //                   color: Colors.grey.shade200.withOpacity(0.2),
//   //                   borderRadius:
//   //                       const BorderRadius.all(Radius.circular(20))),
//   //               child: Padding(
//   //                 padding: const EdgeInsets.symmetric(
//   //                     vertical: 8.0, horizontal: 20),
//   //                 child: Column(
//   //                   crossAxisAlignment: CrossAxisAlignment.center,
//   //                   children: const [
//   //                     SizedBox(
//   //                       height: 10,
//   //                     ),
//   //                     Text(
//   //                       "I'll call you back",
//   //                       style: TextStyle(color: Colors.white54),
//   //                     ),
//   //                     SizedBox(
//   //                       height: 10,
//   //                     ),
//   //                     SizedBox(
//   //                       height: 10,
//   //                     ),
//   //                     Text(
//   //                       "Sorry, I can't talk right now",
//   //                       style: TextStyle(color: Colors.white54),
//   //                     ),
//   //                     SizedBox(
//   //                       height: 10,
//   //                     ),
//   //                   ],
//   //                 ),
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //         const SizedBox(
//   //           height: 80,
//   //         ),
//   //       ],
//   //     );
//   // }
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     final Size screenSize = MediaQuery.of(context).size;
//     return Scaffold(
//       backgroundColor: Colors.black, // Dark background for modern UI
//       body: Stack(
//         children: [
//
//          widget.callType == CallType.audio?getBody(): Stack(
//             children: [
//               isCallRinging
//                   ? RTCVideoView(
//                       isOppViewBig ? _remoteRenderer : _localRenderer,
//                       objectFit:
//                           RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
//                     )
//                   : RTCVideoView(
//                       _localRenderer,
//                       objectFit:
//                           RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
//                     ),
//               !isCallRinging
//                   ? Align(
//                       alignment: Alignment.topCenter,
//                       child: Padding(
//                         padding: EdgeInsets.only(top: height * 0.15),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             MySubHeadingText(
//                               text: widget.user.name,
//                               color: Colors.black,
//                               fontWeight: FontWeight.w700,
//                               fontSize: width * 0.045,
//                             ),
//                             MySubHeadingText(
//                               text: 'calling....',
//                               color: Colors.black,
//                               fontSize: width * 0.035,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ],
//                         ),
//                       ))
//                   : SizedBox(),
//
//               // Button Controls
//
//               // Draggable Picture-in-Picture (small local video view)
//               isCallRinging
//                   ? Positioned(
//                       top: _floatingVideoPosition.dy,
//                       left: _floatingVideoPosition.dx,
//                       child: GestureDetector(
//                         onPanUpdate: (details) {
//                           setState(() {
//                             // Calculate the new position with boundary check
//                             double newDx =
//                                 _floatingVideoPosition.dx + details.delta.dx;
//                             double newDy =
//                                 _floatingVideoPosition.dy + details.delta.dy;
//
//                             // Restricting movement within the screen width and height boundaries
//                             if (newDx < 0) {
//                               newDx = 0;
//                             } else if (newDx >
//                                 screenSize.width - _floatingVideoWidth) {
//                               newDx = screenSize.width - _floatingVideoWidth;
//                             }
//                             if (newDy < 0) {
//                               newDy = 0;
//                             }
//                             // Adjust bottom boundary to leave more space above the buttons
//                             else if (newDy >
//                                 screenSize.height -
//                                     _floatingVideoHeight -
//                                     _buttonHeight) {
//                               newDy = screenSize.height -
//                                   _floatingVideoHeight -
//                                   _buttonHeight;
//                             }
//
//                             _floatingVideoPosition = Offset(newDx, newDy);
//                           });
//                         },
//                         child: InkWell(
//                           onTap: () {
//                             setState(() {
//                               isOppViewBig = !isOppViewBig;
//                             });
//                           },
//                           child: Container(
//                             width: _floatingVideoWidth,
//                             height: _floatingVideoHeight,
//                             decoration: BoxDecoration(
//                               borderRadius:
//                                   BorderRadius.circular(width * 0.025),
//                               border: Border.all(color: Colors.white, width: 2),
//                             ),
//                             child: ClipRRect(
//                               borderRadius:
//                                   BorderRadius.circular(width * 0.025),
//                               child: RTCVideoView(
//                                 isOppViewBig ? _localRenderer : _remoteRenderer,
//                                 objectFit: RTCVideoViewObjectFit
//                                     .RTCVideoViewObjectFitCover,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     )
//                   : SizedBox(),
//             ],
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 20.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   FloatingActionButton(
//                     backgroundColor:
//                         _isSpeakerEnabled ? Colors.blue : Colors.grey[800],
//                     onPressed: _toggleSpeaker,
//                     child: Icon(
//                       _isSpeakerEnabled ? Icons.volume_up : Icons.volume_down,
//                       color: Colors.white,
//                     ),
//                   ),
//                   FloatingActionButton(
//                     backgroundColor:
//                         _isMicMuted ? Colors.red : Colors.grey[800],
//                     onPressed: _toggleMic, // Toggle mic mute/unmute
//                     child: Icon(
//                       _isMicMuted ? Icons.mic_off : Icons.mic,
//                       color: Colors.white,
//                     ),
//                   ),
//                   // End call button
//                   FloatingActionButton(
//                     backgroundColor: Colors.grey[800],
//                     onPressed: _switchCamera, // Toggle front/back camera
//                     child: Icon(
//                       Icons.switch_camera,
//                       color: Colors.white,
//                     ),
//                   ),
//                   FloatingActionButton(
//                     backgroundColor: Colors.red,
//                     onPressed: () async {
//                       _stopCallTimer();
//
//                       await webrtcService.hangUp(_localRenderer);
//                     },
//                     child: Icon(Icons.call_end, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// // @override
// // Widget build(BuildContext context) {
// //   return Scaffold(
// //     body: Stack(
// //       children: [
// //         Container(
// //           width: Get.width,
// //           height: Get.height,
// //           decoration: BoxDecoration(
// //               image: widget.user.profilePhotoUrls[0] == null
// //                   ? null
// //                   : DecorationImage(
// //                       image: NetworkImage(widget.user.profilePhotoUrls[0]),
// //                       fit: BoxFit.cover)),
// //           child: BackdropFilter(
// //             filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
// //             child: Container(
// //               decoration: BoxDecoration(color: Colors.white.withOpacity(0.0)),
// //             ),
// //           ),
// //         ),
// //         getBody(),
// //         // SlidingUpPanel(
// //         //   panel: Container(
// //         //     color: Colors.black87,
// //         //     child: Row(
// //         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //         //       children: List.generate(
// //         //           bottomSheetIcons.length,
// //         //           (index) => Icon(
// //         //                 bottomSheetIcons[index],
// //         //                 color: index == 4 ? Colors.redAccent : Colors.white,
// //         //               )),
// //         //     ),
// //         //   ),
// //         //   minHeight: 90,
// //         //   maxHeight: 200,
// //         //   collapsed: Container(
// //         //     decoration: const BoxDecoration(
// //         //       color: Colors.black,
// //         //       borderRadius: BorderRadius.only(
// //         //         topLeft: Radius.circular(12.0),
// //         //         topRight: Radius.circular(12.0),
// //         //       ),
// //         //     ),
// //         //     child: Row(
// //         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //         //       children: List.generate(
// //         //           bottomSheetIcons.length,
// //         //           (index) => Icon(
// //         //                 bottomSheetIcons[index],
// //         //                 color: index == 4 ? Colors.redAccent : Colors.white,
// //         //               )),
// //         //     ),
// //         //   ),
// //         //   borderRadius: const BorderRadius.only(
// //         //     topLeft: Radius.circular(12.0),
// //         //     topRight: Radius.circular(12.0),
// //         //   ),
// //         // )
// //       ],
// //     ),
// //   );
// // }
// }
// void showIncomingCallDialog(BuildContext context, String callerName,
//     Function onAccept, Function onDecline) {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: Text("Incoming Call"),
//         content: Text("$callerName is calling you."),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close the dialog
//               onDecline(); // Call decline logic
//             },
//             child: Text("Decline"),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close the dialog
//               onAccept(); // Call accept logic
//             },
//             child: Text("Accept"),
//           ),
//         ],
//       );
//     },
//   );
// }
// String getCurrentLoggedInUser() {
//   User? firebaseUser = FirebaseAuth.instance.currentUser;
//   return firebaseUser!.uid;
// }
//
// bool isReceiverOfCall(UserModel user) {
//   String currentUser = getCurrentLoggedInUser();
//
//   return currentUser == user.uid;
// }
// sendNotificationToReceiver("receiverFcmToken", roomId!, widget.user.name);
// if (isReceiverOfCall(widget.user)) {
//   showIncomingCallDialog(
//     context,
//     widget.user.name,
//     () {
//
//
//       // webrtcService.joinRoom(roomId!, _remoteRenderer);
//
//
//     },
//     () {
//       // Logic for declining the call
//       webrtcService.hangUp(_localRenderer);
//     },
//   );
// } else {
//   debugPrint('User is not the intended receiver');
// }

// Api.sendNotificationRequestToFriendToAcceptCall(roomId!, widget.user);

// void sendNotificationToReceiver(String receiverFcmToken, String roomId, String callerName) async {
//   final String serverKey = 'YOUR_SERVER_KEY_HERE'; // Replace with your FCM server key
//   try {
//     var response = await http.post(
//       Uri.parse('https://fcm.googleapis.com/fcm/send'),
//       headers: <String, String>{
//         'Content-Type': 'application/json',
//         'Authorization': 'key=$serverKey',
//       },
//       body: jsonEncode({
//         'to': receiverFcmToken,
//         'notification': {
//           'title': 'Incoming Call',
//           'body': '$callerName is calling you.',
//           'sound': 'default',
//         },
//         'data': {
//           'type': 'incoming_call',
//           'roomId': roomId,
//           'callerName': callerName,
//         },
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       debugPrint('Notification sent successfully');
//     } else {
//       debugPrint('Failed to send notification: ${response.body}');
//     }
//   } catch (e) {
//     debugPrint('Error sending notification: $e');
//   }
// }
