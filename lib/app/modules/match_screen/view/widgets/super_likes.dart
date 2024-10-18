import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/user_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';


class SuperLikes extends GetView<MatchController> {
  const SuperLikes({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Obx(() {
      if (controller.isLoading.value) {
        // Show shimmer effect while data is loading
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
        //           borderRadius: BorderRadius.circular(25),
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
      } else if (controller.superLikeByUsers.isEmpty) {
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
        // Display the super liked users in a grid view
        return GridView.builder(
          padding: const EdgeInsets.all(8.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.71,
          ),
          itemCount: controller.superLikeByUsers.length,
          itemBuilder: (context, index) {
            final user = controller.superLikeByUsers[index];
            return InkWell(
              onTap: () {
                Get.toNamed(Routes.USER_DETAIL_SCREEN, arguments: {'userData': user, 'from': 'SuperLike'});
              },
              child: UserCard(user: user),
              // child: Card(
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(25),
              //   ),
              //   child: Stack(
              //     children: [
              //       // User image with shimmer effect
              //       Container(
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(width * 0.05),
              //           image: DecorationImage(
              //             image: NetworkImage(user.profilePhotoUrls[0]),
              //             fit: BoxFit.cover,
              //           ),
              //         ),
              //         child: ClipRRect(
              //           borderRadius: BorderRadius.circular(width * 0.05),
              //           child: CachedNetworkImage(
              //             imageUrl: user.profilePhotoUrls[0],
              //             fit: BoxFit.cover,
              //             placeholder: (context, url) => Shimmer.fromColors(
              //               baseColor: Colors.grey[300]!,
              //               highlightColor: Colors.grey[100]!,
              //               child: Container(
              //                 color: Colors.grey[300],
              //               ),
              //             ),
              //             errorWidget: (context, url, error) => Icon(Icons.error, size: width * 0.5),
              //           ),
              //         ),
              //       ),
              //       // User details
              //       Padding(
              //         padding: EdgeInsets.symmetric(
              //             horizontal: width * 0.02, vertical: height * 0.02),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           mainAxisAlignment: MainAxisAlignment.end,
              //           children: [
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text(
              //                     user.name!,
              //                     style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              //                       color: Colors.white,
              //                       fontWeight: FontWeight.w600,
              //                     ),
              //                   ),
              //                   SizedBox(height: height * 0.002),
              //                   Text(
              //                     user.location,
              //                     style: Theme.of(context).textTheme.labelMedium!
              //                         .copyWith(color: Colors.white),
              //                   ),
              //                   SizedBox(height: height * 0.002),
              //                   Text(
              //                     '15 Km',
              //                     style: Theme.of(context).textTheme.labelMedium!
              //                         .copyWith(color: Colors.white),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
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
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import '../../../../widgets/user_card_widget.dart';
// class SuperLikes extends GetView<MatchController> {
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery
//         .sizeOf(context)
//         .height;
//     final width = MediaQuery
//         .sizeOf(context)
//         .width;
//     if (controller.likedByUsers.isEmpty) {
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
//         padding: const EdgeInsets.all(8.0),
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//           childAspectRatio: 0.71,
//         ),
//         itemCount: controller.superLikeByUsers.length,
//         itemBuilder: (context, index) {
//           final user = controller.superLikeByUsers[index];
//           return InkWell(
//               onTap: () {
//                 Get.toNamed(Routes.USER_DETAIL_SCREEN,
//                     arguments: {'userData': user, 'from': 'SuperLike'});
//               },
//               child: UserCard(user: user)
//           );
//         },
//       );
//     }
//   }
// }