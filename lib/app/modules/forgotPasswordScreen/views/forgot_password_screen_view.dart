import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/forgot_password_screen_controller.dart';

class ForgotPasswordScreenView extends GetView<ForgotPasswordScreenController> {

  final formKey = GlobalKey<FormState>();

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
                  )),
            ),
            body: Center(
              child: SizedBox(
                // color: Colors.red,
                width: width * 0.8,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: height * 0.03,
                    ),
                    MyHeadingText(
                      text: 'Forgot your password?',
                      // fontSize: width * 0.07,
                    ),
                    SizedBox(height: height * 0.02),
                    MySubHeadingText(
                      text:
                      "If you've forgotten your password, don't worry. We'll help you reset it in just a few simple steps.",
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: height * 0.05),


                    Form(
                      key: formKey,
                      child: MyTextFeild(
                        controller: controller.emailController,
                        hintText: 'Enter email address',validator: "Email",),
                    ),
                    SizedBox(height: height * 0.03),
                    CustomButton(
                      text: 'Submit',
                      onPressed: () {
                        if(formKey.currentState!.validate()){
                          controller.forgotPassword();
                        }
                      },
                    ),
                    SizedBox(height: height * 0.05),
                  ],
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
