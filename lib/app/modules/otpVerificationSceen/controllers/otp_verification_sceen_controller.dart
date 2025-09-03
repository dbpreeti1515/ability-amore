import 'dart:async';

import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpVerificationSceenController extends GetxController {
   var data = Get.arguments;
  String verificationId = '';
  String phoneNumber = '';
  int resendToken = 0;

  final TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Resend OTP management
  var isResending = false.obs;
  var resendCountdown = 30.obs; // Countdown timer for resend
  late Timer _timer;

RxBool isLoading = false.obs;
  // Method to verify the OTP entered by the user
  Future<void> verifyOTP() async {
    print("!!!!!!");
    isLoading.value  = true;
print(isLoading.value);
    try{
      String otp = otpController.text.trim();
      verificationId  = data['verificationId'];
      if(otpController.text.isNotEmpty) {
        FirebaseAuthService().verifyOTP(otp, verificationId).then((value) {
          MySnackBar.showSuccess(message: 'Phone verification Complete');
          Get.to(() => RegistrationScreenView());
          isLoading.value = false;

        }).catchError((e) {
          MySnackBar.showError(message: e.toString());
          isLoading.value = false;

        });
      }
      else{
        MySnackBar.showWarning(message: "Please Enter The OTP");
        isLoading.value = false;


      }


    }catch(e){}finally{
    }

  }

  Future<void> resendOTP() async {
     if (isResending.value) return;
     startResendCountdown();
    phoneNumber = data['phoneNumber'];
    int resendToken = data?['resendToken']??0;
    FirebaseAuthService().resendOtp(phoneNumber: phoneNumber, resendToken: resendToken).then((value) {
      MySnackBar.showToast(message: 'OTP sent successfully');
    }).catchError((e){
      MySnackBar.showError(message: e.toString());
    });

  }

  void startResendCountdown() {
    isResending.value = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendCountdown.value > 0) {
        resendCountdown.value--;
      } else {
        timer.cancel();
        isResending.value = false;
        resendCountdown.value = 30; // Reset countdown to 30 seconds
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    data = Get.arguments;
    verificationId = data['verificationId'];
    phoneNumber = data['phoneNumber'];
    resendToken = data?['resendToken'] ?? 0;
    startResendCountdown();
  }

  @override
  void onClose() {
    if (_timer.isActive) _timer.cancel();
    super.onClose();
  }
}

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class OtpVerificationSceenController extends GetxController {
//
//
//
//    String verificationId = Get.arguments;
//   final TextEditingController otpController = TextEditingController();
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//
//   // Method to verify the OTP entered by the user
//   Future<void> verifyOTP() async {
//     String smsCode = otpController.text.trim();
//
//     try {
//       // Create a PhoneAuthCredential with the code
//       PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: verificationId,
//         smsCode: smsCode,
//       );
//
//       // Link the phone number with the email account
//       await _auth.currentUser?.linkWithCredential(credential);
//       print('Phone number verified and linked to user.');
//
//       // Optionally navigate to a different screen after successful verification
//       Get.offAllNamed('/home'); // Example route, change as needed
//     } on FirebaseAuthException catch (e) {
//       print('Error during OTP verification: ${e.message}');
//       Get.snackbar('Verification Failed', e.message ?? 'OTP verification failed');
//     }
//   }
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     super.onInit();
//     verificationId = Get.arguments;
//   }
// }
