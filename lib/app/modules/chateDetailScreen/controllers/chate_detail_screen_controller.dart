import 'package:get/get.dart';

class ChateDetailScreenController extends GetxController {
  // List of messages, each message has a text and a boolean to determine if it's sent or received
  var messages = <Map<String, dynamic>>[
    {"text": "Hi, good morning Charlotte...", "isSent": true},
    {"text": "Hello, good morning too Andrew 🌟", "isSent": false},
    {"text": "It seems we have a lot in common & have a lot of interest in each other 😂", "isSent": true},
    {"text": "Haha, yes I've seen your profile and I'm a perfect match 😅", "isSent": false},
  ].obs;

  // Method to send a new message
  void sendMessage(String message) {
    messages.add({"text": message, "isSent": true});
  }
}
