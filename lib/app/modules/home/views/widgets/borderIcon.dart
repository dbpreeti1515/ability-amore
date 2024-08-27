// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../../theme/theme.dart';
// import '../../../../utils/constants/application_colors.dart';
// class BorderIcon extends StatelessWidget {
//   BorderIcon({
//     required this.text,
//     this.imagePath,
//     super.key,
//   });
//
//   final String text;
//   String? imagePath;
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: AppColor.appColorPink, width: 2.0),
//         color: AppColor.white,
//         borderRadius: BorderRadius.circular(width * 0.1),
//       ),
//       padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04, vertical: width * 0.01),
//       margin: EdgeInsets.only(
//         right: width * 0.03,
//         bottom: width * 0.02,
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           if (imagePath != null)
//             SvgPicture.asset(imagePath!),
//
//             // CustomImageView(
//             //   imagePath: imagePath!,
//             //   height: width * 0.05,
//             //   width: width * 0.05,
//             // ),
//           if (imagePath != null) SizedBox(width: width * 0.02),
//           Text(
//             text,
//             style: theme.textTheme.bodyLarge!.copyWith(
//               color: AppColor.appColorPink,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }