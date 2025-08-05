import 'dart:ui';

import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/modules/navigation/controllers/nav_controller.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../../theme/theme.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../widgets/circle_icon.dart';

// Obx(() {
//   if (!controller.hasOverlayPermission.value) {
//     return GestureDetector(
//       onTap: () {
//         controller.openAppSettingsToGrantPermission();
//       },
//       child: Container(
//
//
//         padding: EdgeInsets.all(width*0.02),
//         margin: EdgeInsets.only(left:  width*0.05,right: width*0.05,top: height*0.02),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: AppColor.yellow)
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.warning, color: Colors.yellow),
//             SizedBox(width: width*0.02),
//             SizedBox(
//                 width: width * 0.75,
//                 child: MySubHeadingText(
//                   text:
//                       'Overlay permission needed. To accepct the calls.',
//                   maxLines: 3,
//                   color: AppColor.yellow,
//                   textAlign: TextAlign.start,
//                   fontSize: width*0.03,
//                 )),
//           ],
//         ),
//       ),
//     );
//   } else {
//     return Container(); // No banner if permission is granted
//   }
// }),

class SwipeCardWidget extends GetView<HomeController> {
  SwipeCardWidget({super.key});

  bool platinum = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    platinum = controller.userData.value?.subscriptionPlan ==
        SubscriptionPlan.Platinum;
    return Obx(
      () => Scaffold(
        appBar: _buildAppBar(height, width),
        body: Column(
          children: [
            YourScreen(),
            Expanded(
              child: !controller.isStackFinish.value
                  ? Obx(() {
                // Check if matchEngine is initialized and usersList is not empty
                if (controller.usersList.isEmpty) {
                  return _buildEmptyState(context, height, width); // Show empty state if not ready
                }
                return Stack(
                  children: [
                    _buildSwipeCards(context),
                    controller.usersList.isEmpty
                        ? _buildEmptyState(context, height, width)
                        : _buildBottomActions(
                        height,
                        width,
                        controller.usersList[controller.index.value].uid),
                    _buildHeartsAnimation(height, width),
                    _buildStarsAnimation(height, width),
                    // if (controller.isReachedMaxLimitOfLike.value)
                    //   swipeLimitOverlay(context)
                  ],
                );
              })
                  : _buildEmptyState(context, height, width),
            )

            // Expanded(
            //   child: !controller.isStackFinish.value
            //       ? Obx(() {
            //           return Stack(
            //             children: [
            //               _buildSwipeCards(context),
            //               controller.usersList.isEmpty
            //                   ? _buildEmptyState(context, height, width)
            //                   : _buildBottomActions(
            //                       height,
            //                       width,
            //                       controller
            //                           .usersList[controller.index.value].uid),
            //               _buildHeartsAnimation(height, width),
            //               _buildStarsAnimation(height, width),
            //               if (controller.isReachedMaxLimitOfLike.value)
            //                 swipeLimitOverlay(context)
            //             ],
            //           );
            //         })
            //       : _buildEmptyState(context, height, width),
            // ),
          ],
        ),
      ),
    );
  }

  // Widget swipeLimitOverlay(BuildContext context) {
  //   final size = MediaQuery.of(context).size;
  //   final width = size.width;
  //   final height = size.height;
  //   return Positioned.fill(
  //     child: Container(
  //       color: Colors.black.withOpacity(0.3), // Semi-transparent overlay
  //       child: BackdropFilter(
  //         filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
  //         // Apply blur effect
  //         child: Center(
  //           child: Container(
  //             padding: EdgeInsets.all(width * 0.05),
  //             margin: EdgeInsets.symmetric(horizontal: width * 0.1),
  //             decoration: BoxDecoration(
  //               color: Colors.white,
  //               gradient: LinearGradient(
  //                 begin: Alignment.topCenter,
  //                 end: Alignment.bottomCenter,
  //                 colors: [
  //                   AppColor.appColorPink.withOpacity(0.05),
  //                   AppColor.appColorPink.withOpacity(0.1),
  //                   AppColor.appColorPink.withOpacity(0.3),
  //                   AppColor.appColorPink.withOpacity(0.5),
  //                   AppColor.appColorPink.withOpacity(0.6),
  //                   AppColor.appColorPink.withOpacity(0.7),
  //                   AppColor.appColorPink.withOpacity(0.8),
  //                   AppColor.appColorPink.withOpacity(0.95),
  //                 ],
  //               ),
  //               borderRadius: BorderRadius.circular(20),
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: Colors.black.withOpacity(0.2),
  //                   blurRadius: 10,
  //                 ),
  //               ],
  //             ),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 SvgPicture.asset(
  //                   'assets/svg/icons/Heart.svg',
  //                   height: height * 0.06,
  //                   width: width * 0.06,
  //                 ),
  //                 // Icon(
  //                 //   Icons.lock,
  //                 //   size: 50,
  //                 //   color: Colors.white,
  //                 // ),
  //                 SizedBox(height: height * 0.01),
  //                 MySubHeadingText(
  //                   text: 'Whoa!\nYou’ve Hit Your Swipe Limit',
  //                   fontWeight: FontWeight.w700,
  //                   fontSize: width * 0.045,
  //                 ),
  //                 // Text(
  //                 //   "Whoa!\nYou’ve Hit Your Swipe Limit",
  //                 //   textAlign: TextAlign.center,
  //                 //   style: TextStyle(
  //                 //     fontSize: width * 0.05,
  //                 //     // Adjust font size for different screen sizes
  //                 //     fontWeight: FontWeight.bold,
  //                 //     color: Colors.white,
  //                 //   ),
  //                 // ),
  //                 SizedBox(height: height * 0.02),
  //                 MySubHeadingText(
  //                     text:
  //                         "You’ve used up all 10 free swipes for today.\nWe love your enthusiasm! Come back tomorrow to keep discovering amazing people."),
  //
  //                 SizedBox(height: height * 0.03),
  //                 CustomButton(
  //                   text: "Upgrade Plan",
  //                   onPressed: () {
  //                     Get.toNamed(
  //                       Routes.SUBSCRIPTION_SCREEN,
  //                     );
  //                   },
  //                   colour: Colors.white,
  //                   textColour: AppColor.appColorPink,
  //                 )
  //                 // ElevatedButton(
  //                 //   onPressed: () {
  //                 //     // Navigate to upgrade screen
  //                 //   },
  //                 //   child: Text("Upgrade Plan"),
  //                 //   style: ElevatedButton.styleFrom(
  //                 //     backgroundColor: Colors.pink.shade400,
  //                 //     padding: EdgeInsets.symmetric(
  //                 //       horizontal: width * 0.2,
  //                 //       vertical: height * 0.015,
  //                 //     ),
  //                 //     shape: RoundedRectangleBorder(
  //                 //       borderRadius: BorderRadius.circular(10),
  //                 //     ),
  //                 //   ),
  //                 // ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildEmptyState(BuildContext context, double height, double width) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MySubHeadingText(
            text: 'No More Profiles Available',
            color: Colors.black,
            fontSize: width * 0.06,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: height * 0.02),
          ElevatedButton(
              onPressed: () {
                // controller.isRefresh.value = true;
                controller.refreshUsers();
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: MySubHeadingText(
                  text: 'Tap To Refresh',
                  fontSize: width * 0.03,
                ),
              )),
          SizedBox(height: height * 0.01),
          MySubHeadingText(
            text: 'Expand Search Criteria',
            color: Colors.blue,
            fontSize: width * 0.03,
          )
        ],
      ),
    );
  }

  Widget _buildSwipeCards(BuildContext context) {
    return SwipeCards(
      matchEngine: controller.matchEngine,
      itemBuilder: (BuildContext context, int index) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.index.value = index;
        });

        return HomeContentWidget(index: index);
      },
      onStackFinished: () {
        controller.setCanSwitchPage(true);
      },
      itemChanged: (SwipeItem item, int index) {
        debugPrint("Item: ${item.content}, Index: $index");
      },
      upSwipeAllowed: true,
      fillSpace: true,
    );
  }

  Widget _buildBottomActions(double height, double width, String targetUserId) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: height * 0.01,
          left: width * 0.05,
          right: width * 0.05,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CircleIcon(
              onPressed: () async {
                if (controller.targetedUserForUndo.isEmpty) {
                  print("^^^^^^^^^^^^^^^^^^^^^^^");
                } else {
                  // Ensure the list is not empty before attempting to remove the last item
                  if (controller.targetedUserForUndo.isNotEmpty) {
                    await UserRepository().undoActionWithoutTracking(
                        controller.targetedUserForUndo.last);

                    if (controller.targetedUserForUndo.isNotEmpty) {
                      controller.targetedUserForUndo.removeLast();
                    }
                    controller.matchEngine.rewindMatch();
                  }
                }
              },

              // onPressed: () {
              //   if (controller.targetedUserForUndo.isEmpty) {
              //     print("^^^^^^^^^^^^^^^^^^^^^^^");
              //   } else {
              //     UserRepository()
              //         .undoActionWithoutTracking(
              //             controller.targetedUserForUndo.last)
              //         .then((value) {
              //       controller.targetedUserForUndo.removeLast();
              //       controller.matchEngine.rewindMatch();
              //     });
              //   }
              // },
              imagePath: AppSvg.undo,
              color: AppColor.green,
            ),
            CircleIcon(
              onPressed: () {
                controller.dislikeUser(targetUserId);
              },
              imagePath: AppSvg.cross,
            ),
            CircleIcon(
              onPressed: () {
                if (controller.remainingSuperLikes.value > 0) {
                  controller.superLikeUser(targetUserId);
                } else {
                  controller.showSuperLikeLimitSheet();
                }
              },
              imagePath: AppSvg.star,
              color: Colors.yellowAccent.shade700,
            ),
            CircleIcon(
              onPressed: () {
                controller.likeUser(targetUserId);
              },
              imagePath: AppSvg.heart,
              color: AppColor.appColorPink,
            ),
            CircleIcon(
              onPressed: controller.goToSecondPage,
              imagePath: AppSvg.umbrella,
            ),
          ],
        ),
      ),
    );
  }

  // Hearts animation as a separate method
  Widget _buildHeartsAnimation(double height, double width) {
    return Obx(
      () => controller.showingHearts.value
          ? Align(
              alignment: Alignment.bottomCenter,
              child: Lottie.asset(
                'assets/lottieFiles/heartAnimation1.json',
                width: width * 0.9,
                height: height * 0.9,
              ),
            )
          : const SizedBox(),
    );
  }

  Widget _buildStarsAnimation(double height, double width) {
    return Obx(
      () => controller.showingStars.value
          ? Align(
              alignment: Alignment.bottomCenter,
              child: Lottie.asset(
                'assets/lottieFiles/starAnimation.json',
                width: width * 0.9,
                height: height * 0.9,
              ),
            )
          : const SizedBox(),
    );
  }

  // Extracted AppBar as it's static and can be reused
  PreferredSizeWidget _buildAppBar(double height, double width) {
    return PreferredSize(
      preferredSize: Size.fromHeight(height * 0.08),
      child: Center(
        child: Container(
          padding: EdgeInsets.only(top: height * 0.005),
          decoration: BoxDecoration(
            color: AppColor.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: AppBar(
            automaticallyImplyLeading: false,
            title: InkWell(
                onTap: () {
                  Get.find<NavController>().changeTabIndex(3);
                },
                child: _buildAppBarTitle(height, width)),
            actions: _buildAppBarActions(width, height),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBarTitle(double height, double width) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CustomImageView(
              imagePath: controller.userData.value?.profilePhotoUrls[0],
              width: width * 0.12,
              height: height * 0.06,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.006),
              Text("Hello", style: Get.textTheme.bodyLarge),
              SizedBox(
                width: width * 0.5,
                child: MySubHeadingText(
                  text: controller.userData.value?.name ?? '',
                  color: AppColor.appColorDartPink,
                  fontSize: width * 0.053,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                  textAlign: TextAlign.start,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAppBarActions(double width, double height) {
    return [
      Obx(() {
        return InkWell(
          onTap: controller.isReachedMaxLimitOfLike.value
              ? null
              : () {
                  controller.updateIsGlobalSearch();
                },
          child: Obx(
            () => Icon(
              Icons.language,
              color: controller.isReachedMaxLimitOfLike.value
                  ? Colors.grey
                  : controller.matchPreferences.value!.isGlobalSearch
                      ? Colors.blue
                      : Colors.black,
              size: width * 0.065,
            ),
          ),
        );
      }),
      SizedBox(width: width * 0.04),
      Obx(() {
        return InkWell(
          onTap: controller.isReachedMaxLimitOfLike.value
              ? null
              : () {
                  controller.getUserMatchPreferences(controller);
                },
          child: Padding(
            padding: EdgeInsets.only(right: width * 0.05),
            child: CustomImageView(
              imagePath: AppSvg.sliders,
              width: width * 0.06,
              height: height * 0.06,
              color: controller.isReachedMaxLimitOfLike.value
                  ? Colors.grey
                  : AppColor.black,
            ),
          ),
        );
      }),
    ];
  }
}

class HomeContentWidget extends GetView<HomeController> {
  const HomeContentWidget({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    controller.iniliatizePage(controller.usersList[index]);
    final size = MediaQuery.sizeOf(context);
    final height = size.height;
    final width = size.width;
    if (index >= controller.usersList.length) {
      return const SizedBox(); // Prevents runtime errors if index is out of bounds
    }
    final user = controller.usersList[index];
    final userNameTextStyle =
        theme.textTheme.headlineMedium?.copyWith(color: AppColor.white);
    final userLocationTextStyle = theme.textTheme.headlineSmall?.copyWith(
      color: AppColor.white,
      fontWeight: FontWeight.w400,
    );
    return Stack(
      children: [
        _buildProfileCard(
            user, width, height, userNameTextStyle, userLocationTextStyle),
        _buildSwipeIndicator(width, height),
      ],
    );
  }

// Method to build the profile card
  Widget _buildProfileCard(UserModel user, double width, double height,
      TextStyle? userNameTextStyle, TextStyle? userLocationTextStyle) {
    return Container(
      width: width,
      margin: EdgeInsets.only(
        top: height * 0.025,
        right: width * 0.05,
        bottom: width * 0.1,
        left: width * 0.05,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: AppColor.grey,
        // color: Colors.red,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 7,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Shimmer placeholder while the image is loading
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.grey,
              ),
            ),
          ),
          // Network image with loading and error handling
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Image.network(
              user.profilePhotoUrls[0],
              fit: BoxFit.cover,
              width: width,
              height: height,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child; // Image is fully loaded, show the image
                }
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.grey,
                    ),
                  ),
                ); // Show shimmer during loading
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    Icons.error,
                    color: Colors.red,
                    size: width * 0.1,
                  ),
                ); // Handle image loading error
              },
            ),
          ),
          // Text content (Name, Location, etc.)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              // color: Colors.red,
              width: width * 0.9,
              // height: height * 0.17,
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05, vertical: height * 0.05),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25)),
                  gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.black.withOpacity(0.7),
                        Colors.black.withOpacity(0.5),
                        Colors.black.withOpacity(0.2),
                        Colors.black.withOpacity(0.1),

                        // Colors.black.withOpacity(0.7),
                        // Colors.black.withOpacity(0.7),
                        // Start with a solid color at the bottom
                        // Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.0),
                        // Fade to transparent towards the top
                      ])),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  MySubHeadingText(
                    text: user.name,
                    color: AppColor.white,
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: height * 0.01),
                  MySubHeadingText(
                    text: "${user.gender} (${user.height})",
                    color: AppColor.white,
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.start,
                  ),
                  // SizedBox(height: height * 0.005),
                  // MySubHeadingText(
                  //   text: '15 KMs',
                  //   color: AppColor.white,
                  //   fontSize: width * 0.04,
                  //   fontWeight: FontWeight.w400,
                  //   textAlign: TextAlign.start,
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwipeIndicator(double width, double height) {
    return Obx(
      () {
        if (index != controller.index.value ||
            !(controller.swipeValue.value == "Like" ||
                controller.swipeValue.value == "Dislike")) {
          return const SizedBox(); // Return empty widget if conditions aren't met
        }
        return Align(
          alignment: controller.swipeValue.value == "Like"
              ? Alignment.topLeft
              : Alignment.topRight,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.01),
            margin: EdgeInsets.symmetric(
                horizontal: width * 0.1, vertical: height * 0.05),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: controller.swipeValue.value == "Like"
                    ? AppColor.green
                    : Colors.red,
                width: 2,
              ),
            ),
            child: MySubHeadingText(
              text: controller.swipeValue.value,
              color: controller.swipeValue.value == "Like"
                  ? AppColor.green
                  : Colors.red,
              fontWeight: FontWeight.w600,
              fontSize: width * 0.05,
            ),
          ),
        );
      },
    );
  }
}

