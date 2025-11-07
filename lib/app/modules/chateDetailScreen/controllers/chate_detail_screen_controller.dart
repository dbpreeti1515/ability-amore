import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ability_amore/app/commanModels/gift_model.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:get/get.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
import 'package:just_audio/just_audio.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ability_amore/app/commanModels/chatRoomModel.dart' as chatModel;
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../../data/services/callServiceInitializer.dart';


class ChateDetailScreenController extends GetxController {
  Rx<ChatRoomModel> chatRoomData = ChatRoomModel().obs;
  var userName = ''.obs;
  RxList<MessageModel> messages =
      <MessageModel>[].obs; // For storing and updating messages
  var selectedImage = Rxn<File>(); // Use Rxn for nullable reactive
  var isUploading = false.obs; // Observing upload status
  final ChatRepository chatRepository = ChatRepository();
  UserModel? currentUser;
  final textController = TextEditingController().obs;
  RxString messageText = ''.obs;
  final _noScreenshot = NoScreenshot.instance;


  // UserModel? oppositeUser;
  RxString audioDuration = '00:00'.obs;
  RxDouble playbackProgress = 0.0.obs;
  RxInt totalDuration = 0.obs; // Total duration of the audio in seconds
  final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
  var isRecording = false.obs; // Observing the recording state
  final AudioPlayer _audioPlayer = AudioPlayer();
  RxInt progressDuration = 0.obs;
  RxBool isCancelled = false.obs;

  var recordingDuration = '00:00'.obs; // Observable to track duration
  Timer? _timer;
  int _seconds = 0;
  RxString playingUrl = ''.obs;
  GlobalUserController userController = Get.find<GlobalUserController>();
  Rx<UserModel?> userData = Rx<UserModel?>(null);
  RxBool isImageUploading = false.obs;

  Rxn<UserModel?> oppositeUser = Rxn<UserModel?>();
  RxBool initializeData = true.obs;
  RxBool isBlocked = false.obs;
  RxBool isBlockedByOppositeUser = false.obs;
  var isListening = false.obs;
  final stt.SpeechToText _speech = stt.SpeechToText();
  RxList<GiftModel> giftsList = <GiftModel>[].obs;
  RxBool platinum = true.obs;


  Future<void> reportUser({
    required String reportedBy,
    required String reportedUser,
  }) async {
    try {
      // Create the report data as a map
      Map<String, dynamic> reportData = {
        'reportedBy': reportedBy,
        'reportedUser': reportedUser,
        'timestamp': Timestamp.now(), // Add the timestamp
      };

      // Store the report in Firestore
      await FirebaseFirestore.instance.collection('userReports').add(reportData);

      print('Report submitted successfully');
    } catch (e) {
      print('Error submitting report: $e');
    }
  }


  //block screenshot
  Future<void> disableScreenshot() async {
    bool result = await _noScreenshot.screenshotOff();
    print('Screenshot Off: $result');
  }

