import 'dart:io';

import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/socialIconswidget.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../../../utils/customeText/myText.dart';
import '../../../loginWithEmailScreen/controllers/login_with_email_screen_controller.dart';
import '../../controllers/sign_up_screen_controller.dart';

class SignUpScreenView extends GetView<SignUpScreenController> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    controller.printAllData();

    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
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
                          text: 'Join Ability Amore!',
                        ),
                        SizedBox(height: height * 0.03),
                        const MySubHeadingText(
                          text:
                              "Create your account below to start your journey towards finding genuine connections.",
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: height * 0.07),
                        IntlPhoneField(
                            controller: controller.phoneController,
                            decoration: InputDecoration(
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.never,
                              hintText: "Enter Phone Number",
                              hintStyle: GoogleFonts.lato(
                                color: Colors.grey,
                                fontSize: width * 0.033,
                                height: 0.05,
                                fontWeight: FontWeight.w400,
                              ),
                              border: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColor.appColorPink,
                                  width: 1.0,
                                ),
                              ),
                              disabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColor.appColorPink,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColor.appColorPink,
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColor.appColorPink,
                                  width: 1.0,
                                ),
                              ),
                              errorBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.red,
                                  width: 1.0,
                                ),
                              ),
                              fillColor: Colors.transparent,
                              filled: true,
                              focusColor: Colors.black,
                            ),

                            initialCountryCode: 'AU',
                            style: GoogleFonts.lato(
                              fontSize: width * 0.043,
                              // Customize input text font size here
                              color: Colors
                                  .black, // Customize input text color if needed
                            ),
                            dropdownTextStyle: GoogleFonts.lato(
                              fontSize: width * 0.04,
                              // Customize country code font size
                              color: Colors
                                  .black, // Customize country code text color
                            ),
                            onChanged: (phone) {
                              print(phone.completeNumber);
                              controller.completePhoneNumber =
                                  phone.completeNumber;
                            }),
                        SizedBox(height: height * 0.0),
                        MyTextFeild(
                          controller: controller.emailController,
                          hintText: 'Enter Email',
                          validator: "Email",
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.passwordController,
                          hintText: 'Enter Password',
                          validator: "Password",
                        ),
                        SizedBox(height: height * 0.02),
                        Obx(
                          () => Row(
                            children: [
                              Checkbox(
                                value: controller.marketingOptIn.value,
                                onChanged: (value) {
                                  controller.marketingOptIn.value = value ?? false;
                                },
                                activeColor: AppColor.appColorPink,
                              ),
                              Flexible(
                                child: MySubHeadingText(
                                  text: "I agree to receive marketing emails",
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: width * 0.035,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.02),
                        CustomButton(
                          text: 'Sign Up',
                          onPressed: () {
                            if (controller.phoneController.text.isNotEmpty &&
                                controller.completePhoneNumber.isNotEmpty) {
                              if (formKey.currentState!.validate()) {
                                print(controller.completePhoneNumber);
                                print(controller.phoneController.text);
                                print(controller.emailController.text);
                                print(controller.passwordController.text);
                                controller.registerUser();
                                // Get.toNamed(Routes.OTP_VERIFICATION_SCEEN,
                                //     arguments: 'Sign Up');
                              }
                            } else {
                              MySnackBar.showToast(
                                  message: 'Please enter phone number');
                            }

                            // Get.toNamed(Routes.OTP_VERIFICATION_SCEEN,
                            //     arguments: 'Sign Up');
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
                                fontSize: width * 0.035,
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
                        const SocialIconsWidget(),
                        SizedBox(height: height * 0.02),

                        SignInWithAppleButton(
                          onPressed: () {
                            if(Platform.isAndroid){
                              MySnackBar.showError(message: "Sign in with Apple only works on Ios device");
                              // Fluttertoast.showToast(msg: "Sign in with Apple only works on Ios device");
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
                        SizedBox(height: height * 0.09),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MySubHeadingText(
                                text: 'Already have an account?',
                                color: Colors.black,
                                fontWeight: FontWeight.w800,
                                fontSize: width * 0.035),
                            InkWell(
                              onTap: () {
                                Get.toNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
                              },
                              child: MySubHeadingText(
                                text: ' Sign In',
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
