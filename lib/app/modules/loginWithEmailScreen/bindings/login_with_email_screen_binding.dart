import 'package:get/get.dart';

import '../controllers/login_with_email_screen_controller.dart';

class LoginWithEmailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginWithEmailScreenController>(
      () => LoginWithEmailScreenController(),
    );
  }
}
