// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../utils/constants/app_svg.dart';
// import '../../../../utils/constants/application_colors.dart';
// import '../../../../utils/customImage/custom_image_view.dart';
// import '../../controllers/home_controller.dart';
// class OtherImage extends StatelessWidget {
//   const OtherImage({
//     super.key,
//     required this.height,
//     required this.controller,
//     required this.width,
//   });
//
//   final double height;
//   final HomeController controller;
//   final double width;
//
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
//                   itemCount: controller.images.length,
//                   onPageChanged: (index) {
//                     controller.setCurrentPage(index);
//                   },
//                   itemBuilder: (context, index) {
//                     return Container(
//                       margin: EdgeInsets.symmetric(
//                           horizontal: width * 0.04),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(25),
//                         image: DecorationImage(
//                           image: AssetImage(controller.images[index]),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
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
//         Align(
//             alignment: Alignment.bottomCenter,
//             heightFactor: height * 0.01355,
//             widthFactor: width * 0.0152,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Obx(() {
//                 return Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(controller.images.length,
//                           (index) {
//                         return AnimatedContainer(
//                           duration: Duration(milliseconds: 300),
//                           margin: EdgeInsets.symmetric(horizontal: 4.0),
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