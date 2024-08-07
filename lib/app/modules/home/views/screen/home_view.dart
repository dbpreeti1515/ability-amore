import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../theme/theme.dart';
import '../../../../utils/constants/app_image.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../controllers/home_controller.dart';
import '../widgets/circle_icon.dart';

class HomePage extends StatelessWidget {



  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return GetBuilder<HomeController>(
      builder: (controller) {
        return PageView.builder(
          controller: controller.pageController,
          scrollDirection: Axis.vertical,
          itemCount: controller.pageSections.length,
          itemBuilder: (context, index) {

            return controller.pageSections[index];
          },
        );
      },
    );
  }}







