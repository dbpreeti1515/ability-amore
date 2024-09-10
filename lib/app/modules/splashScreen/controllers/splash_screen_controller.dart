import 'package:ability_amore/app/modules/editProfile/views/screen/edit_profile.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/match_preference_screen.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/personality_tags_screen_view.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:get/get.dart';


class SplashScreenController extends GetxController {
  RxDouble opacity = 0.0.obs;

  void startFadeAnimation() {
    Future.delayed(const Duration(seconds: 2), () {
      opacity.value = 1.0;
      Future.delayed(const Duration(seconds: 2), () {
        //Get.to(() => CardSliderPage()); // Replace with your next screen route
        // Get.offNamed(Routes.ON_BOARDING_SCREEN); // Replace with your next screen route
        // Get.to(() => RegistrationScreenView()); // Replace with your next screen route
         Get.offNamed(Routes.LOGIN_WITH_EMAIL_SCREEN); // Replace with your next screen route
      });
    });
  }

  @override
  void onInit() {
    super.onInit();
    startFadeAnimation();
  }
}
