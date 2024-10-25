import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_screen_controller.dart';
class NotificationScreenView extends GetView<NotificationScreenController> {
  const NotificationScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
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
        title:  Text('Notification',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          children: [
            const Divider(),
            buildSwitchTile(
              'New Match Notifications',
              controller.newMatchNotifications,
              width,
            ),
            buildSwitchTile(
              'Message Notifications',
              controller.messageNotifications,
              width,
            ),
            // buildSwitchTile(
            //   'Likes & Super Likes',
            //   controller.likesAndSuperLikes,
            //   width,
            // ),
            // buildSwitchTile(
            //   'Activity Reminders',
            //   controller.activityReminders,
            //   width,
            // ),
            // buildSwitchTile(
            //   'Promotional Notifications',
            //   controller.promotionalNotifications,
            //   width,
            // ),
            // buildSwitchTile(
            //   'Safety and Privacy Alerts',
            //   controller.safetyAndPrivacyAlerts,
            //   width,
            // ),
            buildSwitchTile(
              'Push Notifications',
              controller.pushNotifications,
              width,
            ),
            // buildSwitchTile(
            //   'Email Notifications',
            //   controller.emailNotifications,
            //   width,
            // ),
            // buildSwitchTile(
            //   'SMS Notifications',
            //   controller.smsNotifications,
            //   width,
            // ),
            // buildSwitchTile(
            //   'In-App Notifications',
            //   controller.inAppNotifications,
            //   width,
            // ),
          ],
        ),
      ),
    );
  }
  Widget buildSwitchTile(String title, RxBool switchValue, double width) {
    return Obx(() => SwitchListTile(
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.038,),),
      value: switchValue.value,
      onChanged: (value) {
        switchValue.value = value;
      },
      activeColor: Colors.pink,
      contentPadding: EdgeInsets.symmetric(vertical: width * 0.00),
    ));
  }
}