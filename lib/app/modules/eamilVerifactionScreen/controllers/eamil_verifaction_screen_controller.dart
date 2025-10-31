import 'dart:async';

import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EamilVerifactionScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();
  RxBool isLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// 🔹 Resend cooldown variables
  RxBool canResend = true.obs;
  RxInt resendCooldown = 0.obs;

  /// 🔹 Check verification cooldown
  RxBool canCheckVerification = true.obs; // prevent spamming
  RxInt checkCooldown = 0.obs;

  @override
  void onInit() {
    super.onInit();
    emailController.text = Get.arguments;
  }

  /// 🔹 Check if email is verified (with spam protection)
  Future<void> checkIfEmailVerified() async {
    if (!canCheckVerification.value) {
      MySnackBar.showError(
        message:
        "Please wait $checkCooldown seconds before checking again.",
      );
      return;
    }

    try {
      isLoading.value = true;
      canCheckVerification.value = false;
      checkCooldown.value = 5; // 5-second cooldown (adjust as needed)

      /// Start cooldown timer for spam prevention
      _startCheckCooldownTimer();

      User? user = FirebaseAuth.instance.currentUser;
      await user?.reload();
      user = FirebaseAuth.instance.currentUser;

      if (user?.emailVerified ?? false) {
        MySnackBar.showSuccess(message: "Email verified successfully!");
        FirebaseAuthService.isVerified = true;
      } else {
        MySnackBar.showError(
            message: "Email not verified yet. Please check your inbox.");
      }
    } catch (e) {
      MySnackBar.showError(message: e.toString());
    } finally {
      // isLoading.value = false;
    }
  }

  /// 🔹 Function to handle resend email with cooldown validation
  Future<void> resendEmailVerification() async {
    if (!canResend.value) {
      MySnackBar.showError(
        message:
        "Please wait $resendCooldown seconds before resending again.",
      );
      return;
    }

    try {
      canResend.value = false;
      resendCooldown.value = 60; // 30-second cooldown

      await FirebaseAuthService().sendEmailVerificationAndCheck(resend: true);
      MySnackBar.showSuccess(
          message: "Verification email re-sent successfully!");
      _startResendCooldownTimer();
    } catch (e) {
      MySnackBar.showError(message: e.toString());
      canResend.value = true;
    } finally {
    }
  }

  /// 🔹 Countdown timer logic for resend
  void _startResendCooldownTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendCooldown.value > 0) {
        resendCooldown.value--;
      } else {
        timer.cancel();
        canResend.value = true;
      }
    });
  }

  /// 🔹 Countdown timer logic for check button
  void _startCheckCooldownTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (checkCooldown.value > 0) {
        checkCooldown.value--;
      } else {
        timer.cancel();
        canCheckVerification.value = true;
        isLoading.value = false;

      }
    });
  }
}

// class EamilVerifactionScreenController extends GetxController {
//   TextEditingController emailController = TextEditingController();
//   RxBool isLoading = false.obs;
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   @override
//   void onInit() {
//     super.onInit();
//     emailController.text = Get.arguments;
//   }
//
//
//   Future resendEmailVerification()async{
//     try{
//       isLoading.value = true;
//       FirebaseAuthService().sendEmailVerificationAndCheck(resend: true).then((value) {
//         isLoading.value = false;
//       }).catchError((e){
//         MySnackBar.showError(message: e.toString());
//         isLoading.value = false;
//       });
//     }catch(e){
//       isLoading.value = false;
//     }
//
//   }
// }
