import 'package:get/get.dart';

import '../controllers/third_party_integration_screen_controller.dart';

class ThirdPartyIntegrationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThirdPartyIntegrationScreenController>(
      () => ThirdPartyIntegrationScreenController(),
    );
  }
}
