import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/app_image.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/welcome_screen_controller.dart';

class WelcomeScreenView extends GetView<WelcomeScreenController> {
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
                  horizontalPadding: width * 0.2,
                  text: 'Create an Account',
                  onPressed: () {
                    Get.toNamed(Routes.SIGN_UP_SCREEN);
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
                      Get.toNamed(Routes.LOGIN_SCREEN);
                    },
                  ),
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                MyClickableText(
                    fontSize: width * 0.035,
                    onPrivacyPolicyTap: () {},
                    onCookiesPolicyTap: () {}),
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

