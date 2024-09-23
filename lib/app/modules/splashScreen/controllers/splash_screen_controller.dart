
import 'package:ability_amore/app/data/userPrefrences.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  RxDouble opacity = 0.0.obs;
  void startFadeAnimation() {
    Future.delayed(const Duration(seconds: 2), () {
      opacity.value = 1.0;
      Future.delayed(const Duration(seconds: 2), () async{
       bool? value = await UserPreferenceStorage.getIsFirstTime();

       if(value == null){
         Get.offNamed(Routes.ON_BOARDING_SCREEN);}
       else {
         bool loggedIn = await FirebaseAuthService().isUserLoggedIn();

         if (loggedIn) {
           bool isProfileComplete = await _isProfileComplete();
           if (isProfileComplete) {
             // If profile is complete, navigate to the main app
             Get.offAllNamed(Routes.NAVIGATION_SCREEN);
           } else {
             // If profile is incomplete, navigate to the profile completion screen
             Get.to(RegistrationScreenView());
           }
         } else {
           Get.offNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
         }
       }
        // Replace with your next screen route
      });
    });
  }

  Future<bool> _isProfileComplete() async {
    // Get the currently logged-in user
    var user = await FirebaseAuthService().getCurrentUser();
    if (user != null) {
      // Fetch the user document from Firestore
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (userDoc.exists) {
        // Check if the profileComplete field exists in Firestore, default to false
        return userDoc['profileComplete'] ?? false;
      }
    }
    return false; // If the user is not logged in or no doc exists, profile is incomplete
  }

  @override
  void onInit() {
    super.onInit();
    startFadeAnimation();
  }
}