  @override
  void onInit() async {

    initializeData.value = true;
    super.onInit();
    giftsList.value = await UserRepository().fetchGiftsFromFirestore();
    disableScreenshot();
    print(giftsList);
    print("#####################");
    var arguments = Get.arguments;
    fetchUserData();
    if (arguments != null && arguments is Map) {
      chatRoomData.value = arguments['Value'];
      userName.value = arguments['UserName'];
      await fetchCurrentUser();
      fetchMessages(chatRoomData.value.chatRoomId!);
      await getOppUser();
      if (chatRoomData.value.chatRoomId != null) {
        markMessagesAsRead(chatRoomData.value.chatRoomId!);
      }
    }
    FirebaseFirestore.instance
        .collection('chatRooms')
        .doc(chatRoomData.value.chatRoomId)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        // Update chatRoomData and reinitialize block statuses
        chatRoomData.value =
            ChatRoomModel.fromMap(snapshot.data() as Map<String, dynamic>);
        initializeBlockStatus();
      }
    });
    _audioRecorder.openRecorder();
    _audioPlayer.setLoopMode(LoopMode.off);

    // _listenForIncomingCalls();
    initializeData.value = false;
    initializeData.refresh();
    print("abhijeet");
    if(currentUser!=null){
      print("abhijeet11111");
    // await CallServiceInitializer.initialize(
    //     currentUser?.uid ?? "0"  , currentUser?.name ?? 'Guest',
    //     forceReinitialize: true);
    }
  }





  void bindCurrentUser() {
    ever(userController.currentUser, (user) {
      userData.value = user;
      userData
          .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
    });
  }

  Future<void> fetchUserData() async {
    userData.value = await userController.currentUser.value;
    bindCurrentUser();

  platinum.value = await userData.value?.subscriptionPlan == SubscriptionPlan.Platinum;
  platinum.refresh();

  }

  int durationToSeconds(String duration) {
    List<String> parts = duration.split(':');
    int minutes = int.parse(parts[0]);
    int seconds = int.parse(parts[1]);

    // Convert total duration to seconds
    return (minutes * 60) + seconds;
  }

  String formatTime(int seconds) {
    // Get the minutes by dividing seconds by 60
    int minutes = seconds ~/ 60;
    // Get the remaining seconds
    int remainingSeconds = seconds % 60;

    // Format the time as MM:SS with leading zeros
    String formattedTime =
        '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';

    return formattedTime;
  }

  Future<void> playAudioFromUrl(String audioUrl, String duration) async {
    try {
      print(totalDuration.value);
      int totalDurationInSeconds = durationToSeconds(duration);

      final playerState = _audioPlayer.playerState;
      if (playerState.processingState == ProcessingState.idle ||
          playerState.processingState == ProcessingState.completed) {
        await _audioPlayer.setUrl(audioUrl);
        playingUrl.value = audioUrl;
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          if (progressDuration.value < totalDurationInSeconds) {
            progressDuration.value += 1;
          } else {
            _timer?.cancel();
            progressDuration.value = 0;
          }
        });
        await _audioPlayer.play().then((value) {
          playingUrl.value = '';
          progressDuration.value = 0;
          _timer?.cancel();
        });
      } else {
        await _audioPlayer.stop();
        // isPlaying.value = false;
        playingUrl.value = '';
        progressDuration.value = 0;
        _timer?.cancel();
      }
    } catch (e) {
      print("Error playing audio: $e");
      playingUrl.value = '';
      progressDuration.value = 0;
      _timer?.cancel();
    }
  }

  void _startRecordingTimer() {
    _seconds = 0;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _seconds++;
      recordingDuration.value = formatDuration(_seconds);
    });
  }

  void _stopRecordingTimer() {
    _timer?.cancel();
    audioDuration.value = recordingDuration.value;
    recordingDuration.value = '00:00';
  }

  String formatDuration(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  Future<void> cancelRecording() async {
    isCancelled.value = true;
    stopRecording();
    print('Recording cancelled');
  }

  Future<void> startRecording() async {
    if (!_audioRecorder.isRecording) {
      isCancelled.value = false;
      // Check the microphone permission
      var status = await Permission.microphone.status;

      if (status.isDenied) {
        // Request permission if not granted
        status = await Permission.microphone.request();
      }

      if (status.isPermanentlyDenied) {
        showAlertBox();
        return;
      }
      if (status.isGranted) {
        // If the permission is granted, start the recording
        final tempDir = await getTemporaryDirectory();
        String path =
            '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';

        await _audioRecorder.startRecorder(toFile: path);
        _startRecordingTimer(); // Start the timer for the recording duration
        isRecording.value = true;
      } else {
        showAlertBox();
      }
    }
  }

  showAlertBox() {
    return showDialog(
        context: Get.context!,
        builder: (context) {
          return AlertDialog(
            title: Text('Permission Denied'),
            content: Text(
                'Please grant microphone permission to record audio from your device.'),
            actions: [
              TextButton(
                onPressed: () async {
                  await openAppSettings();
                  Get.back();
                },
                child: Text('Allow'),
              ),
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text('Calncel'),
              ),
            ],
          );
        });
  }

  Future<String?> stopRecording() async {
    if (_audioRecorder.isRecording) {
      String? path = await _audioRecorder.stopRecorder();
      _stopRecordingTimer(); // Stop the timer
      isRecording.value = false;
      return path;
    }
    return null;
  }

  Future<void> stopAndSendAudio(String chatRoomId) async {
    String? audioPath = await stopRecording();

    if (audioPath != null) {
      if (durationToSeconds(audioDuration.value) > 1)
        await uploadAudioFile(chatRoomId, audioPath);
    }
  }

  // Upload the recorded audio file to Firebase Storage and send the message
  Future<void> uploadAudioFile(String chatRoomId, String audioFilePath) async {
    sendNotification(
        fcmToken: oppositeUser.value!.fcmToken,
        userId: userData.value!.uid,
        messageContent: 'Sent a voice message');

    try {
      await chatRepository.sendMessage(
        chatRoomId: chatRoomId,
        textMessage: '',
        audioFilePath: audioFilePath,
        messageType: chatModel.MessageType.audio,
        audioDuration: audioDuration.value,
      );
    } catch (e) {
      print('Error uploading audio file: $e');
    }
  }

  Future<void> uploadImageFile(String chatRoomId, File file) async {
    sendNotification(
        fcmToken: oppositeUser.value!.fcmToken,
        userId: userData.value!.uid,
        messageContent: 'Sent a file');

    try {
      Get.back();
      await ChatRepository()
          .sendMessage(
            chatRoomId: chatRoomId,
            textMessage: '', // No text, just image
            imageFilePath: file,
            messageType: chatModel.MessageType.image,
          )
          .then((value) {})
          .catchError((e) {
        print('Error sending image message: $e');
      });
    } catch (e) {
      print('Error uploading image: $e');
    }
  }

  void sendGift(String chatRoomId, String giftUrl) async {
    Get.back();
    Get.back();
    await ChatRepository().sendMessage(
      chatRoomId: chatRoomId,
      textMessage: '',
      messageType: MessageType.image, // Use "image" or "gift"
      giftImageUrl: giftUrl, // Use the image URL of the selected gift
    );
  }

  Future<void> fetchCurrentUser() async {
    currentUser = await UserRepository().getCurrentUser();
  }

  void fetchMessages(String chatRoomId) {
    chatRepository.getMessages(chatRoomId).listen((fetchedMessages) {
      print('ppppp');
      print("***************************************");

      messages.assignAll(fetchedMessages);
    });
  }

  Future<void> markMessagesAsRead(String chatRoomId) async {
    if (currentUser != null) {
      await chatRepository.markMessagesAsSeen(
        chatRoomId,
      );
    }
  }

  Future<void> sendMessage(String message) async {
    sendNotification(
        fcmToken: oppositeUser.value!.fcmToken,
        userId: userData.value!.uid,
        messageContent: message);

    try {
      await chatRepository.sendMessage(
        chatRoomId: chatRoomData.value.chatRoomId!,
        textMessage: message,
        messageType: chatModel.MessageType.text,
      );
      print('+++++++++');
      print(message);
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  Future sendNotification(
      {required String fcmToken,
      required String userId,
      required String messageContent}) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
          'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));

      request.body = json.encode({
        "token": fcmToken,
        "userId": userId,
        "notificationType": "message",
        "messageContent": messageContent
      });

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
      } else {}
    } catch (e) {}
  }

  Future<void> getOppUser() async {
    try {
      // Fetch opposite user based on current participants
      var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
          (participant) =>
              participant.userId != FirebaseAuth.instance.currentUser!.uid);

      UserModel? fetchedUser =
          await UserRepository().getUserById(oppositeParticipant.userId);
      oppositeUser.value = fetchedUser; // Set the opposite user

      // Initialize block status once opposite user is fetched
      initializeBlockStatus();
    } catch (e) {
      print("Error fetching opposite user: $e");
    }
  }

  void initializeBlockStatus() {
    // Ensure `oppositeUser` and `currentUser` are available

    if (oppositeUser.value != null && currentUser != null) {
      String oppositeUserId = oppositeUser.value!.uid;
      String currentUserId = currentUser!.uid;

      // Find the `isUserBlock` status for both current user and opposite user
      isBlocked.value = chatRoomData.value.participants!
          .firstWhere((participant) => participant.userId == oppositeUserId)
          .isUserBlock;

      isBlockedByOppositeUser.value = chatRoomData.value.participants!
          .firstWhere((participant) => participant.userId == currentUserId)
          .isUserBlock;
      print('************************');

      print("Current user blocked opposite user: ${isBlocked.value}");
      print(
          "Opposite user blocked current user: ${isBlockedByOppositeUser.value}");
    }
  }

  Future<void> blockUser(String userId, bool blockStatus) async {
    try {
      // Reference the chat room document in Firestore
      DocumentReference chatRoomRef = FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomData.value.chatRoomId);

      // Reference the current user's document in Firestore
      DocumentReference currentUserRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userData.value!.uid);

      // Update the block status in the chat room participants list
      List<Participant> updatedParticipants =
          chatRoomData.value.participants!.map((participant) {
        if (participant.userId == userId) {
          return Participant(
            isUserBlock: blockStatus,
            userId: participant.userId,
          );
        }
        return participant;
      }).toList();

      // Update Firestore with the modified participants list in chat room
      await chatRoomRef.update({
        'participants': updatedParticipants.map((p) => p.toMap()).toList(),
      });

      // Update the current user's blockedUsers list in userData
      List<String> updatedBlockedUsers =
          List.from(userData.value!.blockedUsers);

      if (blockStatus) {
        // Add userId to blockedUsers if it's not already there
        if (!updatedBlockedUsers.contains(userId)) {
          updatedBlockedUsers.add(userId);
        }
      } else {
        // Remove userId from blockedUsers if it exists
        updatedBlockedUsers.remove(userId);
      }

      // Update Firestore with the modified blockedUsers list for currentUser
      await currentUserRef.update({
        'blockedUsers': updatedBlockedUsers,
      });

      // Update local model to reflect the changes
      userData.value =
          userData.value!.copyWith(blockedUsers: updatedBlockedUsers);
      userData
          .refresh(); // Ensures the UI updates based on the new blockedUsers list
      chatRoomData.value.participants = updatedParticipants;
      userController.loadCurrentUser();
      isBlocked.value = blockStatus;

      print('User $userId block status updated to $blockStatus');
      print('Current user blocked users list: $updatedBlockedUsers');
    } catch (e) {
      print('Error updating block status: $e');
    }
  }

  Future<void> startListening() async {
    bool available = await _speech.initialize(
      onStatus: (status) {
        print('Speech status: $status');
        if (status == 'notListening') {
          // Automatically restart listening if it stops due to a pause
          if (isListening.value) {
            startListening();
          }
        }
      },
      onError: (error) {
        print('Speech error: $error');
        isListening.value = false;
      },
    );

    if (available) {
      isListening.value = true;
      await _speech.listen(
        onResult: (result) {
          messageText.value = result.recognizedWords;
          textController.value.text = messageText.value;
        },
        listenFor: Duration(minutes: 1),
        // Increase listening duration
        pauseFor: Duration(seconds: 5),
        // Increase pause duration before stopping
        cancelOnError: true,
        partialResults: true, // Get partial results during long speech
      );
    } else {
      print('Speech recognition not available');
    }
  }

  Future<void> stopListening() async {
    await _speech.stop();
    isListening.value = false;
  }

  @override
  void onClose() {
    if (chatRoomData.value.chatRoomId != null) {
      markMessagesAsRead(chatRoomData.value.chatRoomId!);
    }
    _audioRecorder.closeRecorder();
    _audioPlayer.dispose();

    super.onClose();
  }
}

