// import 'package:ability_amore/app/modules/userDetailScreen/controllers/user_detail_screen_controller.dart';
// import 'package:ability_amore/app/modules/userDetailScreen/widget/profileImage.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// class OtherImage extends StatelessWidget {
//   const OtherImage({
//     super.key,
//     required this.height,
//     required this.controller,
//     required this.width,
//   });
//   final double height;
//   final UserDetailScreenController controller;
//   final double width;
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         SizedBox(
//           height: height * 0.6,
//           child: Column(
//             children: [
//               Expanded(
//                 child: PageView.builder(
//                   controller: controller.imageController,
//                   itemCount: controller.currentUserData.value!.profilePhotoUrls.length,
//                   onPageChanged: (index) {
//                     controller.setCurrentPage(index);
//                   },
//                   itemBuilder: (context, index) {
//                     return ProfileImage(imagePath: controller.currentUserData.value!.profilePhotoUrls[index], index: index.toString());
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         Align(alignment: Alignment.bottomCenter,
//             heightFactor: height * 0.01355,
//             widthFactor: width * 0.0152,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Obx(() {
//                 return Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(controller.currentUserData.value!.profilePhotoUrls.length,
//                           (index) {
//                         return AnimatedContainer(
//                           duration: const Duration(milliseconds: 300),
//                           margin: const EdgeInsets.symmetric(horizontal: 4.0),
//                           width: controller.imagePage.value == index
//                               ? 12.0
//                               : 8.0,
//                           height: controller.imagePage.value == index
//                               ? 12.0
//                               : 8.0,
//                           decoration: BoxDecoration(
//                             color: controller.imagePage.value == index
//                                 ? Colors.white
//                                 : Colors.grey,
//                             shape: BoxShape.circle,
//                           ),
//                         );
//                       }),
//                 );
//               }),
//             ))
//       ],
//     );
//   }
// }