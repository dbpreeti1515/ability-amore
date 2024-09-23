import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:get/get.dart';

class NewconnectionScreenController extends GetxController {

  RxList<UserModel> newConnectionList = <UserModel>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    newConnectionList.assignAll(Get.arguments);
  }

}
