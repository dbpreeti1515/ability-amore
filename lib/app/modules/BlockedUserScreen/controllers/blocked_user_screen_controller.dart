import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:get/get.dart';

class BlockedUserScreenController extends GetxController {
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel
  RxList<UserModel> blockedUsersList = <UserModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    userData.value = Get.arguments;
    getBlockedUserDataList();
  }

  Future getBlockedUserDataList() async {
    isLoading.value = true;
    try {
      for (int i = 0; i < userData.value!.blockedUsers.length; i++) {
        UserModel? user =
            await UserRepository().getUserById(userData.value!.blockedUsers[i]);
        blockedUsersList.add(user!);
      }
      isLoading.value = false;
    } catch (e) {

      isLoading.value = false;
    }
  }
}
