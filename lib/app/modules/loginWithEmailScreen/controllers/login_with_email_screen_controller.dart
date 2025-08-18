import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginWithEmailScreenController extends GetxController {
  var isLoading = false.obs;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Future<void> loginWithEmailPassword() async {
    isLoading.value = true;
    bool appStatus = await _getAppStatus();
    try {
      FirebaseAuthService().loginWithEmail(
          emailController.text, passwordController.text).then((value) {
        isLoading.value = false;
      }).onError((error, stackTrace) {
        isLoading.value = false;
        MySnackBar.showError(message: error.toString());
      });
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<bool> _getAppStatus() async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('AppStatus')
          .doc('AppStatus')
          .get();

      if (snapshot.exists) {
        bool appStatus = snapshot['Active'] ?? false;
        print('AppStatus fetched: $appStatus'); // Printing the appStatus
        return appStatus;
      } else {
        print('AppStatus document does not exist');
        return false;
      }
    } catch (e) {
      print('Error fetching appStatus: $e');
      return false;
    }
  }

}
