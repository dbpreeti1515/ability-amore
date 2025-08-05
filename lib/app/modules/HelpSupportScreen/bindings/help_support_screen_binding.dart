import 'package:get/get.dart';

import '../controllers/help_support_screen_controller.dart';

class HelpSupportScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HelpSupportScreenController>(
      () => HelpSupportScreenController(),
    );
  }
}
