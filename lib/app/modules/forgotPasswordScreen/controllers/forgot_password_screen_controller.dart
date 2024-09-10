import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ForgotPasswordScreenController extends GetxController {
 TextEditingController emailController = TextEditingController();


Future<void> forgotPassword() async {
    try {
      FirebaseAuthService().sendPasswordResetEmail(emailController.text).then((value) {

        Get.snackbar('Success', 'Email sent successfully.');
      }).catchError((e){
        Get.snackbar('Error', e.toString());
      });
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
