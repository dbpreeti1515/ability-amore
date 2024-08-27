import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/constants/list.dart';
import '../../../../widgets/user_card_widget.dart';
class SuperLikes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GridView.builder(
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
        return InkWell(
            onTap: (){
              Get.toNamed(Routes.USER_DETAIL_SCREEN);
            },
            child: UserCard( user: user));
      },
    );
  }
}