// void initializeBlockStatus() {
//   if (oppositeUser.value != null) {
//     String oppositeUserId = oppositeUser.value!.uid;
//     String currentUserId = FirebaseAuth.instance.currentUser!.uid;
//     isBlocked.value = chatRoomData.value.participants!
//         .firstWhere((participant) => participant.userId == oppositeUser.value!.uid)
//         .isUserBlock;
//
//     isBlockedByOppositeUser.value = chatRoomData.value.participants!
//         .firstWhere((participant) => participant.userId == currentUser!.uid)
//         .isUserBlock;
//     // Check if current user has blocked opposite user
//     // isBlocked.value = chatRoomData.value.participants!.any((participant) => participant.userId == oppositeUserId && participant.isUserBlock);
//
//     // Check if opposite user has blocked current user
//     // isBlockedByOppositeUser.value = chatRoomData.value.participants!
//     //     .any((participant) => participant.userId == currentUserId && participant.isUserBlock);
//   }
//   print(isBlocked.value);
//   print(isBlockedByOppositeUser.value);
//
// }

// void initializeBlockStatus() {
//   isBlocked.value = chatRoomData.value.participants!
//       .firstWhere((participant) =>
//   participant.userId == oppositeUser.value!.uid)
//       .isUserBlock;
// }

