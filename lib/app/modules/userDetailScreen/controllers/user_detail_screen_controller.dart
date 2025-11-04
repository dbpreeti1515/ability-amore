import 'dart:convert';

import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
class UserDetailScreenController extends GetxController {
  final PageController imageController = PageController();
  var imagePage = 0.obs;
  void setCurrentPage(int index) {
    imagePage.value = index;
  }
  RxBool isLoading = false.obs;
  Rx<UserModel?> currentUserData = Rx<UserModel?>(null);
  RxString from = ''.obs;

  RxString currentUserProfileImage = ''.obs;
  // Observable UserModel
  @override
  void onInit() {
    super.onInit();
    getCurrentUser();
    // currentUserData.value = Get.arguments['userData'] as UserModel;
    // from = Get.arguments['from'];
  }
  // final List<String> images = [
  //   'assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/dummyImages/Frame 48095569.png',
  //   'assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/dummyImages/Frame 48095569.png'
  // ];

  Future sendNotification(
      {required String fcmToken,
        required String userId,
        required String messageContent


      }) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
          'POST', Uri.parse('https://abilityapp.vercel.app/send-notification'));


      request.body = json.encode({
        "token": fcmToken,
        "userId": userId,
        "notificationType": "message",
        "messageContent": messageContent
      });



      request.headers.addAll(headers);
      print("22222222222222222");

      http.StreamedResponse response = await request.send();
      print("-----------------------------++++++++++++++++++");

      if (response.statusCode == 200) {
        print(await response.stream.bytesToString());
      } else {
        print(response.reasonPhrase);
      }
    } catch (e) {
      print(e.toString());
      print(
          '{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{P}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}');
    }
  }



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




  Rx<UserModel?> logInUser = Rx<UserModel?>(null);

  UserRepository userRepository = UserRepository();


  Future<void> getCurrentUser() async {
    try {
      await userRepository.getCurrentUser().then((value) {
        print('User profile fetched successfully');
        print(value);
        print('||||||||||||||||||||||||||||||||');
        logInUser.value = value;
        currentUserProfileImage.value = value!.profilePhotoUrls[0];
        print('User profile updated successfully');
      }).catchError((e) {
        print('Error updating user profile: $e');
      });
    } catch (e) {
      print('Error updating user profile: $e');
    }
  }

}
