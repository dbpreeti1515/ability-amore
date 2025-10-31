import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/eamil_verifaction_screen_controller.dart';


class EamilVerifactionScreenView extends GetView<EamilVerifactionScreenController> {
  const EamilVerifactionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.05,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// 🔹 Heading
                MyHeadingText(
                  text: "Verify Your Email",
                ),

                SizedBox(height: height * 0.03),

                /// 🔹 Info text
                MySubHeadingText(
                  text:
                  "A verification link has been sent to your registered email address:",
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: height * 0.015),

                /// 🔹 Email display
                MySubHeadingText(
                  text: controller.emailController.text,
                  color: Colors.pinkAccent,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: height * 0.03),

                /// 🔹 Clear instructions
                MySubHeadingText(
                  text:
                  "👉 Open your email inbox (and check spam/junk folder if needed).",
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: height * 0.01),
                MySubHeadingText(
                  text:
                  "After clicking the verification link, come back to this screen and press the button below to confirm.",
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),

                /// 🔹 Waiting text


                SizedBox(height: height * 0.04),
                MySubHeadingText(
                  text: "Click on the button below to check whether your email has been verified. 👇",
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: height * 0.02),

                /// 🔹 Check if verified button
                CustomButton(
                  text: 'Check is Verified',
                  onPressed: () {
                    controller.checkIfEmailVerified();
                  },
                  horizontalPadding: height * 0.1,
                ),

                SizedBox(height: height * 0.025),

                /// 🔹 Resend button (with cooldown message)
                Obx(() => CustomButton(
                  text: controller.canResend.value
                      ? 'Resend Verification Email'
                      : 'Resend in ${controller.resendCooldown.value}s',
                  onPressed: controller.canResend.value
                      ? () => controller.resendEmailVerification()
                      : () {},

                  horizontalPadding: height * 0.1,
                )),

                SizedBox(height: height * 0.025),

                /// 🔹 Cancel button
                CustomButton(
                  text: 'Cancel',
                  onPressed: () => Get.back(),
                  transparent: true,
                  horizontalPadding: height * 0.1,
                ),
              ],
            ),
          ),
        ),

        /// 🔹 Loader overlay
        Obx(
              () => controller.isLoading.value
              ? Container(
            width: width,
            height: height,
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: CircularProgressIndicator(
                color: AppColor.appColorDartPink,
                strokeWidth: width * 0.008,
              ),
            ),
          )
              : const SizedBox(),
        ),
      ],
    );
  }
}

// class EamilVerifactionScreenView
//     extends GetView<EamilVerifactionScreenController> {
//   const EamilVerifactionScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     return Stack(
//       children: [
//         Scaffold(
//           appBar: AppBar(),
//           body: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: width * 0.05, vertical: height * 0.05),
//             child: Column(
//               children: [
//                 MyHeadingText(text: "Email Verification"),
//                 SizedBox(height: height * 0.03),
//                 MySubHeadingText(
//                   text: "Please check your email for the verification link.",
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 MySubHeadingText(
//                   text: "Click on the link to verify your email address.",
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 SizedBox(height: height * 0.07),
//                 MyTextFeild(
//                     controller: controller.emailController,
//                     hintText: 'Enter Email adderss',
//                     validator: 'Email'),
//                 SizedBox(height: height * 0.02),
//                 CustomButton(
//                   text: 'Resend',
//                   onPressed: () {
//                     controller.resendEmailVerification();
//                   },
//                   horizontalPadding: height * 0.1,
//                 ),
//                 SizedBox(
//                   height: height * 0.02,
//                 ),
//                 CustomButton(
//                   text: 'Cancel',
//                   onPressed: () {
//                     Get.back();
//                   },
//                   transparent: true,
//                   horizontalPadding: height * 0.1,
//                 )
//               ],
//             ),
//           ),
//         ),
//         Obx(() => controller.isLoading.value
//             ? Container(
//           width: width,
//           height: height,
//           color: Colors.black.withOpacity(0.5),
//           child: Center(
//             child: CircularProgressIndicator(
//               color: AppColor.appColorDartPink,
//               strokeWidth: width * 0.0025,
//             ),
//           ),
//         )
//             : const SizedBox()),
//
//       ],
//     );
//   }
// }
