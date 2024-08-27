import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../theme/theme.dart';

class VolumeText extends StatelessWidget {
  const VolumeText({
    super.key, required this.text,
  });
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: theme.textTheme.headlineSmall!
              .copyWith(color: AppColor.black,
              fontSize: Get.width*.061,
              fontWeight: FontWeight.w600),
        ),
        CustomImageView(imagePath: AppSvg.volume,)
      ],
    );
  }
}