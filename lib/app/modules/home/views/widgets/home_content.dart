import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/match_preference_screen.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../../theme/theme.dart';
import '../../../../utils/constants/app_image.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../widgets/circle_icon.dart';

class SwipeCardWidget extends GetView<HomeController> {
  const SwipeCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: _buildAppBar(height, width),
        body: Stack(
          children: [
            SwipeCards(
              matchEngine: controller.matchEngine,
              itemBuilder: (BuildContext context, int index) {
                controller.index.value = index;
                Get.put(HomeController());
                return GetBuilder<HomeController>(
                  builder: (controller) {
                    return HomeContentWidget(
                      index: index,
                    );
                  },
                );
              },
              onStackFinished: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("You have reached the end of the stack."),
                ));
              },
              itemChanged: (SwipeItem item, int index) {
                print("Item: ${item.content}, Index: $index");
              },
              upSwipeAllowed: true,
              fillSpace: true,
            ),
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
                              controller.matchEngine.rewindMatch();
                            },
                            imagePath: AppSvg.undo,
                            color: AppColor.green),
                        CircleIcon(
                          onPressed: () {
                            controller.matchEngine.currentItem?.nope();
                          },
                          imagePath: AppSvg.cross,
                        ),
                        CircleIcon(
                          onPressed: () {
                            controller.matchEngine.currentItem?.superLike();
                            controller.showStars(); // Show stars on super like
                          },
                          imagePath: AppSvg.star,
                          color: Colors.yellowAccent.shade700,
                        ),
                        CircleIcon(
                          onPressed: () {
                            controller.matchEngine.currentItem?.like();
                            controller.showHearts();
                          },
                          imagePath: AppSvg.heart,
                          color: AppColor.appColorPink,
                        ),
                        CircleIcon(
                          onPressed: () {
                            controller.goToSecondPage();
                          },
                          imagePath: AppSvg.umbrella,
                        ),
                      ],
                    ))),

            Obx(() => Align(
                alignment: Alignment.bottomCenter,
                child: controller.showingHearts.value
                    ? Lottie.asset('assets/lottieFiles/heartAnimation1.json',
                        width: width * 0.9, height: height * 0.9)
                    : const SizedBox())),
            Obx(() => Align(
                alignment: Alignment.bottomCenter,
                child: controller.showingStars.value
                    ? Lottie.asset('assets/lottieFiles/starAnimation.json',
                    width: width * 0.9, height: height * 0.9)
                    : const SizedBox())),

            // if(controller.showingHearts.value)
            // Lottie.asset('assets/lottieFiles/heartAnimation.json')
            // Obx(() => Align(
            //   alignment: Alignment.topCenter,
            //   child: ConfettiWidget(
            //     confettiController: controller.confettiController,
            //     blastDirectionality: BlastDirectionality.explosive,
            //     emissionFrequency: 0.05,
            //     numberOfParticles: 30,
            //     gravity: 0.1,
            //     createParticlePath: (controller.x.value == 'Super Like')
            //         ? createStarPath
            //         : createHeartPath,
            //     colors: [
            //       AppColor.yellowDark,
            //       AppColor.yellow,
            //       AppColor.appColorDartPink
            //     ],
            //   ),
            // )),
            // Obx(() =>  controller.x.value == 'Like'? Align(
            //   alignment: Alignment.topCenter,
            //   child: ConfettiWidget(
            //     confettiController: controller.confettiController,
            //     blastDirectionality: BlastDirectionality.explosive,
            //     emissionFrequency: 0.05,
            //     numberOfParticles: 30,
            //     gravity: 0.1,
            //     createParticlePath: createStarPath,
            //     colors: [AppColor.yellowDark, AppColor.yellow,AppColor.appColorDartPink],
            //   ),
            // ):   Align(
            //   alignment: Alignment.topCenter,
            //   child: ConfettiWidget(
            //     confettiController: controller.confettiController,
            //     blastDirectionality: BlastDirectionality.explosive,
            //     emissionFrequency: 0.05,
            //     numberOfParticles: 30,
            //     gravity: 0.1,
            //     createParticlePath: createHeartPath,
            //     colors: [AppColor.yellowDark, AppColor.yellow,AppColor.appColorDartPink],
            //   ),
            // ),)
          ],
        ));
  }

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
              )
            ],
          ),
          child: AppBar(
            automaticallyImplyLeading: false,
            title: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: CustomImageView(
                      imagePath: AppImage.user,
                      width: width * 0.12,
                      height: height * 0.06,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.006),
                      Text(
                        "Hello",
                        style: theme.textTheme.bodyLarge,
                      ),
                      Text("Andrew Penguin",
                          style: theme.textTheme.headlineSmall!.copyWith(
                            color: AppColor.appColorDartPink,
                          )),
                    ],
                  )
                ],
              ),
            ),
            actions: [
              InkWell(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.only(right: width * 0.025),
                  child: Icon(
                    Icons.language,
                    color: AppColor.black,
                    size: width * 0.065,
                  ),
                ),
              ),
              SizedBox(width: width * 0.02),
              InkWell(
                onTap: () {
                  Get.to(MatchPreferencesScreen());
                },
                child: Padding(
                  padding: EdgeInsets.only(right: width * 0.05),
                  child: CustomImageView(
                    imagePath: AppSvg.sliders,
                    width: width * 0.06,
                    height: height * 0.06,
                    color: AppColor.black,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Path createHeartPath(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, size.height / 4);
    path.cubicTo(
      size.width * 3 / 4,
      0,
      size.width,
      size.height / 2,
      size.width / 2,
      size.height,
    );
    path.cubicTo(
      0,
      size.height / 2,
      size.width / 4,
      0,
      size.width / 2,
      size.height / 4,
    );
    path.close();
    return path;
  }

  Path createStarPath(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width * 0.6, size.height * 0.35);
    path.lineTo(size.width, size.height * 0.4);
    path.lineTo(size.width * 0.7, size.height * 0.65);
    path.lineTo(size.width * 0.8, size.height);
    path.lineTo(size.width / 2, size.height * 0.8);
    path.lineTo(size.width * 0.2, size.height);
    path.lineTo(size.width * 0.3, size.height * 0.65);
    path.lineTo(0, size.height * 0.4);
    path.lineTo(size.width * 0.4, size.height * 0.35);
    path.close();
    return path;
  }
}

