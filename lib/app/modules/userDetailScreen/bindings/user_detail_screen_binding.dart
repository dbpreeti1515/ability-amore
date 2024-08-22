import 'package:get/get.dart';

import '../controllers/user_detail_screen_controller.dart';

class UserDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserDetailScreenController>(
      () => UserDetailScreenController(),
    );
  }
}
