import 'package:ability_amore/app/modules/chat/views/widgets/chat.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  RxList<UserModel> newConnectionList = <UserModel>[].obs;
  RxBool isLoading = false.obs;

  Future<void> getNewConnections() async {
    isLoading.value = true;
    try {
      newConnectionList.clear();
      UserRepository().getCurrentUser().then((currentUser) async {
        if (currentUser != null) {
          List<String> matchesList = currentUser.matchedUserList;

          for (String matchedUserId in matchesList) {
            UserModel? matchedUser =
                await UserRepository().getUserById(matchedUserId);
            if (matchedUser != null) {
              newConnectionList.value.add(matchedUser);
            }
          }
          print('New connections list: ${newConnectionList.length} users found');
          if (newConnectionList.isNotEmpty) {
            print('First new connection: ${newConnectionList[0].name}');
          }
          isLoading.value = false;
        } else {
          print('Current user is null');
          isLoading.value = false;
        }
      }).catchError((error) {
        print('Failed to get new connection list: $error');
        isLoading.value = false;
      });
    } catch (e) {
      print('Error fetching new connections: $e');
      isLoading.value = false;
    }
  }


  Future createChatRoom(String userID)async{
    try{


      ChatRepository().createChatRoom(userID).then((value) {
        print('Chat Room created successfully with ID: $value');
        Get.toNamed(Routes.CHATE_DETAIL_SCREEN, arguments: value);
      }).catchError((e){
        print('Error creating chat room with participants: $e');
      });

    }catch(e){
      print('Error creating chat room with participants: $e');
    }
  }

  // Future<void> getNewConnections() async {
  //   isLoading.value = true;
  //   try {
  //     newConnectionList.clear();
  //     UserRepository().getCurrentUser().then((currentUser) async {
  //       if (currentUser != null) {
  //         List<String> allLikedUsers = currentUser.likedUsers;
  //         List<String> allSuperLikedUsers = currentUser.superLike;
  //         for (String likedUserId in allLikedUsers) {
  //           if (currentUser.likedBy.contains(likedUserId)) {
  //             UserModel? likedUser =
  //                 await UserRepository().getUserById(likedUserId);
  //             if (likedUser != null) {
  //               newConnectionList.value.add(likedUser);
  //             }
  //           }
  //         }
  //         for (String superLikedUserId in allSuperLikedUsers) {
  //           if (currentUser.superLikeBy.contains(superLikedUserId)) {
  //             UserModel? superLikedUser =
  //                 await UserRepository().getUserById(superLikedUserId);
  //             if (superLikedUser != null) {
  //               newConnectionList.value.add(superLikedUser);
  //             }
  //           }
  //         }
  //         print(
  //             'New connections list: ${newConnectionList.length} users found');
  //         print('New connections list: ${newConnectionList[0].name}');
  //         isLoading.value = false;
  //       } else {
  //         print('Current user is null');
  //         isLoading.value = false;
  //       }
  //     }).catchError((error) {
  //       print('Failed to get new connection list: $error');
  //       isLoading.value = false;
  //     });
  //   } catch (e) {
  //     print('Error fetching new connections: $e');
  //     isLoading.value = false;
  //   }
  // }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getNewConnections();
  }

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
