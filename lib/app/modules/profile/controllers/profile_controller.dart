import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/profile_screen.dart';
class ProfileController extends GetxController {
  PageController pageController = PageController();
  var profileCompletion = 15.obs;
  RxDouble currentPage = 0.0.obs;
  RxInt profilePercentage = 15.obs;
  var completionPercentage = 15.obs;
  RxBool isProfileCompleted = false.obs;
  RxBool isProfileCard = true.obs;


  void updateCompletionPercentage(int percentage) {
    completionPercentage.value = percentage;
  }
  @override
  void onInit() {
    pageController.addListener(() {
      currentPage.value = pageController.page!;
      if (currentPage.value == 1) {
        Future.delayed(Duration(milliseconds: 300), () {
          Get.to(NextPage());
        });
      }
    });
    super.onInit();

  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
