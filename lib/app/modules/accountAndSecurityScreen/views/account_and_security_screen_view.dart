import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/widgets/commanAppBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/account_and_security_screen_controller.dart';
class AccountAndSecurityScreenView extends GetView<AccountAndSecurityScreenController> {
  const AccountAndSecurityScreenView({super.key});




  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Scaffold(
          appBar: CommonAppBar(title: 'Account & Security',),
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
                  controller.changePassword();
                  // Get.toNamed(Routes.CHANGE_PASSWORD_SCREEN);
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


                  controller.deleteAccount();
                  // Handle the tap for deleting account
                },
              ),
            ],
          ),
        ),
        Obx(() => controller.isLoading.value
            ? Container(
          width: width,
          height: height,
          color: Colors.black.withOpacity(0.5),
          child: Center(
            child: CircularProgressIndicator(
              color: AppColor.appColorDartPink,
              strokeWidth: width * 0.0025,
            ),
          ),
        )
            : const SizedBox()),

      ],
    );
  }
}
// Divider(thickness: 1, height: height * 0.01),
// ListTile(
//   title: Text(
//     'Deactivate Account',
//     style: TextStyle(
//       fontWeight: FontWeight.bold,
//       fontSize: width * 0.045,
//     ),
//   ),
//   subtitle: Text(
//     'Temporarily hide your profile. Easily reactivate when you\'re ready.',
//     style: TextStyle(
//       fontSize: width * 0.035,
//     ),
//   ),
//   trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05),
//   onTap: () {
//     // Handle the tap for deactivating account
//   },
// ),