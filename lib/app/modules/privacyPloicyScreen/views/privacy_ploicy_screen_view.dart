import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/privacy_ploicy_screen_controller.dart';

class PrivacyPloicyScreenView extends GetView<PrivacyPloicyScreenController> {
  const PrivacyPloicyScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile Privacy',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: width * 0.045,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: width * 0.06),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          Obx(() => SwitchListTile(
            title: Text(
              'Visibility',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            subtitle: Text(
              'Choose who can see your profile.',
              style: TextStyle(
                fontSize: width * 0.035,
              ),
            ),
            value: controller.isVisible.value, // Bind the switch to the controller's state
            onChanged: controller.toggleVisibility, // Handle changes with the controller
            activeColor: Colors.pink,
          )),
          Divider(thickness: 1, height: height * 0.01),
          ListTile(
            title: Text(
              'Profile Verification',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            subtitle: Text(
              'Verify your profile to gain more trust.',
              style: TextStyle(
                fontSize: width * 0.035,
              ),
            ),
            trailing: Icon(Icons.verified, color: Colors.pink, size: width * 0.06),
            onTap: () {
              // Handle the tap for profile verification
            },
          ),
          Divider(thickness: 1, height: height * 0.01),
          ListTile(
            title: Text(
              'Blocked Users (24)',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            subtitle: Text(
              'The people you blocked are displayed here.',
              style: TextStyle(
                fontSize: width * 0.035,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: width * 0.06),
            onTap: () {
              Get.toNamed(Routes.BLOCKED_USER_SCREEN);
              // Handle the tap to view blocked users
            },
          ),
        ],
      ),
    );
  }
}
