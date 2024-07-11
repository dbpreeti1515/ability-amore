import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import 'connect_screen.dart';
import 'excercise_screen.dart';
import 'personality_tags_screen_view.dart';

class DisablityScreen extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());



  DisablityScreen({super.key});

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const MyHeadingText(
                    text: 'Share Your Disability Type and Describe It',
                  ),
                  SizedBox(height: height * 0.015),
                  const MySubHeadingText(
                    text: "Tell us about your disability",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.015),
                  Text('(Optional)',style: GoogleFonts.lato(
                      fontSize: Get.width *0.041,

                      fontWeight:  FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      color:  AppColor.blue,
                      decoration:  TextDecoration.none,

                  ),
                  textAlign: TextAlign.center,),
                  SizedBox(height: height * 0.04),
                  CustomeDropDownWidget(
                    downIcon: Icons.keyboard_arrow_down,
                    hint: 'Select your disability type',
                    list: CommonList.disabilityTypeList,
                    onSelected: (String value, IconData? icon) {
                      print(value);
                    },
                  ),
                  SizedBox(height: height * 0.025),
                  MyTextFeild(
                    hintText: 'Describe your disability',
                    maxLines: 5,
                    maxLength: 250,
                  ),


                  SizedBox(height: height * 0.01),
                  Row(
                    children: [
                      CustomButton(
                        transparent: true,
                        text: 'Skip',
                        onPressed: () {
                        //  Get.to(ExerciseScreen());
                        },
                        horizontalPadding: width * 0.15,
                      ),SizedBox(width: width * 0.04,),
                      CustomButton(
                        text: 'Next',
                        onPressed: () {
                          Get.to(ConnectScreen());
                        },
                        horizontalPadding: width * 0.15,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
