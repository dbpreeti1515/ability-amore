import 'package:get/get.dart';

import '../controllers/setting_scrren_controller.dart';

class SettingScrrenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingScrrenController>(
      () => SettingScrrenController(),
    );
  }
}
