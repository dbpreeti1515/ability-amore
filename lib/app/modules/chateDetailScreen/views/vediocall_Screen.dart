// import 'package:ability_amore/app/commanModels/service.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
//
// class CallScreen extends StatefulWidget {
//   final String callId;
//   final String currentUserId;
//   final bool isCaller;
//
//   CallScreen({
//     required this.callId,
//     required this.currentUserId,
//     required this.isCaller,
//   });
//
//
//
//
//   @override
//   _CallScreenState createState() => _CallScreenState();
// }
//
// class _CallScreenState extends State<CallScreen> {
//   final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   RTCPeerConnection? _peerConnection;
//   MediaStream? _localStream;
//
//   @override
//   void initState() {
//     super.initState();
//     _localRenderer.initialize();
//     _remoteRenderer.initialize();
//     _initializeCall();
//   }
//
//   Future<void> _initializeCall() async {
//     if (widget.isCaller) {
//       await _initiateCall();
//     } else {
//       await _answerCall();
//     }
//   }
//
//   Future<void> _initiateCall() async {
//     await _createPeerConnection();
//     await _startLocalStream();
//
//     RTCSessionDescription offer = await _peerConnection!.createOffer();
//     await _peerConnection!.setLocalDescription(offer);
//
//     // Send the offer to Firestore
//     await FirebaseDataSource().acceptCall(callId: widget.callId, answer: offer);
//
//     // Listen for ICE candidates
//     FirebaseDataSource().getIceCandidates(widget.callId, widget.currentUserId).listen((candidates) {
//       for (RTCIceCandidate candidate in candidates) {
//         _peerConnection?.addCandidate(candidate);
//       }
//     });
//   }
//
//   Future<void> _answerCall() async {
//     RTCSessionDescription? offer = await FirebaseDataSource().getOffer(widget.callId);
//     if (offer != null) {
//       await _createPeerConnection();
//       await _startLocalStream();
//
//       await _peerConnection?.setRemoteDescription(offer);
//
//       RTCSessionDescription answer = await _peerConnection!.createAnswer();
//       await _peerConnection!.setLocalDescription(answer);
//
//       await FirebaseDataSource().acceptCall(callId: widget.callId, answer: answer);
//
//       FirebaseDataSource().getIceCandidates(widget.callId, widget.currentUserId).listen((candidates) {
//         for (RTCIceCandidate candidate in candidates) {
//           _peerConnection?.addCandidate(candidate);
//         }
//       });
//     }
//   }
//
//   Future<void> _createPeerConnection() async {
//     _peerConnection = await createPeerConnection({
//       'iceServers': [
//         {'urls': 'stun:stun1.l.google.com:19302'},
//         {'urls': 'stun:stun2.l.google.com:19302'},
//       ],
//     });
//
//     // Event for when the ICE candidate is gathered
//     _peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       FirebaseDataSource().addIceCandidate(
//         callId: widget.callId,
//         candidate: candidate,
//         userId: widget.currentUserId,
//       );
//     };
//
//     // Event for when the remote stream is received
//     _peerConnection?.onTrack = (RTCTrackEvent event) {
//       if (event.streams.isNotEmpty) {
//         setState(() {
//           _remoteRenderer.srcObject = event.streams[0];
//         });
//       }
//     };
//   }
//
//   Future<void> _startLocalStream() async {
//     _localStream = await navigator.mediaDevices.getUserMedia({
//       'video': true,
//       'audio': true,
//     });
//
//     _localStream?.getTracks().forEach((track) {
//       _peerConnection?.addTrack(track, _localStream!);
//     });
//
//     setState(() {
//       _localRenderer.srcObject = _localStream;
//     });
//   }
//
//   @override
//   void dispose() {
//     _localRenderer.dispose();
//     _remoteRenderer.dispose();
//     _peerConnection?.dispose();
//     _localStream?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Video Call'),
//       ),
//       body: Column(
//         children: [
//           Expanded(child: RTCVideoView(_localRenderer)), // Local stream
//           Expanded(child: RTCVideoView(_remoteRenderer, mirror: true)), // Remote stream
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// // class VideoCallScreen extends StatefulWidget {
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
// //   _VideoCallScreenState createState() => _VideoCallScreenState();
// // }
// //
// //
// //
// //
// // class _VideoCallScreenState extends State<VideoCallScreen> {
// //   RTCPeerConnection? _peerConnection;
// //   RTCVideoRenderer _localRenderer = RTCVideoRenderer();
// //   RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
// //   MediaStream? _localStream;
// //   bool _cameraInitialized = false;
// //   bool _isCallInProgress = true;
// //   List<RTCIceCandidate> _iceCandidateBuffer = []; // Buffer ICE candidates if the connection isn't ready
// //
// //   final Map<String, dynamic> configuration = {
// //     'iceServers': [
// //       {'urls': 'stun:stun.l.google.com:19302'}, // Google's public STUN server
// //     ]
// //   };
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeRenderers();
// //     if (widget.isCaller) {
// //       _startCall(); // Caller starts the call
// //     } else {
// //       _listenForCall(); // Receiver listens for the call
// //     }
// //     _listenForCallEnd(); // Handle call end signals
// //   }
// //
// //   Future<void> _initializeRenderers() async {
// //     await _localRenderer.initialize();
// //     await _remoteRenderer.initialize();
// //     print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Renderers initialized');
// //   }
// //
// //   Future<void> _disposeRenderers() async {
// //     if (_localRenderer.textureId != null) _localRenderer.dispose();
// //     if (_remoteRenderer.textureId != null) _remoteRenderer.dispose();
// //   }
// //
// //   Future<void> _requestPermissions() async {
// //     await Permission.camera.request();
// //     await Permission.microphone.request();
// //   }
// //
// //   Future<void> _startCameraSession() async {
// //     if (_cameraInitialized) return;
// //     _localStream = await navigator.mediaDevices.getUserMedia({
// //       'audio': true,
// //       'video': true,
// //     });
// //     _localRenderer.srcObject = _localStream;
// //
// //     _localStream!.getTracks().forEach((track) {
// //       _peerConnection?.addTrack(track, _localStream!);
// //     });
// //
// //     setState(() {
// //       _cameraInitialized = true;
// //     });
// //   }
// //
// //   // Added stop camera session method
// //   Future<void> _stopCameraSession() async {
// //     if (_localStream != null) {
// //       _localStream!.getTracks().forEach((track) {
// //         track.stop();
// //       });
// //       _localStream = null;
// //     }
// //     _cameraInitialized = false;
// //   }
// //
// //   Future<void> _endCall() async {
// //     await _stopCameraSession(); // Stop the camera session here
// //     await _peerConnection?.close();
// //     await _disposeRenderers();
// //
// //     FirebaseFirestore.instance.collection('calls').doc(widget.chatId).update({
// //       'callEnded': true,
// //     }).catchError((error) {
// //       print("Error updating Firestore: $error");
// //     });
// //
// //     if (mounted) {
// //       Navigator.of(context).pop(); // Safely navigate back
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     _endCall(); // Ensure the call is cleaned up before disposing of the widget
// //     super.dispose();
// //   }
// //
// //   void _startCall() async {
// //     await _requestPermissions();
// //     _peerConnection = await createPeerConnection(configuration);
// //     await _startCameraSession();
// //
// //     _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //       FirebaseFirestore.instance.collection('calls').doc(widget.chatId).update({
// //         'callerCandidates': FieldValue.arrayUnion([candidate.toMap()])
// //       });
// //     };
// //
// //     _peerConnection!.onTrack = (RTCTrackEvent event) {
// //       if (event.streams.isNotEmpty) {
// //         setState(() {
// //           _remoteRenderer.srcObject = event.streams[0];
// //         });
// //       }
// //     };
// //
// //     RTCSessionDescription offer = await _peerConnection!.createOffer();
// //     await _peerConnection!.setLocalDescription(offer);
// //     _sendOffer(offer);
// //   }
// //
// //   Future<void> _sendOffer(RTCSessionDescription offer) async {
// //     FirebaseFirestore.instance.collection('calls').doc(widget.chatId).set({
// //       'callerId': widget.currentUserId,
// //       'receiverId': widget.receiverUserId,
// //       'offer': {
// //         'type': offer.type,
// //         'sdp': offer.sdp,
// //       },
// //       'callEnded': false,
// //       'createdAt': FieldValue.serverTimestamp(),
// //     });
// //   }
// //
// //   void _listenForCall() async {
// //     print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Listening for call as receiver');
// //     FirebaseFirestore.instance
// //         .collection('calls')
// //         .doc(widget.chatId)
// //         .snapshots()
// //         .listen((snapshot) async {
// //       if (!snapshot.exists) return;
// //       var data = snapshot.data()!;
// //       if (data['offer'] != null && _isCallInProgress) {
// //         print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Offer received by receiver');
// //         await _acceptCall(data['offer']);
// //       }
// //
// //       if (data['callerCandidates'] != null &&
// //           data['callerCandidates'].isNotEmpty) {
// //         for (var candidate in data['callerCandidates']) {
// //           if (_peerConnection != null &&
// //               _peerConnection!.signalingState != RTCSignalingState.RTCSignalingStateClosed) {
// //             print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{ ICE candidate received by receiver');
// //             _peerConnection?.addCandidate(RTCIceCandidate(
// //               candidate['candidate'],
// //               candidate['sdpMid'],
// //               candidate['sdpMLineIndex'],
// //             ));
// //           } else {
// //             print("Peer connection closed, ignoring ICE candidate");
// //           }
// //         }
// //       }
// //     });
// //   }
// //
// //   Future<void> _acceptCall(Map<String, dynamic> offer) async {
// //     RTCSessionDescription remoteOffer =
// //     RTCSessionDescription(offer['sdp'], offer['type']);
// //
// //     if (_peerConnection == null) {
// //       print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{ Creating new peer connection for receiver');
// //       _peerConnection = await createPeerConnection(configuration);
// //       await _startCameraSession();
// //     }
// //
// //     if (_peerConnection?.signalingState == RTCSignalingState.RTCSignalingStateHaveRemoteOffer ||
// //         _peerConnection?.signalingState == RTCSignalingState.RTCSignalingStateStable) {
// //       await _peerConnection!.setRemoteDescription(remoteOffer);
// //     } else {
// //       print("Peer connection is not in a valid state to set the remote description.");
// //       return;
// //     }
// //
// //     _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //       FirebaseFirestore.instance.collection('calls').doc(widget.chatId).update({
// //         'receiverCandidates': FieldValue.arrayUnion([candidate.toMap()])
// //       });
// //     };
// //
// //     _peerConnection!.onTrack = (RTCTrackEvent event) {
// //       if (event.streams.isNotEmpty) {
// //         setState(() {
// //           _remoteRenderer.srcObject = event.streams[0];
// //         });
// //       }
// //     };
// //
// //     RTCSessionDescription answer = await _peerConnection!.createAnswer();
// //     await _peerConnection!.setLocalDescription(answer);
// //     _sendAnswer(answer);
// //
// //     for (var candidate in _iceCandidateBuffer) {
// //       _peerConnection?.addCandidate(candidate);
// //     }
// //     _iceCandidateBuffer.clear();
// //   }
// //
// //   Future<void> _sendAnswer(RTCSessionDescription answer) async {
// //     FirebaseFirestore.instance.collection('calls').doc(widget.chatId).update({
// //       'answer': {
// //         'type': answer.type,
// //         'sdp': answer.sdp,
// //       },
// //     });
// //   }
// //
// //   void _listenForCallEnd() {
// //     FirebaseFirestore.instance
// //         .collection('calls')
// //         .doc(widget.chatId)
// //         .snapshots()
// //         .listen((snapshot) async {
// //       if (!snapshot.exists) return;
// //       var data = snapshot.data()!;
// //       if (data['callEnded'] == true) {
// //         _isCallInProgress = false; // Set call state to ended
// //         _endCall();
// //       }
// //
// //       if (data['receiverCandidates'] != null &&
// //           data['receiverCandidates'].isNotEmpty) {
// //         for (var candidate in data['receiverCandidates']) {
// //           if (_peerConnection?.signalingState == RTCSignalingState.RTCSignalingStateClosed) {
// //             print("Peer connection closed, ignoring ICE candidate");
// //             continue;
// //           }
// //           _peerConnection?.addCandidate(RTCIceCandidate(
// //             candidate['candidate'],
// //             candidate['sdpMid'],
// //             candidate['sdpMLineIndex'],
// //           ));
// //         }
// //       }
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Video Call'),
// //         actions: [
// //           IconButton(
// //             icon: Icon(Icons.call_end, color: Colors.red),
// //             onPressed: _endCall,
// //           ),
// //         ],
// //       ),
// //       body: Stack(
// //         children: [
// //           Positioned.fill(
// //             child: RTCVideoView(_remoteRenderer), // Remote video feed
// //           ),
// //           Positioned(
// //             right: 20,
// //             bottom: 20,
// //             width: 120,
// //             height: 160,
// //             child: RTCVideoView(_localRenderer, mirror: true), // Local video feed
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// // class VideoCallScreen extends StatefulWidget {
// //   final String currentUserId;
// //   final String chatId;
// //   final String receiverUserId; // Receiver's ID
// //
// //   VideoCallScreen({
// //     required this.currentUserId,
// //     required this.chatId,
// //     required this.receiverUserId,
// //   });
// //
// //   @override
// //   _VideoCallScreenState createState() => _VideoCallScreenState();
// // }
// //
// // class _VideoCallScreenState extends State<VideoCallScreen> {
// //   RTCPeerConnection? _peerConnection;
// //   RTCVideoRenderer _localRenderer = RTCVideoRenderer();
// //   RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
// //
// //   // ICE server configuration
// //   final Map<String, dynamic> configuration = {
// //     'iceServers': [
// //       {'urls': 'stun:stun.l.google.com:19302'},  // Google's public STUN server
// //     ]
// //   };
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeRenderers();
// //     _startCall(); // For initiating the call
// //   }
// //
// //   @override
// //   void dispose() {
// //     _localRenderer.dispose();
// //     _remoteRenderer.dispose();
// //     super.dispose();
// //   }
// //
// //   void _initializeRenderers() async {
// //     await _localRenderer.initialize();
// //     await _remoteRenderer.initialize();
// //   }
// //
// //   Future<void> requestPermissions() async {
// //     await Permission.camera.request();
// //     await Permission.microphone.request();
// //   }
// //
// //   // For the caller: Start the call
// //   void _startCall() async {
// //     // Request permissions
// //     await requestPermissions();
// //
// //     // Create offer, set up signaling, etc.
// //     final offer = await _createOffer();
// //     await _sendOffer(offer);
// //   }
// //
// //   // Create WebRTC offer
// //   Future<RTCSessionDescription> _createOffer() async {
// //     _peerConnection = await createPeerConnection(configuration);
// //
// //     MediaStream localStream = await navigator.mediaDevices.getUserMedia({
// //       'audio': true,
// //       'video': true,
// //     });
// //     _localRenderer.srcObject = localStream;
// //     localStream.getTracks().forEach((track) {
// //       _peerConnection!.addTrack(track, localStream);
// //     });
// //
// //     RTCSessionDescription offer = await _peerConnection!.createOffer();
// //     await _peerConnection!.setLocalDescription(offer);
// //     return offer;
// //   }
// //
// //   // Send the offer to Firestore
// //   Future<void> _sendOffer(RTCSessionDescription offer) async {
// //     FirebaseFirestore.instance.collection('calls').doc(widget.chatId).set({
// //       'callerId': widget.currentUserId,
// //       'receiverId': widget.receiverUserId, // Receiver's ID
// //       'offer': {
// //         'type': offer.type,
// //         'sdp': offer.sdp,
// //       },
// //       'createdAt': FieldValue.serverTimestamp(),
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Video Call'),
// //       ),
// //       body: Stack(
// //         children: [
// //           Positioned.fill(
// //             child: RTCVideoView(_remoteRenderer),
// //           ),
// //           Positioned(
// //             right: 20,
// //             bottom: 20,
// //             width: 120,
// //             height: 160,
// //             child: RTCVideoView(_localRenderer),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// // import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
// //
// // class CallPage extends StatelessWidget {
// //   final String callID;
// //
// //   CallPage({required this.callID});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return ZegoUIKitPrebuiltCall(
// //       appID: 1112214254,
// //       appSign: '51915917fc94f10c6c70447224559b2b026b560cc13153a0dbefb40b0a5348d9',
// //       userID: FirebaseAuth.instance.currentUser?.uid ?? '', // User ID
// //       userName: 'User Name', // Set the current user's name
// //       callID: callID, // Unique call ID
// //       config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(), // 1:1 video call config
// //     );
// //   }
// // }
//
// // import 'package:flutter/material.dart';
// // import 'package:flutter_webrtc/flutter_webrtc.dart';
// // import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
// //
// // class CallPage extends StatelessWidget {
// //   const CallPage({Key? key, required this.callID}) : super(key: key);
// //   final String callID;
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return ZegoUIKitPrebuiltCall(
// //       appID: , // Fill in the appID that you get from ZEGOCLOUD Admin Console.
// //       appSign: yourAppSign, // Fill in the appSign that you get from ZEGOCLOUD Admin Console.
// //       userID: 'user_id',
// //       userName: 'user_name',
// //       callID: callID,
// //       // You can also use groupVideo/groupVoice/oneOnOneVoice to make more types of calls.
// //       config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
// //     );
// //   }
// // }
