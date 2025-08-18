import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/commanProfileView/common_Profile_view.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../utils/constants/app_text.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/size/size_utils.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          AppText.profile,
          textAlign: TextAlign.center,
        ),
        leadingWidth: width * 0.3,
        // leading: Obx(
        //   () {
        //     if (controller.isUserPlatinum.value) {
        //       return SizedBox();
        //     }
        //     else {
        //       return InkWell(
        //         onTap: () {
        //           // Get.toNamed(Routes.SUBSCRIPTION_SCREEN);
        //         },
        //         child: Container(
        //           margin: EdgeInsets.only(
        //             top: height * 0.015,
        //             bottom: height * 0.015,
        //             left: width * 0.06,
        //           ),
        //           decoration: BoxDecoration(
        //               color: AppColor.yellow,
        //               borderRadius: BorderRadius.circular(width * 0.55)),
        //           child: Center(
        //             child: Row(
        //               crossAxisAlignment: CrossAxisAlignment.center,
        //               mainAxisAlignment: MainAxisAlignment.center,
        //               children: [
        //                 CustomImageView(
        //                   imagePath: AppSvg.star,
        //                   color: Colors.black,
        //                   height: height * 0.03,
        //                   width: width * 0.03,
        //                 ),
        //                 SizedBox(
        //                   width: width * 0.015,
        //                 ),
        //                 MySubHeadingText(
        //                   text: 'Upgrade',
        //                   color: Colors.black,
        //                   fontSize: width * 0.03,
        //                 )
        //                 // Text(
        //                 //   'Upgrade',
        //                 //   style: theme.textTheme.labelMedium!
        //                 //       .copyWith(fontWeight: FontWeight.bold),
        //                 // )
        //               ],
        //             ),
        //           ),
        //         ),
        //       );
        //     }
        //   },
        // ),
        centerTitle: true,
        titleTextStyle: GoogleFonts.libreBaskerville(
          color: AppColor.appColorPink,
          fontSize: mediaQueryData.size.width * 0.071,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          IconButton(
              onPressed: () {
                Get.toNamed(Routes.SETTING_SCRREN);
              },
              icon: SvgPicture.asset(AppSvg.setting)),

          // CustomImageView(
          //   imagePath: AppSvg.setting,
          //   margin: EdgeInsets.only(right: width * 0.07),
          // ),
        ],
      ),
      body: Obx((){
          if (controller.currentUserData.value == null) {
    return Center(child: CircularProgressIndicator()); // Show loading if data is null
    }
        return
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04, vertical: height * 0.01),
              child: Column(
                children: [
                  CommanProfileView(
                    currentUserData: controller.currentUserData.value!,
                    isAllowComment: false,
                  ),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     IconButton(
                  //       onPressed: () {
                  //         globalTextScaleFactor.value =
                  //             (globalTextScaleFactor.value - 0.1).clamp(1.0, 1.3); // Set max to 1.3
                  //       },
                  //       icon: Icon(Icons.remove),
                  //       tooltip: 'Decrease Magnification',
                  //     ),
                  //     SizedBox(width: 10),
                  //     // Display the current value of globalTextScaleFactor
                  //     ValueListenableBuilder<double>(
                  //       valueListenable: globalTextScaleFactor,
                  //       builder: (context, value, child) {
                  //         return Text(
                  //           value.toStringAsFixed(1), // Display value with one decimal place
                  //           style: TextStyle(fontSize: 16),
                  //         );
                  //       },
                  //     ),
                  //     SizedBox(width: 10),
                  //     IconButton(
                  //       onPressed: () {
                  //         globalTextScaleFactor.value =
                  //             (globalTextScaleFactor.value + 0.1).clamp(1.0, 1.3); // Set max to 1.3
                  //       },
                  //       icon: Icon(Icons.add),
                  //       tooltip: 'Increase Magnification',
                  //     ),
                  //   ],
                  // )

                  // _buildProfileCard(),
                ],
              ),
            ),
          );
        }),
      floatingActionButton: Container(
        margin: EdgeInsets.only(right: width * 0.02),
        width: width * 0.11, // Specify the desired width
        height: height * 0.07, // Specify the desired height
        child: FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: () {
            Get.toNamed(Routes.EDIT_PROFILE_SCREEN,
                arguments: controller.currentUserData.value);
          },
          backgroundColor: AppColor.darkblue,
          child: CustomImageView(
            imagePath: 'assets/svg/icons/Edit.svg',
            width: width * 0.06,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCompletion() {
    final height = MediaQuery.sizeOf(Get.context!).height;
    final width = MediaQuery.sizeOf(Get.context!).width;
    // return Obx(
    //   () => Container(
    //     padding: EdgeInsets.symmetric(
    //         horizontal: width * 0.015, vertical: height * 0.01),
    //     margin: EdgeInsets.all(16),
    //     decoration: BoxDecoration(
    //       color: AppColor.purple,
    //       borderRadius: BorderRadius.circular(8),
    //     ),
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         SizedBox(
    //           height: height * 0.1,
    //           width: width * 0.24,
    //           child: Stack(
    //             alignment: Alignment.center,
    //             children: [
    //               CircularProgressIndicator(
    //                 value: 0.25,
    //                 strokeAlign: 9,
    //                 strokeCap: StrokeCap.round,
    //                 valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
    //                 backgroundColor: AppColor.purplelite,
    //               ),
    //               Text(
    //                 controller.profilePercentage.value.toString() + '%',
    //                 style: theme.textTheme.headlineSmall!
    //                     .copyWith(color: Colors.white),
    //               )
    //             ],
    //           ),
    //         ),
    //         SizedBox(width:  width *0.005,),
    //         Column(
    //           children: [
    //             Text(
    //               'Complete your profile',
    //               style: theme.textTheme.headlineSmall!
    //                   .copyWith(color: Colors.white),
    //             ),
    //             SizedBox(width: width * 0.01,),
    //             SizedBox(
    //                 width: width * 0.5,
    //                 child: Text(
    //                   'Complete your profile to experience the best dating experience and better matches!',
    //                   style: theme.textTheme.labelMedium!
    //                       .copyWith(color: Colors.white),
    //                   maxLines: 2,
    //                 ))
    //           ],
    //         ),
    //         SizedBox(
    //         child:
    //         Positioned(
    //           top: height *0.01,
    //           right: width* 0.01,
    //
    //           child: CustomImageView(
    //             imagePath: AppSvg.cross,
    //             color: Colors.white,
    //             height: height * 0.03,
    //             width: width * 0.06,
    //             //   margin: EdgeInsets.only(bottom: height * 0.05),
    //           )),
    //         )
    //
    //       ],
    //     ),
    //   ),
    // );
    return Obx(() {
      return Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: AppColor.purple,
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.002, vertical: height * 0.0065),
              margin: EdgeInsets.symmetric(
                  horizontal: width * 0.06, vertical: height * 0.01),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const CircularProgressIndicator(
                        value: 0.25,
                        strokeAlign: 7,
                        strokeCap: StrokeCap.round,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppColor.white),
                        backgroundColor: AppColor.purplelite,
                      ),
                      Text(
                        '${controller.profilePercentage.value}%',
                        style: theme.textTheme.headlineSmall!
                            .copyWith(color: Colors.white),
                      )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          'Complete your profile',
                          style: theme.textTheme.titleLarge!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            // height: height* 0.0021
                          ),
                        ),
                      ),
                      SizedBox(
                          width: width * 0.6,
                          child: Text(
                            'Complete your profile to experience the best dating experience and better matches!',
                            style: theme.textTheme.labelSmall!
                                .copyWith(color: Colors.white),
                            maxLines: 2,
                          ))
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              // top: height * 0.0,
              right: width * 0.0015,
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 22,
                ),
                onPressed: () {
                  controller.isProfileCard.value = false;
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  // Widget _buildProfileCard() {
  //   final height = MediaQuery.sizeOf(Get.context!).height;
  //   final width = MediaQuery.sizeOf(Get.context!).width;
  //   return Container(
  //     margin: EdgeInsets.only(top: height * 0.02),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Card(
  //           shape:
  //               RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //           child: ClipRRect(
  //             borderRadius: BorderRadius.circular(16),
  //             child: Image.network(
  //               controller.currentUserData.value!.profilePhotoUrls[0],
  //               height: height * 0.6,
  //               width: double.infinity,
  //               fit: BoxFit.cover,
  //             ),
  //           ),
  //         ),
  //         SizedBox(
  //           height: height * 0.01,
  //         ),
  //
  //         SizedBox(height: height * 0.02),
  //         VolumeText(
  //           text: controller.currentUserData.value!.name,
  //           holeText:
  //               '${controller.currentUserData.value!.gender} (${controller.currentUserData.value!.pronouns}), ${controller.currentUserData.value!.height}, ${controller.currentUserData.value!.location}',
  //         ),
  //         SizedBox(height: height * 0.012),
  //         // const InfoRow(
  //         //   imagePath: AppSvg.male,
  //         //   info: 'Man (he/him)',
  //         // ),
  //         InfoRow(
  //           imagePath: getGenderIcon(controller.currentUserData.value!.gender),
  //
  //           info:
  //               '${controller.currentUserData.value!.gender} (${controller.currentUserData.value!.pronouns})',
  //           //info: 'Woman (she/her)',
  //         ),
  //         SizedBox(height: height * 0.01),
  //         InfoRow(
  //           imagePath: AppSvg.scale,
  //           info: controller.currentUserData.value!.height.toString(),
  //         ),
  //         SizedBox(height: height * 0.01),
  //         InfoRow(
  //           imagePath: AppSvg.house,
  //           info: controller.currentUserData.value!.location!,
  //         ),
  //         SizedBox(height: height * 0.02),
  //         const DIviderWidget(),
  //         SizedBox(height: height * 0.015),
  //         VolumeText(
  //           text: 'About Bio',
  //           holeText: controller.currentUserData.value!.whoAreYou,
  //         ),
  //         const SizedBox(height: 8.0),
  //         Text(
  //           controller.currentUserData.value!.whoAreYou,
  //           style: theme.textTheme.titleLarge!
  //               .copyWith(fontWeight: FontWeight.w400),
  //         ),
  //         SizedBox(height: height * 0.02),
  //         const DIviderWidget(),
  //         SizedBox(height: height * 0.02),
  //         VolumeText(
  //           text: 'Relationship Goals',
  //           holeText: controller.currentUserData.value!.whatAreYouSearchingFor,
  //         ),
  //
  //         SizedBox(height: height * 0.02),
  //         CommonTagWidget(
  //             text: controller.currentUserData.value!.whatAreYouSearchingFor),
  //         SizedBox(height: height * 0.02),
  //         VolumeText(
  //           text: 'Religion',
  //           holeText: controller.currentUserData.value!.religion,
  //         ),
  //         SizedBox(height: height * 0.02),
  //         CommonTagWidget(text: controller.currentUserData.value!.religion),
  //         const DIviderWidget(),
  //         SizedBox(height: height * 0.03),
  //         // OtherImage(
  //         //     height: height, controller: controller, width: width),
  //         SizedBox(height: height * 0.02),
  //         const DIviderWidget(),
  //         SizedBox(height: height * 0.03),
  //         VolumeText(
  //           text: 'Hobbies & Interests',
  //           holeText: controller.currentUserData.value!.hobbies!
  //               .map((hobby) => hobby['HobbiesName']) // Extract the hobby name
  //               .join(', '),
  //         ),
  //         SizedBox(height: height * 0.02),
  //         Wrap(
  //           crossAxisAlignment: WrapCrossAlignment.center,
  //           alignment: WrapAlignment.start,
  //           runSpacing: height * 0.005,
  //           children: [
  //             for (var item in controller.currentUserData.value!.hobbies!)
  //               CommonTagWidget(
  //                 text: item['HobbiesName']!,
  //                 image: item['url'],
  //               ),
  //           ],
  //         ),
  //         SizedBox(height: height * 0.02),
  //         const DIviderWidget(),
  //         SizedBox(height: height * 0.02),
  //         VolumeText(
  //           text: 'Lifestyle',
  //           holeText:
  //               '${controller.currentUserData.value!.doYouDrinkAlcohol}, ${controller.currentUserData.value!.doYouSmoke}, ${controller.currentUserData.value!.doYouExercise}',
  //         ),
  //         SizedBox(height: height * 0.02),
  //         Wrap(
  //           crossAxisAlignment: WrapCrossAlignment.center,
  //           alignment: WrapAlignment.start,
  //           runSpacing: height * 0.005,
  //           children: [
  //             // for (var item in CommonList.lifeStyle)
  //             CommonTagWidget(
  //               text: controller.currentUserData.value!.doYouDrinkAlcohol!,
  //             ),
  //             CommonTagWidget(
  //               text: controller.currentUserData.value!.doYouSmoke!,
  //             ),
  //             CommonTagWidget(
  //               text: controller.currentUserData.value!.doYouExercise!,
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: height * 0.02),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionButton(Icons.home, 'Home', Colors.grey),
          _buildActionButton(Icons.favorite, 'Likes', Colors.pink),
          _buildActionButton(Icons.message, 'Messages', Colors.grey),
          _buildActionButton(Icons.person, 'Profile', Colors.pink),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: color),
          onPressed: () {},
        ),
        Text(label, style: TextStyle(color: color)),
      ],
    );
  }
}

