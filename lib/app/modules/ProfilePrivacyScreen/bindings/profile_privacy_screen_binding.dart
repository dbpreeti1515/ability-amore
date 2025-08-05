import 'package:get/get.dart';

import '../controllers/profile_privacy_screen_controller.dart';

class ProfilePrivacyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfilePrivacyScreenController>(
      () => ProfilePrivacyScreenController(),
    );
  }
}
