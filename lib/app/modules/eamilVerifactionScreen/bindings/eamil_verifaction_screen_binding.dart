import 'package:get/get.dart';

import '../controllers/eamil_verifaction_screen_controller.dart';

class EamilVerifactionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EamilVerifactionScreenController>(
      () => EamilVerifactionScreenController(),
    );
  }
}
