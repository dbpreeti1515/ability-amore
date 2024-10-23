import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';

class BioFormWidget extends StatelessWidget {
  final String heading;
  final String subHeading;
  final TextEditingController textController; // Controller for text input
  final Function() onNextPressed; // The action when the 'Next' button is pressed
  final double horizontalPadding; // To adjust padding if needed
  final GlobalKey<FormState> formKey;

  // Constructor with default values
  BioFormWidget({
    this.heading = 'Who Are You?', // Default heading value
    this.subHeading = "Tell us about yourself! Your bio helps potential matches get to know the real you.", // Default subheading value
    required this.textController,
    required this.onNextPressed,
    required this.formKey,
    this.horizontalPadding = 0.2, // Default horizontal padding value
  });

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
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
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
                  MyHeadingText(
                    text: heading,
                  ),
                  SizedBox(height: height * 0.015),
                  MySubHeadingText(
                    text: subHeading,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height*0.05,),
                  MyTextFeild(
                    controller: textController,
                    hintText: 'Write About Yourself',
                    maxLines: 5,
                    maxLength: 250,
                  ),
                  SizedBox(height: height * 0.01),
                  CustomButton(
                    text: 'Next',
                    onPressed: onNextPressed,
                    horizontalPadding: width * horizontalPadding,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
