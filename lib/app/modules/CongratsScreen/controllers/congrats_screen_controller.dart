import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:get/get.dart';

class CongratsScreenController extends GetxController {
  Rx<UserModel?> userData = Rx<UserModel?>(null);
  // Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  RxString currentUser = ''.obs;

  Future createChatRoom(String userID, String UserName) async {
    try {
      ChatRepository().createChatRoom(userID).then((value) {
        print('Chat Room created successfully with ID: $value');
        Get.offNamed(
          Routes.CHATE_DETAIL_SCREEN,
          arguments: {'Value': value, 'UserName': UserName},
        );
      }).catchError((e) {
        print('Error creating chat room with participants: $e');
      });
    } catch (e) {
      print('Error creating chat room with participants: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    var data = Get.arguments;
    userData.value = data['userData'];
    currentUser.value = data['currentUser'];

  }



}
