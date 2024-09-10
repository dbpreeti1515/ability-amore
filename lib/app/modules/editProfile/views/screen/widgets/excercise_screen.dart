import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/widget/sigle_input.dart';
import 'package:ability_amore/app/utils/constants/list.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ExerciseWidget extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());



  ExerciseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return SingleInput(
      title: 'Do You Exercise?',
      subtitle: 'Customise Your Workout Preferences',
      list: CommonList.exerciseTypeList,
      onSelected: (value) {
        // controller.smokeController.text = value;
      },
      onPressed: () {
        Get.back();
      }, hintText: 'Exercise....',
    );
  }
}
