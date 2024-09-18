import 'package:ability_amore/app/widgets/user_card_widget.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/newconnection_screen_controller.dart';

class NewconnectionScreenView extends GetView<NewconnectionScreenController> {
  const NewconnectionScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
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
        title:  Text('New Connection',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),
      body: InkWell(
        onTap: (){
          Get.toNamed(Routes.USER_DETAIL_SCREEN);
        },
        child: GridView.builder(
          padding: const EdgeInsets.all(8.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.71,
          ),
          itemCount: CommonList.users.length,
          itemBuilder: (context, index) {
            final user = CommonList.users[index];
            // return UserCard( user: user);
          },
        ),
      ),
    );
  }
}
