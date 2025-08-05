import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/volume_text.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../controllers/comment_detail_screen_controller.dart';
class CommentDetailScreenView extends GetView<CommentDetailScreenController> {
  const CommentDetailScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    var width = mediaQuery.size.width;
    var height = mediaQuery.size.height;

    return WillPopScope(
      onWillPop: () async {
        Get.find<MatchController>().getImagesWithComments();
        Get.back();

        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new,size: width*0.05,),
            onPressed: () {
              Get.back();
            },
          ),
          title: MySubHeadingText(
            text: 'Comments',
            fontSize: width * 0.055,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                SizedBox(height: height * 0.02),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.05),
                    child: CachedNetworkImage(
                      imageUrl: controller.imageComment.imageUrl,
                      width: width * 0.9,
                      height: height * 0.58,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.9,
                          height: height * 0.3,
                          color: Colors.grey,
                        ),
                      ),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                MySubHeadingText(
                  text: 'Comments',
                  fontSize: width * 0.06,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.02),
                Obx(() => Column(
                    children: controller.imageComment.comments.map((comment) {
                      return Column(
                        children: [
                          commentWidget(
                            context,
                            comment.commenterId,
                            comment.commentText,
                            '${comment.timestamp.hour}:${comment.timestamp.minute}',
                          ),
                          SizedBox(height: height * 0.005),
                          const Divider(),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget commentWidget(BuildContext context, String userId, String comment, String time) {
    final mediaQuery = MediaQuery.of(context);
    var width = mediaQuery.size.width;
    var height = mediaQuery.size.height;

    controller.fetchUserInfo(userId);


    final user = controller.usersMap[userId];
    // Use profilePhotoUrls[0] as the main profile picture, if available
    String profileImageUrl = user?.profilePhotoUrls.isNotEmpty == true
        ? user!.profilePhotoUrls[0]
        : 'https://via.placeholder.com/150'; // Fallback to placeholder image
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Display the profile image, with a shimmer placeholder and error handling
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: profileImageUrl,
                    width: width * 0.07,
                    height: width * 0.07,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: width * 0.07,
                        height: width * 0.07,
                        color: Colors.grey,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
                SizedBox(width: width * 0.02),
                Expanded(
                  child: Obx(
                        () {
                      final user = controller.usersMap[userId];
                      return MySubHeadingText(
                        text: user?.name ?? 'Loading...',
                        color: Colors.black,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.035,
                        maxLines: 1,
                      );
                    },
                  ),
                ),
                VolumeText(
                  text: time,
                  holeText: 'Name ${user?.name} Comment $comment Time $time',
                  textSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          MySubHeadingText(
            text: comment,
            color: Colors.black,
            fontSize: width * 0.033,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.start,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import 'package:get/get.dart';
//
// import '../controllers/comment_detail_screen_controller.dart';
//
// class CommentDetailScreenView extends GetView<CommentDetailScreenController> {
//   const CommentDetailScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final mediaQuery = MediaQuery.of(context);
//     var width = mediaQuery.size.width;
//     var height = mediaQuery.size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new),
//           onPressed: () {Get.back();},
//         ),
//         title:MyHeadingText(text: 'Comments',fontSize: width*0.05,color: Colors.black,),
//         centerTitle: true,
//
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(width * 0.05),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(width * 0.05),
//                   child: Image.asset('assets/dummyImages/Frame 48095569.png',
//                       fit: BoxFit.fill),
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//               Text(
//                 'Comments',
//                 style: TextStyle(
//                   fontSize: width * 0.06,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//               commentWidget(
//                 context,
//                 'Margaret, 26',
//                 'I really admire how passionate you are about your hobbies. It\'s inspiring to see you so dedicated.',
//                 '09:41',
//                 'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
//               ),
//               Divider(),
//               commentWidget(
//                 context,
//                 'Aurora',
//                 'You\'re always so thoughtful and considerate. It\'s one of the things I appreciate most about you.',
//                 '08:54',
//                 'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
//               ),
//               Divider(),
//               commentWidget(
//                 context,
//                 'Victoria',
//                 'You\'re always so thoughtful and considerate. It\'s one of the things I appreciate most about you.',
//                 '01:27',
//                 'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget commentWidget(BuildContext context, String username, String comment,
//       String time, String iconPath) {
//     final mediaQuery = MediaQuery.of(context);
//     var width = mediaQuery.size.width;
//     var height = mediaQuery.size.height;
//
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: height * 0.01),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipOval(
//             child: Image.asset(
//               iconPath,
//               width: width * 0.12,
//               height: width * 0.12,
//               fit: BoxFit.cover,
//             ),
//           ),
//           SizedBox(width: width * 0.04),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         username,
//                         style: TextStyle(
//                           fontSize: width * 0.04,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     Text(
//                       time,
//                       style: TextStyle(
//                         fontSize: width * 0.033,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     IconButton(
//                       icon: Icon(Icons.volume_down,size: width*0.05,),
//                       onPressed: () {},
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: height * 0.00),
//                 Text(
//                   comment,
//                   style: TextStyle(
//                     fontSize: width * 0.036,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
