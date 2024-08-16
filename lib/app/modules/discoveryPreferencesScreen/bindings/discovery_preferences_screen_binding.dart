import 'package:get/get.dart';

import '../controllers/discovery_preferences_screen_controller.dart';

class DiscoveryPreferencesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiscoveryPreferencesScreenController>(
      () => DiscoveryPreferencesScreenController(),
    );
  }
}
