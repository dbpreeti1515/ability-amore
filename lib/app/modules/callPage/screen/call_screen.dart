import 'package:flutter/material.dart';
// import 'package:zego_uikit/zego_uikit.dart';
// import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class CallPage extends StatelessWidget {
  const CallPage({
    Key? key,
    required this.inviteeID,
    required this.inviteeName,
    this.isVideoCall = false,
  }) : super(key: key);

  final String inviteeID;
  final String inviteeName;
  final bool isVideoCall;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call Invitation')),
      // body: Center(
      //   child: ZegoSendCallInvitationButton(
      //     isVideoCall: false,
      //     invitees: [
      //       ZegoUIKitUser(id: inviteeID, name: inviteeName),
      //     ],
      //     buttonSize: const Size(200, 50),
      //     iconSize: const Size(24, 24),
      //     // text: 'Send ${isVideoCall ? 'Video' : 'Audio'} Call Invitation',
      //   ),
      // ),
    );
  }
}