// Future<void> blockUser(String userId, bool blockStatus) async {
//   try {
//     // Reference the chat room document in Firestore
//     DocumentReference chatRoomRef = FirebaseFirestore.instance
//         .collection('chatRooms')
//         .doc(chatRoomData.value.chatRoomId);
//
//     // Fetch current participants and update the block status
//     List<Participant> updatedParticipants =
//         chatRoomData.value.participants!.map((participant) {
//       if (participant.userId == userId) {
//         return Participant(
//             isUserBlock: blockStatus, userId: participant.userId);
//       }
//       return participant;
//     }).toList();
//
//     // Update Firestore with the modified participants list
//
//     await chatRoomRef.update({
//       'participants': updatedParticipants.map((p) => p.toMap()).toList(),
//     });
//
//     // Reflect the new block status in the controller
//     chatRoomData.value.participants = updatedParticipants;
//     isBlocked.value = blockStatus; // Update the local observable
//
//     print('User $userId block status updated to $blockStatus');
//   } catch (e) {
//     print('Error updating block status: $e');
//   }
// }

// Future<void> startListening() async {
//   bool available = await _speech.initialize(
//     onStatus: (status) {
//       print('Speech status: $status');
//     },
//     onError: (error) {
//       print('Speech error: $error');
//       isListening.value = false;
//     },
//   );
//
//   if (available) {
//     isListening.value = true;
//     await _speech.listen(
//       onResult: (result) {
//         messageText.value = result.recognizedWords;
//         textController.value.text = messageText.value;
//       },
//     );
//   } else {
//     print('Speech recognition not available');
//   }
//
// }

