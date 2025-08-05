import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_screen_controller.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_screen_controller.dart';

class NotificationScreenView extends GetView<NotificationScreenController> {
  NotificationScreenView({super.key});

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new_outlined, size: width * 0.05),
        ),
        centerTitle: true,
        title: Text(
          'Notification',
          style:
              TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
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
              (value) => _updateNotificationSetting(
                controller.newMatchNotifications,
                value,
                (user) => user.copyWith(newMatchNotification: value),
              ),
            ),
            buildSwitchTile(
              'Message Notifications',
              controller.messageNotifications,
              width,
              (value) => _updateNotificationSetting(
                controller.messageNotifications,
                value,
                (user) => user.copyWith(messageNotification: value),
              ),
            ),
            buildSwitchTile(
              'Push Notifications',
              controller.pushNotifications,
              width,
              (value) => _updateNotificationSetting(
                controller.pushNotifications,
                value,
                (user) => user.copyWith(pushNotification: value),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateNotificationSetting(
    RxBool notificationType,
    bool value,
    UserModel Function(UserModel) updateModel,
  ) async {
    notificationType.value = value; // Immediately update the switch's state
    final userData = controller.userData.value;

    if (userData != null) {
      final updatedUser = updateModel(userData);
      controller.userData.value = updatedUser;
      controller.userData.refresh();

      await _firestore
          .collection('users')
          .doc(userData.uid)
          .set(updatedUser.toMap());
      controller.userController.loadCurrentUser();
    }
  }

  Widget buildSwitchTile(
    String title,
    RxBool switchValue,
    double width,
    void Function(bool) onChanged,
  ) {
    return Obx(() => SwitchListTile(
          title: Text(
            title,
            style:
                TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.038),
          ),
          value: switchValue.value,
          onChanged: onChanged,
          activeColor: Colors.pink,
          contentPadding: EdgeInsets.zero,
        ));
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/notification_screen_controller.dart';
//
// class NotificationScreenView extends GetView<NotificationScreenController> {
//   NotificationScreenView({super.key});
//
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back_ios_new_outlined,
//             size: width * 0.05,
//           ),
//         ),
//         centerTitle: true,
//         title: Text(
//           'Notification',
//           style:
//               TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: Column(
//           children: [
//             const Divider(),
//             buildSwitchTile(
//               'New Match Notifications',
//               controller.newMatchNotifications,
//               width,
//               (value) async {
//                 controller.isLoading.value = true;
//                 controller.newMatchNotifications.value =
//                     controller.userData.value!.newMatchNotification;
//                 controller.userData.value = controller.userData.value!
//                     .copyWith(newMatchNotification: value);
//                 controller.userData.refresh();
//
//                 await _firestore
//                     .collection('users')
//                     .doc(controller.userData.value!.uid)
//                     .set(controller.userData.value!.toMap());
//                 controller.userController.loadCurrentUser();
//                 print(')))))))))))))))');
//               },
//             ),
//             buildSwitchTile(
//               'Message Notifications',
//               controller.messageNotifications,
//               width,
//               (value) async {
//                 controller.messageNotifications.value =
//                     controller.userData.value!.messageNotification;
//                 controller.userData.value = controller.userData.value!
//                     .copyWith(messageNotification: value);
//                 controller.userData.refresh();
//                 await _firestore
//                     .collection('users')
//                     .doc(controller.userData.value!.uid)
//                     .set(controller.userData.value!.toMap());
//                 controller.userController.loadCurrentUser();
//                 print(')))))))))))))))');
//               },
//             ),
//
//             buildSwitchTile(
//               'Push Notifications',
//               controller.pushNotifications,
//               width,
//               (value) async {
//                 print(value);
//                 controller.pushNotifications.value =
//                     controller.userData.value!.messageNotification;
//                 controller.userData.value = controller.userData.value!
//                     .copyWith(pushNotification: value);
//                 controller.userData.refresh();
//
//                 await _firestore
//                     .collection('users')
//                     .doc(controller.userData.value!.uid)
//                     .set(controller.userData.value!.toMap());
//                 controller.userController.loadCurrentUser();
//                 print(')))))))))))))))');
//               },
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
//
//
//
//
//   Widget buildSwitchTile(String title, RxBool switchValue, double width,
//       void Function(bool value) onChanged) {
//     return Obx(() => SwitchListTile(
//           title: Text(
//             title,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: width * 0.038,
//             ),
//           ),
//           value: switchValue.value,
//           onChanged: onChanged,
//
//           activeColor: Colors.pink,
//           contentPadding: EdgeInsets.symmetric(vertical: width * 0.00),
//         ));
//   }
// }
