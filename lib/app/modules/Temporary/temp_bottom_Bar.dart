import 'package:ability_amore/app/modules/Temporary/temp_bottom_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../global_controllers/globalUserController.dart';
import '../chat/views/screen/chat_screen.dart';
import '../profile/views/profile_screen.dart';
import 'Home/temp_Home.dart';


// Dummy pages (replace with your real screens)


class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('chat'));
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Profile'));
}



class TempBottomBarView extends StatelessWidget {
  const TempBottomBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TempBottomController());
    GlobalUserController userController = Get.put(GlobalUserController(),permanent: true);
    final pages = [HomeTab(), ChatScreen(), ProfileScreen()];

    return Obx(() {
      final index = controller.currentIndex.value;

      return Scaffold(
        body: IndexedStack(
          index: index,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: controller.changeTab,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
        ),
      );
    });
  }
}

