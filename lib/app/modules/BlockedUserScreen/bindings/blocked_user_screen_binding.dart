import 'package:get/get.dart';

import '../controllers/blocked_user_screen_controller.dart';

class BlockedUserScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BlockedUserScreenController>(
      () => BlockedUserScreenController(),
    );
  }
}
