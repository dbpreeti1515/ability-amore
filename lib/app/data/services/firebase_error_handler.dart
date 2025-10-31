// lib/app/utils/firebase/firebase_error_handler.dart

import 'dart:async';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

class FirebaseErrorHandler {
  /// 🔹 Handles FirebaseAuthException codes (Authentication)
  static void handleFirebaseAuthError(FirebaseAuthException e) {
    String message;

    switch (e.code) {
      case 'invalid-email':
        message = "The email address format is invalid.";
        break;
      case 'user-disabled':
        message = "Your account has been disabled. Please contact support.";
        break;
      case 'user-not-found':
        message = "No account found with this email address.";
        break;
      case 'wrong-password':
        message = "Incorrect password. Please try again.";
        break;
      case 'email-already-in-use':
        message = "This email is already registered.";
        break;
      case 'weak-password':
        message = "Your password is too weak. Please use a stronger one.";
        break;
      case 'requires-recent-login':
        message = "Please reauthenticate before performing this action.";
        break;
      case 'invalid-verification-code':
        message = "Invalid verification code. Please try again.";
        break;
      case 'invalid-verification-id':
        message = "Invalid verification ID. Please try again.";
        break;
      case 'captcha-check-failed':
        message =
        "Failed to verify human check. Please retry the CAPTCHA verification.";
        break;
      case 'missing-client-identifier':
        message =
        "Missing client identifier. Please reinstall or update the app.";
        break;
      case 'too-many-requests':
        message =
        "Too many attempts detected. Please wait a few minutes before trying again.";
        break;
      case 'operation-not-allowed':
        message =
        "This sign-in method is currently disabled. Contact support for help.";
        break;
      case 'app-not-authorized':
        message =
        "This app is not authorized to use Firebase Authentication. Verify your Firebase configuration.";
        break;
      case 'network-request-failed':
        message =
        "Network error. Please check your internet connection and try again.";
        break;
      case 'quota-exceeded':
        message =
        "The project's quota has been exceeded. Please try again later.";
        break;
      case 'invalid-recipient-email':
        message = "Invalid recipient email address.";
        break;
      case 'missing-android-pkg-name':
        message = "Missing Android package name in your Firebase setup.";
        break;
      case 'missing-continue-uri':
        message = "Missing continue URL in your Firebase configuration.";
        break;
      case 'missing-ios-bundle-id':
        message = "Missing iOS bundle ID in your Firebase configuration.";
        break;
      case 'expired-action-code':
        message =
        "The verification link has expired. Please request a new verification email.";
        break;
      case 'invalid-action-code':
        message = "Invalid or malformed verification link.";
        break;
      case 'invalid-credential':
        message =
        "Invalid authentication credential. Please log in again to continue.";
        break;
      default:
        message = e.message ?? "An unexpected authentication error occurred.";
    }

    debugPrint(
        "🔥 [FirebaseAuthException] Code: ${e.code}\nMessage: ${e.message}");
    MySnackBar.showError(message: message);
  }

  /// 🔹 Handles FirebaseFirestoreException codes (Database)
  static void handleFirestoreError(FirebaseException e) {
    String message;

    switch (e.code) {
      case 'aborted':
        message = "The operation was aborted. Please try again.";
        break;
      case 'already-exists':
        message = "The document already exists.";
        break;
      case 'cancelled':
        message = "The operation was cancelled.";
        break;
      case 'data-loss':
        message = "Data loss occurred. Please contact support.";
        break;
      case 'deadline-exceeded':
        message = "The operation took too long. Try again later.";
        break;
      case 'failed-precondition':
        message =
        "A precondition for this request was not met. Please refresh and try again.";
        break;
      case 'internal':
        message = "An internal Firestore error occurred.";
        break;
      case 'invalid-argument':
        message = "Invalid data or parameters were provided.";
        break;
      case 'not-found':
        message = "The requested document was not found.";
        break;
      case 'out-of-range':
        message = "The query is out of range.";
        break;
      case 'permission-denied':
        message = "You don't have permission to perform this action.";
        break;
      case 'resource-exhausted':
        message = "Firestore resource limit reached. Please try later.";
        break;
      case 'unauthenticated':
        message = "You need to be logged in to perform this action.";
        break;
      case 'unavailable':
        message = "Firestore is temporarily unavailable. Please try again.";
        break;
      case 'unimplemented':
        message = "This operation is not supported or implemented yet.";
        break;
      case 'unknown':
        message = "An unknown Firestore error occurred.";
        break;
      default:
        message = e.message ?? "An unexpected Firestore error occurred.";
    }

    debugPrint(
        "🔥 [FirebaseFirestoreException] Code: ${e.code}\nMessage: ${e.message}");
    MySnackBar.showError(message: message);
  }

  /// 🔹 Handles FirebaseStorageException codes (File uploads/downloads)
  static void handleStorageError(FirebaseException e) {
    String message;

    switch (e.code) {
      case 'canceled':
        message = "The upload or download operation was canceled.";
        break;
      case 'unauthorized':
        message =
        "You don't have permission to access this file. Please log in again.";
        break;
      case 'unknown':
        message = "An unknown storage error occurred.";
        break;
      case 'invalid-checksum':
        message =
        "File integrity check failed. The uploaded file may be corrupted.";
        break;
      case 'object-not-found':
        message = "The requested file does not exist in storage.";
        break;
      case 'quota-exceeded':
        message =
        "Storage quota exceeded for this project. Please try again later.";
        break;
      default:
        message = e.message ?? "An unexpected storage error occurred.";
    }

    debugPrint(
        "🔥 [FirebaseStorageException] Code: ${e.code}\nMessage: ${e.message}");
    MySnackBar.showError(message: message);
  }

  /// 🔹 Handles generic or timeout errors (Non-Firebase)
  static void handleGeneralError(dynamic e) {
    if (e is FirebaseAuthException) {
      handleFirebaseAuthError(e);
    } else if (e is FirebaseException) {
      // Firestore or Storage
      if (e.plugin == 'cloud_firestore') {
        handleFirestoreError(e);
      } else if (e.plugin == 'firebase_storage') {
        handleStorageError(e);
      } else {
        debugPrint("🔥 [FirebaseException] ${e.plugin}: ${e.message}");
        MySnackBar.showError(
            message: e.message ?? "An unexpected Firebase error occurred.");
      }
    } else if (e is TimeoutException) {
      debugPrint("⏰ TimeoutException: $e");
      MySnackBar.showError(
          message:
          "The operation timed out. Please check your connection and try again.");
    } else {
      debugPrint("⚠️ General Exception: $e");
      MySnackBar.showError(
          message: "An unexpected error occurred. Please try again later.");
    }
  }
}
