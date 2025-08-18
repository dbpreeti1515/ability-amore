import 'package:ability_amore/app/modules/Temporary/temp_bottom_Controller.dart';
import 'package:get/get.dart';


class TempBottomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TempBottomController>(() => TempBottomController());
  }
}
