import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/account_and_security_screen_controller.dart';

class AccountAndSecurityScreenView extends GetView<AccountAndSecurityScreenController> {
  const AccountAndSecurityScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Account & Security',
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
          ListTile(
            title: Text(
              'Change Password',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05),
            onTap: () {
              Get.toNamed(Routes.CHANGE_PASSWORD_SCREEN);
            },
          ),
          Divider(thickness: 1, height: height * 0.01),
          ListTile(
            title: Text(
              'Deactivate Account',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            subtitle: Text(
              'Temporarily hide your profile. Easily reactivate when you\'re ready.',
              style: TextStyle(
                fontSize: width * 0.035,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05),
            onTap: () {
              // Handle the tap for deactivating account
            },
          ),
          Divider(thickness: 1, height: height * 0.01),
          ListTile(
            title: Text(
              'Delete Account',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.red,
                fontSize: width * 0.045,
              ),
            ),
            subtitle: Text(
              'Permanently remove your profile and data from Stang. Proceed with caution.',
              style: TextStyle(
                fontSize: width * 0.035,
                color: Colors.black,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05, color: Colors.black),
            onTap: () {
              // Handle the tap for deleting account
            },
          ),
        ],
      ),
    );
  }
}
