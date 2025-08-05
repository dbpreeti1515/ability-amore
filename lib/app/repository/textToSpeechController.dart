import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

class TTSController extends GetxController {
  final FlutterTts flutterTts = FlutterTts();
  var isPlaying = false.obs;

  TTSController() {
    _initializeTTS();
  }

  void _initializeTTS() {
    flutterTts.setCompletionHandler(() {
      _onSpeechComplete();
    });

    flutterTts.setCancelHandler(() {
      _onSpeechComplete();
    });
  }

  Future<void> speak(String text) async {
    if (!isPlaying.value) {
      isPlaying.value = true;
      await flutterTts.speak(text);
    }
  }

  Future<void> stop() async {
    if (isPlaying.value) {
      await flutterTts.stop();
      isPlaying.value = false;
    }
  }






  void _onSpeechComplete() async {
    await flutterTts.stop();
    isPlaying.value = false;
    isPlaying.refresh();
    print(isPlaying.value);
    print("(((((((((((((((((((((((((((((((((((((((((((object)))))))))))))))))))))))))))))))))))))))))))");
  }

  @override
  void onClose() {
    flutterTts.stop();
    super.onClose();
  }
}

// class TTSController extends GetxController {
//   final FlutterTts flutterTts = FlutterTts();
//
//   @override
//   void onInit() {
//     super.onInit();
//     flutterTts.setLanguage("en-US");
//   }
//
//   // Method to play the text string
//   Future<void> speak(String text) async {
//     await flutterTts.setPitch(1.0);
//     await flutterTts.setSpeechRate(0.35);
//     await flutterTts.speak(text);
//   }
//
//   // Method to stop speaking
//   Future<void> stop() async {
//     await flutterTts.stop();
//   }
//
//   @override
//   void onClose() {
//     // Ensure to stop TTS when the controller is disposed
//     flutterTts.stop();
//     super.onClose();
//   }
// }
