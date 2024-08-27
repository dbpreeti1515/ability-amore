import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/congrats_screen_controller.dart';
class CongratsScreenView extends GetView<CongratsScreenController> {
  const CongratsScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.pink[50],
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.1, vertical: height * 0.1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const MyHeadingText(text: 'Congrats'),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildProfileImage(
                      'assets/dummyImages/Frame 48095569.png', width, height),
                  SizedBox(width: width * 0.05),
                  _buildProfileImage(
                      'assets/dummyImages/Frame 48095569.png', width, height),
                ],
              ),
              SizedBox(height: height * 0.03),
              const MyHeadingText(text: 'You have found a match!'),
              SizedBox(height: height * 0.02),
              const MySubHeadingText(
                text: 'Make the first move by sending\nhim a message?',
                color: Colors.black,
              ),
              SizedBox(height: height * 0.05),
              CustomButton(
                text: 'Send a Message',
                verticalPadding: height * 0.03,
                horizontalPadding: width * 0.15,
                onPressed: () {

                  Get.toNamed(Routes.CHATE_DETAIL_SCREEN);
                },
              ),
              SizedBox(height: height * 0.02),
              CustomButton(
                transparent: true,
                text: 'Back to Swipes',
                onPressed: () {
                  Get.back();
                },
                verticalPadding: height * 0.028,
                horizontalPadding: width * 0.15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage(String imagePath, double width, double height) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Image.asset(
        imagePath,
        width: width * 0.35,
        height: height * 0.2,
        fit: BoxFit.cover,
      ),
    );
  }
}
