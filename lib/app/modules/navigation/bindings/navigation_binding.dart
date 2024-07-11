import 'package:ability_amore/app/modules/navigation/controllers/navigation_controller.dart';
import 'package:get/get.dart';



class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationContoller>(
          () => NavigationContoller(),
    );
  }
}
