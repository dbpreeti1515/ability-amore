import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:get/get.dart';

class NewconnectionScreenController extends GetxController {

  RxList<UserModel> newConnectionList = <UserModel>[].obs;

  Future createChatRoom(String userID, String UserName) async {
    try {
      ChatRepository().createChatRoom(userID).then((value) {
        print('Chat Room created successfully with ID: $value');
        Get.offNamed(Routes.CHATE_DETAIL_SCREEN, arguments: {'Value': value, 'UserName': UserName},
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
    // TODO: implement onInit
    super.onInit();
    newConnectionList.assignAll(Get.arguments);
  }

}
