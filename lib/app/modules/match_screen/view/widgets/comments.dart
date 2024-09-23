import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../theme/theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class CommentsPage extends GetView<MatchController> {
  const CommentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    controller.getImagesWithComments();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.imagesWithComments.isEmpty) {
        return const Center(child: Text('No comments available.'));
      }
      return ListView.builder(
        itemCount: controller.imagesWithComments.length,
        itemBuilder: (context, index) {
          final imageCommentModel = controller.imagesWithComments[index];
          var isSeen = imageCommentModel.isSeen;
          final DateTime latestCommentTime = imageCommentModel.comments[imageCommentModel.comments.length - 1].timestamp;
          final String formattedTime = DateFormat('hh:mm a').format(latestCommentTime);
          return ListTile(
            onTap: () {
              controller.updateIsSeenForImage(imageCommentModel.imageId);
              final imageComment = controller.imagesWithComments.firstWhere((element) => element.imageId == imageCommentModel.imageId);
              Get.toNamed(
                Routes.COMMENT_DETAIL_SCREEN,
                arguments: imageComment, // Pass the ImageCommentModel as an argument
              );
            },
            contentPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
            leading: CachedNetworkImage(
              imageUrl: imageCommentModel.imageUrl, // Image URL from model
              imageBuilder: (context, imageProvider) => CircleAvatar(
                radius: width * 0.05,
                backgroundImage: imageProvider,
              ),
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: CircleAvatar(
                  radius: width * 0.05,
                  backgroundColor: Colors.grey[300],
                ),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            title: MySubHeadingText(
              text: 'You have a new comment on your photo!',
              color: Colors.black,
              textAlign: TextAlign.start,
              fontSize: width * 0.032,
              fontWeight: isSeen?FontWeight.w500:FontWeight.w600,

            ),
            subtitle: MySubHeadingText(
              text: 'Check it out to see what they said.',
              maxLines: 1,
              color: Colors.black,
              textAlign: TextAlign.start,
              fontSize: width * 0.032,
              fontWeight: isSeen?FontWeight.w500:FontWeight.w600,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(formattedTime, // Display formatted time
                    style: theme.textTheme.labelMedium!.copyWith(
                      color: Colors.black54,
                      fontSize: width * 0.028,
                    )),
                if (!isSeen)
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/Chat.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: width * 0.009, horizontal: width * 0.006),
                      child: Text(
                        'new',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall!.copyWith(
                          color: Colors.white,
                          fontSize: width * 0.025,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );
    });
  }
}

// import 'package:ability_amore/app/modules/match_screen/controller/match_controller.dart';
// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../../theme/theme.dart';
//
// class CommentsPage extends GetView<MatchController> {
//   const CommentsPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return ListView.builder(
//       itemCount: 3, // Number of items
//       itemBuilder: (context, index) {
//         return ListTile(
//           onTap: () {
//             Get.toNamed(Routes.COMMENT_DETAIL_SCREEN);
//           },
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: width * 0.02,
//           ),
//           leading: Container(
//             height: width * 0.09,
//             width: width * 0.07,
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(width*0.05),
//                 image: const DecorationImage(
//                     image: NetworkImage('assets/images/commentUser.png'),
//                     fit: BoxFit.cover // Replace with your image path
//                     )),
//           ),
//           title: Text(
//             'You have a new comment on your photo!',
//             style: theme.textTheme.bodyMedium,
//           ),
//           subtitle: Text(
//             'Check it out to see what they said.',
//             style: theme.textTheme.bodyMedium,
//             overflow: TextOverflow.ellipsis,
//             maxLines: 1,
//           ),
//           trailing: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('09:41',
//                   style: theme.textTheme.labelMedium!
//                       .copyWith(color: Colors.black54)),
//               Container(
//                 padding: EdgeInsets.only(
//                     top: height * 0.002,
//                     right: width * 0.001,
//                     left: width * 0.001),
//                 height: height * 0.025,
//                 decoration: const BoxDecoration(
//                     image: DecorationImage(
//                         image: AssetImage('assets/images/Chat.png'),
//                         fit: BoxFit.cover)),
//                 child: Text(
//                   'new',
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.labelSmall!.copyWith(
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
