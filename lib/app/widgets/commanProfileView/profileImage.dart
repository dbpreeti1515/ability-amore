import 'package:ability_amore/app/modules/userDetailScreen/controllers/user_detail_screen_controller.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class ProfileImage extends GetView<UserDetailScreenController> {
  ProfileImage(
      {super.key,
      required this.imagePath,
      required this.index,
      required this.isAllowComment});

  final String imagePath;
  final String index;
  final isAllowComment;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25.0),
            child: CachedNetworkImage(
              imageUrl: imagePath,
              height: height * 0.6,
              width: width,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: height * 0.6,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Colors.grey[300],
                  ),
                ),
              ),
              errorWidget: (context, url, error) => const Center(
                child: Icon(
                  Icons.error,
                  color: Colors.red,
                  size: 50,
                ),
              ),
            ),
          ),
        ),

        // Align the chat icon to the bottom-right
        isAllowComment
            ? Positioned(
                bottom: height * 0.0094,
                right: width * 0.0152,
                child: InkWell(
                  onTap: () {
                    _showCommentInputBottomSheet(context);
                  },
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColor.white,
                    child: CustomImageView(
                      imagePath: AppSvg.chat,
                    ),
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }

  // Show comment input bottom sheet
  void _showCommentInputBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColor.chatScreenBlue,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(0),
          topRight: Radius.circular(0),
        ),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom, // Adjust for the keyboard height
          ),
          child: _buildCommentInput(),
        );
      },
    );
  }

  // Comment input widget
  Widget _buildCommentInput() {

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.pink[50], // Light pink background for input area
            ),
            child: Form(
              key: formKey,
              child: MyTextFeild(
                controller: controller.commentController,
                hintText: 'Add a comment......',
                maxLines: 5,
                maxLength: 250,
              ),
            ),
          ),


          SizedBox(height: Get.height * 0.035),
          CustomButton(
            text: 'Send Comment',
            onPressed: () {
              if(formKey.currentState!.validate()) {
                controller.commentOnPost(index, imagePath);
              }
            },
          ),
          SizedBox(height: Get.height * 0.01),
        ],
      ),
    );
  }
}

// class ProfileImage extends StatelessWidget {
//   const ProfileImage({
//     super.key,
//     required this.imagePath,
//   });
//   final String imagePath;
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     return Stack(
//       children: [
//         Center(
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(25.0),
//             child: Image.network(
//               imagePath,
//               height: height * 0.6,
//               width: width,
//               fit: BoxFit.fill,
//             ),
//           ),
//         ),
//         Align(
//           alignment: Alignment.bottomRight,
//           heightFactor: height * 0.0094,
//           widthFactor: width * 0.0152,
//           child: InkWell(
//             onTap: () {
//               _showCommentInputBottomSheet(context);
//             },
//             child: CircleAvatar(
//               radius: 28,
//               backgroundColor: AppColor.white,
//               child: CustomImageView(
//                 imagePath: AppSvg.chat,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _showCommentInputBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       backgroundColor: AppColor.chatScreenBlue,
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(0),
//           topRight: Radius.circular(0),
//         ),
//       ),
//       // This makes the bottom sheet take full screen space and adjust with the keyboard
//       builder: (BuildContext context) {
//         return Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom, // Adjusts for the keyboard height
//           ),
//           child: _buildCommentInput(),
//         );
//       },
//     );
//   }
//   Widget _buildCommentInput() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.pink[50], // Light pink background for input area
//             ),
//             child: MyTextFeild(
//               hintText: 'Add a comment......',
//               maxLines: 5,
//               maxLength: 250,
//             ),
//
//           ),
//           SizedBox(height: Get.height*0.035),
//           CustomButton(
//             text: 'Send Comment',
//             onPressed: () {
//               // Post the comment
//             },
//           ),
//           SizedBox(height: Get.height*0.01),
//
//         ],
//       ),
//     );
//   }
// }
