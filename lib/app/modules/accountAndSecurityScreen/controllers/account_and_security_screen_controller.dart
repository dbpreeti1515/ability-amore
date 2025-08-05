import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountAndSecurityScreenController extends GetxController {
  RxBool isLoading = false.obs;
  GlobalUserController userController = Get.find<GlobalUserController>();
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel

  void bindCurrentUser() {
    ever(userController.currentUser, (user) {
      userData.value = user;
      userData
          .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
    });
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;

    bindCurrentUser();
  }
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> changePassword() async {
    isLoading.value = true;
    try {
      FirebaseAuthService()
          .sendPasswordResetEmail(userData.value!.email)
          .then((value) {
        MySnackBar.showSuccess(
            message: 'Change Password link sent to your email.');
        isLoading.value = false;
      }).catchError((e) {
        MySnackBar.showError(message: e.toString());
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showError(message: e.toString());
      isLoading.value = false;
    }
  }


  Future<void> deleteAccount() async {
    bool confirmDelete = await Get.dialog(
      AlertDialog(
        title: Text('Delete Account'),
        content: Text('Are you sure you want to permanently delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmDelete == true) {
      try {
        isLoading.value = true; // Show loading indicator

        User? user = FirebaseAuth.instance.currentUser;
        if (user == null) throw Exception('User not found');

        // Prompt for re-authentication
        String email = user.email ?? '';
        String password = await _getPasswordFromUser();

        if (password.isNotEmpty) {
          // Re-authenticate the user
          AuthCredential credential = EmailAuthProvider.credential(email: email, password: password);
          await user.reauthenticateWithCredential(credential);

          // Proceed with account deletion after successful re-authentication
          await user.delete();
          await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
          Get.offAllNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
          MySnackBar.showSuccess(message: 'Account deleted successfully.');
        } else {
          MySnackBar.showError(message: 'Password is required to delete the account.');
        }
      } on FirebaseAuthException catch (e) {
        if (e.code == 'wrong-password') {
          MySnackBar.showError(message: 'Incorrect password. Unable to delete account.');
        } else {
          MySnackBar.showError(message: 'Failed to delete account. Please try again.');
        }
        print('Error during re-authentication or deletion: $e');
      } catch (e) {
        MySnackBar.showError(message: 'Failed to delete account. Please try again.');
        print('Error deleting account: $e');
      } finally {
        isLoading.value = false;
      }
    }
  }

// Function to prompt the user for password input
  Future<String> _getPasswordFromUser() async {
    String password = '';
    await Get.dialog(
      AlertDialog(
        title: Text('Re-enter Password'),
        content: TextField(
          obscureText: true,
          decoration: InputDecoration(hintText: 'Enter your password'),
          onChanged: (value) => password = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Submit'),
          ),
        ],
      ),
    );
    return password;
  }


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchUserData();
  }
}
