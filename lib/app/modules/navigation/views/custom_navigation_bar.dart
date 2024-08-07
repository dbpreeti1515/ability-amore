import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../theme/theme.dart';
import '../../../utils/constants/app_svg.dart';
import '../../../utils/constants/app_text.dart';
import '../../../utils/constants/application_colors.dart';
import '../controllers/nav_controller.dart';
class CustomBottomNavigationBar extends StatelessWidget {
   CustomBottomNavigationBar({super.key});
  final controller = Get.put(NavController());
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -1),
            blurRadius: 10,
            color: Colors.black12,
          ),
        ],
      ),
      child: Obx(() {
        var controller = Get.find<NavController>();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(AppSvg.home,AppSvg.homeOutline, AppText.home, 0, controller),
            _buildNavItem(AppSvg.heartWhite,AppSvg.heartOutline, AppText.matches, 1, controller),
            _buildNavItem(AppSvg.message,AppSvg.messageOutline, AppText.chats, 2, controller),
            _buildNavItem(AppSvg.profile,AppSvg.userOutline, AppText.profile, 3, controller),
          ],
        );
      }),
    );
  }

  Widget _buildNavItem(String selectIcon,String icon, String label, int index, NavController controller) {
    bool isSelected = index == controller.selectedIndex.value;

    return GestureDetector(
      onTap: () => controller.changeTabIndex(index),
      child: Container(
        height: Get.height * 0.052,
        margin:  EdgeInsets.symmetric(vertical:  Get.height * 0.012,),

        padding:  EdgeInsets.symmetric(vertical: Get.height * 0.01,
          horizontal: Get.width * 0.03),
        decoration: BoxDecoration(

          color: isSelected ? AppColor.appColorDartPink : Colors.white,
          borderRadius: BorderRadius.circular(20),

        ),
        child: isSelected? Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              selectIcon,
              color: AppColor.white,
              height: Get.height * 0.03,
              width: Get.width * 0.03,
            ),
            SizedBox(width: Get.width * 0.01),

            Text(
              label,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: AppColor.white,
              )
            ),
          ],
        ):  SvgPicture.asset(
          icon,
          color: AppColor.appColorDartPink,

        ),
      ),
    );
  }
}
