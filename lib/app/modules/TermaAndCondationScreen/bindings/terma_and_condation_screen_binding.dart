import 'package:get/get.dart';

import '../controllers/terma_and_condation_screen_controller.dart';

class TermaAndCondationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TermaAndCondationScreenController>(
      () => TermaAndCondationScreenController(),
    );
  }
}
