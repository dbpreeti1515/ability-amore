import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
import 'package:ability_amore/app/modules/navigation/controllers/navigation_controller.dart';
import 'package:get/get.dart';



class MatchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MatchController>(
          () => MatchController(),
    );
  }
}
