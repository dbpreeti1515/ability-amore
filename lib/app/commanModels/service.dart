import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class FirebaseDataSource {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _callsCollection = 'calls';
  static const String _candidatesCollection = 'candidates';
  static const String _candidateUidField = 'uid';

  String? userId;

  Future<String> initiateCall({
    required String callerId,
    required String receiverId,
    required RTCSessionDescription offer,
  }) async {
    final callDoc = _db.collection(_callsCollection).doc();
    final callData = <String, dynamic>{
      'callerId': callerId,
      'receiverId': receiverId,
      'offer': offer.toMap(),
      'status': 'calling',
    };

    await callDoc.set(callData);
    return callDoc.id;
  }


  Future<void> acceptCall({
    required String callId,
    required RTCSessionDescription answer,
  }) async {
    final callDoc = _db.collection(_callsCollection).doc(callId);
    await callDoc.update({
      'answer': {'type': answer.type, 'sdp': answer.sdp},
      'status': 'accepted',
    });
  }

  Future<void> rejectCall({required String callId}) async {
    final callDoc = _db.collection(_callsCollection).doc(callId);
    await callDoc.update({'status': 'rejected'});
  }

  Stream<DocumentSnapshot?> getCallStream(String receiverId) {
    return _db
        .collection(_callsCollection)
        .where('receiverId', isEqualTo: receiverId)
        .where('status', isEqualTo: 'calling')
        .snapshots()
        .map((snapshot) => snapshot.docs.isNotEmpty ? snapshot.docs[0] : null);
  }

  Future<RTCSessionDescription?> getOffer(String callId) async {
    final callDoc = await _db.collection(_callsCollection).doc(callId).get();
    if (callDoc.exists) {
      final data = callDoc.data();
      if (data != null && data['offer'] != null) {
        final offer = data['offer'];
        return RTCSessionDescription(offer['sdp'], offer['type']);
      }
    }
    return null;
  }

  Future<void> addIceCandidate({
    required String callId,
    required RTCIceCandidate candidate,
    required String userId,
  }) async {
    final candidatesCollection =
    _db.collection(_callsCollection).doc(callId).collection(_candidatesCollection);
    await candidatesCollection.add(candidate.toMap()..[_candidateUidField] = userId);
  }

  Stream<List<RTCIceCandidate>> getIceCandidates(String callId, String userId) {
    return _db
        .collection(_callsCollection)
        .doc(callId)
        .collection(_candidatesCollection)
        .where(_candidateUidField, isNotEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return RTCIceCandidate(
          data['candidate'],
          data['sdpMid'],
          data['sdpMLineIndex'],
        );
      }).toList();
    });
  }
}