class HomeContentWidget extends GetView<HomeController> {
  const HomeContentWidget({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Container(
          width: width,
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.06),
          // margin: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: height * 0.045),
          margin: EdgeInsets.only(
              top: height * 0.025,
              right: width * 0.05,
              bottom: width * 0.1,
              left: width * 0.05),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(
              image: AssetImage(controller.images[index]),
              fit: BoxFit.cover,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 7,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dawn Howell, 23',
                style: theme.textTheme.headlineMedium!
                    .copyWith(color: AppColor.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Lives in Portland, Illinois',
                style: theme.textTheme.headlineSmall!.copyWith(
                    color: AppColor.white, fontWeight: FontWeight.w400),
              ),
              Text(
                '15 KMs',
                style: theme.textTheme.headlineSmall!.copyWith(
                    color: AppColor.white, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        Obx(() => Align(
            alignment: controller.swipeValue.value == "Like"
                ? Alignment.topLeft
                : Alignment.topRight,
            child: index == controller.index.value &&
                    (controller.swipeValue.value == "Like" ||
                        controller.swipeValue.value == "Dislike")
                ? Container(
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
                  )
                : const SizedBox())),
      ],
    );
  }
}
//   @override
//   _SwipeCardDemoState createState() => _SwipeCardDemoState();
// }
// class _SwipeCardDemoState extends State<SwipeCardDemo> {
//   HomeController controller = Get.put(HomeController());
// List<SwipeItem> _swipeItems = [];
// late MatchEngine _matchEngine;
// final List<String> _images = [
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
//   'assets/dummyImages/Frame 48095569.png',
// ];
// @override
// void initState() {
//   super.initState();
//   for (int i = 0; i < _images.length; i++) {
//     _swipeItems.add(SwipeItem(
//         content: _images[i],
//         likeAction: () {
//           controller.swipeValue.value = 'Like';
//           controller.swipeValue.value = '';
//         },
//         nopeAction: () {
//           controller.swipeValue.value = 'Dislike';
//           controller.swipeValue.value = '';
//         },
//         onSlideUpdate: (SlideRegion? region) async {
//           if (region == SlideRegion.inSuperLikeRegion) {
//             print('Super Like');
//           } else if (region == SlideRegion.inLikeRegion) {
//             controller.swipeValue.value = 'Like';
//             print('Like');
//           } else if (region == SlideRegion.inNopeRegion) {
//             controller.swipeValue.value = 'Dislike';
//             print('Nope');
//           } else if (region == null) {
//             controller.swipeValue.value = '';
//           }
//         }));
//   }
//   _matchEngine = MatchEngine(swipeItems: _swipeItems);
// }

//}
