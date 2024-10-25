import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/heightScreen.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/Hobbies_hag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalityTagsScreenView extends GetView<SignUpScreenController> {
  @override
  SignUpScreenController controller = Get.put(SignUpScreenController());

  PersonalityTagsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return HobbiesTagsWidget(
      hobbies: controller.hobbiesList,
      selectedHobbies: controller.selectedHobbies,
      onNextPressed: () {
        if (controller.selectedHobbies.length >= 5) {
          Get.to(HeightScreen());
        } else {
          MySnackBar.showToast(message: 'Please select at least 5 hobbies to proceed.');
        }
        // Get.to(HeightScreen());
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
    //                 text: "Let's connect over shared interests – tell us what you're passionate about.",
    //                 color: Colors.black,
    //                 fontWeight: FontWeight.w500,
    //               ),
    //               SizedBox(height: height * 0.03),
    //               Obx(
    //                     () =>  Wrap(
    //                   crossAxisAlignment: WrapCrossAlignment.center,
    //                   alignment: WrapAlignment.center,
    //                   children: [
    //                     // Use the reactive hobbies list to build the UI
    //                     ...List.generate(
    //                       controller.hobbies.length, // No need to access `.value` directly
    //                           (index) => GestureDetector(
    //                         onTap: () => controller.changeSelectedItems(
    //                           controller.selectedHobbies,
    //                           controller.hobbies[index], // Use hobbies list here
    //                         ),
    //                         child: CommonTagWidget(
    //                           image: controller.hobbies[index]['url'] ?? '', // Get image URL from the hobbies list
    //                           text: controller.hobbies[index]['HobbiesName'] ?? '', // Get text from the hobbies list
    //                           isSelected: controller.selectedHobbies
    //                               .contains(controller.hobbies[index]),
    //                         ),
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //               ),
    //               SizedBox(height: height * 0.01),
    //               CustomButton(
    //                 text: 'Next',
    //                 onPressed: () {
    //
    //                   if(controller.selectedHobbies.length >=5){
    //                     Get.to(HeightScreen());
    //                   }
    //                   else{
    //                     MySnackBar.showToast(message:  'Error Please select At least 5 hobbies');
    //                   }
    //                   // Get.to(HeightScreen());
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
