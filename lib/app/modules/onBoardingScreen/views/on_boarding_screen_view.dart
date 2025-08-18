import 'package:ability_amore/app/utils/constants/app_image.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/widgets/onBoardingWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../controllers/on_boarding_screen_controller.dart';

class OnBoardingScreenView extends GetView<OnBoardingScreenController> {
  OnBoardingScreenView({super.key});

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Stack(
          alignment: Alignment.center,
          children: [
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.onPageUpdateIndicator,
              children: [
                OnBoardingWidget(
                  controller: controller,
                  headingText: 'Enhance Your Dating Experience',
                  subHeadingText: 'Upgrade to Premium Membership to unlock exclusive features and elevate your chances of finding meaningful relationships.',
                  image: "assets/onboarding/Onboading 1.jpg",
                ),
                OnBoardingWidget(
                  controller: controller,
                  headingText: 'Enhance Your Dating Experience',
                  subHeadingText: 'Upgrade to Premium Membership to unlock exclusive features and elevate your chances of finding meaningful relationships.',
                  image: "assets/onboarding/Onboading 2.jpg",
                ),
                OnBoardingWidget(
                  controller: controller,
                  headingText: 'Express Yourself Fully',
                  subHeadingText: 'Customise your profile with photos, interests, and more to showcase your personality and attract compatible matches.',
                  image: "assets/onboarding/Onboading 3.jpg",              ),
              ],
            ),
            Positioned(
              bottom: height * 0.02,
              child: const OnBoradingDotNavigation(),
            ),

            Obx(
              () => controller.showOverlay.value
                  ? AnimatedOpacity(
                      opacity: controller.opacity.value,
                      duration: const Duration(milliseconds: 1000),
                      child: Container(
                        color: AppColor.appColorPurple,
                        height: height,
                        width: width,
                      ),
                    )
                  : SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

// @override
// Widget build(BuildContext context) {
//   var height = MediaQuery.sizeOf(context).height;
//   var width = MediaQuery.sizeOf(context).width;
//   return Scaffold(
//       body: Stack(
//     children: [
//       PageView(
//         controller: pageController,
//         onPageChanged: (index) {
//           controller.currentPage.value = index;
//         },
//         children: [
//           OnBoardingWidget(),
//           OnBoardingWidget(),
//           OnBoardingWidget(),
//         ],
//       ),
//       // OnBoardingWidget(),
//       Center(
//           child: ElevatedButton(
//               onPressed: () {
//                 pageController.nextPage(
//                     duration: Duration(seconds: 1), curve: Curves.easeIn);
//               },
//               child: Text('Next'))),
//       Obx(
//         () => AnimatedOpacity(
//           opacity: controller.opacity.value,
//           duration: const Duration(milliseconds: 1000),
//           child: Container(
//             color: AppColor.appColorPurple,
//             // This can be any color you want for the fade effect
//             height: height,
//             width: width,
//           ),
//         ),
//       )
//     ],
//   ));
// }
}

class OnBoradingDotNavigation extends GetView<OnBoardingScreenController> {
  const OnBoradingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return SmoothPageIndicator(
      controller: controller.pageController,
      count: 3,
      onDotClicked: controller.dotNavigationClick,
      effect: ExpandingDotsEffect(
        dotHeight: height * 0.01,
        dotWidth: width * 0.035,
        dotColor: AppColor.appColorPink.withOpacity(0.5),
        activeDotColor: AppColor.appColorPink,
        spacing: width * 0.02,
      ),
    );
  }
}
