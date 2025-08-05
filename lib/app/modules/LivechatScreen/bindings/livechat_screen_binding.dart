import 'package:get/get.dart';

import '../controllers/livechat_screen_controller.dart';

class LivechatScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LivechatScreenController>(
      () => LivechatScreenController(),
    );
  }
}