class YourScreen extends StatefulWidget {
  const YourScreen({super.key});

  @override
  _YourScreenState createState() => _YourScreenState();
}

class _YourScreenState extends State<YourScreen> with WidgetsBindingObserver {
  var hasOverlayPermission = true.obs;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // Observe app lifecycle changes
    // _checkOverlayPermission(); // Initial check for overlay permission
  }

  @override
  void dispose() {
    WidgetsBinding.instance
        .removeObserver(this); // Remove observer to avoid memory leaks
    super.dispose();
  }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.resumed) {
  //     _checkOverlayPermission(); // Recheck permissions when app resumes
  //   }
  // }

  // Future<void> _checkOverlayPermission() async {
  //   bool granted = await CallServiceInitializer.checkOverlayPermission();
  //   print(granted);
  //   hasOverlayPermission.value = granted;
  // }

  // void openAppSettingsToGrantPermission() async {
  //   await CallServiceInitializer.openAppSettingsToGrantPermission();
  //   _checkOverlayPermission(); // Recheck after returning from settings
  //   print("#################################");
  // }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Obx(() {
          if (!hasOverlayPermission.value) {
            return GestureDetector(
              onTap: () {
                // openAppSettingsToGrantPermission();
              },
              child: Container(
                padding: EdgeInsets.all(width * 0.02),
                margin: EdgeInsets.only(
                    left: width * 0.05,
                    right: width * 0.05,
                    top: height * 0.02),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColor.yellow),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.warning, color: Colors.yellow),
                    SizedBox(width: width * 0.02),
                    SizedBox(
                      width: width * 0.75,
                      child: MySubHeadingText(
                        text: 'Overlay permission needed. To accept the calls.',
                        maxLines: 3,
                        color: AppColor.yellow,
                        textAlign: TextAlign.start,
                        fontSize: width * 0.03,
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container(); // No banner if permission is granted
          }
        }),
      ],
    );
  }
}

