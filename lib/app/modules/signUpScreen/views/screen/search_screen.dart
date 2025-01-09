import 'dart:ffi';

import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';

import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';
import '../widget/sigle_input.dart';
import 'match_preference_screen.dart';

class SearchScreen extends GetView<SignUpScreenController> {
  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final controller = SignUpScreenController.instance;

    return SingleInput(
      title: 'What Are You Searching For?',
      subtitle: "Let's define what you're searching for in a potential match!",
      list: CommonList.searchTypeList,
      onSelected: (value) {
        controller.whatAreYouSearchingFor.value = value;
      },
      onPressed: () {
        if (controller.whatAreYouSearchingFor.isNotEmpty) {
          print(controller.whatAreYouSearchingFor);
          Get.to(MatchPreferencesScreen(controller: controller,));
        } else {
          MySnackBar.showToast(message: 'Please select an option');
        }
      },
      hintText: 'Searching for....',
    );
  }
}
