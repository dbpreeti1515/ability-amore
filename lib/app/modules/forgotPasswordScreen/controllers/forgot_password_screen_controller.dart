import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ForgotPasswordScreenController extends GetxController {
 TextEditingController emailController = TextEditingController();
RxBool isLoading = false.obs;

Future<void> forgotPassword() async {
    isLoading.value = true;
    try {
      FirebaseAuthService().sendPasswordResetEmail(emailController.text).then((value) {
        MySnackBar.showSuccess(message: 'Password reset email sent successfully.');
        isLoading.value = false;
      }).catchError((e){
        MySnackBar.showError(message: e.toString());
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showError(message: e.toString());
      isLoading.value = false;
    }
  }
}
