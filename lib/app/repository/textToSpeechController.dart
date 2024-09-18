import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

class TTSController extends GetxController {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void onInit() {
    super.onInit();
    flutterTts.setLanguage("en-US");
  }

  // Method to play the text string
  Future<void> speak(String text) async {
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.35);
    await flutterTts.speak(text);
  }

  // Method to stop speaking
  Future<void> stop() async {
    await flutterTts.stop();
  }

  @override
  void onClose() {
    // Ensure to stop TTS when the controller is disposed
    flutterTts.stop();
    super.onClose();
  }
}
