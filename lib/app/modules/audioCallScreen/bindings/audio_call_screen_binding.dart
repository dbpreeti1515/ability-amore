import 'package:get/get.dart';

import '../controllers/audio_call_screen_controller.dart';

class AudioCallScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AudioCallScreenController>(
      () => AudioCallScreenController(),
    );
  }
}
