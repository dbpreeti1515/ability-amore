import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key, required this.imagePath, required this.info,
  });
  final String imagePath, info;
  @override
  Widget build(BuildContext context) {

    var width = Get.width;


    return Row(
      children: [
        CustomImageView(
          imagePath:imagePath,
        ),
        SizedBox(width: Get.width * .025),
        SizedBox(
          width: width * 0.8,
          child: MySubHeadingText(
            text: info,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}