// class SwipeCardWidget extends GetView<HomeController> {
//   const SwipeCardWidget({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Obx(()=>controller.isLoading.value?Center(child: CircularProgressIndicator()):Scaffold(
//         appBar: _buildAppBar(height, width),
//         body: Stack(
//           children: [
//             SwipeCards(
//               matchEngine: controller.matchEngine,
//               itemBuilder: (BuildContext context, int index) {
//                 controller.index.value = index;
//                 Get.put(HomeController());
//                 return GetBuilder<HomeController>(
//                   builder: (controller) {
//                     print("Index: $index");
//                     return HomeContentWidget(
//                       index: index,
//                     );
//                   },
//                 );
//               },
//               onStackFinished: () {
//                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//                   content: Text("You have reached the end of the stack."),
//                 ));
//               },
//               itemChanged: (SwipeItem item, int index) {
//                 print("Item: ${item.content}, Index: $index");
//               },
//               upSwipeAllowed: true,
//               fillSpace: true,
//             ),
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
//                             onPressed: () {
//                               controller.matchEngine.rewindMatch();
//                             },
//                             imagePath: AppSvg.undo,
//                             color: AppColor.green),
//                         CircleIcon(
//                           onPressed: () {
//                             controller.matchEngine.currentItem?.nope();
//                           },
//                           imagePath: AppSvg.cross,
//                         ),
//                         CircleIcon(
//                           onPressed: () {
//                             controller.matchEngine.currentItem?.superLike();
//                             controller.showStars(); // Show stars on super like
//                           },
//                           imagePath: AppSvg.star,
//                           color: Colors.yellowAccent.shade700,
//                         ),
//                         CircleIcon(
//                           onPressed: () {
//                             controller.matchEngine.currentItem?.like();
//                             controller.showHearts();
//                           },
//                           imagePath: AppSvg.heart,
//                           color: AppColor.appColorPink,
//                         ),
//                         CircleIcon(
//                           onPressed: () {
//                             controller.goToSecondPage();
//                           },
//                           imagePath: AppSvg.umbrella,
//                         ),
//                       ],
//                     ))),
//
//             Obx(() => Align(
//                 alignment: Alignment.bottomCenter,
//                 child: controller.showingHearts.value
//                     ? Lottie.asset('assets/lottieFiles/heartAnimation1.json',
//                     width: width * 0.9, height: height * 0.9)
//                     : const SizedBox())),
//             Obx(() => Align(
//                 alignment: Alignment.bottomCenter,
//                 child: controller.showingStars.value
//                     ? Lottie.asset('assets/lottieFiles/starAnimation.json',
//                     width: width * 0.9, height: height * 0.9)
//                     : const SizedBox())),
//
//
//           ],
//         )));
//   }
//
//   PreferredSizeWidget _buildAppBar(double height, double width) {
//     return PreferredSize(
//       preferredSize: Size.fromHeight(height * 0.08),
//       child: Center(
//         child: Container(
//           padding: EdgeInsets.only(top: height * 0.005),
//           decoration: BoxDecoration(
//             color: AppColor.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 spreadRadius: 1,
//                 blurRadius: 5,
//                 offset: const Offset(0, 3),
//               )
//             ],
//           ),
//           child: AppBar(
//             automaticallyImplyLeading: false,
//             title: Padding(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//               child: Row(
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(100),
//                     child: CustomImageView(
//                       imagePath: controller.userData.value?.profilePhotoUrls[0],
//                       width: width * 0.12,
//                       height: height * 0.06,
//                       fit: BoxFit.fill,
//
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: height * 0.006),
//                       Text(
//                         "Hello",
//                         style: theme.textTheme.bodyLarge,
//                       ),
//                       MySubHeadingText(text: controller.userData.value?.name ?? '',
//                           color: AppColor.appColorDartPink,fontSize: width*0.053,fontWeight: FontWeight.w600,),
//
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             actions: [
//               InkWell(
//                 onTap: () {},
//                 child: Padding(
//                   padding: EdgeInsets.only(right: width * 0.025),
//                   child: Icon(
//                     Icons.language,
//                     color: AppColor.black,
//                     size: width * 0.065,
//                   ),
//                 ),
//               ),
//               SizedBox(width: width * 0.02),
//               InkWell(
//                 onTap: () {
//                   Get.to(MatchPreferencesScreen());
//                 },
//                 child: Padding(
//                   padding: EdgeInsets.only(right: width * 0.05),
//                   child: CustomImageView(
//                     imagePath: AppSvg.sliders,
//                     width: width * 0.06,
//                     height: height * 0.06,
//                     color: AppColor.black,
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
// }

// class HomeContentWidget extends GetView<HomeController> {
//   const HomeContentWidget({super.key, required this.index});
//   final int index;
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Obx(()=>Stack(
//       children: [
//         Container(
//           width: width,
//           padding: EdgeInsets.symmetric(
//               horizontal: width * 0.05, vertical: height * 0.06),
//           margin: EdgeInsets.only(
//               top: height * 0.025,
//               right: width * 0.05,
//               bottom: width * 0.1,
//               left: width * 0.05),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(25),
//             color: AppColor.grey,
//             image: DecorationImage(
//               image: NetworkImage(controller.usersList[index].profilePhotoUrls[0]),
//               fit: BoxFit.cover,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 spreadRadius: 2,
//                 blurRadius: 7,
//                 offset: const Offset(0, 2),
//               )
//             ],
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 controller.usersList[index].name,
//                 style: theme.textTheme.headlineMedium!
//                     .copyWith(color: AppColor.white),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 controller.usersList[index].location,
//                 style: theme.textTheme.headlineSmall!.copyWith(
//                     color: AppColor.white, fontWeight: FontWeight.w400),
//               ),
//               Text(
//                 '15 KMs',
//                 style: theme.textTheme.headlineSmall!.copyWith(
//                     color: AppColor.white, fontWeight: FontWeight.w400),
//               ),
//             ],
//           ),
//         ),
//         Obx(() => Align(
//             alignment: controller.swipeValue.value == "Like"
//                 ? Alignment.topLeft
//                 : Alignment.topRight,
//             child: index == controller.index.value &&
//                 (controller.swipeValue.value == "Like" ||
//                     controller.swipeValue.value == "Dislike")
//                 ? Container(
//               padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.05, vertical: height * 0.01),
//               margin: EdgeInsets.symmetric(
//                   horizontal: width * 0.1, vertical: height * 0.05),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(
//                   color: controller.swipeValue.value == "Like"
//                       ? AppColor.green
//                       : Colors.red,
//                   width: 2,
//                 ),
//               ),
//               child: MySubHeadingText(
//                 text: controller.swipeValue.value,
//                 color: controller.swipeValue.value == "Like"
//                     ? AppColor.green
//                     : Colors.red,
//                 fontWeight: FontWeight.w600,
//                 fontSize: width * 0.05,
//               ),
//             )
//                 : const SizedBox())),
//       ],
//     ));
//   }
// }
