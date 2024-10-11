import 'package:get/get.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' as webrtc;
import 'package:get/get.dart';

import 'package:get/get.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' as webrtc;
import 'package:cloud_firestore/cloud_firestore.dart';

class CallController extends GetxController {
  final String currentUserId;
  final String chatId;
  final String receiverUserId;
  final bool isCaller;

  CallController({
    required this.currentUserId,
    required this.chatId,
    required this.receiverUserId,
    required this.isCaller,
  });

  Map<String, dynamic>? offer; // Store the offer here

  var isCallAccepted = false.obs;
  var iceCandidateBuffer = <RTCIceCandidate>[].obs;
  RTCPeerConnection? peerConnection;
  webrtc.MediaStream? localStream;
  webrtc.RTCVideoRenderer localRenderer = webrtc.RTCVideoRenderer();
  webrtc.RTCVideoRenderer remoteRenderer = webrtc.RTCVideoRenderer();

  @override
  void onInit() {
    super.onInit();
    initializeRenderers();
    if (isCaller) {
      startCall();
    } else {
      listenForCall();
    }
  }

  Future<void> initializeRenderers() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();
  }

  Future<void> startCall() async {
    peerConnection = await webrtc.createPeerConnection({
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'}
      ]
    });

    peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
      FirebaseFirestore.instance.collection('calls').doc(chatId).update({
        'callerCandidates': FieldValue.arrayUnion([candidate.toMap()])
      });
    };

    peerConnection!.onTrack = (webrtc.RTCTrackEvent event) {
      if (event.streams.isNotEmpty) {
        remoteRenderer.srcObject = event.streams[0];
      }
    };

    // Start local camera and mic stream using the webrtc navigator alias
    localStream = await webrtc.navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': true,
    });
    localRenderer.srcObject = localStream;

    localStream!.getTracks().forEach((track) {
      peerConnection?.addTrack(track, localStream!);
    });

    webrtc.RTCSessionDescription offer = await peerConnection!.createOffer();
    await peerConnection!.setLocalDescription(offer);

    FirebaseFirestore.instance.collection('calls').doc(chatId).set({
      'offer': {'type': offer.type, 'sdp': offer.sdp},
      'callEnded': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> listenForCall() async {
    FirebaseFirestore.instance
        .collection('calls')
        .doc(chatId)
        .snapshots()
        .listen((snapshot) async {
      if (!snapshot.exists) return;
      var data = snapshot.data()!;
      if (data['offer'] != null && !isCallAccepted.value) {
        offer = data['offer']; // Store the offer in the controller

        await acceptCall(data['offer']);
      }

      if (data['callerCandidates'] != null &&
          data['callerCandidates'].isNotEmpty) {
        for (var candidate in data['callerCandidates']) {
          _handleIceCandidate(webrtc.RTCIceCandidate(
            candidate['candidate'],
            candidate['sdpMid'],
            candidate['sdpMLineIndex'],
          ));
        }
      }
    });
  }

  Future<void> acceptCall(Map<String, dynamic> offer) async {
    webrtc.RTCSessionDescription remoteOffer =
        webrtc.RTCSessionDescription(offer['sdp'], offer['type']);
    peerConnection = await webrtc.createPeerConnection({
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'}
      ]
    });

    await peerConnection!.setRemoteDescription(remoteOffer);
    webrtc.RTCSessionDescription answer = await peerConnection!.createAnswer();
    await peerConnection!.setLocalDescription(answer);

    FirebaseFirestore.instance.collection('calls').doc(chatId).update({
      'answer': {'type': answer.type, 'sdp': answer.sdp}
    });

    isCallAccepted.value = true;
    for (var candidate in iceCandidateBuffer) {
      peerConnection?.addCandidate(candidate);
    }
    iceCandidateBuffer.clear();
  }

  void _handleIceCandidate(webrtc.RTCIceCandidate candidate) {
    if (!isCallAccepted.value) {
      iceCandidateBuffer.add(candidate); // Buffer ICE candidates
    } else {
      peerConnection
          ?.addCandidate(candidate); // Add candidate once the call is accepted
    }
  }

  Future<void> endCall() async {
    peerConnection?.close();
    localStream?.dispose();
    localRenderer.dispose();
    remoteRenderer.dispose();
    FirebaseFirestore.instance.collection('calls').doc(chatId).update({
      'callEnded': true,
    });
  }

  @override
  void onClose() {
    endCall();
    super.onClose();
  }
}

// import 'package:get/get.dart';
//
// class VedioCallScreenController extends GetxController {
//   //TODO: Implement VedioCallScreenController
//
//   final count = 0.obs;
//   @override
//   void onInit() {
//     super.onInit();
//   }
//
//   @override
//   void onReady() {
//     super.onReady();
//   }
//
//   @override
//   void onClose() {
//     super.onClose();
//   }
//
//   void increment() => count.value++;
// }
