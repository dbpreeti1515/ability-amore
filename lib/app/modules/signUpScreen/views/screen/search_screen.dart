import 'dart:ffi';

import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';

import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../repository/auth_repository.dart';
import '../../../../utils/constants/list.dart';
import '../widget/sigle_input.dart';
import 'match_preference_screen.dart';

class SearchScreen extends GetView<SignUpScreenController> {
  SearchScreen({super.key});

  FirebaseAuthService repo = FirebaseAuthService();

  @override
  Widget build(BuildContext context) {
    bool appStatus = repo.AppStatus?.value ?? true;

    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    controller.printAllData();

    print(appStatus);
    print("1111111");
    return SingleInput(
      title: 'What Are You Searching For?',
      subtitle: "Let's define what you're searching for in a potential match!",
      list: appStatus ? CommonList.searchTypeList : CommonList.searchTypeList1,
      onSelected: (value) {
        controller.whatAreYouSearchingFor.value = value;
      },
      onPressed: () {
        if (controller.whatAreYouSearchingFor.isNotEmpty) {
          print(controller.whatAreYouSearchingFor);
          Get.to(MatchPreferencesScreen(
            controller: controller,
            fromWhere: 'SIGNUP',
          ));
        } else {
          MySnackBar.showToast(message: 'Please select an option');
        }
      },
      hintText: 'Searching for....',
    );
  }
}
