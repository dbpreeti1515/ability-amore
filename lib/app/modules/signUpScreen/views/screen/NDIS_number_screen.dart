import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../utils/customeButtons/customeElevatedButton.dart';
import '../../../../utils/customeText/myText.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../controllers/sign_up_screen_controller.dart';
import 'introvideoScreen.dart';

class NDISNumberScreen extends GetView<SignUpScreenController> {
  // final TextEditingController ndisController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: width * 0.92,
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: width * 0.7,
                    child: Column(
                      children: [
                        const MyHeadingText(
                          text: 'What’s your NDIS Number?',
                        ),
                        SizedBox(height: height * 0.02),
                         MySubHeadingText(
                          text:
                          "This is your unique 9-digit number used by the National Disability Insurance Scheme (NDIS). You can find it on your NDIS plan or Official letter.",
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                           fontSize: width*0.037,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  MyTextFeild(
                    hintText: 'NDIS Number',
                    controller: controller.NDISNumber,
                    validator: "Please enter a valid 9-digit NDIS number",
                    keyboardType: TextInputType.numberWithOptions(),
                  ),
                  SizedBox(height: height * 0.04),
                  CustomButton(
                    text: 'Continue',
                    onPressed: () {
                      Get.to(SimpleVideoPlayer());
                      //
                      // if (formKey.currentState!.validate()) {
                      //   // Proceed to the next screen or action
                      //   // Get.to(/()); // Replace with your next screen
                      //
                      // }
                    },
                  ),
                  SizedBox(height: height * 0.15),
                  SvgPicture.asset(
                    'assets/svg/images/NDIS_image.svg', // Replace with your image asset path
                    // height: height * 0.3,
                    // width: width * 0.9,
                    fit: BoxFit.contain,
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