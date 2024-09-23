import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
import 'package:get/get.dart';

class ChateDetailScreenController extends GetxController {

   Rx<ChatRoomModel> chatRoomList = ChatRoomModel().obs;


   @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // chatRoomList.value = Get.arguments;
  }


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
