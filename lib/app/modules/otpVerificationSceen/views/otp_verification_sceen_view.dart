
import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import '../controllers/otp_verification_sceen_controller.dart';

class OtpVerificationSceenView extends GetView<OtpVerificationSceenController> {
  const OtpVerificationSceenView({super.key});

  @override
  Widget build(BuildContext context) {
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
              ),
            ),
          ),
          body: Center(
            child: SizedBox(
              width: width * 0.8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.04),
                  MyHeadingText(text: 'OTP Verification'),
                  SizedBox(height: height * 0.03),
                  MySubHeadingText(
                    text:
                    "A One-Time Password has been sent to your registered mobile number. Please enter the OTP below to proceed with login.",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.04),
                  OtpTextField(
                    numberOfFields: 6, // Changed to 6 to match typical OTP length
                    cursorColor: AppColor.appColorPink,
                    borderColor: AppColor.appColorPink,
                    enabledBorderColor: AppColor.appColorPink,
                    focusedBorderColor: AppColor.appColorPink,
                    disabledBorderColor: AppColor.appColorPink,
                    textStyle: TextStyle(
                        fontSize: width * 0.055, fontWeight: FontWeight.w500),
                    onCodeChanged: (String code) {
                      controller.otpController.text = code;
                    },
                    onSubmit: (String verificationCode) {
                      controller.otpController.text = verificationCode;
                    }, // end onSubmit
                  ),
                  SizedBox(height: height * 0.05),
                  CustomButton(
                    text: 'Verify OTP',
                    onPressed: () {

                      controller.verifyOTP();
                    },
                  ),
                  SizedBox(height: height * 0.05),
                  Obx(
                        () => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MySubHeadingText(
                          text: 'Did’t you receive any code?',
                          color: Colors.grey,
                          fontWeight: FontWeight.w800,
                          fontSize: width * 0.035,
                        ),
                        SizedBox(height: height * 0.01),
                        Row(

                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            controller.isResending.value
                                ? MySubHeadingText(
                                    text: '00:${controller.resendCountdown.value}',
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w800,
                                    fontSize: width * 0.035,
                                  )
                                :
                           InkWell(
                              onTap: () {
                                controller.resendOTP();
                              },
                              child: MySubHeadingText(
                                text: controller.resendCountdown.value > 0
                                    ? 'Resend in ${controller.resendCountdown.value}s'
                                    : 'Resend a New Code',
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
                ],
              ),
            ),
          ),
        ),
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

// import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
// import 'package:get/get.dart';
// import '../controllers/otp_verification_sceen_controller.dart';
// class OtpVerificationSceenView extends GetView<OtpVerificationSceenController> {
//   const OtpVerificationSceenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     var ratio =
//         MediaQuery.sizeOf(context).height * MediaQuery.sizeOf(context).width;
//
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
//         body: Center(
//           child: SizedBox(
//             width: width * 0.8,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(
//                   height: height * 0.04,
//                 ),
//                 MyHeadingText(
//                   text: 'OTP Verification',
//                 ),
//                 SizedBox(height: height * 0.03),
//                 MySubHeadingText(
//                   text:
//                       "A One-Time Password has been sent to your registered mobile number. Please enter the OTP below to proceed with login.",
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 SizedBox(height: height * 0.04),
//                 OtpTextField(
//                   numberOfFields: 4,
//                   cursorColor: AppColor.appColorPink,
//                   borderColor: AppColor.appColorPink,
//                   enabledBorderColor: AppColor.appColorPink,
//                   focusedBorderColor: AppColor.appColorPink,
//                   disabledBorderColor: AppColor.appColorPink,
//                   textStyle: TextStyle(fontSize: width*0.055,fontWeight: FontWeight.w500),
//                   onCodeChanged: (String code) {
//                     print(code);
//                   },
//                   onSubmit: (String verificationCode) {
//                     print(verificationCode);
//                   }, // end onSubmit
//                 ),
//                 SizedBox(height: height * 0.05),
//                 CustomButton(
//                   text: 'Verify OTP',
//                   onPressed: () {
//                     if(Get.arguments == "Sign Up"){
//                       Get.to(RegistrationScreenView());
//                     }
//                     else{
//                       Get.toNamed(Routes.NAVIGATION_SCREEN);
//                     }
//                   },
//
//                 ),
//                 SizedBox(height: height * 0.05),
//                 Column(
//                   // mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     MySubHeadingText(
//                         text: 'Did’t you receive any code?',
//                         color: Colors.grey,
//                         fontWeight: FontWeight.w800,
//                         fontSize: width * 0.035),
//                     SizedBox(height: height * 0.01),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         MySubHeadingText(
//                             text: '00:30',
//                             color: Colors.grey,
//                             fontWeight: FontWeight.w800,
//                             fontSize: width * 0.035),
//                         MySubHeadingText(
//                           text: '  Resend a New Code',
//                           color: AppColor.appColorPink,
//                           fontWeight: FontWeight.w800,
//                           fontSize: width * 0.035,
//                         ),
//                       ],
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ));
//   }
// }
