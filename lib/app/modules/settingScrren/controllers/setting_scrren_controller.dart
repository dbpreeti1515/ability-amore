import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:get/get.dart';

class SettingScrrenController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> updateMarketingPref(bool value, String uid) async {
    isLoading.value = true;
    try {
      await UserRepository().updateUser(uid, {'marketingOptIn': value});
      GlobalUserController userController = Get.find<GlobalUserController>();
      if (userController.currentUser.value != null) {
        userController.currentUser.value = userController.currentUser.value!.copyWith(marketingOptIn: value);
        userController.currentUser.refresh();
      }
    } finally {
      isLoading.value = false;
    }
  }

  //TODO: Implement SettingScrrenController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
  void increment() => count.value++;
}
