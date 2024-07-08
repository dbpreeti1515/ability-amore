import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/create_new_password_screen_controller.dart';

class CreateNewPasswordScreenView
    extends GetView<CreateNewPasswordScreenController> {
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
        body: Center(
          child: SizedBox(
            width: width * 0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: height * 0.04,
                ),
                MyHeadingText(
                  text: 'Create New Password',
                  // fontSize: width * 0.07,
                ),
                SizedBox(height: height * 0.02),
                MySubHeadingText(
                  text:
                  "Let's get you back into your account. Enter a new password below.",
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: height * 0.05),
                MyTextFeild(hintText: 'Enter Password',validator: "Password",),
                SizedBox(height: height * 0.03),
                MyTextFeild(hintText: 'Re-enter Password',validator: "Password",),
                SizedBox(height: height * 0.03),
                CustomButton(
                  text: 'Save',
                  onPressed: () {},
                ),
                SizedBox(height: height * 0.05),
              ],
            ),
          ),
        ));
  }
}
