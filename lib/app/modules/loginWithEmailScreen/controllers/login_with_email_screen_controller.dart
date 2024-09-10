import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginWithEmailScreenController extends GetxController {


  var isLoading = false.obs;

  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> loginWithEmailPassword() async {
    isLoading.value = true;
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

}
