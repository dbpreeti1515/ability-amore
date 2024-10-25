import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class ProfilePrivacyScreenController extends GetxController {
  var isVisible = false.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future toggleVisibility(bool value) async {
    print("{}{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{");
    userData.value = userData.value!.copyWith(profileVisibility: value);
    await _firestore
        .collection('users')
        .doc(userData.value!.uid)
        .set(userData.value!.toMap());

    userController.loadCurrentUser();
    print(')))))))))))))))');
  }

  GlobalUserController userController = Get.find<GlobalUserController>();
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel

  void bindCurrentUser() {
    ever(userController.currentUser, (user) {
      userData.value = user;
      userData
          .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
    });
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;

    bindCurrentUser();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchUserData();
  }
}
