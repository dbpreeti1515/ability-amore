import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/widgets/user_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/newconnection_screen_controller.dart';

class NewconnectionScreenView extends GetView<NewconnectionScreenController> {
  const NewconnectionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.newConnectionList.assignAll(Get.arguments);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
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
          'New Connection',
          style:
              TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.71,
        ),
        itemCount: controller.newConnectionList.value.length,
        itemBuilder: (context, index) {
          UserModel user = controller.newConnectionList[index];

          // final user = controller.newConnectionList[index];
          return InkWell(
              onTap: () {
                controller.createChatRoom(user.uid, user.name);
              },
              child: UserCard(user: user));
        },
      ),
    );
  }
}
