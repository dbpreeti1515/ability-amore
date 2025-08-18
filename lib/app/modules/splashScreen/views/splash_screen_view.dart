import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../utils/constants/app_image.dart';
import '../controllers/splash_screen_controller.dart';
class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        body: Stack(
          children: [
            Image.asset("assets/onboarding/Splash Screen.jpg",width: width,height: height,fit: BoxFit.cover,),
            Container(
              height: height,
              width: width,
              color: AppColor.appColorPurple.withOpacity(0.85),
            ),
            Center(child: SvgPicture.asset(AppImage.logo,width: width*0.8,height: height*0.08,fit: BoxFit.contain, color:AppColor.appColorDartPink)),
           Obx(() =>  AnimatedOpacity(
             opacity: controller.opacity.value,
             duration: const Duration(milliseconds: 1000),
             child: Container(
               color: AppColor.appColorPurple, // This can be any color you want for the fade effect
               height: height,
               width: width,
             ),
           ),)
          ],
        ));
  }
}
