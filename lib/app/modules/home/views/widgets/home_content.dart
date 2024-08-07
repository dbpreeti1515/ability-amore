import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../theme/theme.dart';
import '../../../../utils/constants/app_image.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../controllers/home_controller.dart';
import '../widgets/circle_icon.dart';
class HomeContent extends StatelessWidget {

  const HomeContent({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final  controller = Get.put(HomeController());
    return Scaffold(
      appBar: PreferredSize(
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
                  offset: Offset(0, 3),
                )
              ],
            ),
            child: AppBar(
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
                  onTap: () {},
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
      ),
      body: Stack(
        children: [
          Obx(() => AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            child: Container(
              width: width,
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.06),
              margin: EdgeInsets.only(
                  top: height * 0.025,
                  right: width * 0.05,
                  bottom: width * 0.1,
                  left: width * 0.05),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage(CommonList.cardList[controller.currentIndex.value]),
                  fit: BoxFit.cover,
                ),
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
                  SizedBox(height: 8),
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
            transitionBuilder: (Widget child, Animation<double> animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(1.0, 0.0),
                  end: Offset.zero,

                ).animate(animation),
                child: child,
              );
            },
          )),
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
                          onPressed: (){
                            controller.nextCard();
                          },
                          imagePath: AppSvg.undo,
                          color: AppColor.green
                      ),
                      CircleIcon(
                        onPressed: (){},
                        imagePath: AppSvg.cross,

                      ),  CircleIcon(
                        onPressed: (){},
                        imagePath: AppSvg.star,

                      ),  CircleIcon(
                        onPressed: (){},
                        imagePath: AppSvg.heart,

                      ),  CircleIcon(
                        onPressed: (){},
                        imagePath: AppSvg.umbrella,

                      ),


                    ],
                  ))),
        ],
      ),
    );
  }
}