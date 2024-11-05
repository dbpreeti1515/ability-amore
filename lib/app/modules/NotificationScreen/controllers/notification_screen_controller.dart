import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:get/get.dart';

class NotificationScreenController extends GetxController {
  final isLoading = false.obs;
  final newMatchNotifications = false.obs;
  final messageNotifications = false.obs;
  final pushNotifications = false.obs;

  final userController = Get.find<GlobalUserController>();
  final userData = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;
    newMatchNotifications.value = userData.value?.newMatchNotification ?? false;
    messageNotifications.value = userData.value?.messageNotification ?? false;
    pushNotifications.value = userData.value?.pushNotification ?? false;

    ever(userController.currentUser, (user) {
      userData.value = user;
      userData.refresh();
    });
  }
}


// import 'package:ability_amore/app/commanModels/userModel.dart';
// import 'package:ability_amore/app/global_controllers/globalUserController.dart';
// import 'package:get/get.dart';
//
// class NotificationScreenController extends GetxController {
//   RxBool isLoading = false.obs;
//   var newMatchNotifications = false.obs;
//   var messageNotifications = false.obs;
//   var pushNotifications = false.obs;
//   GlobalUserController userController = Get.find<GlobalUserController>();
//   Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel
//   void bindCurrentUser() {
//     ever(userController.currentUser, (user) {
//       userData.value = user;
//       userData
//           .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
//     });
//   }
//
//   Future<void> fetchUserData() async {
//     userData.value = userController.currentUser.value;
//     pushNotifications.value = userData.value!.pushNotification;
//     messageNotifications.value = userData.value!.messageNotification;
//     newMatchNotifications.value = userData.value!.newMatchNotification;
//     bindCurrentUser();
//   }
//
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     super.onInit();
//     fetchUserData();
//   }
// }
