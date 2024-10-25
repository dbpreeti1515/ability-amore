import 'package:ability_amore/app/data/services/userPrefrences.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/app_image.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/welcome_screen_controller.dart';

class WelcomeScreenView extends GetView<WelcomeScreenController> {
  const WelcomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        body: Stack(
      children: [
        Image.asset(
          AppImage.welcome,
          width: width,
          height: height,
          fit: BoxFit.cover,
        ),
        Container(
          height: height,
          width: width,
          // color: AppColor.appColorPurple.withOpacity(0.85),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                AppColor.appColorPurple.withOpacity(0.95),
                AppColor.appColorPurple.withOpacity(0.8),
                AppColor.appColorPurple.withOpacity(0.5),
                AppColor.appColorPurple.withOpacity(0.4),
                AppColor.appColorPurple.withOpacity(0.3),
                AppColor.appColorPurple.withOpacity(0.2),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            // color: Colors.green,
            width: width * 0.85,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  horizontalPadding: width * 0.22,
                  text: 'Create an Account',
                  onPressed: () {
                    if (controller.checkBox.value) {
                      Get.toNamed(Routes.SIGN_UP_SCREEN);
                      UserPreferenceStorage.saveIsFirstTime(true);
                    } else {
                      MySnackBar.showToast(
                          message:
                              'Please accept the privacy policy and cookies policy');
                    }
                  },
                  transparent: true,
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Center(
                  child: CustomButton(
                    horizontalPadding: width * 0.28,
                    text: 'Get Started',
                    onPressed: () {
                      if (controller.checkBox.value) {
                        Get.toNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
                        UserPreferenceStorage.saveIsFirstTime(true);
                      } else {
                        MySnackBar.showToast(
                            message:
                                'Please accept the privacy policy and cookies policy');
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                          () => Theme(
                        data: Theme.of(context).copyWith(
                          checkboxTheme: CheckboxThemeData(
                            side: BorderSide(color: AppColor.appColorDartPink, width: 2), // Change to your desired border color
                          ),
                        ),
                        child: Checkbox(
                          activeColor: AppColor.appColorDartPink,
                          checkColor: Colors.white,
                          value: controller.checkBox.value,
                          onChanged: (value) {
                            controller.checkBox.value = value!;
                          },
                        ),
                      ),
                    ),
                    Flexible(
                      child: MyClickableText(
                        fontSize: width * 0.035,
                        onPrivacyPolicyTap: () {
                          Get.toNamed(Routes.PRIVACY_PLOICY_SCREEN);
                        },
                        onCookiesPolicyTap: () {
                          Get.toNamed(Routes.TERMA_AND_CONDATION_SCREEN);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.08,
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
