import 'package:get/get.dart';

import '../controllers/app_appearance_screen_controller.dart';

class AppAppearanceScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppAppearanceScreenController>(
      () => AppAppearanceScreenController(),
    );
  }
}
