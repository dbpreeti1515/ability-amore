import 'package:get/get.dart';

import '../controllers/f_a_q_screen_controller.dart';

class FAQScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FAQScreenController>(
      () => FAQScreenController(),
    );
  }
}
