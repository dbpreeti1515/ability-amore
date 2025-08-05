import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreenController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isSendingOtp = false.obs;
  TextEditingController phoneController = TextEditingController();
  String completePhoneNumber = '';
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      print('User signed out successfully.');
    } catch (e) {
      print('Error during sign out: ${e.toString()}');
      Get.snackbar('Error', 'Failed to sign out. Please try again.');
    }
  }
  // Method to send OTP to the provided phone number
  Future<void> loginWithOtp() async {
    signOut();
    String phoneNumber = completePhoneNumber;
    try {
      // Check if phone number is linked to an existing user
      // List<String> signInMethods = await _auth.fetchSignInMethodsForEmail(phoneNumber);

      // if (signInMethods.isEmpty) {
      //   // Phone number is not registered
      //   Get.snackbar('Error', 'Phone number is not registered.');
      //   return;
      // }

      // Proceed with OTP verification
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          try {
            // Sign in with the phone number credential
            await _auth.signInWithCredential(credential);
            print('User logged in successfully via auto-verification.');
            // Navigate to home screen or appropriate screen
            // Get.offAllNamed(Routes.HOME);
          } catch (e) {
            print('Error during sign-in with credential: ${e.toString()}');
            Get.snackbar('Sign-In Error', 'Failed to sign in. Please try again.');
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          print('Phone number verification failed: ${e.message}');
          Get.snackbar('Verification Failed', e.message ?? 'Phone verification failed');
        },
        codeSent: (String verificationId, int? resendToken) {
          // Navigate to OTP verification screen
          Get.toNamed(Routes.OTP_VERIFICATION_SCEEN, arguments: verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Auto retrieval timeout, please manually enter the OTP.');
        },
        timeout: const Duration(seconds: 60),
      );

    } catch (e) {
      print('Error during OTP login: ${e.toString()}');
      Get.snackbar('Error', 'Failed to log in with OTP. Please try again.');
    }
  }
}

// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
//
// class LoginScreenController extends GetxController {
//   // Method to send OTP to the provided phone number
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   var isSendingOtp = false.obs;
//   TextEditingController phoneController = TextEditingController();
//
//   Future<void> sendOtp() async {
//     String phoneNumber = phoneController.text.trim();
//
//     if (phoneNumber.isEmpty) {
//       Get.snackbar('Error', 'Please enter a valid phone number.');
//       return;
//     }
//
//     isSendingOtp.value = true;
//
//     try {
//       await _auth.verifyPhoneNumber(
//         phoneNumber: phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) async {
//           // Auto verification completed
//           await _auth.signInWithCredential(credential);
//           // Get.offAllNamed(Routes.HOME); // Navigate to home screen
//           print('User logged in successfully via auto-verification.');
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           print('Phone number verification failed: ${e.message}');
//           Get.snackbar('Verification Failed', e.message ?? 'Phone verification failed');
//         },
//         codeSent: (String verificationId, int? resendToken) {
//           // Navigate to OTP verification screen
//           Get.toNamed(Routes.OTP_VERIFICATION_SCEEN,arguments: verificationId);
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {
//         },
//       );
//     } catch (e) {
//       print('Error sending OTP: ${e.toString()}');
//       Get.snackbar('Error', 'Failed to send OTP. Please try again.');
//     } finally {
//       isSendingOtp.value = false;
//     }
//   }
//
// }
