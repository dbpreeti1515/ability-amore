import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginWithEmailScreenController extends GetxController {
  var isLoading = false.obs;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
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

  Future<void> appleLogin() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      final userCredential =
      await FirebaseAuth.instance.signInWithCredential(oauthCredential);
      final User? user = userCredential.user;

      if (user != null) {
        String? deviceToken = await FirebaseMessaging.instance.getToken();

        // Check if already available in Firestore Users collection
        final userDoc = await _db.collection("Users").doc(user.uid).get();

        if (userDoc.exists) {
          // Existing User -> go to Home screen
          Get.offAllNamed('/home');
        } else {
          // New User -> create user document
          await _db.collection("Users").doc(user.uid).set({
            "email": user.email,
            "first_name": appleCredential.givenName ?? "",
            "last_name": appleCredential.familyName ?? "",
            "device_token": deviceToken,
            "apple_login": true,
            "status": true,
          });

          // Then route user to Complete Profile screen
          Get.offAllNamed('/complete-profile');
        }
      }
    } catch (e) {
      print('Error during Firebase authentication: $e');
      MySnackBar.showError(message: e.toString());
    }
  }

}
