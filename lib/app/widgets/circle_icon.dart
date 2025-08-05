import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/constants/application_colors.dart';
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
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: CircleAvatar(
          radius: width * 0.07,
          backgroundColor: AppColor.white,
          child: IconButton(
            icon: SvgPicture.asset(imagePath,color: color,width: width*0.06,height: width*0.06,),
            onPressed: onPressed,
          )),
    );
  }
}