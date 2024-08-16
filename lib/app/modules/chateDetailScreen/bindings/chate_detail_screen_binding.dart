import 'package:get/get.dart';

import '../controllers/chate_detail_screen_controller.dart';

class ChateDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChateDetailScreenController>(
      () => ChateDetailScreenController(),
    );
  }
}
