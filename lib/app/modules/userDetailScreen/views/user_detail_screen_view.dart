import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:ability_amore/app/widgets/circle_icon.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/info_row.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/profileImage.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/volume_text.dart';
import 'package:ability_amore/app/utils/common/divider.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/commonTagWidget.dart';
import 'package:ability_amore/app/modules/userDetailScreen/widget/otherImage.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/app_image.dart';
import '../controllers/user_detail_screen_controller.dart';

class UserDetailScreenView extends GetView<UserDetailScreenController> {
  String? from;

  UserDetailScreenView({super.key, this.from});

  @override
  UserDetailScreenController controller = Get.put(UserDetailScreenController());

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 10,
          centerTitle: true,
          title: const MySubHeadingText(
            text: 'Profile',
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
          leading: Padding(
            padding: EdgeInsets.only(
              left: width * 0.05,
            ),
            child: IconButton(
              icon: const Icon(Icons.clear_rounded),
              onPressed: () {
                if (from == 'fromHome') {
                  homeController.goToFirstPage();
                } else {
                  Get.back();
                }
              },
            ),
          ),
          actions: [
            PopupMenuButton<String>(
              icon:  Icon(Icons.more_vert_outlined, size: width * 0.06),
              onSelected: (String result) {
              },

              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'Text',
                  child: Row(
                    children: [
                      Icon(
                        Icons.flag_outlined,
                        size: width * 0.05,
                      ),
                      SizedBox(width: width * 0.01),
                      MySubHeadingText(
                        text: 'Report',
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.03,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            left: width * 0.05, right: width * 0.045, top: height * 0.025),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileImage(
                imagePath: AppImage.userImage,
              ),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Dawn Howell, 23',
              ),
              SizedBox(height: height * 0.012),
              const InfoRow(
                imagePath: AppSvg.male,
                info: 'Woman (she/her)',
              ),
              SizedBox(height: height * 0.01),
              const InfoRow(
                imagePath: AppSvg.scale,
                info: '153 cm',
              ),
              SizedBox(height: height * 0.01),
              const InfoRow(
                imagePath: AppSvg.house,
                info: 'Lives in London',
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.015),
              const VolumeText(
                text: 'About Bio',
              ),
              const SizedBox(height: 8.0),
              Text(
                'Living life one pose at a time. As a model, I\'ve traveled the world and met incredible people. Excited to connect with more like-minded souls.',
                style: theme.textTheme.titleLarge!
                    .copyWith(fontWeight: FontWeight.w400),
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Relationship Goals',
              ),
              SizedBox(height: height * 0.02),
              const CommonTagWidget(
                  image: 'assets/svg/icons/long_term.svg',
                  text: "Long-term Relationship"),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              const VolumeText(
                text: 'Religion',
              ),
              SizedBox(height: height * 0.02),
              const CommonTagWidget(text: 'Christianity'),
              const DIviderWidget(),
              SizedBox(height: height * 0.03),
              OtherImage(height: height, controller: controller, width: width),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.03),
              const VolumeText(
                text: 'Hobbies & Interests',
              ),
              SizedBox(height: height * 0.02),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.start,
                runSpacing: height * 0.005,
                children: [
                  for (var item in CommonList.hobbies)
                    CommonTagWidget(
                      text: item['text']!,
                      image: item['imagePath'],
                    ),
                  // BorderIcon(
                  //   text: item['text']!,
                  //   imagePath: item['imagePath']!,
                  // ),
                ],
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Lifestyle',
              ),
              SizedBox(height: height * 0.02),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.start,
                runSpacing: height * 0.005,
                children: [
                  for (var item in CommonList.lifeStyle)
                    CommonTagWidget(
                      text: item['text']!,
                      image: item['imagePath'],
                    ),
                ],
              ),
              SizedBox(height: height * 0.02),
              Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                      padding: EdgeInsets.only(
                          bottom: height * 0.01,
                          left: width * 0.05,
                          right: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CircleIcon(
                            onPressed: () {
                              if (from == 'fromHome') {
                                // homeController.matchEngine.currentItem?.nope();
                                homeController.goToFirstPage();
                              } else {
                                Get.back();
                              }
                            },
                            imagePath: AppSvg.cross,
                          ),
                          CircleIcon(
                            onPressed: () {
                              if (from == 'fromHome') {
                                // homeController.matchEngine.currentItem?.superLike();
                                homeController.goToFirstPage();
                              } else {
                                Get.back();
                              }
                            },
                            imagePath: AppSvg.star,
                            color: Colors.yellowAccent.shade700,
                          ),
                          CircleIcon(
                            onPressed: () {
                              if (from == 'fromHome') {

                                homeController.goToFirstPage();
                              } else {
                                Get.back();
                              }
                            },
                            imagePath: AppSvg.heart,
                            color: AppColor.appColorPink,
                          ),
                        ],
                      ))),
            ],
          ),
        ),
      ),
    );
  }
}
// @override
// Widget build(BuildContext context) {
//   final mediaQuery = MediaQuery.of(context);
//   var width = MediaQuery.of(context).size.width;
//   var height = MediaQuery.of(context).size.height;
//   return Scaffold(
//     appBar: AppBar(
//       leading: IconButton(
//         icon: Icon(Icons.close),
//         onPressed: () {Get.back();},
//       ),
//       title:MyHeadingText(text: 'Profile',fontSize: width*0.05,color: Colors.black,),
//       centerTitle: true,
//       actions: [
//         IconButton(
//           icon: Icon(Icons.more_vert),
//           onPressed: () {},
//         ),
//       ],
//     ),
//     body: SingleChildScrollView(
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//             vertical: height * 0.01, horizontal: width * 0.055),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.05),
//                 child: Image.asset('assets/dummyImages/Frame 48095569.png',
//                     fit: BoxFit.fill),
//               ),
//             ),
//             SizedBox(height: mediaQuery.size.height * 0.02),
//             headingText('Margaret, 26', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             subheadingText('Woman (she/her)', 'assets/svg/icons/userDetailscreen/Home.svg'),
//             SizedBox(height: height*0.003,),
//             subheadingText('153 cm', 'assets/svg/icons/userDetailscreen/scaleIcon.svg'),
//             SizedBox(height: height*0.003,),
//             subheadingText('Lives in London', 'assets/svg/icons/userDetailscreen/womenIcon.svg'),
//             SizedBox(height: mediaQuery.size.height * 0.04),
//             headingText('About Bio', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             MySubHeadingText(
//               text:
//               'Living life one pose at a time. As a model, I\'ve learned to embrace beauty in all its forms. '
//                   'When I\'m not on the runway, I\'m exploring new places and creating art with my own unique style.',
//               color: Colors.black,
//               textAlign: TextAlign.start,
//             ),
//             SizedBox(height: mediaQuery.size.height * 0.04),
//             headingText('Relationship Goals', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             customChip('Long-Term Relationship', Icons.favorite),
//             SizedBox(height: mediaQuery.size.height * 0.04),
//             headingText('Religion', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             customChip('Christianity', Icons.account_balance),
//             SizedBox(height: mediaQuery.size.height * 0.04),
//             headingText('Hobbies & Interests', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             Wrap(
//               spacing: mediaQuery.size.width * 0.02,
//               children: [
//                 customChip('Writing', Icons.create),
//                 customChip('Card Games', Icons.gamepad),
//                 customChip('Shopping', Icons.shopping_cart),
//                 customChip('Long Drive', Icons.directions_car),
//                 customChip('Gardening', Icons.local_florist),
//               ],
//             ),
//             SizedBox(height: mediaQuery.size.height * 0.04),
//             headingText('Lifestyle', Icons.volume_down),
//             SizedBox(height: mediaQuery.size.height * 0.01),
//             Wrap(
//               spacing: mediaQuery.size.width * 0.02,
//               children: [
//                 customChip('Non-Drinker', Icons.no_drinks),
//                 customChip('Non-Smoker', Icons.smoke_free),
//                 customChip('Sometimes', Icons.access_time),
//               ],
//             ),
//             SizedBox(height: height*0.025,),
//             Align(
//                 alignment: Alignment.bottomCenter,
//                 child: Padding(
//                     padding: EdgeInsets.only(
//                         bottom: height * 0.01,
//                         left: width * 0.05,
//                         right: width * 0.05),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         CircleIcon(
//                             onPressed: (){
//                             },
//                             imagePath: AppSvg.undo,
//                             color: AppColor.green
//                         ),
//                         CircleIcon(
//                           onPressed: (){},
//                           imagePath: AppSvg.cross,
//
//                         ),  CircleIcon(
//                           onPressed: (){},
//                           imagePath: AppSvg.cross,
//
//                         ),  CircleIcon(
//                           onPressed: (){
//                             Get.toNamed(Routes.CONGRATS_SCREEN);
//
//                           },
//                           imagePath: AppSvg.undo,
//
//                         ),  CircleIcon(
//                           onPressed: (){},
//                           imagePath: AppSvg.umbrella,
//
//                         ),
//
//
//                       ],
//                     ))),
//
//           ],
//         ),
//       ),
//     ),
//   );
// }
// Widget customChip(String text, IconData icon) {
//   return Chip(
//     shape: RoundedRectangleBorder(
//       side: BorderSide(color: AppColor.appColorDartPink, width: Get.width*0.004), // Set border color here
//       borderRadius: BorderRadius.circular(Get.width*0.05), // Set border radius here
//     ),
//     label: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, size: Get.width*0.05, color: AppColor.appColorDartPink), // Icon before the text
//         SizedBox(width: Get.width*0.02), // Spacing between icon and text
//         Text(
//           text,
//           style: TextStyle(color: AppColor.appColorDartPink), // Set text color here
//         ),
//       ],
//     ),
//   );
// }
// Widget headingText(String text, IconData icon) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     children: [
//       MyHeadingText(text: text, color: Colors.black),
//       IconButton(
//         onPressed: () {},
//         icon: Icon(icon),
//       ),
//     ],
//   );
// }
//
// Widget subheadingText(String text, String icon) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.start,
//     children: [
//       SvgPicture.asset(icon),
//       SizedBox(width: Get.width*0.02,),
//       MySubHeadingText(text: text, color: Colors.black),
//     ],
//   );
// }
