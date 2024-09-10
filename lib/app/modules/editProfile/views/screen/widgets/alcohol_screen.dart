import 'dart:ffi';

import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/widget/sigle_input.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AlcoholWidget extends GetView<SignUpScreenController> {
  AlcoholWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final controller = SignUpScreenController.instance;

    return SingleInput(
      title: 'Do You Drink Alcohol?',
      subtitle: 'Tell us about your alcohol consumption',
      list: CommonList.alcoholTypeList,
      onSelected: (value) {
        // controller.smokeController.text = value;
      },
      onPressed: () {
        Get.back();
      }, hintText: 'Alcohol....',
    );
  }
}

