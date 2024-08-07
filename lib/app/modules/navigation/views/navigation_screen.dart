import 'package:ability_amore/app/modules/chat/views/screen/chat_screen.dart';
import 'package:ability_amore/app/modules/home/views/screen/home_view.dart';
import 'package:ability_amore/app/modules/navigation/controllers/navigation_controller.dart';
import 'package:ability_amore/app/modules/navigation/views/custom_navigation_bar.dart';
import 'package:ability_amore/app/modules/profile/views/profile_screen.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../utils/constants/application_colors.dart';
import '../../match_screen/view/screen/match_screen.dart';
import '../controllers/nav_controller.dart';
class NavigationScreen extends GetView<NavigationContoller> {
  const NavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
     List<Widget> _widgetOptions = <Widget>[
      HomePage(),

       MatchScreen(),
       ChatScreen(),

       ProfileScreen(),
    ];
    return Scaffold(


      body: Obx(() {
        return _widgetOptions.elementAt(Get.find<NavController>().selectedIndex.value);
      }),
    // return Scaffold(
    //   body: PageView(
    //     physics: const NeverScrollableScrollPhysics(), // Disable swiping
    //     controller: controller.pageController,
    //     onPageChanged: controller.onPageChanged,
    //
    //     children: controller.pages,
    //   ),
 bottomNavigationBar: CustomBottomNavigationBar(),


    );
  }
}