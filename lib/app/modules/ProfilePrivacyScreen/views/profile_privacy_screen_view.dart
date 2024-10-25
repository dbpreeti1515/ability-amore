import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/widgets/commanAppBar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_privacy_screen_controller.dart';

class ProfilePrivacyScreenView extends GetView<ProfilePrivacyScreenController> {
  const ProfilePrivacyScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Profile Privacy',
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

                value: controller.userData.value!.profileVisibility,
                // Bind the switch to the controller's state
                onChanged: controller.toggleVisibility,
                // Handle changes with the controller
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
            trailing: controller.userData.value!.profileVerification
                ? Icon(Icons.verified, color: Colors.pink, size: width * 0.06)
                : null,
            onTap: () {
              // Handle the tap for profile verification
            },
          ),


          Divider(thickness: 1, height: height * 0.01),
          ListTile(
            title: Text(
              'Blocked Users ${controller.userData.value!.blockedUsers.length}',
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
              Get.toNamed(Routes.BLOCKED_USER_SCREEN,arguments: controller.userData.value);
              // Handle the tap to view blocked users
            },
          ),
        ],
      ),
    );
  }
}
