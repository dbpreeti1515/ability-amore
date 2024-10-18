import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../widgets/user_card_widget.dart';

class LikesPage extends GetView<MatchController> {
  const LikesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Obx(() {
      if (controller.isLoading.value) {


        return Center(child: CircularProgressIndicator());
        // return SizedBox(
        //   height: height * 0.58,
        //   child: GridView.builder(
        //     padding: const EdgeInsets.all(8.0),
        //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //       crossAxisCount: 2,
        //       crossAxisSpacing: 10,
        //       mainAxisSpacing: 10,
        //       childAspectRatio: 0.71,
        //     ),
        //     itemCount: 1, // Simulating 4 shimmer cards while loading
        //     itemBuilder: (context, index) {
        //       return Card(
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.circular(width * 0.05),
        //         ),
        //         child: Shimmer.fromColors(
        //           baseColor: Colors.grey[300]!,
        //           highlightColor: Colors.grey[100]!,
        //           child: Container(
        //             height: height * 0.35,
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(width * 0.05),
        //               color: Colors.grey[300],
        //             ),
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // );
      } else if (controller.likedByUsers.value.isEmpty) {
        // Show 'No User Found' message if no users are found
        return SizedBox(
          height: height * 0.58,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/svg/icons/empty-box.svg',
                  width: width * 0.3,
                ),
                MySubHeadingText(
                  text: 'No User Found',
                  fontSize: width * 0.036,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        );
      } else {
        // Display the users in a grid view
        return GridView.builder(
          padding: const EdgeInsets.all(8.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.71,
          ),
          itemCount: controller.likedByUsers.value.length,
          itemBuilder: (context, index) {
            final user = controller.likedByUsers.value[index];
            return InkWell(
              onTap: () {
                Get.toNamed(Routes.USER_DETAIL_SCREEN,
                    arguments: {'userData': user, 'from': 'Like'});
              },
              child: UserCard(user: user),
            );
          },
        );
      }
    });
  }
}

// import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import '../../../../widgets/user_card_widget.dart';
//
// class LikesPage extends GetView<MatchController> {
//   const LikesPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//
//     if (controller.likedByUsers.value.isEmpty) {
//       return SizedBox(
//         height: height * 0.58,
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SvgPicture.asset(
//                 'assets/svg/icons/empty-box.svg',
//                 width: width * 0.3,
//               ),
//               MySubHeadingText(
//                 text: 'No User Found',
//                 fontSize: width * 0.036,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ],
//           ),
//         ),
//       );
//     } else {
//       return GridView.builder(
//           padding: const EdgeInsets.all(8.0),
//     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//     crossAxisCount: 2,
//     crossAxisSpacing: 10,
//     mainAxisSpacing: 10,
//     childAspectRatio: 0.71,
//     ),
//     itemCount: controller.likedByUsers.length,
//     itemBuilder: (context, index) {
//     final user = controller.likedByUsers.value[index];
//     return InkWell(
//     onTap: () {
//     Get.toNamed(Routes.USER_DETAIL_SCREEN,
//     arguments: {'userData': user, 'from': 'Like'});
//     },
//     child: UserCard(    user: user));
//         },
//       );
//     }
//   }
// }
