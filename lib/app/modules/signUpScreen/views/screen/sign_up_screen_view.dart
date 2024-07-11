import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../utils/customeText/myText.dart';
import '../../controllers/sign_up_screen_controller.dart';
import 'match_preference_screen.dart';



class SignUpScreenView extends GetView<SignUpScreenController> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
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
                    text: 'Join Ability Amore!',
                  ),
                  SizedBox(height: height * 0.03),
                  const MySubHeadingText(
                    text: "Create your account below to start your journey towards finding genuine connections.",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.07),
                  IntlPhoneField(
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      hintText: "Enter Phone Number",
                      hintStyle: GoogleFonts.lato(
                        color: Colors.grey,
                        fontSize: width * 0.033,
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
                    initialCountryCode: 'IN',
                    onChanged: (phone) {
                      print(phone.completeNumber);
                    },
                  ),
                  SizedBox(height: height * 0.0),
                  MyTextFeild(hintText: 'Enter Email',validator: "Email",),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    text: 'Sign Up',
                    onPressed: () {
                    //  Get.toNamed(Routes.m,arguments: 'Sign Up');
                      Get.to(MatchPreferencesScreen());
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
                  SizedBox(height: height * 0.26),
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
                        onTap: (){
                          Get.toNamed(Routes.LOGIN_SCREEN);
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
        ));
  }
}
