import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/size/size_utils.dart';
class customTab extends StatelessWidget {
  const customTab({super.key, required this.text, required this.isSelected});
  final String text;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return  Container(
      width: mediaQueryData.size.width * 0.28,

      padding: EdgeInsets.symmetric(
          horizontal: Get.width * 0.015, vertical: Get.height * 0.008),
      decoration: BoxDecoration(
        color: isSelected ? AppColor.appColorPink : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.pink, width: 2),
      ),
      child: MySubHeadingText(
        text: text,
        color: isSelected ? Colors.white : AppColor.appColorDartPink,
        fontWeight: FontWeight.w600,
        fontSize: width * 0.033,
      ),
    );
  }
}