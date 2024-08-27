// import 'package:flutter/material.dart';
//
// import '../../../../utils/constants/app_image.dart';
// import '../../../../utils/constants/app_svg.dart';
// import '../../../../utils/constants/application_colors.dart';
// import '../../../../utils/customImage/custom_image_view.dart';
// class profileImage extends StatelessWidget {
//   const profileImage({
//     super.key,
//     required this.height,
//     required this.width,
//   });
//
//   final double height;
//   final double width;
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Center(
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(25.0),
//             child: Image.asset(
//               AppImage.userImage,
//               height: height * 0.55,
//               width: width,
//               fit: BoxFit.fill,
//             ),
//           ),
//         ),
//         Align(
//           alignment: Alignment.bottomRight,
//           heightFactor: height * 0.0094,
//           widthFactor: width * 0.0152,
//           child: CircleAvatar(
//             radius: 28,
//             backgroundColor: AppColor.white,
//             child: CustomImageView(
//               imagePath: AppSvg.chat,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
