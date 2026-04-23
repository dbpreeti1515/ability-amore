import 'package:ability_amore/app/modules/profile/controllers/profile_controller.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../routes/app_pages.dart';
import '../controllers/setting_scrren_controller.dart';

class SettingScrrenView extends GetView<SettingScrrenController> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          'Settings',
          textAlign: TextAlign.center,
        ),
        // leadingWidth: width * 0.3,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: width * 0.05,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        titleTextStyle: GoogleFonts.libreBaskerville(
          color: Colors.pink,
          fontSize: width * 0.071,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.04, vertical: height * 0.01),
          child: Column(
            children: [
              Divider(
                color: Colors.grey.shade300,
              ),


              Obx(
                () {
                  if (Get.find<ProfileController>().isUserPlatinum.value) {
                    return const SizedBox();
                  } else {
                    return InkWell(
                        onTap: () {
                          Get.toNamed(Routes.SUBSCRIPTION_SCREEN);
                        },
                        child: _buildUpgradeSection(context, height, width));
                  }
                },
              ),
              _buildSettingsOption(context, height, width,
                  icon: Icons.location_on_outlined,
                  title: 'Discovery Preferences', onTap: () {
                Get.toNamed(Routes.DISCOVERY_PREFERENCES_SCREEN);
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.lock_outline,
                  title: 'Profile Privacy', onTap: () {
                Get.toNamed(Routes.PROFILE_PRIVACY_SCREEN);
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.security_outlined,
                  title: 'Account & Security', onTap: () {
                Get.toNamed(Routes.ACCOUNT_AND_SECURITY_SCREEN);
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.notifications_outlined,
                  title: 'Notification', onTap: () {
                Get.toNamed(Routes.NOTIFICATION_SCREEN);
              }),
              Obx(() {
                final userData = Get.find<ProfileController>().currentUserData.value;
                final optIn = userData?.marketingOptIn ?? false;
                return ListTile(
                  leading: Icon(Icons.email_outlined, color: Colors.black, size: height * 0.03),
                  title: Text(
                    'Marketing Emails',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w600),
                  ),
                  trailing: Switch(
                    value: optIn,
                    activeColor: AppColor.appColorPink,
                    onChanged: (bool value) {
                      if (userData != null) {
                        Get.find<SettingScrrenController>().updateMarketingPref(value, userData.uid);
                      }
                    },
                  ),
                );
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.star_border, title: 'Subscription', onTap: () {
                Get.toNamed(Routes.SUBSCRIPTION_SCREEN);
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.color_lens_outlined,
                  title: 'App Appearance', onTap: () {
                Get.toNamed(Routes.APP_APPEARANCE_SCREEN);
              }),


              _buildSettingsOption(context, height, width,
                  icon: Icons.video_collection_outlined,
                  title: 'Video Tutorial', onTap: () {
                    Get.toNamed(Routes.VIDEO_PLAYER);
                  }),
              // _buildSettingsOption(context, height, width,
              //     icon: Icons.sync_alt,
              //     title: 'Third Party Integrations',
              //     onTap: () {
              //       Get.toNamed(Routes.THIRD_PARTY_INTEGRATION_SCREEN);
              //     }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.help_outline, title: 'Help & Support', onTap: () {
                Get.toNamed(Routes.HELP_SUPPORT_SCREEN);
              }),
              _buildSettingsOption(context, height, width,
                  icon: Icons.logout,
                  title: 'Logout',
                  textColor: Colors.red, onTap: () {
                FirebaseAuthService().signOutFromGoogle().then((value) {
                  Get.offAllNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
                }).catchError((e) {
                  MySnackBar.showError(message: e.toString());
                });
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpgradeSection(
      BuildContext context, double height, double width) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.02),
      padding: EdgeInsets.all(height * 0.02),
      decoration: BoxDecoration(
        color: AppColor.yellowDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.star,
                  color: AppColor.appColorDartPink, size: width * 0.06)),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upgrade Membership Now!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: width * 0.045,
                  ),
                ),
                SizedBox(height: height * 0.005),
                Text(
                  'Complete your profile to experience the best dating experience and better matches!',
                  style: TextStyle(
                      color: Colors.black54,
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios,
              color: Colors.black, size: height * 0.025),
        ],
      ),
    );
  }

  Widget _buildSettingsOption(
    BuildContext context,
    double height,
    double width, {
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    Color textColor = Colors.black,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black, size: height * 0.03),
      title: Text(
        title,
        style: TextStyle(
            color: textColor,
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          color: Colors.black, size: height * 0.025),
      onTap: onTap,
    );
  }
}
