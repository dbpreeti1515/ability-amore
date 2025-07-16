import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/chat/views/screen/chat_screen.dart';
import 'package:ability_amore/app/modules/home/views/screen/home_view.dart';
import 'package:ability_amore/app/modules/navigation/controllers/navigation_controller.dart';
import 'package:ability_amore/app/modules/navigation/views/custom_navigation_bar.dart';
import 'package:ability_amore/app/modules/profile/views/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemChrome, SystemUiOverlayStyle;
import 'package:get/get.dart';

import '../../match_screen/view/screen/match_screen.dart';
import '../controllers/nav_controller.dart';

class NavigationScreen extends StatefulWidget {
  NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {

  NavigationContoller controller = Get.put(NavigationContoller());
  @override




  @override
  Widget build(BuildContext context) {
    List<Widget> _widgetOptions = <Widget>[
      HomePage(),
      MatchScreen(),
      ChatScreen(),
      ProfileScreen(),
    ];
    return Scaffold(backgroundColor: Colors.white,
      
      body: Obx(() {
        return _widgetOptions
            .elementAt(Get.find<NavController>().selectedIndex.value);
      }),
      bottomNavigationBar: CustomBottomNavigationBar(),
    );
  }
}
