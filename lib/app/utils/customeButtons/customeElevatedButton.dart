import 'dart:ui';

import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  double? horizontalPadding;
  double? verticalPadding;
  Color? colour;
  Color? textColour;

  bool transparent;

  CustomButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.horizontalPadding,   this.verticalPadding,
        this.colour,
        this.textColour,
      this.transparent = false});
  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: transparent?Colors.transparent:colour ??  AppColor.appColorPink,
          elevation: 0, // Remove elevation to avoid shadow
          shadowColor: Colors.transparent, // Remove shadow color// Background color
          // foregroundColor: Colors.white, // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.1),
            side: BorderSide(color: colour??AppColor.appColorPink, width: 2.0),
          ),
          padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding ?? width * 0.2,
              vertical:verticalPadding?? heights * 0.0365), // Padding inside the button
        ),
        child: Text(
          text,
          style: theme.textTheme.titleMedium!.copyWith(
              color: transparent?AppColor.appColorPink:textColour??Colors.white,
            fontWeight: FontWeight.w600,
              ),
        )
        // MySubHeadingText(
        //   text: text,
        //   fontSize: width * 0.035,
        //   color: transparent?AppColor.appColorPink:textColour??Colors.white,
        //   fontWeight: FontWeight.w600,
        // )
    );
  }
}
