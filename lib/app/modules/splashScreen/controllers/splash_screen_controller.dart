import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../test/view.dart';

class SplashScreenController extends GetxController {
  RxDouble opacity = 0.0.obs;
  void startFadeAnimation() {
    Future.delayed(const Duration(seconds: 2), () {
      opacity.value = 1.0;
      Future.delayed(const Duration(seconds: 2), () {
        //Get.to(() => CardSliderPage()); // Replace with your next screen route
       // Get.offNamed(Routes.ON_BOARDING_SCREEN); // Replace with your next screen route








       Get.offNamed(Routes.NAVIGATION_SCREEN); // Replace with your next screen route
      });
    });
  }
  @override
  void onInit() {
    super.onInit();
    startFadeAnimation();
  }
}
