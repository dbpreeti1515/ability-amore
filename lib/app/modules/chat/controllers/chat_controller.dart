import 'package:ability_amore/app/modules/chat/views/widgets/chat.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  //final instance = Get.find<ChatController>();
  var connections = List.generate(
    7,
    (index) => 'assets/images/new_connection_user.png',
  ).obs;
  var chats = <Chat>[
    Chat(
        name: 'Margaret',
        message: 'Haha, yes I\'ve seen your profile...',
        time: '09:41',
        imageUrl: 'assets/images/chat_user.png',
        unreadCount: 1),
    Chat(
        name: 'Aurora',
        message: 'Wow, this is really epic 🔥',
        time: '08:54',
        imageUrl: 'assets/images/chat_user.png',
        unreadCount: 5),
    Chat(
        name: 'Victoria',
        message: 'Thank you so much andrew🔥',
        time: '01:27',
        imageUrl: 'assets/images/chat_user.png',
        unreadCount: 0),
    Chat(
        name: 'Victoria',
        message: 'Wow love it! ❤️',
        time: 'Yesterday',
        imageUrl: 'assets/images/chat_user.png',
        unreadCount: 1),
  ].obs;
}
