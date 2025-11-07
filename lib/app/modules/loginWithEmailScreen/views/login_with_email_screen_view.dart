import 'dart:io';

import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/widgets/socialIconswidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../../repository/auth_repository.dart';
import '../../../utils/snackBar/mySncakBar.dart';
import '../controllers/login_with_email_screen_controller.dart';
class LoginWithEmailScreenView extends GetView<LoginWithEmailScreenController> {
  LoginWithEmailScreenView({super.key});
  final formKey = GlobalKey<FormState>();
LoginWithEmailScreenController controller = Get.put(LoginWithEmailScreenController());
  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    var ratio =
        MediaQuery.sizeOf(context).height * MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Scaffold(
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
                  child: Form(
                    key: formKey,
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
                        MyTextFeild(
                          controller: controller.emailController,
                          hintText: 'Enter Email Address',
                          validator: 'Email',
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.passwordController,
                          hintText: 'Enter Password',
                          validator: 'Password',
                        ),
                        SizedBox(height: height * 0.015),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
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
                            // controller._getapp

                            if (formKey.currentState!.validate()) {
                              controller.loginWithEmailPassword();
                              // Get.toNamed(Routes.NAVIGATION_SCREEN);
                            }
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
                                text: "or continue with",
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
                        // CustomButton(
                        //   text: 'Login In With Phone number',
                        //   onPressed: () {
                        //     Get.toNamed(Routes.LOGIN_SCREEN);
                        //
                        //   },
                        //   colour: AppColor.appColorPurpleLight,
                        //   textColour: Colors.black,
                        // ),
                        SizedBox(height: height * 0.02),
                        const SocialIconsWidget(),
                        SizedBox(height: height * 0.02),
                        SignInWithAppleButton(
                          onPressed: () {
                           if(Platform.isAndroid){
                             MySnackBar.showError(message: "Sign in with Apple only works on Ios device");
                             return;
                           }
                           try {
                             // Check if the controller exists, if not, create it
                             final controller = Get.isRegistered<
                                 LoginWithEmailScreenController>()
                                 ? Get.find<LoginWithEmailScreenController>()
                                 : Get.put(LoginWithEmailScreenController());

                             controller.isLoading.value = true;

                             FirebaseAuthService()
                                 .signInWithApple()
                                 .then((value) {
                               print('Apple Sign In Success $value');
                               controller.isLoading.value = false;
                             }).catchError((e) {
                               MySnackBar.showError(message: e.toString());
                               controller.isLoading.value = false;
                             });
                           }
                           catch (e) {
                             MySnackBar.showError(message: e.toString());
                           }
                          },

                          style: SignInWithAppleButtonStyle.black,
                        ),
                        SizedBox(height: height * 0.12),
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
                              onTap: () {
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
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            )),
        Obx(() => controller.isLoading.value
            ? Container(
                width: width,
                height: height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.appColorDartPink,
                    strokeWidth: width * 0.0025,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }
}
