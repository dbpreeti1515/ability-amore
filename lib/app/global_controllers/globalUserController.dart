import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:get/get.dart';

class GlobalUserController extends GetxController {
  Rxn<UserModel> currentUser = Rxn<UserModel>();
  final UserRepository _userRepository = Get.put(UserRepository());

  @override
  void onInit() {
    super.onInit();
    loadCurrentUser();
  }

  // Fetch the current user and store it
  Future<void> loadCurrentUser() async {
    try {
      print(
          "______________________*****************////////////////////////////////////////");
      UserModel? user = await _userRepository.getCurrentUser();
      if (user != null) {
        currentUser.value = user; // Set the user data in the reactive variable
        currentUser.refresh();
      } else {
        Get.snackbar('Error', 'Failed to load user.');
      }
    } catch (e) {
      Get.snackbar('Error', 'Error loading user: $e');
    }
  }
}
