// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../../../../theme/theme.dart';
// import '../../../../utils/customImage/custom_image_view.dart';
// class InfoRow extends StatelessWidget {
//   const InfoRow({
//     super.key, required this.imagePath, required this.info,
//   });
//
//   final String imagePath, info;
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         CustomImageView(
//           imagePath:imagePath,
//         ),
//         SizedBox(width: Get.width * .025),
//         Text(
//           info,
//           style: theme.textTheme.titleLarge!.copyWith(
//             color: Colors.black54,
//           ),
//         ),
//       ],
//     );
//   }
// }