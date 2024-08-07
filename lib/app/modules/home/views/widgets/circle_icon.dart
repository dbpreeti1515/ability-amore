import 'package:flutter/material.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';

import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../theme/theme.dart';
import '../../../../utils/constants/app_image.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/application_colors.dart';
class CircleIcon extends StatelessWidget {
  CircleIcon({
    super.key,
    required this.imagePath,
    required this.onPressed,this.color,
  });

  final String imagePath;
  final VoidCallback? onPressed;
  Color? color;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return CircleAvatar(
        radius: width * 0.06,
        backgroundColor: AppColor.white,
        child: IconButton(
          icon: CustomImageView(imagePath: imagePath,
            color: color,
          ),
          onPressed: onPressed,
        ));
  }
}