// Future<void> getOppUser() async {
//   var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
//       (participant) =>
//           participant.userId != FirebaseAuth.instance.currentUser!.uid);
//   print(oppositeParticipant.userId);
//   UserModel? fetchedUser =
//       await UserRepository().getUserById(oppositeParticipant.userId);
//   oppositeUser.value = fetchedUser;
//
//   initializeBlockStatus();
//
// }

// audui and vedio call

//

// Future<void> startRecording() async {
//   if (!_audioRecorder.isRecording) {
//     var status = await Permission.microphone.request();
//     if (status != PermissionStatus.granted) {
//       // Handle permission denial
//       return;
//     }
//
//     final tempDir = await getTemporaryDirectory();
//     String path =
//         '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';
//     await _audioRecorder.startRecorder(toFile: path);
//     _startRecordingTimer(); // Start the timer
//     isRecording.value = true;
//   }
// }
// bool _isDialogOpen = false; // Prevent spamming dialogs

// void _listenForIncomingCalls() {
//   FirebaseFirestore.instance.collection('calls').snapshots().listen((snapshot) {
//     for (var doc in snapshot.docs) {
//       var data = doc.data();
//
//       // Check if this user is the receiver of the call
//       if (data['receiverId'] == FirebaseAuth.instance.currentUser!.uid && !_isDialogOpen) {
//         _isDialogOpen = true; // Prevent multiple dialogs
//         // Show incoming call alert
//         _showIncomingCallDialog(data['offer'], doc.id);
//       }
//     }
//   });
// }

