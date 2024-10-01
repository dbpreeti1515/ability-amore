import 'package:ability_amore/app/modules/match_screen/view/widgets/custom_tabs.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/constants/application_colors.dart';
import '../widgets/comments.dart';
import '../widgets/likes.dart';
import '../widgets/super_likes.dart';
import '../../controller/match_controller.dart';
class MatchScreen extends StatelessWidget {
  final controller = Get.put(MatchController());
  MatchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.pageController.jumpToPage(controller.selectedIndex.value);
    });    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: _buildAppBar(width, height),
        body: SmartRefresher(
          controller: controller.refreshController,
          onRefresh: controller.refresh,
          enablePullDown: true,
          header: const WaterDropMaterialHeader(
            backgroundColor: AppColor.appColorDartPink,
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.015,
              vertical: height * 0.015,
            ),
            child: _buildPageView(),
          ),
        ),
      ),
    );
  }

  /// Builds the app bar with the TabBar
  AppBar _buildAppBar(double width, double height) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: true,
      title: const Text(AppText.matches),
      titleTextStyle: GoogleFonts.libreBaskerville(
        color: AppColor.appColorPink,
        fontSize: width * 0.071,
        fontWeight: FontWeight.bold,
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.07),
        child: Obx(() => _buildTabBar()),
      ),
    );
  }

  /// Builds the custom TabBar widget with tabs
  TabBar _buildTabBar() {
    return TabBar(
      dragStartBehavior: DragStartBehavior.start,
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.label,
      automaticIndicatorColorAdjustment: true,
      labelPadding: const EdgeInsets.symmetric(horizontal: 15.0),
      onTap: (index) {
        controller.onItemTapped(index);
        controller.pageController.jumpToPage(index); // Sync PageView
      },
      tabs: [
        _buildTab(AppText.likes, 0),
        _buildTab(AppText.superLikes, 1),
        _buildTab(AppText.comments, 2),
      ],
      indicator: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      labelColor: Colors.white,
      unselectedLabelColor: AppColor.appColorPink,
      indicatorColor: Colors.transparent,
    );
  }

  /// Builds individual tabs with customizable text and selection state
  InkWell _buildTab(String text, int index) {
    return InkWell(
      onTap: () {
        controller.onItemTapped(index);
        controller.pageController.jumpToPage(index);
      },
      borderRadius: BorderRadius.circular(30),
      splashColor: AppColor.appColorPink.withOpacity(0.3),
      radius: 50,
      child: customTab(
        text: text,
        isSelected: controller.selectedIndex.value == index,
      ),
    );
  }

  /// Builds the PageView widget to switch between pages
  Widget _buildPageView() {
    return NotificationListener<OverscrollNotification>(
      onNotification: (overscroll) {
        if (overscroll.overscroll > 0) {
          controller.pageController.jumpToPage(controller.selectedIndex.value);
          return true;
        }
        return false;
      },
      child: PageView(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.selectedIndex.value =
              index; // Sync selectedIndex with PageView
        },
        children: const [
          LikesPage(),
          SuperLikes(),
          CommentsPage(),
        ],
      ),
    );
  }
}

// import 'package:ability_amore/app/modules/match_screen/view/widgets/custom_tabs.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../utils/constants/app_text.dart';
// import '../../../../utils/constants/application_colors.dart';
// import '../widgets/comments.dart';
// import '../widgets/likes.dart';
// import '../widgets/super_likes.dart';
// import '../../controller/match_controller.dart';
//
// class MatchScreen extends StatelessWidget {
//   final controller = Get.put(MatchController());
//   final PageController _pageController = PageController();
//   MatchScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           elevation: 0,
//           centerTitle: true,
//           title: const Text(AppText.matches),
//           titleTextStyle: GoogleFonts.libreBaskerville(
//             color: AppColor.appColorPink,
//             fontSize: width * 0.071,
//             fontWeight: FontWeight.bold,
//           ),
//           bottom: PreferredSize(
//             preferredSize: Size.fromHeight(height * 0.07),
//             child: Obx(() => TabBar(
//                       dragStartBehavior: DragStartBehavior.start,
//                       dividerColor: Colors.transparent,
//                       indicatorSize: TabBarIndicatorSize.label,
//                       automaticIndicatorColorAdjustment: true,
//                       labelPadding: const EdgeInsets.symmetric(horizontal: 15.0),
//                       // onTap: (index) {
//                       //   controller.onItemTapped(index);
//                       //   _pageController.jumpToPage(index); // Change page programmatically
//                       // },
//                       tabs: [
//                         InkWell(
//                           onTap: () {
//                             controller.onItemTapped(0);
//                             _pageController.jumpToPage(0);
//                           },
//                           borderRadius: BorderRadius.circular(30),
//                           // Adjust radius here
//                           splashColor: AppColor.appColorPink.withOpacity(0.3),
//                           radius: 50,
//                           // Customize the radius of the tap effect here
//                           child: customTab(
//                             text: AppText.likes,
//                             isSelected: controller.selectedIndex.value == 0,
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () {
//                             controller.onItemTapped(1);
//                             _pageController.jumpToPage(1);
//                           },
//                           borderRadius: BorderRadius.circular(30),
//                           splashColor: AppColor.appColorPink.withOpacity(0.3),
//                           radius: 50,
//                           child: customTab(
//                             text: AppText.superLikes,
//                             isSelected: controller.selectedIndex.value == 1,
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () {
//                             controller.onItemTapped(2);
//                             _pageController.jumpToPage(2);
//                           },
//                           borderRadius: BorderRadius.circular(30),
//                           splashColor: AppColor.appColorPink.withOpacity(0.3),
//                           radius: 50,
//                           child: customTab(
//                             text: AppText.comments,
//                             isSelected: controller.selectedIndex.value == 2,
//                           ),
//                         ),
//                       ],
//                       indicator: BoxDecoration(
//                         color: Colors.transparent,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       indicatorWeight: 2.0,
//                       labelColor: Colors.white,
//                       unselectedLabelColor: AppColor.appColorPink,
//                       indicatorColor: Colors.transparent,
//                     )
//
//                 ),
//           ),
//         ),
//         body: Padding(
//           padding: EdgeInsets.only(
//             top: Get.height * 0.015,
//             left: Get.width * 0.015,
//             right: Get.width * 0.015,
//           ),
//           child: NotificationListener<OverscrollNotification>(
//             onNotification: (overscroll) {
//               if (overscroll.overscroll > 0) {
//
//                 _pageController.jumpToPage(controller.selectedIndex.value);
//                 return true;
//               }
//               return false;
//             },
//             child: PageView(
//               controller: _pageController,
//               onPageChanged: (index) {
//                 print('uuuuuu');
//                 controller.selectedIndex.value = index;
//               },
//               children: [
//                 LikesPage(),
//                 SuperLikes(),
//                 CommentsPage(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
