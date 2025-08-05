import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EamilVerifactionScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();
  RxBool isLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void onInit() {
    super.onInit();
    emailController.text = Get.arguments;
  }

  Future resendEmailVerification()async{
    try{
      isLoading.value = true;
      FirebaseAuthService().sendEmailVerificationAndCheck(resend: true).then((value) {
        isLoading.value = false;
        MySnackBar.showSuccess(message: "Email sent successfully");
      }).catchError((e){
        MySnackBar.showError(message: e.toString());
        isLoading.value = false;
      });
    }catch(e){
      isLoading.value = false;
    }




  }
}
