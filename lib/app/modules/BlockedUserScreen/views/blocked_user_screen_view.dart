import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/user_card_widget.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../profile/views/profile_screen.dart';
import '../controllers/blocked_user_screen_controller.dart';

class BlockedUserScreenView extends GetView<BlockedUserScreenController> {
  const BlockedUserScreenView({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Block Users',
          style:
              TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.blockedUsersList.value.isEmpty) {
          // Show 'No User Found' message if no users are found
          return SizedBox(
            height: height * 0.58,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/svg/icons/empty-box.svg',
                    width: width * 0.3,
                  ),
                  MySubHeadingText(
                    text: 'No User Found',
                    fontSize: width * 0.036,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),


                ],
              ),
            ),
          );
        } else {
          // Display the users in a grid view
          return GridView.builder(
            padding: const EdgeInsets.all(8.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.71,
            ),
            itemCount: controller.blockedUsersList.value.length,
            itemBuilder: (context, index) {
              final user = controller.blockedUsersList.value[index];
              return InkWell(
                onTap: () {
                  Get.toNamed(Routes.USER_DETAIL_SCREEN,
                      arguments: {'userData': user, 'from': 'Block'});
                },
                child: UserCard(user: user),
              );
            },
          );
        }
      }),
    );
  }
// Widget build(BuildContext context) {
//   final width = MediaQuery.sizeOf(context).width;
//   return Scaffold(
//     appBar: AppBar(
//       leading: IconButton(
//         onPressed: () {Get.back();},
//         icon: Icon(
//           Icons.arrow_back_ios_new_outlined,
//           size: width * 0.05,
//         ),
//       ),
//       centerTitle: true,
//       title:  Text('Block Users',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
//     ),
//
//     body: GridView.builder(
//     padding: const EdgeInsets.all(8.0),
//     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//       crossAxisCount: 2,
//       crossAxisSpacing: 10,
//       mainAxisSpacing: 10,
//       childAspectRatio: 0.71,
//     ),
//     itemCount: CommonList.superLikesUsers.length,
//     itemBuilder: (context, index) {
//       final user = CommonList.superLikesUsers[index];
//       return InkWell(
//           onTap: (){
//             Get.toNamed(Routes.USER_DETAIL_SCREEN);
//
//           },
//           // child: UserCard( user: user)
//       );
//     },
//         ),);
// }
}
