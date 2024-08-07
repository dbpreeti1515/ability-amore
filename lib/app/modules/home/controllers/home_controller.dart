import 'package:ability_amore/app/modules/home/views/widgets/home_content.dart';
import 'package:ability_amore/app/modules/home/views/widgets/profile_content.dart';
import 'package:ability_amore/app/utils/constants/app_image.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../utils/constants/list.dart';
import '../views/screen/home_view.dart';


class HomeController extends GetxController {
  static HomeController instance = Get.find();

  //TODO: Implement HomeController
  var selectedIndex = 0.obs;
  RxInt currentIndex = 0.obs;
  PageController pageController = PageController();
  RxDouble currentPage = 0.0.obs;
  final PageController imageController = PageController();
  final List<String> images = [
    AppImage.userImage1,
    AppImage.userImage2,

  ];

  var imagePage = 0.obs;

  void setCurrentPage(int index) {
    imagePage.value = index;
  }




  void goToFirstPage() {
    pageController.jumpToPage(0);
  }
  final List pageSections = [
    HomeContent(),
    ProfileContent()

  ];



  void nextCard() {
    currentIndex.value = ((currentIndex.value + 1) % CommonList.cardList.length) as int;
  }
  final count = 0.obs;
  @override
  void onInit() {
    // pageController.addListener(() {
    //   currentPage.value = pageController.page!;
    //   if (currentPage.value == 1) {
    //     Future.delayed(Duration(milliseconds: 300), () {
    //       Get.toNamed(Routes.PROFILE_SCREEN);
    //     });
    //   }
    // });
    super.onInit();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
  void increment() => count.value++;

}
