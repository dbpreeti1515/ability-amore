
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/textButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingWidget extends StatelessWidget {
  final controller;
  String headingText;
  String subHeadingText;
  String image;


  OnBoardingWidget({super.key, required this.controller, required this.headingText,required this.subHeadingText,required this.image});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        body: Stack(
      children: [
        Image.asset(
          image,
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
        Positioned(
          bottom: height * 0.15,
          left: width * 0.05,
          right: width * 0.05,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyHeadingText(text: headingText),
              SizedBox(height: height * 0.02),
              MySubHeadingText(
                text:
                    subHeadingText,
                height: 1.5,
              )
            ],
          ),
        ),
        Padding(
          padding:  EdgeInsets.symmetric(vertical: height*0.05,horizontal: width*0.05),
          child: Align(
              alignment: Alignment.topRight,
              child: CustomTextButton(
                onPressed: () {
                  Get.offNamed(Routes.WELCOME_SCREEN);
                },
                text: 'Skip',
              )),
        ),
        Align(
            alignment: Alignment.bottomRight,
            child: CustomTextButton(
              onPressed: () {
                controller.nextPage();
              },
              text: 'Next',
              // textColor: Colors.white,
              icon: Icons.arrow_forward_ios,
              textColor: AppColor.appColorPink,
              iconColor: AppColor.appColorPink,
              // iconColor: Colors.white,
            )),
        // Obx(
        //       () => AnimatedOpacity(
        //     opacity: controller.opacity.value,
        //     duration: const Duration(milliseconds: 1000),
        //     child: Container(
        //       color: AppColor.appColorPurple,
        //       // This can be any color you want for the fade effect
        //       height: height,
        //       width: width,
        //     ),
        //   ),
        // )
      ],
    ));
  }
}
