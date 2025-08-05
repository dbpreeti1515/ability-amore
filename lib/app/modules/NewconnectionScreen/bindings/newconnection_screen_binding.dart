import 'package:get/get.dart';

import '../controllers/newconnection_screen_controller.dart';

class NewconnectionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewconnectionScreenController>(
      () => NewconnectionScreenController(),
    );
  }
}
