import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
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
  RxBool isUserPlatinum = false.obs;

  void updateCompletionPercentage(int percentage) {
    completionPercentage.value = percentage;
  }

  Rx<UserModel?> currentUserData = Rx<UserModel?>(null);
  GlobalUserController userController = Get.find<GlobalUserController>();

  void bindCurrentUser() {
    // Bind to the userController's currentUser so that it updates automatically
    ever(userController.currentUser, (user) {
      currentUserData.value = user;

      isUserPlatinum.value = currentUserData.value?.subscriptionPlan == SubscriptionPlan.Platinum;

      currentUserData
          .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
    });
  }

  Future getCurrentUserData() async {
    try {
      print(
          '++++++++++++++++++++++++++++++((((((((((((((((((((((((((((((((((((((++');
      bindCurrentUser();
      print(userController.currentUser.value!.name);
      currentUserData.value = userController.currentUser.value;

      currentUserData.refresh();
      // UserRepository().getCurrentUser().then((user) {
      //   currentUserData.value = user;
      // }).catchError((e) {});
    } catch (e) {}
  }

  @override
  void onInit() {
    getCurrentUserData();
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
