import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/constants/application_colors.dart'; // Import if using GetX

class CommonTagWidget extends StatelessWidget {
  final bool? isSelected;
  final String? image;
  final String text;

  const CommonTagWidget({
    super.key,
    this.isSelected = false,
    this.image,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.appColorPink, width: 2.0),
        color: isSelected! ? AppColor.appColorPink : Colors.white,
        borderRadius: BorderRadius.circular(width * 0.1),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.022,
      ),
      margin: EdgeInsets.only(
        right: width * 0.03,
        bottom: width * 0.02,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          image != null
              ? Image.network(
                  image!,
                  height: width * 0.05,
                  width: width * 0.05,
                  errorBuilder: (BuildContext context, Object error,
                          StackTrace? stackTrace) =>
                      Icon(
                    Icons.error, // This can be replaced with a more suitable icon
                    size: width * 0.05,
                    color: AppColor.appColorPink,
                  ),
                  // placeholderBuilder: (BuildContext context) => Icon(
                  //   Icons
                  //       .error, // This can be replaced with a more suitable icon
                  //   size: width * 0.05,
                  //   color: AppColor.appColorPink,
                  // ),
                )
              : Icon(
                  Icons.error, // This can be replaced with a more suitable icon
                  size: width * 0.05,
                  color: AppColor.appColorPink,
                ),
          SizedBox(width: width * 0.02),
          MySubHeadingText(
            text: text,
            fontSize: width * 0.035,
            fontWeight: FontWeight.w700,
            color: isSelected! ? Colors.white : AppColor.appColorPink,
          ),
        ],
      ),
    );
  }
}
