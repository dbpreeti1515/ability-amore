import 'package:ability_amore/app/modules/loginWithEmailScreen/controllers/login_with_email_screen_controller.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SocialIconsWidget extends StatelessWidget {
  const SocialIconsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    return SizedBox(
      width: width * 0.68,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            radius: 0,
            onTap: () {
              try {
                // Check if the controller exists, if not, create it
                final controller = Get.isRegistered<LoginWithEmailScreenController>()
                    ? Get.find<LoginWithEmailScreenController>()
                    : Get.put(LoginWithEmailScreenController());

                controller.isLoading.value = true;

                FirebaseAuthService().signInWithGoogle().then((value) {
                  print('Google Sign In Success $value');
                  controller.isLoading.value = false;
                }).catchError((e) {
                  MySnackBar.showError(message: e.toString());
                  controller.isLoading.value = false;
                });
              } catch (e) {
                MySnackBar.showError(message: e.toString());
                Get.find<LoginWithEmailScreenController>().isLoading.value = false;
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.08, vertical: width * 0.025),
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: AppColor.appColorDartPink),
                borderRadius: BorderRadius.circular(width * 0.1),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppSvg.googleIcon,
                    width: width * 0.05,
                  ),
                  SizedBox(
                    width: width * 0.02,
                  ),
                  MySubHeadingText(
                    text: 'Connect With Google',
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: width * 0.032,
                  )
                ],
              ),
            ),
          ),

          // InkWell(
          //   radius: 0,
          //   onTap: () {
          //     try {
          //       Get.find<LoginWithEmailScreenController>().isLoading.value = true;
          //       FirebaseAuthService().signInWithGoogle().then((value) {
          //         print('Google Sign In Success${value}');
          //         Get.find<LoginWithEmailScreenController>().isLoading.value =
          //             false;
          //       }).catchError((e) {
          //         MySnackBar.showError(message: e.toString());
          //         Get.find<LoginWithEmailScreenController>().isLoading.value =
          //             false;
          //       });
          //     } catch (e) {
          //       MySnackBar.showError(message: e.toString());
          //       Get.find<LoginWithEmailScreenController>().isLoading.value = false;
          //     }
          //   },
          //   child: Container(
          //     padding: EdgeInsets.symmetric(
          //         horizontal: width * 0.08, vertical: width * 0.025),
          //     decoration: BoxDecoration(
          //       border: Border.all(width: 1, color: AppColor.appColorDartPink),
          //       borderRadius: BorderRadius.circular(width * 0.1),
          //     ),
          //     child: Row(
          //       children: [
          //         SvgPicture.asset(
          //           AppSvg.googleIcon,
          //           width: width * 0.05,
          //         ),
          //         SizedBox(
          //           width: width * 0.02,
          //         ),
          //         MySubHeadingText(
          //           text: 'Connect With Google',
          //           color: Colors.black,
          //           fontWeight: FontWeight.w600,
          //           fontSize: width * 0.032,
          //         )
          //       ],
          //     ),
          //   ),
          // ),
          // IconButton(
          //     onPressed: () {
          //       FirebaseAuthService().signInWithGoogle();
          //     },
          //     icon: SvgPicture.asset(
          //       AppSvg.googleIcon,
          //       width: width * 0.08,
          //     )),
          // IconButton(
          //     onPressed: () {},
          //     icon: SvgPicture.asset(AppSvg.faceBookIconIcon,
          //         width: width * 0.08)),
          // IconButton(
          //     onPressed: () {},
          //     icon:
          //         SvgPicture.asset(AppSvg.instagramIcon, width: width * 0.08)),
          // IconButton(
          //     onPressed: () {},
          //     icon: SvgPicture.asset(AppSvg.xIcon, width: width * 0.08)),
        ],
      ),
    );
  }
}
