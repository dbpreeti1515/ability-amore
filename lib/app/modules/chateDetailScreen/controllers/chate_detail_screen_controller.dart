import 'dart:async';
import 'dart:io';

import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:get/get.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ChateDetailScreenController extends GetxController {
  Rx<ChatRoomModel> chatRoomData = ChatRoomModel().obs;
  var userName = ''.obs; // To store the passed UserName
  RxList<MessageModel> messages =
      <MessageModel>[].obs; // For storing and updating messages
  var selectedImage = Rxn<File>(); // Use Rxn for nullable reactive
  var isUploading = false.obs; // Observing upload status
  final ChatRepository chatRepository = ChatRepository();
  UserModel? currentUser;
  RxString audioDuration = '00:00'.obs;

  final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
  var isRecording = false.obs; // Observing the recording state
  // final FlutterSoundPlayer _audioPlayer = FlutterSoundPlayer();
  final AudioPlayer _audioPlayer = AudioPlayer();

  var isPlaying = false.obs;
  var recordingDuration = '00:00'.obs; // Observable to track duration
  Timer? _timer;
  int _seconds = 0;

// Method to start the timer
  void _startRecordingTimer() {
    _seconds = 0;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _seconds++;
      recordingDuration.value = _formatDuration(_seconds);
    });
  }

// Method to stop the timer
  void _stopRecordingTimer() {
    _timer?.cancel();
    audioDuration.value = recordingDuration.value;
    recordingDuration.value = '00:00';
  }

  String _formatDuration(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  Future<void> playAudioFromUrl(String audioUrl) async {
    try {
      // Check if audio is already playing
      final playerState = _audioPlayer.playerState;
      if (playerState.processingState == ProcessingState.idle ||
          playerState.processingState == ProcessingState.completed) {
        // Load and play the audio
        await _audioPlayer.setUrl(audioUrl);
        await _audioPlayer.play();
        isPlaying.value = true;

        // Listen for completion
        _audioPlayer.playerStateStream.listen((state) {
          if (state.processingState == ProcessingState.completed) {
            isPlaying.value = false; // Reset state when audio finishes
          }
        });
      } else {
        // Stop the audio if it's already playing
        await _audioPlayer.stop();
        isPlaying.value = false;
      }
    } catch (e) {
      print("Error playing audio: $e");
    }
  }

  // Future<void> playAudioFromUrl(String audioUrl) async {
  //   try {
  //     if (!_audioPlayer.isPlaying) {
  //       await _audioPlayer.startPlayer(
  //         fromURI: audioUrl,
  //         whenFinished: () {
  //           isPlaying.value = false; // Reset the state when audio finishes
  //         },
  //       );
  //       isPlaying.value = true;
  //     } else {
  //       // Stop the audio if it's already playing
  //       await _audioPlayer.stopPlayer();
  //       isPlaying.value = false;
  //     }
  //   } catch (e) {
  //     print("Error playing audio: $e");
  //   }
  // }

  // Start recording audio
  Future<void> startRecording() async {
    if (!_audioRecorder.isRecording) {
      var status = await Permission.microphone.request();
      if (status != PermissionStatus.granted) {
        // Handle permission denial
        return;
      }

      final tempDir = await getTemporaryDirectory();
      String path =
          '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';
      await _audioRecorder.startRecorder(toFile: path);
      _startRecordingTimer(); // Start the timer
      isRecording.value = true;
    }
  }

  // Stop recording audio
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
      await uploadAudioFile(chatRoomId, audioPath);
    }
  }

  // Upload the recorded audio file to Firebase Storage and send the message
  Future<void> uploadAudioFile(String chatRoomId, String audioFilePath) async {
    try {
      // File audioFile = File(audioFilePath);
      // String fileName = audioFile.path.split('/').last;
      // Reference storageRef = FirebaseStorage.instance
      //     .ref()
      //     .child('chat_audio/$chatRoomId/$fileName');
      // UploadTask uploadTask = storageRef.putFile(audioFile);
      // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
      // String downloadUrl = await taskSnapshot.ref.getDownloadURL();

      // Send the audio URL as a message
      print('{{{{{{}|||||||||||||||||||||||||||||||');
      print(audioDuration.value);
      await chatRepository.sendMessage(
        chatRoomId: chatRoomId,
        textMessage: '', // No text, just audio
        audioFilePath: audioFilePath,
        messageType: MessageType.audio,
        audioDuration: audioDuration.value,
      );
    } catch (e) {
      print('Error uploading audio file: $e');
    }
  }

  // Method to handle stopping recording and uploading the audio file

  RxBool isImageUploading = false.obs;

  Future<void> uploadImageFile(String chatRoomId, File file) async {
    // isImageUploading.value = true;
    try {
      // String fileName = file.path.split('/').last;
      // Reference storageRef = FirebaseStorage.instance
      //     .ref()
      //     .child('chat_images/$chatRoomId/$fileName');
      // UploadTask uploadTask = storageRef.putFile(file);
      // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
      // String downloadUrl = await taskSnapshot.ref.getDownloadURL();

      // Send the image URL as a message
      Get.back();
      await ChatRepository()
          .sendMessage(
        chatRoomId: chatRoomId,
        textMessage: '', // No text, just image
        imageFilePath: file,
        messageType: MessageType.image,
      ).then((value) {
        // isImageUploading.value = false;
        // Get.back();
      }).catchError((e) {
        print('Error sending image message: $e');
        // isImageUploading.value = false;
      });
    } catch (e) {
      print('Error uploading image: $e');
      // isImageUploading.value = false;
    }
  }

  Future<void> fetchCurrentUser() async {
    currentUser = await UserRepository().getCurrentUser();
  }

  // Fetch messages for the current chat room in real-time
  void fetchMessages(String chatRoomId) {
    chatRepository.getMessages(chatRoomId).listen((fetchedMessages) {
      messages.assignAll(fetchedMessages);
      // Mark all unread messages as read when user is in chat room
      // if (currentUser != null) {
      //   markMessagesAsRead(chatRoomId);
      // }
    });
  }

  //Mark all messages as read
  Future<void> markMessagesAsRead(String chatRoomId) async {
    if (currentUser != null) {
      await chatRepository.markMessagesAsSeen(
        chatRoomId,
      );
    }
  }

  // Method to send a new message
  Future<void> sendMessage(String message) async {
    try {
      // await chatRepository.sendMessage(chatRoomData.value.chatRoomId!, message);
      await chatRepository.sendMessage(
        chatRoomId: chatRoomData.value.chatRoomId!,
        textMessage: message,
        messageType: MessageType.text,
      );
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    var arguments = Get.arguments;
    if (arguments != null && arguments is Map) {
      chatRoomData.value = arguments['Value'];
      userName.value = arguments['UserName'];

      // Fetch current user
      fetchCurrentUser();

      // Fetch messages in real-time
      fetchMessages(chatRoomData.value.chatRoomId!);

      // Mark messages as seen when entering the chat room
      if (chatRoomData.value.chatRoomId != null) {
        markMessagesAsRead(chatRoomData.value.chatRoomId!);
      }
    }
    _audioRecorder.openRecorder();
    _audioPlayer.setLoopMode(LoopMode.off); // Just to ensure loop mode is off
  }

  @override
  void onClose() {
    // Mark messages as read when closing the chat room
    if (chatRoomData.value.chatRoomId != null) {
      markMessagesAsRead(chatRoomData.value.chatRoomId!);
    }
    _audioRecorder.closeRecorder();
    _audioPlayer.dispose();

    super.onClose();
  }
}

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
