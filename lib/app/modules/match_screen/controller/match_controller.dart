import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/matchesRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MatchController extends GetxController with SingleGetTickerProviderMixin {
  static MatchController get instance => Get.find();
  RxList<UserModel> likedByUsers = <UserModel>[].obs;
  RxList<UserModel> superLikeByUsers = <UserModel>[].obs;
  RxBool isLoading = false.obs;

  Future<void> getLikedUsersList() async {
    isLoading.value = true;
    try {
      MatchesRepository().getLikedByUsers().then((value) {
        isLoading.value = false;
        likedByUsers.value = value;
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showToast(message: e.toString());
      isLoading.value = false;
    }
  }

  Future<void> getSuperLikeByUser() async {
    isLoading.value = true;
    try {
      MatchesRepository().superLikeByUser().then((value) {
        superLikeByUsers.value = value;
        isLoading.value = false;
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showToast(message: e.toString());
      isLoading.value = false;
    }
  }

  late TabController tabController;
  var selectedIndex = 0.obs;

  void onItemTapped(int index) {
    selectedIndex.value = index;
    getSuperLikeByUser();
    getLikedUsersList();
  }

  @override
  void onInit() {
    super.onInit();
    getLikedUsersList();
    getSuperLikeByUser();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
