import 'package:get/get.dart';
import 'temp_bottom_controller.dart';

class TempBottomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TempBottomController>(() => TempBottomController());
  }
}
