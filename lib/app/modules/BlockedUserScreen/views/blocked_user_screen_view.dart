import 'package:ability_amore/app/modules/home/views/widgets/user_card.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/blocked_user_screen_controller.dart';
class BlockedUserScreenView extends GetView<BlockedUserScreenController> {
  const BlockedUserScreenView({super.key});
  @override

  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {Get.back();},
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title:  Text('Block Users',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),

      body: GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.71,
      ),
      itemCount: CommonList.superLikesUsers.length,
      itemBuilder: (context, index) {
        final user = CommonList.superLikesUsers[index];
        return UserCard( user: user);
      },
    ),);
  }
}
