import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'personality_tags_screen_view.dart';
class BioScreenView extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());

  final formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        backgroundColor: Colors.white,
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
              width: width * 0.9,
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const MyHeadingText(
                      text: 'Who Are You?',
                    ),
                    SizedBox(height: height * 0.015),
                    const MySubHeadingText(
                      text: "Tell us about yourself! Your bio helps potential matches get to know the real you.",
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    MyTextFeild(
                      controller: controller.whoAreYouController,
                      hintText: 'Write About Yourself',
                      maxLines: 5,
                      maxLength: 250,
                    ),
                    SizedBox(height: height * 0.01),
                    CustomButton(
                      text: 'Next',

                      onPressed: () {

                        if(formKey.currentState!.validate()){
                          Get.to(PersonalityTagsScreenView());
                        }

                      },
                      horizontalPadding: width * 0.2,
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
