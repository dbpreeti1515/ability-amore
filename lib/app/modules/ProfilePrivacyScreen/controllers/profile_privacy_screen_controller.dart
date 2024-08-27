import 'package:get/get.dart';

class ProfilePrivacyScreenController extends GetxController {
  var isVisible = false.obs;

  // Method to toggle the visibility switch
  void toggleVisibility(bool value) {
    isVisible.value = value;
  }
}
