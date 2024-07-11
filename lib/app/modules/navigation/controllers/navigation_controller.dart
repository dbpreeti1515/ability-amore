import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/views/home_view.dart';
import '../../match_screen/view/match_screen.dart';



class NavigationContoller extends GetxController {
  static NavigationContoller get instance => Get.find();

  final int? preferredIndex;
  NavigationContoller({this.preferredIndex});

  // Variables
  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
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
    HomePage(),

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
