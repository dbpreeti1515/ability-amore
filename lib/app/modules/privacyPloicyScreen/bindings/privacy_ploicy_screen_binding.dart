import 'package:get/get.dart';

import '../controllers/privacy_ploicy_screen_controller.dart';

class PrivacyPloicyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrivacyPloicyScreenController>(
      () => PrivacyPloicyScreenController(),
    );
  }
}
