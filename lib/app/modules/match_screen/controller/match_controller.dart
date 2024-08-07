import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MatchController extends GetxController with SingleGetTickerProviderMixin{
  static MatchController get instance => Get.find();
  late TabController tabController;
  var selectedIndex = 0.obs;

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }
  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}