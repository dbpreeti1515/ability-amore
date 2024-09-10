import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/socialIconswidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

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
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: width * 0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const MyHeadingText(text: 'Welcome Back!'),
                SizedBox(height: height * 0.03),
                const MySubHeadingText(
                  text: "Sign in to continue your journey with Ability Amore.",
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: height * 0.07),
                IntlPhoneField(
                  controller: controller.phoneController, // Binding to controller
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
                  ),
                  initialCountryCode: 'IN',
                  onChanged: (phone) {
                    print(phone.completeNumber); // For debugging
                    controller.completePhoneNumber = phone.completeNumber;
                  },
                ),
                SizedBox(height: height * 0.02),
                Obx(() => CustomButton(
                  text: 'Get OTP',
                  onPressed: (){
                    controller.loginWithOtp();
                  },
                  colour: controller.isSendingOtp.value
                      ? Colors.grey
                      : AppColor.appColorPink,
                  textColour: Colors.white,
                )),
                SizedBox(height: height * 0.03),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Flexible(
                      flex: 1,
                      child: Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Divider(color: Colors.black),
                      ),
                    ),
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
                        child: Divider(color: Colors.black),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.03),
                CustomButton(
                  verticalPadding: height * 0.03,
                  horizontalPadding: width * 0.09,
                  text: 'Login With Email Address',
                  onPressed: () {
                    Get.toNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
                  },
                  colour: AppColor.appColorPurpleLight,
                  textColour: Colors.black,
                ),
                SizedBox(height: height * 0.03),
                const SocialIconsWidget(),
                SizedBox(height: height * 0.26),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MySubHeadingText(
                      text: 'Don’t have an account?',
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: width * 0.035,
                    ),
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
    );
  }
}

// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:ability_amore/app/widgets/socialIconswidget.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import '../controllers/login_screen_controller.dart';
//
// class LoginScreenView extends GetView<LoginScreenController> {
//   const LoginScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     return Scaffold(
//         appBar: AppBar(
//           leading: IconButton(
//               onPressed: () {
//                 Get.back();
//               },
//               icon: Icon(
//                 Icons.arrow_back_ios_new_outlined,
//                 size: width * 0.05,
//               )),
//         ),
//         body: SingleChildScrollView(
//           child: Center(
//             child: SizedBox(
//               width: width * 0.8,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const MyHeadingText(
//                     text: 'Welcome Back!',
//                   ),
//                   SizedBox(height: height * 0.03),
//                   const MySubHeadingText(
//                     text:
//                         "Sign in to continue your journey with Ability Amore.",
//                     color: Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   SizedBox(height: height * 0.07),
//                   IntlPhoneField(
//                     decoration: InputDecoration(
//                       floatingLabelBehavior: FloatingLabelBehavior.never,
//                       hintText: "Enter Phone Number",
//                       hintStyle: GoogleFonts.lato(
//                         color: Colors.grey,
//                         fontSize: width * 0.033,
//                         fontWeight: FontWeight.w400,
//                       ),
//                       border: const UnderlineInputBorder(
//                         borderSide: BorderSide(
//                           color: AppColor.appColorPink,
//                           width: 1.0,
//                         ),
//                       ),
//                       disabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(
//                           color: AppColor.appColorPink,
//                           width: 1.0,
//                         ),
//                       ),
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(
//                           color: AppColor.appColorPink,
//                           width: 1.0,
//                         ),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(
//                           color: AppColor.appColorPink,
//                           width: 1.0,
//                         ),
//                       ),
//                       errorBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(
//                           color: Colors.red,
//                           width: 1.0,
//                         ),
//                       ),
//                       fillColor: Colors.transparent,
//                       filled: true,
//                       focusColor: Colors.black,
//                     ),
//                     initialCountryCode: 'IN',
//                     onChanged: (phone) {
//                       print(phone.completeNumber);
//                     },
//                   ),
//                   SizedBox(height: height * 0.02),
//                   CustomButton(
//                     text: 'Get OTP',
//                     onPressed: () {
//                       Get.toNamed(Routes.OTP_VERIFICATION_SCEEN);
//                     },
//                   ),
//                   SizedBox(height: height * 0.03),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Flexible(
//                           flex: 1,
//                           child: Padding(
//                             padding: EdgeInsets.only(right: 8),
//                             child: Divider(
//                               color: Colors.black,
//                             ),
//                           )),
//                       Flexible(
//                         flex: 2,
//                         child: MySubHeadingText(
//                           text: "Or continue with",
//                           fontSize: width * 0.035,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const Flexible(
//                           flex: 1,
//                           child: Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Divider(
//                               color: Colors.black,
//                             ),
//                           )),
//                     ],
//                   ),
//                   SizedBox(height: height * 0.03),
//                   CustomButton(
//                     verticalPadding: height * 0.03,
//                     horizontalPadding: width * 0.09,
//                     text: 'Login In With Email Address',
//                     onPressed: () {
//                       Get.toNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
//                     },
//                     colour: AppColor.appColorPurpleLight,
//                     textColour: Colors.black,
//                   ),
//                   SizedBox(height: height * 0.03),
//                   const SocialIconsWidget(),
//                   SizedBox(height: height * 0.26),
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       MySubHeadingText(
//                           text: 'Don’t have an account?',
//                           color: Colors.black,
//                           fontWeight: FontWeight.w800,
//                           fontSize: width * 0.035),
//                       InkWell(
//                         onTap: () {
//                           Get.toNamed(Routes.SIGN_UP_SCREEN);
//                         },
//                         child: MySubHeadingText(
//                           text: ' Sign Up',
//                           color: AppColor.appColorPink,
//                           fontWeight: FontWeight.w800,
//                           fontSize: width * 0.035,
//                         ),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ));
//   }
// }
