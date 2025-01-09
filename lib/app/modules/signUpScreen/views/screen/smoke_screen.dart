import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';
import '../widget/sigle_input.dart';
import 'alcohol_screen.dart';
import 'personality_tags_screen_view.dart';

class SmokeScreen extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());



SmokeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return SingleInput(
      title: 'Do You Smoke?',
      subtitle: 'Tell us about your smoking habits',
      list: CommonList.smokeTypeList,
      onSelected: (value) {
        print('ttttttt');
        controller.doYouSmoke = value;
        print(controller.doYouSmoke);
        // controller.smokeController.text = value;
      },
      onPressed: () {
        if(controller.doYouSmoke.isNotEmpty) {
          controller.doYouDrinkAlcohol = '';
          Get.to(AlcoholScreen());
        }else{
          MySnackBar.showToast( message:  'Please select an option');
        }
      }, hintText: 'Smoking...',
    );
  }
}
