import 'package:get/get.dart';

import '../controllers/create_new_password_screen_controller.dart';

class CreateNewPasswordScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateNewPasswordScreenController>(
      () => CreateNewPasswordScreenController(),
    );
  }
}
