import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserDetailScreenController extends GetxController {
  final PageController imageController = PageController();
  var imagePage = 0.obs;
  void setCurrentPage(int index) {
    imagePage.value = index;
  }
  Rx<UserModel?> currentUserData = Rx<UserModel?>(null);
  RxString from = ''.obs;
  // Observable UserModel
  @override
  void onInit() {
    super.onInit();
    // currentUserData.value = Get.arguments['userData'] as UserModel;
    // from = Get.arguments['from'];
  }
  final List<String> images = [
    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png',
    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png',
    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png'
  ];

  TextEditingController commentController =
      TextEditingController();
  Future commentOnPost(String imageId, String imageUrl) async {
    Get.back();
    try {
      await UserRepository().addCommentToImage(
              imageId: imageId,
              imageUrl: imageUrl,
              comment: commentController.text,
              targetUserId: currentUserData.value!.uid)
          .then((value) {
        commentController.clear();
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
      });
    } catch (e) {
      print('Error commenting on post: $e');
      MySnackBar.showToast(message: e.toString());

    }
  }
}