// Define the ProfileContent
class ProfileContent extends StatelessWidget {
  final List<Map<String, String>> profileSections = [
    {
      'name': 'Dawn Howell, 23',
      'image': 'assets/images/user_image.png', // Replace with your image path
      'gender': 'Woman (she/her)',
      'height': '153 cm',
      'location': 'Lives in London',
      'bio':
          'Living life one pose at a time. As a model, I\'ve traveled the world and met incredible people. Excited to connect with more like-minded souls.',
    },
    {
      'name': 'Next Section',
      'image': 'assets/images/user_image.png', // Replace with your image path
      'gender': 'Details about the next section...',
      'height': '',
      'location': '',
      'bio': 'More information...',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
        return PageView.builder(
          controller: controller.pageController,
          scrollDirection: Axis.vertical,
          itemCount: profileSections.length,
          itemBuilder: (context, index) {
            final section = profileSections[index];
            return buildPage(
              context,
              section['name']!,
              section['image']!,
              section['gender']!,
              section['height']!,
              section['location']!,
              section['bio']!,
            );
          },
        );
      },
    );
  }

  Widget buildPage(
    BuildContext context,
    String name,
    String imagePath,
    String gender,
    String height,
    String location,
    String bio,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imagePath,
                height: 200.0,
                width: 200.0,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Center(
            child: Text(
              name,
              style:
                  const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 16.0),
          buildInfoRow(Icons.person, gender),
          buildInfoRow(Icons.height, height),
          buildInfoRow(Icons.location_city, location),
          const SizedBox(height: 16.0),
          const Text(
            'About Bio',
            style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(bio),
        ],
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String info) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 8.0),
        Text(info),
      ],
    );
  }
}

class NextPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Next Page'),
      ),
      body: const Center(
        child: Text('This is the next page.'),
      ),
    );
  }
}

// The main function to run the app
// void main() {
//   runApp(GetMaterialApp(
//     home: ProfileScreen(),
//   ));
// }
