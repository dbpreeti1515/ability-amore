import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import '../controllers/login_with_email_screen_controller.dart';

class LoginWithEmailScreenView extends GetView<LoginWithEmailScreenController> {
  const LoginWithEmailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    var ratio =
        MediaQuery.sizeOf(context).height * MediaQuery.sizeOf(context).width;
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(
                Icons.arrow_back_ios_new_outlined,
                size: width * 0.05,
              )),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: width * 0.8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const MyHeadingText(
                    text: 'Welcome Back!',
                  ),
                  SizedBox(height: height * 0.03),
                  const MySubHeadingText(
                    text:
                        "Sign in to continue your journey with Ability Amore.",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.07),
                  MyTextFeild(hintText: 'Enter Email adderss',validator: 'Email',),
                  SizedBox(height: height * 0.02),
                  MyTextFeild(
                    hintText: 'Enter Password',
                    validator: 'Password',
                  ),
                  SizedBox(height: height * 0.015),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: (){
                          Get.toNamed(Routes.FORGOT_PASSWORD_SCREEN);

                        },
                        child: MySubHeadingText(
                          text: 'Forgot Password?',
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: width * 0.033,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.03),
                  CustomButton(
                    text: 'Login',
                    onPressed: () {
                      // Get.toNamed(Routes.OTP_VERIFICATION_SCEEN);
                    },
                  ),
                  SizedBox(height: height * 0.03),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Flexible(
                          flex: 1,
                          child: Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: Divider(
                              color: Colors.black,
                            ),
                          )),
                      Flexible(
                        flex: 2,
                        child: MySubHeadingText(
                          text: "Or continue with",
                          fontSize: ratio * 0.000045,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Flexible(
                          flex: 1,
                          child: Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Divider(
                              color: Colors.black,
                            ),
                          )),
                    ],
                  ),
                  SizedBox(height: height * 0.03),
                  CustomButton(
                    text: 'Login In With Phone number',
                    onPressed: () {
                      Get.toNamed(Routes.LOGIN_SCREEN);

                    },
                    colour: AppColor.appColorPurpleLight,
                    textColour: Colors.black,
                  ),
                  SizedBox(height: height * 0.03),
                  SizedBox(
                    width: width * 0.68,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/google_Icon.svg',
                          width: width * 0.08,
                        ),
                        SvgPicture.asset('assets/icons/faceBook_icon.svg',
                            width: width * 0.08),
                        SvgPicture.asset('assets/icons/insta_icon.svg',
                            width: width * 0.08),
                        SvgPicture.asset('assets/icons/x_icon.svg',
                            width: width * 0.08),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.15),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MySubHeadingText(
                          text: 'Don’t have an account?',
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                          fontSize: width * 0.035),
                      InkWell(
                        onTap: (){
                          Get.toNamed(Routes.SIGN_UP_SCREEN);

                        },
                        child: MySubHeadingText(
                          text: ' Sign Up',
                          color: AppColor.appColorPink,
                          fontWeight: FontWeight.w800,
                          fontSize: width * 0.035,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