// Show dialog for incoming call
//   void _showIncomingCallDialog(dynamic offer, String chatId) {
//     var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
//             (participant) => participant.userId != FirebaseAuth.instance.currentUser!.uid);
//
//     showDialog(
//       context: Get.context!,
//       barrierDismissible: false, // User must choose Accept or Reject
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Incoming Video Call'),
//           content: Text('You have an incoming video call. Do you want to accept it?'),
//           actions: <Widget>[
//             TextButton(
//               child: Text('Reject'),
//               onPressed: () {
//                 FirebaseFirestore.instance.collection('calls').doc(chatId).delete();
//                 Navigator.of(context).pop(); // Close the dialog
//                 _isDialogOpen = false; // Reset dialog state
//               },
//             ),
//             TextButton(
//               child: Text('Accept'),
//               onPressed: () {
//                 // Accept the call and navigate to VideoCallScreen
//                 Navigator.of(context).pop(); // Close the dialog
//                 _isDialogOpen = false; // Reset dialog state
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => VideoCallScreen(
//                       currentUserId: FirebaseAuth.instance.currentUser!.uid,
//                       chatId: chatId,
//                       receiverUserId: oppositeParticipant.userId,
//                       isCaller: false, // This user is the receiver
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

// void listenForIceCandidates() {
//   firestore.collection('calls').doc(callId).snapshots().listen((snapshot) {
//     if (snapshot.exists && snapshot.data()?['iceCandidates'] != null) {
//       List<dynamic> candidates = snapshot.data()?['iceCandidates'];
//       for (var candidate in candidates) {
//         peerConnection?.addCandidate(RTCIceCandidate(candidate['candidate'], candidate['sdpMid'], candidate['sdpMLineIndex']));
//       }
//     }
//   });
// }

//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   RTCVideoRenderer localRenderer = RTCVideoRenderer();
//   RTCVideoRenderer remoteRenderer = RTCVideoRenderer();
//   RxBool isInCall = false.obs;
//
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//
//
//   FirebaseFirestore firestore = FirebaseFirestore.instance;
//   String? callId; // Unique ID for the call document
//   RxBool isCallActive = false.obs;
//   Future<void> _initializeRenderers() async {
//     await localRenderer.initialize();
//     await remoteRenderer.initialize();
//   }
//
//   // Create PeerConnection and handle offer/answer signaling
//   Future<void> startCall({required bool videoEnabled, required String calleeId}) async {
//     localStream = await webrtc.navigator.mediaDevices.getUserMedia({
//       'audio': true,
//       'video': videoEnabled,
//     });
//     localRenderer.srcObject = localStream;
//
//     peerConnection = await createPeerConnection({
//       'iceServers': [{'urls': 'stun:stun.l.google.com:19302'}]
//     });
//
//     // Add local stream tracks to the peer connection
//     localStream?.getTracks().forEach((track) {
//       peerConnection?.addTrack(track, localStream!);
//     });
//
//     // Handle ICE candidates
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       if (candidate != null) {
//         firestore.collection('calls').doc(callId).update({
//           'iceCandidates': FieldValue.arrayUnion([candidate.toMap()])
//         });
//       }
//     };
//
//     // Handle remote stream
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       if (event.track.kind == 'video') {
//         remoteRenderer.srcObject = event.streams[0];
//       }
//     };
//
//     // Create offer and send it to Firestore
//     RTCSessionDescription offer = await peerConnection!.createOffer();
//     await peerConnection!.setLocalDescription(offer);
//
//     // Create call document in Firestore
//     callId = firestore.collection('calls').doc().id;
//     await firestore.collection('calls').doc(callId).set({
//       'callerId': FirebaseAuth.instance.currentUser?.uid,
//       'calleeId': calleeId,
//       'offer': offer.toMap(),
//       'iceCandidates': []
//     });
//
//     // Notify the callee by sending a message (notification)
//     // await notifyCallee(calleeId);
//   }
//
//   // Listen for the call answer
//   Future<void> listenForAnswer() async {
//     firestore.collection('calls').doc(callId).snapshots().listen((snapshot) async {
//       if (snapshot.exists && snapshot.data()?['answer'] != null) {
//         var answer = RTCSessionDescription(
//             snapshot.data()?['answer']['sdp'], snapshot.data()?['answer']['type']);
//         await peerConnection?.setRemoteDescription(answer);
//       }
//     });
//   }
//   // FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//
//
//   // Notify callee via Firebase message or update their chat screen
//   // Future<void> notifyCallee(String calleeId) async {
//   //   try {
//   //     DocumentSnapshot calleeDoc = await firestore.collection('users').doc(calleeId).get();
//   //     if (calleeDoc.exists) {
//   //       String calleeToken = calleeDoc['fcmToken'];
//   //
//   //       await _sendFCMNotification(calleeToken, 'Incoming Call', 'You have an incoming call');
//   //     }
//   //   } catch (e) {
//   //     print("Error notifying callee: $e");
//   //   }
//   // }
// //   Future<void> notifyCallee(String calleeId) async {
// //     try {
// //       // Get the callee's FCM token from Firestore
// //       DocumentSnapshot calleeDoc = await firestore.collection('users').doc(calleeId).get();
// //       if (calleeDoc.exists) {
// //         String calleeToken = calleeDoc['fcmToken'];
// //
// //         // Send the FCM notification using the HTTP v1 API
// //         await _sendFCMNotification(calleeToken, 'Incoming Call', 'You have an incoming call');
// //       }
// //     } catch (e) {
// //       print("Error notifying callee: $e");
// //     }
// //   }
// //
// //
// // // Replace with your service account JSON file path
// //    String serviceAccountKeyPath = 'path/to/your-service-account.json';
// //
// // // Firebase project ID (you can find this in Firebase Console under "Project Settings")
// //    String projectId = 'your_project_id';
// //
// //   Future<void> _sendFCMNotification(String fcmToken, String title, String body) async {
// //     // Set up the required scope for Firebase Cloud Messaging
// //     final _scopes = ['https://www.googleapis.com/auth/cloud-platform'];
// //
// //     // Load the service account credentials from the JSON file
// //     var serviceAccount = File(serviceAccountKeyPath).readAsStringSync();
// //     var credentials = ServiceAccountCredentials.fromJson(serviceAccount);
// //
// //     // Authenticate the service account
// //     var client = await clientViaServiceAccount(credentials, _scopes);
// //
// //     // Firebase Cloud Messaging v1 API endpoint
// //     final String url = 'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';
// //
// //     // Define the message payload
// //     final message = {
// //       'message': {
// //         'token': fcmToken,
// //         'notification': {
// //           'title': title,
// //           'body': body,
// //           'sound': 'default',
// //         },
// //         'data': {
// //           'type': 'call',  // Custom data payload (optional)
// //         }
// //       }
// //     };
// //
// //     try {
// //       // Send the notification via HTTP v1 API
// //       var response = await client.post(
// //         Uri.parse(url),
// //         headers: {'Content-Type': 'application/json'},
// //         body: jsonEncode(message),
// //       );
// //
// //       // Check the response status code
// //       if (response.statusCode == 200) {
// //         print("FCM notification sent successfully!");
// //       } else {
// //         print("Error sending FCM notification: ${response.body}");
// //       }
// //     } catch (e) {
// //       print("Error sending FCM notification: $e");
// //     }
// //   }
//
//   // Future<void> _sendFCMNotification(String fcmToken, String title, String body) async {
//   //   final String serverKey = 'YOUR_SERVER_KEY_FROM_FIREBASE';
//   //
//   //   try {
//   //     var response = await http.post(
//   //       Uri.parse('https://fcm.googleapis.com/fcm/send'),
//   //       headers: <String, String>{
//   //         'Content-Type': 'application/json',
//   //         'Authorization': 'key=$serverKey', // Server key from Firebase
//   //       },
//   //       body: jsonEncode({
//   //         'to': fcmToken,
//   //         'notification': {
//   //           'title': title,
//   //           'body': body,
//   //           'sound': 'default',
//   //         },
//   //         'data': {
//   //           'type': 'call', // Custom data for the notification
//   //         }
//   //       }),
//   //     );
//   //
//   //     if (response.statusCode == 200) {
//   //       print("FCM notification sent successfully");
//   //     } else {
//   //       print("Error sending FCM notification: ${response.body}");
//   //     }
//   //   } catch (e) {
//   //     print("Error sending FCM notification: $e");
//   //   }
//   // }
//   // Handle call received by callee
//   Future<void> answerCall(String callId) async {
//     this.callId = callId;
//
//     // Get call document
//     DocumentSnapshot callDoc = await firestore.collection('calls').doc(callId).get();
//     if (callDoc.exists) {
//       var data = callDoc.data() as Map<String, dynamic>;
//
// // Access the offer SDP
//       var offer = RTCSessionDescription(data['offer']['sdp'], 'offer');
//       // var offer = RTCSessionDescription(callDoc.data()?['offer']['sdp'], 'offer');
//
//       // Create peer connection and set up local stream
//       peerConnection = await createPeerConnection({
//         'iceServers': [{'urls': 'stun:stun.l.google.com:19302'}]
//       });
//
//       peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//         if (candidate != null) {
//           firestore.collection('calls').doc(callId).update({
//             'iceCandidates': FieldValue.arrayUnion([candidate.toMap()])
//           });
//         }
//       };
//
//       peerConnection?.onTrack = (RTCTrackEvent event) {
//         if (event.track.kind == 'video') {
//           remoteRenderer.srcObject = event.streams[0];
//         }
//       };
//
//       await peerConnection?.setRemoteDescription(offer);
//
//       // Create and send answer
//       RTCSessionDescription answer = await peerConnection!.createAnswer();
//       await peerConnection!.setLocalDescription(answer);
//
//       await firestore.collection('calls').doc(callId).update({
//         'answer': answer.toMap(),
//       });
//
//       // Listen for ICE candidates from the caller
//       listenForIceCandidates();
//     }
//   }
//
//   // Listen for ICE candidates from the other user
//   void listenForIceCandidates() {
//     firestore.collection('calls').doc(callId).snapshots().listen((snapshot) {
//       var data = snapshot.data() as Map<String, dynamic>;
//       if (data.containsKey('iceCandidates')) {
//         List<dynamic> candidates = data['iceCandidates'];
//         candidates.forEach((candidate) async {
//           await peerConnection?.addCandidate(
//             RTCIceCandidate(candidate['candidate'], candidate['sdpMid'], candidate['sdpMLineIndex']),
//           );
//         });
//       }
//     });

// @override
// void onInit() {
//   super.onInit();
//
//   // Accessing the passed arguments
//   var arguments = Get.arguments;
//   if (arguments != null && arguments is Map) {
//     chatRoomData.value = arguments['Value'];
//     userName.value = arguments['UserName'];
//
//     // Fetch the current user
//     fetchCurrentUser();
//
//     // Fetch messages in real-time
//     fetchMessages(chatRoomData.value.chatRoomId!);
//   } else {
//     print("No arguments passed or arguments format is incorrect");
//   }
// }
// @override
// void onClose() {
//   if (chatRoomData.value.chatRoomId != null && currentUser != null) {
//     markMessagesAsRead(chatRoomData.value.chatRoomId!);
//   }
//   super.onClose();
// }

// import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
// import 'package:ability_amore/app/repository/chatRepo.dart';
// import 'package:get/get.dart';
//
// class ChateDetailScreenController extends GetxController {
//   Rx<ChatRoomModel> chatRoomData = ChatRoomModel().obs;
//   var userName = ''.obs; // To store the passed UserName
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     // Accessing the passed arguments
//     var arguments = Get.arguments;
//
//     // Ensure arguments are not null and map contains 'Value' and 'UserName'
//     if (arguments != null && arguments is Map) {
//       chatRoomData.value = arguments['Value'];
//       userName.value = arguments['UserName'];
//     } else {
//       print("No arguments passed or arguments format is incorrect");
//     }
//   }
//
//   var messages = <Map<String, dynamic>>[
//     {"text": "Hi, good morning Charlotte...", "isSent": true},
//     {"text": "Hello, good morning too Andrew 🌟", "isSent": false},
//     {
//       "text":
//           "It seems we have a lot in common & have a lot of interest in each other 😂",
//       "isSent": true
//     },
//     {
//       "text": "Haha, yes I've seen your profile and I'm a perfect match 😅",
//       "isSent": false
//     },
//   ].obs;
//
//   // Method to send a new message
//   Future sendMessage(String message) async {
//     try {
//       ChatRepository()
//           .sendMessage(chatRoomData.value.chatRoomId!, message)
//           .then((value) {
//         messages.add({"text": message, "isSent": true});
//       }).catchError((e) {
//         print('Error sending message: $e');
//       });
//     } catch (e) {
//       print('Error sending message: $e');
//     }
//
//   }
// }
