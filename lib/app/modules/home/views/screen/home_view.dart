import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    Get.put(HomeController());
    return Stack(
      children: [
        GetBuilder<HomeController>(
          builder: (controller) {
            return PageView.builder(
              controller: controller.pageController,
              scrollDirection: Axis.vertical,
              itemCount: controller.pageSections.length,
              itemBuilder: (context, index) {
                return controller.pageSections[index];
              },
              onPageChanged: (index) {
                // Check condition on page change
                if (controller.isStackFinish.value) {
                  // Prevent page change if the condition is not met
                  controller.pageController.jumpToPage(
                    controller.pageController.page!.round(),
                  );
                }
              },
            );
          },
        ),
        Obx(() => controller.isRefresh.value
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
  }
}
