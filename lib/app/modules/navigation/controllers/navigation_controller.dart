import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/profile/views/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/views/screen/home_view.dart';
import '../../match_screen/view/screen/match_screen.dart';



class NavigationContoller extends GetxController {
  static NavigationContoller get instance => Get.find();

  final int? preferredIndex;
  NavigationContoller({this.preferredIndex});

  // Variables
  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;
  GlobalUserController userController = Get.put(GlobalUserController(),permanent: true);

  @override
  void onInit() async{
    await userController.loadCurrentUser();
    await userController.loadUserMatchPreferences();
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

  @override
  onReady() {

    super.onReady();
  }

  // Screens
  List<Widget> pages = [
    HomePage(),
    MatchScreen(),
    HomePage(),
    ProfileScreen(),

  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Update the current page when Tapped
  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  // On Page Changed
  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}
