import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/Hobbies_hag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class PersonalityTagsWidgetView extends GetView<EditProfileController> {
  const PersonalityTagsWidgetView({super.key});
  @override
  Widget build(BuildContext context) {
    return HobbiesTagsWidget(
      hobbies: controller.hobbiesList,
      selectedHobbies: controller.selectedHobbies,
      onNextPressed: () {
        if (controller.selectedHobbies.length >= 5) {

          controller.currentUserData.value!.hobbies.assignAll(controller.selectedHobbies);
          controller.currentUserData.refresh();
          Get.back();

        } else {
          MySnackBar.showToast(message: 'Please select at least 5 hobbies to proceed.');
        }
      },
    );
    // return Scaffold(
    //     backgroundColor: Colors.white,
    //     appBar: AppBar(
    //       backgroundColor: Colors.white,
    //       foregroundColor: Colors.black,
    //       shadowColor: Colors.white,
    //       surfaceTintColor: Colors.white,
    //       elevation: 0,
    //       leading: IconButton(
    //           onPressed: () {
    //             Get.back();
    //           },
    //           icon: Icon(
    //             Icons.arrow_back_ios_new_outlined,
    //             size: width * 0.05,
    //           )),
    //     ),
    //     body: SingleChildScrollView(
    //       child: Center(
    //         child: SizedBox(
    //           width: width * 0.9,
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.center,
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               const MyHeadingText(
    //                 text: 'Hobbies & Interests',
    //               ),
    //               SizedBox(height: height * 0.015),
    //               const MySubHeadingText(
    //                 text:
    //                     "Let's connect over shared interests – tell us what you're passionate about.",
    //                 color: Colors.black,
    //                 fontWeight: FontWeight.w500,
    //               ),
    //               SizedBox(height: height * 0.03),
    //               Wrap(
    //                 crossAxisAlignment: WrapCrossAlignment.center,
    //                 alignment: WrapAlignment.center,
    //                 children: [
    //                   ...List.generate(
    //                     controller.hobbiesList.length,
    //                     (index) => GestureDetector(
    //                       onTap: () => controller.changeSelectedItems(
    //                         controller.selectedOptions,
    //                         controller.listOfTage[index],
    //                       ),
    //                       child: Obx(() => CommonTagWidget(
    //                             image: controller.listOfTage[index].image,
    //                             text: controller.listOfTage[index].text,
    //                             isSelected: controller.selectedOptions
    //                                 .contains(controller.listOfTage[index]),
    //                           )),
    //                       // child: Obx(() => Container(
    //                       //     decoration: BoxDecoration(
    //                       //       border: Border.all(
    //                       //           color: AppColor.appColorPink, width: 2.0),
    //                       //       color: controller.selectedOptions.contains(controller.listOfTage[index])
    //                       //           ? AppColor.appColorPink
    //                       //           : Colors.white,
    //                       //       borderRadius:
    //                       //           BorderRadius.circular(width * 0.1),
    //                       //     ),
    //                       //     padding: EdgeInsets.symmetric(
    //                       //         horizontal: width * 0.04,
    //                       //         vertical: width * 0.022),
    //                       //     margin: EdgeInsets.only(
    //                       //       right: width * 0.03,
    //                       //       bottom: width * 0.02,
    //                       //     ),
    //                       //     child: Row(
    //                       //       mainAxisSize: MainAxisSize.min,
    //                       //       children: [
    //                       //         SvgPicture.asset(
    //                       //           controller.listOfTage[index].image,
    //                       //           height: width * 0.05,
    //                       //           width: width * 0.05,
    //                       //         ),
    //                       //         SizedBox(width: width * 0.02),
    //                       //         MySubHeadingText(
    //                       //           text: controller.listOfTage[index].text,
    //                       //           fontSize: width * 0.035,
    //                       //           fontWeight: FontWeight.w700,
    //                       //           color: controller.selectedOptions.contains(
    //                       //                   controller.listOfTage[index])
    //                       //               ? Colors.white
    //                       //               : AppColor.appColorPink,
    //                       //           // fontSize: AppSizer.fontSize12,
    //                       //         ),
    //                       //       ],
    //                       //     ),
    //                       //   ),),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //               SizedBox(height: height * 0.01),
    //               CustomButton(
    //                 text: 'Next',
    //                 onPressed: () {
    //                   Get.back();
    //                 },
    //                 horizontalPadding: width * 0.2,
    //               )
    //             ],
    //           ),
    //         ),
    //       ),
    //     ));
  }
}
