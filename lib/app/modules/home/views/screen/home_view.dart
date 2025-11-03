import 'dart:ui';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .sizeOf(context)
        .height;
    var width = MediaQuery
        .sizeOf(context)
        .width;
    Get.put(HomeController());
    return Obx(() {
      return controller.isLoading.value
          ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(child: CircularProgressIndicator()),
                SizedBox(height: height *0.01,),
                const Text("Finding Profiles For You...")
              ],
            ),
          )
          : Stack(
        children: [
          GetBuilder<HomeController>(
            builder: (controller) {
              return Obx(() {
                return PageView.builder(
                  controller: controller.pageController,
                  scrollDirection: Axis.vertical,
                  itemCount: controller.pageSections.length,
                  itemBuilder: (context, index) {
                    return controller.pageSections[index];
                  },
                  onPageChanged: (index) {
                    if (!controller.isLoading.value) {
                      if (controller.isStackFinish.value) {
                        controller.pageController.jumpToPage(
                          controller.pageController.page!.round(),
                        );
                      }
                    }
                  },
                  physics: controller.isReachedMaxLimitOfLike.value
                      ? const NeverScrollableScrollPhysics()
                      : const BouncingScrollPhysics(),
                );
              });
            },
          ),
          Obx(() =>
          controller.isRefresh.value
              ? Container(
            width: width,
            height: height,
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: CircularProgressIndicator(
                color: AppColor.appColorDartPink,
                strokeWidth: width * 0.0025,
              ),
            ),
          )
              : const SizedBox()),

        ],
      );
    });
  }
}
