import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/utils/constants/enums.dart';
import 'package:ability_amore/app/widgets/count_down_dialer.dart';
import 'package:ability_amore/app/widgets/custom_circular_image.dart';
import 'package:ability_amore/app/commanModels/webrtc_manager.dart';
import 'package:flutter/foundation.dart';

class CallAcceptDeclinePage extends StatefulWidget {
  final UserModel user;
  final DuringCallStatus? callStatus;
  final String? roomId;

  const CallAcceptDeclinePage(
      {Key? key, required this.user, this.callStatus, this.roomId})
      : super(key: key);

  @override
  _CallAcceptDeclinePageState createState() => _CallAcceptDeclinePageState();
}

class _CallAcceptDeclinePageState extends State<CallAcceptDeclinePage> {
  late DuringCallStatus callStatus;
  List<IconData> bottomSheetIcons = [
    Icons.volume_down,
    Icons.bluetooth,
    Icons.video_call,
    Icons.mic,
    Icons.phone,
  ];
  WebRtcManager webrtcService = WebRtcManager();
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  String? roomId;
  initializeWebRTC() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
    webrtcService.onAddRemoteStream = ((stream) {
      _remoteRenderer.srcObject = stream;
      setState(() {
        print("print+{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{");
      });
    });
    webrtcService.openUserMedia(_localRenderer, _remoteRenderer);
    if (callStatus == DuringCallStatus.calling) {
      roomId = await webrtcService.createRoom(_remoteRenderer);
      debugPrint("roomID: $roomId");
      print("{{{{{{____________________________________________}}}}}}");
      print(roomId);


    } else {
      roomId = widget.roomId;
      webrtcService.joinRoom(
        roomId!,
        _remoteRenderer,
      );
    }

    if (kDebugMode) {
      print("connected successfully");
    }
  }



  @override
  void initState() {
    super.initState();
    callStatus = widget.callStatus ?? DuringCallStatus.calling;
    initializeWebRTC();
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    webrtcService.hangUp(_localRenderer);
    super.dispose();
  }

  Widget getBody() {
    switch (callStatus) {
      case DuringCallStatus.calling:
        return Center(
          child: Column(
            children: [
              const SizedBox(
                height: 100,
              ),
              Column(
                children: [
                  CustomCircularImage(size: 150, user: widget.user),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    widget.user.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    "Calling...",
                    style: TextStyle(
                        color: Colors.white,
                        shadows: [
                          BoxShadow(color: Colors.black, blurRadius: 3)
                        ],
                        fontSize: 16),
                  )
                ],
              ),
            ],
          ),
        );
      case DuringCallStatus.accepted:
        return Center(
          child: Column(
            children: [
              const SizedBox(
                height: 100,
              ),
              Column(
                children: [
                  CustomCircularImage(size: 150, user: widget.user),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    widget.user.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const CountDownDialer(
                    style: TextStyle(
                        color: Colors.white,
                        shadows: [
                          BoxShadow(color: Colors.black, blurRadius: 3)
                        ],
                        fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
        );

      case DuringCallStatus.ringing:
        return Column(
          children: [
            const Spacer(),
            Column(
              children: [
                CustomCircularImage(size: 150, user: widget.user),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  widget.user.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text(
                  "Calling...",
                  style: TextStyle(
                      color: Colors.white,
                      shadows: [BoxShadow(color: Colors.black, blurRadius: 3)],
                      fontSize: 16),
                )
              ],
            ),
            const SizedBox(
              height: 60,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                          color: Colors.green, shape: BoxShape.circle),
                      child: const Icon(Icons.phone, color: Colors.white),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      "Accept",
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: const BoxDecoration(
                          color: Colors.redAccent, shape: BoxShape.circle),
                      child: const Icon(Icons.phone_disabled_sharp,
                          color: Colors.white),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      "Decline",
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 60,
            ),
            const Text(
              "Decline & Send Message",
              style: TextStyle(color: Colors.white60, fontSize: 14),
            ),
            const SizedBox(
              height: 10,
            ),
            ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 1.0),
                child: Container(
                  width: 50,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200.withOpacity(0.2),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(20))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "I'll call you back",
                          style: TextStyle(color: Colors.white54),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Sorry, I can't talk right now",
                          style: TextStyle(color: Colors.white54),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 80,
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    print('(((((((((((((((((((((((((((((((((');

    print(_remoteRenderer);
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Call'),
      ),
      body: Column(
        children: [
          Expanded(child: RTCVideoView(_localRenderer)), // Local stream
          Expanded(
              child: RTCVideoView(
            _remoteRenderer,
          )), // Remote stream
        ],
      ),
    );
  }

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: Stack(
//       children: [
//         Container(
//           width: Get.width,
//           height: Get.height,
//           decoration: BoxDecoration(
//               image: widget.user.profilePhotoUrls[0] == null
//                   ? null
//                   : DecorationImage(
//                       image: NetworkImage(widget.user.profilePhotoUrls[0]),
//                       fit: BoxFit.cover)),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
//             child: Container(
//               decoration: BoxDecoration(color: Colors.white.withOpacity(0.0)),
//             ),
//           ),
//         ),
//         getBody(),
//         // SlidingUpPanel(
//         //   panel: Container(
//         //     color: Colors.black87,
//         //     child: Row(
//         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         //       children: List.generate(
//         //           bottomSheetIcons.length,
//         //           (index) => Icon(
//         //                 bottomSheetIcons[index],
//         //                 color: index == 4 ? Colors.redAccent : Colors.white,
//         //               )),
//         //     ),
//         //   ),
//         //   minHeight: 90,
//         //   maxHeight: 200,
//         //   collapsed: Container(
//         //     decoration: const BoxDecoration(
//         //       color: Colors.black,
//         //       borderRadius: BorderRadius.only(
//         //         topLeft: Radius.circular(12.0),
//         //         topRight: Radius.circular(12.0),
//         //       ),
//         //     ),
//         //     child: Row(
//         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         //       children: List.generate(
//         //           bottomSheetIcons.length,
//         //           (index) => Icon(
//         //                 bottomSheetIcons[index],
//         //                 color: index == 4 ? Colors.redAccent : Colors.white,
//         //               )),
//         //     ),
//         //   ),
//         //   borderRadius: const BorderRadius.only(
//         //     topLeft: Radius.circular(12.0),
//         //     topRight: Radius.circular(12.0),
//         //   ),
//         // )
//       ],
//     ),
//   );
// }
}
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