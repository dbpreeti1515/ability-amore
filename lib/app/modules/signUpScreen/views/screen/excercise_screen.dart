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
import 'disability_type.dart';
import 'personality_tags_screen_view.dart';

class ExerciseScreen extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());



  ExerciseScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return SingleInput(
      title: 'Do You Exercise?',
      subtitle: 'Customise Your Workout Preferences',
      list: CommonList.exerciseTypeList,
      onSelected: (value) {

        controller.doYouExercise = value;

      },
      onPressed: () {


        if(controller.doYouExercise.isNotEmpty) {

          controller.yourDisabilityType = '';
          controller.describeDisabilityController.clear();

          Get.to(DisablityScreen());
        }else{
          MySnackBar.showToast( message:  'Please select an option');
        }

      }, hintText: 'Exercise....',
    );
  }
}
