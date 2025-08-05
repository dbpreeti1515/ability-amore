// import 'dart:convert';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
//
// typedef StreamStateCallback = void Function(MediaStream stream);
//
// class WebRtcManager {
//   Map<String, dynamic> configuration = {
//     'iceServers': [
//       {
//         'urls': [
//           'stun:stun1.l.google.com:19302',
//           'stun:stun2.l.google.com:19302'
//         ]
//       }
//     ]
//   };
//
//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   MediaStream? remoteStream;
//   String? roomId;
//   String? currentRoomText;
//   StreamStateCallback? onAddRemoteStream;
//
//   /// Create a new room and set up peer connection
//   Future<String> createRoom(RTCVideoRenderer remoteRenderer,BuildContext context) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc();
//
//     print('Create PeerConnection with configuration: $configuration');
//
//     // Create Peer Connection
//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();
//
//     // Get local media stream
//     if (localStream == null) {
//       localStream = await _getUserMedia();
//     }
//
//     // Add local stream tracks to peer connection
//     localStream?.getTracks().forEach((track) {
//       peerConnection?.addTrack(track, localStream!);
//     });
//
//     // Collect ICE candidates
//     var callerCandidatesCollection = roomRef.collection('callerCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       print('Got candidate: ${candidate.toMap()}');
//       callerCandidatesCollection.add(candidate.toMap());
//     };
//
//     // Create and set offer SDP
//     RTCSessionDescription offer = await peerConnection!.createOffer();
//     await peerConnection!.setLocalDescription(offer);
//     print('Created offer: $offer');
//
//     // Save the offer in Firestore
//     // Map<String, dynamic> roomWithOffer = {'offer': offer.toMap()};
//     Map<String, dynamic> roomWithOffer = {
//       'offer': offer.toMap(),
//       'callEnded': false  // Add callEnded field with default value false
//     };
//
//     await roomRef.set(roomWithOffer);
//     roomId = roomRef.id;
//     print('New room created with offer. Room ID: $roomId');
//     currentRoomText = 'Current room is $roomId - You are the caller!';
//
//     // Handle remote tracks
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       if (event.streams.isNotEmpty) {
//         remoteStream = event.streams[0];
//         remoteRenderer.srcObject = remoteStream;
//         onAddRemoteStream?.call(remoteStream!);
//       }
//     };
//     // Listen for remote session description and call-ended field
//     roomRef.snapshots().listen((snapshot) async {
//       if (!snapshot.exists || snapshot.data() == null) {
//         print('Room document no longer exists or is null');
//         return;
//       }
//       print('Got updated room: ${snapshot.data()}');
//       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
//
//       // Check if the call has ended
//
//       // Check if call ended
//       // if (data['callEnded'] == true) {
//       //   print('The other user has ended the call');
//       //   // await hangUp(remoteRenderer);
//       //   Navigator.pop(context);  // Navigate back when the call ends
//       //   // End the call on the current device
//       // }
//       // Set remote description from answer if available
//       if (peerConnection != null &&
//           peerConnection!.signalingState != RTCSignalingState.RTCSignalingStateClosed) {
//         if (data['answer'] != null) {
//           RTCSessionDescription answer = RTCSessionDescription(
//             data['answer']['sdp'],
//             data['answer']['type'],
//           );
//           try {
//             await peerConnection?.setRemoteDescription(answer);
//             print('Remote description set successfully');
//           } catch (e) {
//             print('Error setting remote description: $e');
//           }
//         }
//       } else {
//         print('Peer connection is closed or invalid, skipping remote description');
//       }
//
//       // if (data['answer'] != null) {
//       //   RTCSessionDescription answer = RTCSessionDescription(
//       //     data['answer']['sdp'],
//       //     data['answer']['type'],
//       //   );
//       //   await peerConnection?.setRemoteDescription(answer);
//       // }
//     });
//
//     // Listen for callee ICE candidates
//     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
//       snapshot.docChanges.forEach((change) {
//         if (change.type == DocumentChangeType.added) {
//           Map<String, dynamic> data = change.doc.data() as Map<String, dynamic>;
//           print('Got new remote ICE candidate: ${jsonEncode(data)}');
//           peerConnection!.addCandidate(
//             RTCIceCandidate(
//               data['candidate'],
//               data['sdpMid'],
//               data['sdpMLineIndex'],
//             ),
//           );
//         }
//       });
//     });
//     return roomId!;
//   }
//   /// Join an existing room
//   Future<void> joinRoom(String roomId, RTCVideoRenderer remoteRenderer,BuildContext context) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);
//     var roomSnapshot = await roomRef.get();
//     print('Got room ${roomSnapshot.exists}');
//     if (roomSnapshot.exists) {
//       // Create Peer Connection
//       peerConnection = await createPeerConnection(configuration);
//       registerPeerConnectionListeners();
//       // Get local media stream
//       if (localStream == null) {
//         localStream = await _getUserMedia();
//       }
//       localStream?.getTracks().forEach((track) {
//         peerConnection?.addTrack(track, localStream!);
//       });
//       peerConnection?.onTrack = (RTCTrackEvent event) {
//         if (event.streams.isNotEmpty) {
//           remoteStream = event.streams[0];
//           remoteRenderer.srcObject = remoteStream;
//           onAddRemoteStream?.call(remoteStream!);
//         }
//       };
//       roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
//         snapshot.docChanges.forEach((change) {
//           if (change.type == DocumentChangeType.added) {
//             Map<String, dynamic> data = change.doc.data() as Map<String, dynamic>;
//             print('Got new remote ICE candidate: ${jsonEncode(data)}');
//             peerConnection!.addCandidate(
//               RTCIceCandidate(
//                 data['candidate'],
//                 data['sdpMid'],
//                 data['sdpMLineIndex'],
//               ),
//             );
//           }
//         });
//       });
//       var data = roomSnapshot.data() as Map<String, dynamic>;
//       var offer = data['offer'];
//       this.roomId = roomId;
//       await peerConnection?.setRemoteDescription(
//         RTCSessionDescription(offer['sdp'], offer['type']),
//       );
//       print('Set remote description from offer.');
//       // Create and set answer SDP
//       var answer = await peerConnection!.createAnswer();
//       await peerConnection!.setLocalDescription(answer);
//       print('Created answer and set local description.');
//
//       // Update the room with the answer
//       Map<String, dynamic> roomWithAnswer = {
//         'answer': {'type': answer.type, 'sdp': answer.sdp}
//       };
//       await roomRef.update(roomWithAnswer);
//       print('Updated room with answer.');
//
//       // Listen for call-ended field and terminate if the call is ended
//
//
//       roomRef.snapshots().listen((snapshot) async {
//         if (!snapshot.exists || snapshot.data() == null) {
//           print('Room document no longer exists or is null');
//           return;
//         }
//         if (!snapshot.exists) return;
//         Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
//         // Check if the call has ended
//
//         // Check if call ended
//         // if (data['callEnded'] == true) {
//         //   print('The other user has ended the call');
//         //   // await hangUp(remoteRenderer);
//         //   Navigator.pop(context);  // Navigate back when the call ends
//         //
//         //
//         //
//         //   // End the call on the current device
//         // }
//
//       });
//
//       // Listen for callee ICE candidates
//       var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
//       peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
//         print('Got ICE candidate: ${candidate.toMap()}');
//         calleeCandidatesCollection.add(candidate.toMap());
//       };
//     }
//   }
//
//   /// Handle media opening for local and remote video streams
//   ///
//   ///
//   ///
//   // Future<void> openMicrophoneOnly(RTCVideoRenderer localRenderer) async {
//   //   // Get only the audio stream (microphone)
//   //   localStream = await navigator.mediaDevices.getUserMedia({
//   //     'audio': true,  // Enable only audio
//   //     'video': false, // Disable video
//   //   });
//   //
//   //   // Assign the local stream to the renderer
//   //   localRenderer.srcObject = localStream;
//   // }
//
//   Future<void> openMicrophoneOnly(
//       RTCVideoRenderer localVideo,
//       RTCVideoRenderer remoteVideo,
//       ) async {
//     try {
//       // Get user media (camera and microphone)
//
//       print("***************************************************************");
//       var stream = await navigator.mediaDevices.getUserMedia({
//         'video': false,
//         'audio': true,
//       });
//
//       // Set the local stream to local video renderer
//       localVideo.srcObject = stream;
//       localStream = stream;
//
//       remoteVideo.srcObject = null;
//       print("User media opened successfully.");
//     } catch (e) {
//       print("Error opening user media: $e");
//     }
//   }
//
//
//   Future<void> openUserMedia(
//       RTCVideoRenderer localVideo,
//       RTCVideoRenderer remoteVideo,
//       ) async {
//     try {
//       // Get user media (camera and microphone)
//       var stream = await navigator.mediaDevices.getUserMedia({
//         'video': true,
//         'audio': true,
//       });
//
//       // Set the local stream to local video renderer
//       localVideo.srcObject = stream;
//       localStream = stream;
//
//       remoteVideo.srcObject = null;
//
//       print("User media opened successfully.");
//     } catch (e) {
//       print("Error opening user media: $e");
//     }
//   }
//   Future<void> hangUp(RTCVideoRenderer localVideo) async {
//     // Check if local stream exists and stop its tracks
//     if (localVideo.srcObject != null) {
//       localVideo.srcObject!.getTracks().forEach((track) => track.stop());
//     }
//
//     // Stop remote stream tracks if it exists
//     remoteStream?.getTracks().forEach((track) => track.stop());
//
//     // Close peer connection if it exists
//     peerConnection?.close();
//     peerConnection = null;
//
//     // Mark the room as ended in Firestore if roomId is not null
//     if (roomId != null) {
//       var db = FirebaseFirestore.instance;
//       var roomRef = db.collection('rooms').doc(roomId);
//       await roomRef.update({'callEnded': true});
//
//       // Clean up Firestore collections
//       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//       calleeCandidates.docs.forEach((document) => document.reference.delete());
//
//       var callerCandidates = await roomRef.collection('callerCandidates').get();
//       callerCandidates.docs.forEach((document) => document.reference.delete());
//
//       await roomRef.delete();  // Optionally delete the room after the call ends
//     }
//
//     // Dispose of media streams
//     localStream?.dispose();
//     remoteStream?.dispose();
//
//     localStream = null;
//     remoteStream = null;
//   }
//
//   // Future<void> hangUp(RTCVideoRenderer localVideo) async {
//   //   // Stop local stream tracks
//   //   List<MediaStreamTrack> tracks = localVideo.srcObject!.getTracks();
//   //   tracks.forEach((track) {
//   //     track.stop();
//   //   });
//   //   print("((((((((((((((((((((((((((((((((((((((((((((((((((");
//   //   // Stop remote stream if it exists
//   //   if (remoteStream != null) {
//   //     remoteStream!.getTracks().forEach((track) => track.stop());
//   //   }
//   //
//   //   // Close peer connection
//   //   peerConnection?.close();
//   //   peerConnection = null;
//   //
//   //   // Mark the room as ended in Firestore
//   //   if (roomId != null) {
//   //
//   //     print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
//   //     var db = FirebaseFirestore.instance;
//   //     var roomRef = db.collection('rooms').doc(roomId);
//   //     await roomRef.update({'callEnded': true}); // Set callEnded to true
//   //     // Clean up Firestore collections
//   //     var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//   //     calleeCandidates.docs.forEach((document) => document.reference.delete());
//   //
//   //     var callerCandidates = await roomRef.collection('callerCandidates').get();
//   //     callerCandidates.docs.forEach((document) => document.reference.delete());
//   //     await roomRef.delete();  // Optionally delete the room after the call ends
//   //   }
//   //
//   //   // Dispose of media streams
//   //   localStream?.dispose();
//   //   remoteStream?.dispose();
//   //
//   //   localStream = null;
//   //   remoteStream = null;
//   // }
//
//
//
//   /// Get user media (camera and microphone)
//   Future<MediaStream> _getUserMedia() async {
//     final Map<String, dynamic> mediaConstraints = {
//       'audio': true,
//       'video': {
//         'facingMode': 'user',
//       },
//     };
//     return await navigator.mediaDevices.getUserMedia(mediaConstraints);
//   }
//
//   /// Register peer connection listeners for debugging purposes
//   void registerPeerConnectionListeners() {
//     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
//       print('ICE gathering state changed: $state');
//     };
//
//     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
//       print('Connection state change: $state');
//     };
//
//     peerConnection?.onSignalingState = (RTCSignalingState state) {
//       print('Signaling state change: $state');
//     };
//
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       print("Got remote track: ${event.track.kind}");
//       if (event.track.kind == 'video') {
//         // Handle video track
//         event.streams[0].getVideoTracks().forEach((track) {
//           remoteStream = event.streams[0];
//           onAddRemoteStream?.call(remoteStream!);
//         });
//       }
//     };
//   }
// }
//
//
// // typedef StreamStateCallback = void Function(MediaStream stream);
// //
// // class WebRtcManager {
// //   Map<String, dynamic> configuration = {
// //     'iceServers': [
// //       {
// //         'urls': [
// //           'stun:stun1.l.google.com:19302',
// //           'stun:stun2.l.google.com:19302'
// //         ]
// //       }
// //     ]
// //   };
// //
// //   RTCPeerConnection? peerConnection;
// //   MediaStream? localStream;
// //   MediaStream? remoteStream;
// //   String? roomId;
// //   String? currentRoomText;
// //   StreamStateCallback? onAddRemoteStream;
// //
// //   Future<String> createRoom(RTCVideoRenderer remoteRenderer) async {
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc();
// //
// //     print('Create PeerConnection with configuration: $configuration');
// //
// //     // Create Peer Connection
// //     peerConnection = await createPeerConnection(configuration);
// //     registerPeerConnectionListeners();
// //
// //     // Get local media stream
// //     if (localStream == null) {
// //       localStream = await _getUserMedia();
// //     }
// //
// //     // Add local stream tracks to peer connection
// //     localStream?.getTracks().forEach((track) {
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     // Collect ICE candidates
// //     var callerCandidatesCollection = roomRef.collection('callerCandidates');
// //     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
// //       print('Got candidate: ${candidate.toMap()}');
// //       callerCandidatesCollection.add(candidate.toMap());
// //     };
// //
// //     // Create and set offer SDP
// //     RTCSessionDescription offer = await peerConnection!.createOffer();
// //     await peerConnection!.setLocalDescription(offer);
// //     print('Created offer: $offer');
// //
// //     // Save the offer in Firestore
// //     Map<String, dynamic> roomWithOffer = {'offer': offer.toMap()};
// //     await roomRef.set(roomWithOffer);
// //     roomId = roomRef.id;
// //     print('New room created with offer. Room ID: $roomId');
// //     currentRoomText = 'Current room is $roomId - You are the caller!';
// //
// //     // Handle remote tracks
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       if (event.streams.isNotEmpty) {
// //         remoteStream = event.streams[0];
// //         remoteRenderer.srcObject = remoteStream;
// //         onAddRemoteStream?.call(remoteStream!);
// //       }
// //     };
// //
// //     // Listen for remote session description
// //     roomRef.snapshots().listen((snapshot) async {
// //       print('Got updated room: ${snapshot.data()}');
// //       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
// //       if (data['answer'] != null) {
// //         RTCSessionDescription answer = RTCSessionDescription(
// //           data['answer']['sdp'],
// //           data['answer']['type'],
// //         );
// //         await peerConnection?.setRemoteDescription(answer);
// //       }
// //     });
// //
// //     // Listen for callee ICE candidates
// //     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
// //       snapshot.docChanges.forEach((change) {
// //         if (change.type == DocumentChangeType.added) {
// //           Map<String, dynamic> data = change.doc.data() as Map<String, dynamic>;
// //           print('Got new remote ICE candidate: ${jsonEncode(data)}');
// //           peerConnection!.addCandidate(
// //             RTCIceCandidate(
// //               data['candidate'],
// //               data['sdpMid'],
// //               data['sdpMLineIndex'],
// //             ),
// //           );
// //         }
// //       });
// //     });
// //
// //     return roomId!;
// //   }
// //
// //   Future<void> joinRoom(String roomId, RTCVideoRenderer remoteRenderer) async {
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc(roomId);
// //     var roomSnapshot = await roomRef.get();
// //     print('Got room ${roomSnapshot.exists}');
// //
// //     if (roomSnapshot.exists) {
// //       // Create Peer Connection
// //       peerConnection = await createPeerConnection(configuration);
// //       registerPeerConnectionListeners();
// //
// //       // Get local media stream
// //       if (localStream == null) {
// //         localStream = await _getUserMedia();
// //       }
// //
// //       // Add local stream tracks to peer connection
// //       localStream?.getTracks().forEach((track) {
// //         peerConnection?.addTrack(track, localStream!);
// //       });
// //
// //       // Handle remote tracks
// //       peerConnection?.onTrack = (RTCTrackEvent event) {
// //         if (event.streams.isNotEmpty) {
// //           remoteStream = event.streams[0];
// //           remoteRenderer.srcObject = remoteStream;
// //           onAddRemoteStream?.call(remoteStream!);
// //         }
// //       };
// //
// //       // Listen for caller's ICE candidates
// //       roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //         snapshot.docChanges.forEach((change) {
// //           if (change.type == DocumentChangeType.added) {
// //             Map<String, dynamic> data = change.doc.data() as Map<String, dynamic>;
// //             print('Got new remote ICE candidate: ${jsonEncode(data)}');
// //             peerConnection!.addCandidate(
// //               RTCIceCandidate(
// //                 data['candidate'],
// //                 data['sdpMid'],
// //                 data['sdpMLineIndex'],
// //               ),
// //             );
// //           }
// //         });
// //       });
// //
// //       // Get the room's offer
// //       var data = roomSnapshot.data() as Map<String, dynamic>;
// //       var offer = data['offer'];
// //       await peerConnection?.setRemoteDescription(
// //         RTCSessionDescription(offer['sdp'], offer['type']),
// //       );
// //       print('Set remote description from offer.');
// //
// //       // Create and set answer SDP
// //       var answer = await peerConnection!.createAnswer();
// //       await peerConnection!.setLocalDescription(answer);
// //       print('Created answer and set local description.');
// //
// //       // Update the room with the answer
// //       Map<String, dynamic> roomWithAnswer = {
// //         'answer': {'type': answer.type, 'sdp': answer.sdp}
// //       };
// //       await roomRef.update(roomWithAnswer);
// //       print('Updated room with answer.');
// //
// //       // Listen for callee ICE candidates
// //       var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
// //       peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //         print('Got ICE candidate: ${candidate.toMap()}');
// //         calleeCandidatesCollection.add(candidate.toMap());
// //       };
// //     }
// //   }
// //   Future<void> openUserMedia(
// //       RTCVideoRenderer localVideo,
// //       RTCVideoRenderer remoteVideo,
// //       ) async {
// //     try {
// //       // Get user media (camera and microphone)
// //       var stream = await navigator.mediaDevices.getUserMedia({
// //         'video': true,
// //         'audio': true,
// //       });
// //
// //       // Set the local stream to local video renderer
// //       localVideo.srcObject = stream;
// //       localStream = stream;
// //
// //       // Remote video will be set later when the remote stream is received
// //       // You do not need to initialize remoteVideo with a local stream
// //       remoteVideo.srcObject = null;
// //
// //       print("User media opened successfully.");
// //     } catch (e) {
// //       print("Error opening user media: $e");
// //     }
// //   }
// //
// //   Future<void> hangUp(RTCVideoRenderer localVideo) async {
// //     // Stop local stream tracks
// //     List<MediaStreamTrack> tracks = localVideo.srcObject!.getTracks();
// //     tracks.forEach((track) {
// //       track.stop();
// //     });
// //
// //     // Stop remote stream if it exists
// //     if (remoteStream != null) {
// //       remoteStream!.getTracks().forEach((track) => track.stop());
// //     }
// //
// //     // Close peer connection
// //     peerConnection?.close();
// //     peerConnection = null;
// //
// //     // Clean up Firestore collections
// //     if (roomId != null) {
// //       var db = FirebaseFirestore.instance;
// //       var roomRef = db.collection('rooms').doc(roomId);
// //
// //       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
// //       calleeCandidates.docs.forEach((document) => document.reference.delete());
// //
// //       var callerCandidates = await roomRef.collection('callerCandidates').get();
// //       callerCandidates.docs.forEach((document) => document.reference.delete());
// //
// //       await roomRef.delete();
// //     }
// //
// //     // Dispose of media streams
// //     localStream?.dispose();
// //     remoteStream?.dispose();
// //
// //     localStream = null;
// //     remoteStream = null;
// //   }
// //
// //   Future<MediaStream> _getUserMedia() async {
// //     final Map<String, dynamic> mediaConstraints = {
// //       'audio': true,
// //       'video': {
// //         'facingMode': 'user',
// //       },
// //     };
// //     return await navigator.mediaDevices.getUserMedia(mediaConstraints);
// //   }
// //
// //   void registerPeerConnectionListeners() {
// //     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
// //       print('ICE gathering state changed: $state');
// //     };
// //
// //     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
// //       print('Connection state change: $state');
// //     };
// //
// //     peerConnection?.onSignalingState = (RTCSignalingState state) {
// //       print('Signaling state change: $state');
// //     };
// //
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print("Got remote track: ${event.track.kind}");
// //       if (event.track.kind == 'video') {
// //         // Handle video track
// //         event.streams[0].getVideoTracks().forEach((track) {
// //           remoteStream = event.streams[0];
// //           onAddRemoteStream?.call(remoteStream!);
// //         });
// //       }
// //       if (event.track.kind == 'audio') {
// //         // Handle audio track if needed
// //       }
// //     };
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
// // typedef StreamStateCallback = void Function(MediaStream stream);
// //
// // class WebRtcManager {
// //   Map<String, dynamic> configuration = {
// //     'iceServers': [
// //       {
// //         'urls': [
// //           'stun:stun1.l.google.com:19302',
// //           'stun:stun2.l.google.com:19302'
// //         ]
// //       }
// //     ]
// //   };
// //
// //   RTCPeerConnection? peerConnection;
// //   MediaStream? localStream;
// //   MediaStream? remoteStream;
// //   String? roomId;
// //   String? currentRoomText;
// //   StreamStateCallback? onAddRemoteStream;
// //
// //   Future<String> createRoom(RTCVideoRenderer remoteRenderer) async {
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc();
// //
// //     print('Create PeerConnection with configuration: $configuration');
// //
// //     peerConnection = await createPeerConnection(configuration);
// //
// //     registerPeerConnectionListeners();
// //
// //     localStream?.getTracks().forEach((track) {
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     // Code for collecting ICE candidates below
// //     var callerCandidatesCollection = roomRef.collection('callerCandidates');
// //
// //     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
// //       print('Got candidate: ${candidate.toMap()}');
// //       callerCandidatesCollection.add(candidate.toMap());
// //     };
// //     // Finish Code for collecting ICE candidate
// //
// //     // Add code for creating a room
// //     RTCSessionDescription offer = await peerConnection!.createOffer();
// //     await peerConnection!.setLocalDescription(offer);
// //     print('Created offer: $offer');
// //
// //     Map<String, dynamic> roomWithOffer = {'offer': offer.toMap()};
// //
// //     await roomRef.set(roomWithOffer);
// //     var roomId = roomRef.id;
// //     print('New room created with SDK offer. Room ID: $roomId');
// //     currentRoomText = 'Current room is $roomId - You are the caller!';
// //     // Created a Room
// //
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print('Got remote track: ${event.streams[0]}');
// //
// //       event.streams[0].getTracks().forEach((track) {
// //         print('Add a track to the remoteStream $track');
// //         remoteStream?.addTrack(track);
// //       });
// //     };
// //
// //     // Listening for remote session description below
// //     roomRef.snapshots().listen((snapshot) async {
// //       print('Got updated room: ${snapshot.data()}');
// //
// //       Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
// //       if (peerConnection?.getRemoteDescription() != null &&
// //           data['answer'] != null) {
// //         var answer = RTCSessionDescription(
// //           data['answer']['sdp'],
// //           data['answer']['type'],
// //         );
// //         print("Someone tried to connect");
// //         await peerConnection?.setRemoteDescription(answer);
// //       }
// //     });
// //     // Listening for remote session description above
// //
// //     // Listen for remote Ice candidates below
// //     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
// //       snapshot.docChanges.forEach((change) {
// //         if (change.type == DocumentChangeType.added) {
// //           Map<String, dynamic> data = change.doc.data() as Map<String, dynamic>;
// //           print(
// //               "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++{{{{{{{{{{[");
// //
// //           print('Got new remote ICE candidate: ${jsonEncode(data)}');
// //           peerConnection!.addCandidate(
// //             RTCIceCandidate(
// //               data['candidate'],
// //               data['sdpMid'],
// //               data['sdpMLineIndex'],
// //             ),
// //           );
// //         }
// //       });
// //     });
// //
// //     // Listen for remote ICE candidates above
// //
// //     return roomId;
// //   }
// //   Future<void> joinRoom(String roomId, RTCVideoRenderer remoteRenderer) async {
// //     FirebaseFirestore db = FirebaseFirestore.instance;
// //     DocumentReference roomRef = db.collection('rooms').doc(roomId);
// //     var roomSnapshot = await roomRef.get();
// //     print('Got room ${roomSnapshot.exists}');
// //
// //     if (roomSnapshot.exists) {
// //       // Create peer connection
// //       peerConnection = await createPeerConnection(configuration);
// //
// //       // Register peer connection listeners
// //       registerPeerConnectionListeners();
// //
// //       // Add local stream to peer connection
// //       localStream?.getTracks().forEach((track) {
// //         peerConnection?.addTrack(track, localStream!);
// //       });
// //
// //       // Handle receiving remote tracks
// //       peerConnection?.onTrack = (RTCTrackEvent event) {
// //         print('Got remote track: ${event.streams[0]}');
// //         if (event.streams.isNotEmpty) {
// //           remoteStream = event.streams[0];
// //           remoteRenderer.srcObject = remoteStream;
// //           onAddRemoteStream?.call(remoteStream!);  // Trigger the callback when remote stream is added
// //         }
// //       };
// //
// //       // Listen for caller's ICE candidates
// //       roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //         snapshot.docChanges.forEach((change) {
// //           if (change.type == DocumentChangeType.added) {
// //             var data = change.doc.data() as Map<String, dynamic>;
// //             print('Got new remote ICE candidate: ${jsonEncode(data)}');
// //             peerConnection!.addCandidate(
// //               RTCIceCandidate(
// //                 data['candidate'],
// //                 data['sdpMid'],
// //                 data['sdpMLineIndex'],
// //               ),
// //             );
// //           }
// //         });
// //       });
// //
// //       // Get the room's offer
// //       var data = roomSnapshot.data() as Map<String, dynamic>;
// //       var offer = data['offer'];
// //       await peerConnection?.setRemoteDescription(
// //         RTCSessionDescription(offer['sdp'], offer['type']),
// //       );
// //       print('Set remote description from offer.');
// //
// //       // Create an answer to the offer
// //       var answer = await peerConnection!.createAnswer();
// //       await peerConnection!.setLocalDescription(answer);
// //       print('Created answer and set local description.');
// //
// //       // Update the room with the answer
// //       Map<String, dynamic> roomWithAnswer = {
// //         'answer': {'type': answer.type, 'sdp': answer.sdp}
// //       };
// //       await roomRef.update(roomWithAnswer);
// //       print('Updated room with answer.');
// //
// //       // Listen for callee ICE candidates
// //       var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
// //       peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //         print('Got ICE candidate: ${candidate.toMap()}');
// //         calleeCandidatesCollection.add(candidate.toMap());
// //       };
// //     }
// //   }
// //
// //   // Future<void> joinRoom(String roomId, RTCVideoRenderer remoteRenderer) async {
// //   //   FirebaseFirestore db = FirebaseFirestore.instance;
// //   //   DocumentReference roomRef = db.collection('rooms').doc(roomId);
// //   //   var roomSnapshot = await roomRef.get();
// //   //   print('Got room ${roomSnapshot.exists}');
// //   //
// //   //   if (roomSnapshot.exists) {
// //   //     // Create peer connection
// //   //     peerConnection = await createPeerConnection(configuration);
// //   //
// //   //     // Register peer connection listeners
// //   //     registerPeerConnectionListeners();
// //   //
// //   //     // Add local stream to peer connection
// //   //     localStream?.getTracks().forEach((track) {
// //   //       peerConnection?.addTrack(track, localStream!);
// //   //     });
// //   //
// //   //     // Handle receiving remote tracks
// //   //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //   //       print('Got remote track: ${event.streams[0]}');
// //   //       if (event.streams.isNotEmpty) {
// //   //         remoteStream = event.streams[0];
// //   //         remoteRenderer.srcObject = remoteStream;
// //   //       }
// //   //     };
// //   //
// //   //     // Listen for caller's ICE candidates
// //   //     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //   //       snapshot.docChanges.forEach((change) {
// //   //         if (change.type == DocumentChangeType.added) {
// //   //           var data = change.doc.data() as Map<String, dynamic>;
// //   //           print('Got new remote ICE candidate: ${jsonEncode(data)}');
// //   //           peerConnection!.addCandidate(
// //   //             RTCIceCandidate(
// //   //               data['candidate'],
// //   //               data['sdpMid'],
// //   //               data['sdpMLineIndex'],
// //   //             ),
// //   //           );
// //   //         }
// //   //       });
// //   //     });
// //   //
// //   //     // Get the room's offer
// //   //     var data = roomSnapshot.data() as Map<String, dynamic>;
// //   //     var offer = data['offer'];
// //   //     await peerConnection?.setRemoteDescription(
// //   //       RTCSessionDescription(offer['sdp'], offer['type']),
// //   //     );
// //   //     print('Set remote description from offer.');
// //   //
// //   //     // Create an answer to the offer
// //   //     var answer = await peerConnection!.createAnswer();
// //   //     await peerConnection!.setLocalDescription(answer);
// //   //     print('Created answer and set local description.');
// //   //
// //   //     // Update the room with the answer
// //   //     Map<String, dynamic> roomWithAnswer = {
// //   //       'answer': {'type': answer.type, 'sdp': answer.sdp}
// //   //     };
// //   //     await roomRef.update(roomWithAnswer);
// //   //     print('Updated room with answer.');
// //   //
// //   //     // Listen for callee ICE candidates
// //   //     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
// //   //     peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //   //       print('Got ICE candidate: ${candidate.toMap()}');
// //   //       calleeCandidatesCollection.add(candidate.toMap());
// //   //     };
// //   //   }
// //   // }
// //
// //
// //
// //   Future<void> openUserMedia(
// //     RTCVideoRenderer localVideo,
// //     RTCVideoRenderer remoteVideo,
// //   ) async {
// //     var stream = await navigator.mediaDevices
// //         .getUserMedia({'video': true, 'audio': true});
// //
// //     localVideo.srcObject = stream;
// //     localStream = stream;
// //
// //     remoteVideo.srcObject = await createLocalMediaStream('key');
// //   }
// //
// //   Future<void> hangUp(RTCVideoRenderer localVideo) async {
// //     List<MediaStreamTrack> tracks = localVideo.srcObject!.getTracks();
// //     tracks.forEach((track) {
// //       track.stop();
// //     });
// //
// //     if (remoteStream != null) {
// //       remoteStream!.getTracks().forEach((track) => track.stop());
// //     }
// //     if (peerConnection != null) peerConnection!.close();
// //
// //     if (roomId != null) {
// //       var db = FirebaseFirestore.instance;
// //       var roomRef = db.collection('rooms').doc(roomId);
// //       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
// //       calleeCandidates.docs.forEach((document) => document.reference.delete());
// //
// //       var callerCandidates = await roomRef.collection('callerCandidates').get();
// //       callerCandidates.docs.forEach((document) => document.reference.delete());
// //
// //       await roomRef.delete();
// //     }
// //
// //     localStream!.dispose();
// //     remoteStream?.dispose();
// //   }
// //
// //   void registerPeerConnectionListeners() {
// //     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
// //       print('ICE gathering state changed: $state');
// //     };
// //
// //     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
// //       print('Connection state change: $state');
// //     };
// //
// //     peerConnection?.onSignalingState = (RTCSignalingState state) {
// //       print('Signaling state change: $state');
// //     };
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //     //
// //     // peerConnection?.onAddStream = (MediaStream stream) {
// //     //   print("Add remote stream");
// //     //   onAddRemoteStream?.call(stream);
// //     //   remoteStream = stream;
// //     // };
// //
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print("Got remote track: ${event.track.kind}");
// //
// //       print('////////////////////////////////////////////////////////////////////////');
// //       if (event.track.kind == 'video') {
// //         // Ensure it's a video track and set the renderer's source object
// //         event.streams[0].getVideoTracks().forEach((track) {
// //           remoteStream = event.streams[0];
// //           onAddRemoteStream?.call(remoteStream!);
// //         });
// //       }
// //
// //
// //       if (event.track.kind == 'audio') {
// //         // Optionally, you can handle audio track here
// //         event.streams[0].getAudioTracks().forEach((track) {
// //           // Handle audio track (optional)
// //         });
// //       }
// //     };
// //
// //
// //
// //
// //     // peerConnection?.onTrack = (RTCTrackEvent event) {
// //     //   print("Got remote track: ${event.streams[0]}");
// //     //   if (event.streams.isNotEmpty) {
// //     //     remoteStream = event.streams[0];
// //     //     onAddRemoteStream?.call(remoteStream!); // Notify that remote stream is added
// //     //   }
// //     // };
// //
// //   }
// // }
//
//
//
//
// // Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
// //   FirebaseFirestore db = FirebaseFirestore.instance;
// //   DocumentReference roomRef = db.collection('rooms').doc(roomId);
// //   var roomSnapshot = await roomRef.get();
// //   print('Got room ${roomSnapshot.exists}');
// //
// //   if (roomSnapshot.exists) {
// //     // Initialize the remote video renderer
// //     await remoteVideo.initialize();
// //
// //     peerConnection = await createPeerConnection(configuration);
// //     registerPeerConnectionListeners();
// //
// //     // Add local stream to peer connection
// //     localStream?.getTracks().forEach((track) {
// //       print('Adding local track: $track');
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     // Handle receiving remote tracks
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print('Got remote track: ${event.streams[0]}');
// //
// //       // Check if the stream contains a video track
// //       event.streams[0].getVideoTracks().forEach((track) {
// //         print('Received remote video track: $track');
// //         remoteStream = event.streams[0]; // Set the remote stream
// //         remoteVideo.srcObject = remoteStream; // Assign the stream to the renderer
// //       });
// //     };
// //
// //
// //     // Set remote description from the offer
// //     var data = roomSnapshot.data() as Map<String, dynamic>;
// //     print('Got offer $data');
// //     var offer = data['offer'];
// //     await peerConnection?.setRemoteDescription(
// //       RTCSessionDescription(offer['sdp'], offer['type']),
// //     );
// //
// //     // Create and set the answer
// //     var answer = await peerConnection!.createAnswer();
// //     await peerConnection!.setLocalDescription(answer);
// //
// //     // Update room with answer
// //     Map<String, dynamic> roomWithAnswer = {
// //       'answer': {'type': answer.type, 'sdp': answer.sdp}
// //     };
// //     await roomRef.update(roomWithAnswer);
// //
// //     // Listen for remote ICE candidates
// //     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //       for (var document in snapshot.docChanges) {
// //         var data = document.doc.data() as Map<String, dynamic>;
// //         print('Got new remote ICE candidate: $data');
// //         peerConnection!.addCandidate(
// //           RTCIceCandidate(
// //             data['candidate'],
// //             data['sdpMid'],
// //             data['sdpMLineIndex'],
// //           ),
// //         );
// //       }
// //     });
// //
// //     // Handle the connection state change
// //     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
// //       print('Connection state change: $state');
// //       if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
// //         print('Connected successfully');
// //       }
// //     };
// //   }
// // }
//
// // Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
// //   FirebaseFirestore db = FirebaseFirestore.instance;
// //   DocumentReference roomRef = db.collection('rooms').doc('$roomId');
// //   var roomSnapshot = await roomRef.get();
// //   print('Got room ${roomSnapshot.exists}');
// //
// //   if (roomSnapshot.exists) {
// //     print('Create PeerConnection with configuration: $configuration');
// //     peerConnection = await createPeerConnection(configuration);
// //
// //     registerPeerConnectionListeners();
// //     localStream?.getTracks().forEach((track) {
// //       print('Adding local track: $track');
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     // ICE candidate handling
// //     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
// //     peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //       print('onIceCandidate: ${candidate.toMap()}');
// //       calleeCandidatesCollection.add(candidate.toMap());
// //     };
// //
// //     // Track handling
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print('Got remote track: ${event.streams[0]}');
// //       event.streams[0].getTracks().forEach((track) {
// //         print('Adding remote track to remoteStream: $track');
// //         remoteStream?.addTrack(track);
// //       });
// //       // Attach the remote stream to the renderer
// //       remoteVideo.srcObject = remoteStream;
// //     };
// //
// //     // SDP Answer creation and setup
// //     var data = roomSnapshot.data() as Map<String, dynamic>;
// //     print('Got offer $data');
// //     var offer = data['offer'];
// //     await peerConnection?.setRemoteDescription(
// //       RTCSessionDescription(offer['sdp'], offer['type']),
// //     );
// //     print('Set remote description with offer.');
// //
// //     var answer = await peerConnection!.createAnswer();
// //     print('Created Answer $answer');
// //     await peerConnection!.setLocalDescription(answer);
// //
// //     Map<String, dynamic> roomWithAnswer = {
// //       'answer': {'type': answer.type, 'sdp': answer.sdp}
// //     };
// //
// //     await roomRef.update(roomWithAnswer);
// //     print('Updated room with answer.');
// //
// //     // Listening for ICE candidates from caller
// //     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //       snapshot.docChanges.forEach((document) {
// //         var data = document.doc.data() as Map<String, dynamic>;
// //         print('Received ICE candidate from caller: $data');
// //         peerConnection!.addCandidate(
// //           RTCIceCandidate(
// //             data['candidate'],
// //             data['sdpMid'],
// //             data['sdpMLineIndex'],
// //           ),
// //         );
// //       });
// //     });
// //   }
// // }
//
// // Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
// //   FirebaseFirestore db = FirebaseFirestore.instance;
// //   DocumentReference roomRef = db.collection('rooms').doc('$roomId');
// //   var roomSnapshot = await roomRef.get();
// //   print('Got room ${roomSnapshot.exists}');
// //
// //   if (roomSnapshot.exists) {
// //     print('Create PeerConnection with configuration: $configuration');
// //     peerConnection = await createPeerConnection(configuration);
// //
// //     registerPeerConnectionListeners();
// //     localStream?.getTracks().forEach((track) {
// //       peerConnection?.addTrack(track, localStream!);
// //     });
// //
// //     // Code for collecting ICE candidates below
// //     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
// //     peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
// //       if (candidate == null) {
// //         print('onIceCandidate: complete!');
// //         return;
// //       }
// //       print('onIceCandidate: ${candidate.toMap()}');
// //       calleeCandidatesCollection.add(candidate.toMap());
// //     };
// //     // Code for collecting ICE candidate above
// //
// //     peerConnection?.onTrack = (RTCTrackEvent event) {
// //       print('Got remote track: ${event.streams[0]}');
// //       event.streams[0].getTracks().forEach((track) {
// //         print('Add a track to the remoteStream: $track');
// //         remoteStream?.addTrack(track);
// //       });
// //     };
// //
// //     // Code for creating SDP answer below
// //     var data = roomSnapshot.data() as Map<String, dynamic>;
// //     print('Got offer $data');
// //     var offer = data['offer'];
// //     await peerConnection?.setRemoteDescription(
// //       RTCSessionDescription(offer['sdp'], offer['type']),
// //     );
// //     var answer = await peerConnection!.createAnswer();
// //     print('Created Answer $answer');
// //
// //     await peerConnection!.setLocalDescription(answer);
// //
// //     Map<String, dynamic> roomWithAnswer = {
// //       'answer': {'type': answer.type, 'sdp': answer.sdp}
// //     };
// //
// //     await roomRef.update(roomWithAnswer);
// //     // Finished creating SDP answer
// //
// //     // Listening for remote ICE candidates below
// //     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
// //       snapshot.docChanges.forEach((document) {
// //         var data = document.doc.data() as Map<String, dynamic>;
// //         print(data);
// //         print('Got new remote ICE candidate: $data');
// //         peerConnection!.addCandidate(
// //           RTCIceCandidate(
// //             data['candidate'],
// //             data['sdpMid'],
// //             data['sdpMLineIndex'],
// //           ),
// //         );
// //       });
// //     });
// //   }
// // }