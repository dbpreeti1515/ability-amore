import 'dart:async';
import 'package:ability_amore/app/data/services/callServiceInitializer.dart';
import 'package:ability_amore/app/data/services/pushNotification.dart';
import 'package:ability_amore/app/exception/exception.dart';
import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import '../data/services/firebase_error_handler.dart';


class FirebaseAuthService {
  RxBool? AppStatus;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<User?> getCurrentUser() async {
    return _auth.currentUser;
  }

  String deviceToken = '';

  FirebaseAuthService() {
    getDeviceToken();
  }

  Future getDeviceToken() async {
    deviceToken = await NotificationService().getToken();
  }

  Future<bool> isUserLoggedIn() async {
    try {
      User? user = _auth.currentUser;
      return user != null;
    } catch (e) {
      // Handle any unexpected errors
      MySnackBar.showError(
          message: 'Failed to check login status: ${e.toString()}');
      return false;
    }
  }

  Future<void> registerWithEmail(String email, String password) async {
    if (!isValidEmail(email)) {
      throw BadRequestException('The email address is not valid.');
    }
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception(e.toString());
    }
  }


  Future<void> checkIfEmailVerified() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      await user?.reload();
      user = FirebaseAuth.instance.currentUser;

      if (user?.emailVerified ?? false) {
        MySnackBar.showSuccess(message: "Email verified successfully!");

        // Continue your registration / next operation logic here

      } else {
        MySnackBar.showError(
          message: "Email not verified yet. Please check your inbox.",
        );
      }
    } catch (e) {
      MySnackBar.showError(message: e.toString());
    } finally {
    }
  }


  static bool isVerified = false;

  Future<void> sendEmailVerificationAndCheck({bool resend = false}) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('No user is currently logged in.');
      }
      print("&&&&&&&&&&&&&&U");
      if (!user.emailVerified) {
        print('(((((((object)))))))');
        await user.sendEmailVerification();
        MySnackBar.showSuccess(message: "Email sent successfully");

        if (!resend) {
          Get.toNamed(Routes.EAMIL_VERIFACTION_SCREEN, arguments: user.email);
        }

      }
      else {
        print('%%%%%%%%%%%%%%%%');
        if(resend) {
          MySnackBar.showError(message: 'Email is already verified');
        }
        return;
      }
      // bool isVerified = false;
      while (!isVerified) {
        print("}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}");
        print('Checking email verification status...');
        await Future.delayed(const Duration(seconds: 3)); // Wait before checking again
        // await user?.reload(); // Reload user data
        // user = FirebaseAuth.instance.currentUser; // Reload user object
        // isVerified = user?.emailVerified ?? false;
      }
      int retries = 0;
      const maxRetries = 20; // Adjust as needed

      while (!isVerified && retries < maxRetries) {
        await Future.delayed(const Duration(seconds: 3));
        retries++;
        // await user?.reload();
        // user = FirebaseAuth.instance.currentUser;
        // isVerified = user?.emailVerified ?? false;
      }

      if (!isVerified) {
        throw TimeoutException('Email verification timed out.');
      }
    }on FirebaseAuthException catch (e) {
      FirebaseErrorHandler.handleFirebaseAuthError(e);
    } catch (e) {
      FirebaseErrorHandler.handleGeneralError(e);
    }

//     catch (e) {
// print(e);
// print("@@@@");
//       MySnackBar.showToast(message: e.toString());
//
//       throw e;
//     }
  }

  Future<void> verifyPhoneNumber({String? phoneNumber}) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.currentUser?.linkWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          String userMessage = 'Verification failed due to an unknown error. Please try again.';

          Get.offAll(Routes.LOGIN_WITH_EMAIL_SCREEN);

          switch (e.code) {
            case 'invalid-phone-number':
              userMessage = 'The phone number you entered is not valid or incorrectly formatted.';
              break;

            case 'operation-not-allowed':
            // Usually means Phone Sign-in is disabled in the Firebase Console.
              userMessage = 'Phone sign-in is disabled. Please contact the app support team.';
              break;

            case 'quota-exceeded':
            // The daily limit for SMS messages has been reached.
              userMessage = 'We’ve hit our daily limit for sending SMS codes. Please try again tomorrow.';
              break;

            case 'unknown':
            // The 'unknown' code is often used when an error from the underlying
            // Google service occurs. We check the message for specific text.
              if (e.message?.contains('BILLING_NOT_ENABLED') ?? false) {
                // This is the error from your logs: requires a developer action.
                userMessage = 'SMS sending is currently inactive. Please contact the app developers.';
              } else if (e.message?.contains('Network Error') ?? false) {
                // Handle common network issues that manifest as 'unknown'
                userMessage = 'Please check your internet connection and try again.';
              }
              break;

            default:
            // Catch any other Firebase Auth error codes
              userMessage = 'Verification failed. Error code: ${e.code}. Please contact support.';
              // Log the full error to the console for developer debugging
              print('Firebase Phone Auth Error Code: ${e.code}');
              print('Firebase Phone Auth Error Message: ${e.message}');
              break;
          }

          // Display the clean, user-friendly message using your toast
          MySnackBar.showToast(message: userMessage);

          // Still throw the exception so you can log it with a crash reporting service like Crashlytics
          throw e;
        },
        codeSent: (String verificationId, int? resendToken) async {
          print(resendToken);
          print("!!!!!!!!!!!!!!!!!!!!!!!!323232!!!");
          await Get.toNamed(Routes.OTP_VERIFICATION_SCEEN, arguments: {
            'verificationId': verificationId,
            'phoneNumber': phoneNumber,
            'resendToken': resendToken
          });
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Auto-retrieval timeout: $verificationId');
        },
      );
    } on FirebaseAuthException catch (e) {
      FirebaseErrorHandler.handleFirebaseAuthError(e);
    } catch (e) {
      FirebaseErrorHandler.handleGeneralError(e);
    }

    // catch (e) {
    //
    //   print(e);
    //   throw e;
    // }
  }

  Future<void> verifyOTP(String otp, var verificationId) async {
    String smsCode = otp.trim();
    if (smsCode.isEmpty || smsCode.length != 6) {
      MySnackBar.showWarning(message: "Please Enter The OTP");
      return;
    }
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      await _auth.currentUser?.linkWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw e;
    } catch (e) {
      throw e;
    }
  }

  Future<void> resendOtp(
      {required String phoneNumber, required int? resendToken}) async
  {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.currentUser?.linkWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          throw e;
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Auto-retrieval timeout: $verificationId');
        },
        // forceResendingToken: resendToken,
        codeSent: (String verificationId, int? forceResendingToken) {},
      );
    } on FirebaseAuthException catch (e) {
      throw e;
    } catch (e) {
      throw e;
    }
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> updateFcmToken(String userId) async {
    await getDeviceToken();
    try {
      // Reference to the user document in Firestore
      DocumentReference userRef = _firestore.collection('users').doc(userId);
      // Update the FCM token field in the document
      await userRef.update({
        'fcmToken': deviceToken,
      });
      print('FCM token updated successfully!');
    } catch (e) {
      print('Error updating FCM token: $e');
    }
  }

  Future<void> loginWithEmail(
    String email,
    String password,
  ) async {
    if (!isValidEmail(email)) {
      throw BadRequestException('The email address is not valid.');
    }
    bool appstatus = await _getAppStatus();
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      User? user = userCredential.user;
      if (user != null) {
        sendEmailVerificationAndCheck().then((value) async {
          DocumentSnapshot userDoc = await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();
          if (userDoc.exists) {
            bool profileComplete = userDoc['profileComplete'] ??
                false; // Check the 'profileComplete' field
            if (profileComplete) {
              updateFcmToken(user.uid);
              // await CallServiceInitializer.initialize(
              //     user.uid, user.displayName ?? 'Guest',
              //     forceReinitialize: true);
              // initializeCallInvitationService(user.uid, user.displayName!);
              if(appstatus) {
                Get.offAllNamed(Routes.NAVIGATION_SCREEN);
              }
              else{
                Get.toNamed(Routes.temp_Bottom);
              }
            } else {
              Get.to(() => RegistrationScreenView());
            }
          } else {
            await saveUserToFirestore(user);
            Get.to(() => RegistrationScreenView());
          }
        });
      }
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception(e);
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
        AppStatus?.value = appStatus;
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

  Future<void> sendPasswordResetEmail(String email) async {
    if (!isValidEmail(email)) {
      throw BadRequestException('The email address is not valid.');
    }
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred.');
    }
  }

  Future<User?> signInWithGoogle() async {
    await getDeviceToken();
    bool appstatus = await _getAppStatus();
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null; // The user canceled the sign-in
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      User? user = userCredential.user;
      if (user != null) {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        if (userDoc.exists) {
          bool profileComplete = userDoc['profileComplete'] ??
              false; // Fetch the profileComplete field, default to false
          if (profileComplete) {
            updateFcmToken(user.uid);
            // await CallServiceInitializer.initialize(
            //     user.uid, user.displayName ?? 'Guest',
            //     forceReinitialize: true);

            // CallServiceInitializer(user.uid, user.displayName!);
            if(appstatus) {
              Get.offAllNamed(Routes.NAVIGATION_SCREEN);
            }
            else{
              Get.toNamed(Routes.temp_Bottom);
            }
          } else {
            Get.to(() => RegistrationScreenView());
          }
        } else {
          await saveUserToFirestore(user);

          Get.to(() => RegistrationScreenView());
        }
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      MySnackBar.showError(message: 'Google Sign-In failed: $e');
      return null;
    }
  }

  Future<User?> signInWithApple() async {
    await getDeviceToken();
    bool appstatus = await _getAppStatus();
    try {
      // Apple Sign-In popup
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final OAuthCredential credential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      User? user = userCredential.user;

      if (user != null) {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();


        print("!!!!!!!!!!!!!!!!!!!!!!!!");
        print(user.displayName);
        if (userDoc.exists) {
          bool profileComplete =
              userDoc['profileComplete'] ?? false;

          if (profileComplete) {
            updateFcmToken(user.uid);
            // await CallServiceInitializer.initialize(
            //   user.uid,
            //   user.displayName ?? 'Guest',
            //   forceReinitialize: true,
            // );
            if(appstatus) {
              Get.offAllNamed(Routes.NAVIGATION_SCREEN);
            }
            else{
              Get.toNamed(Routes.temp_Bottom);
            }
          } else {
            Get.to(() => RegistrationScreenView(fromWare: 'Apple',userName: user.displayName,));
          }
        } else {
          await saveUserToFirestore(user); // <-- create default user

          Get.to(() => RegistrationScreenView(fromWare: 'Apple',userName: user.displayName,));
        }
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      MySnackBar.showError(message: 'Apple Sign-In failed: $e');
      return null;
    }
  }


/* <<<<<<<<<<<<<<  ✨ Windsurf Command ⭐ >>>>>>>>>>>>>>>> */
  /// Save user data to Firestore.
  ///
  /// This function is called when a user is created with Apple sign-in.
  /// It creates a default user and saves their data to Firestore.
  /// It also creates a default match preference and saves it to Firestore.
  ///
  /// Parameters:
  ///   user (User): the newly created user
  ///
  /// Returns:
  ///   Future<void>: a future that resolves when the data has been saved
  ///
/* <<<<<<<<<<  df81642f-690d-414e-a99b-9c312a57ad42  >>>>>>>>>>> */
  Future<void> saveUserToFirestore(User user) async {
    await getDeviceToken();
    try {
      String email = user.email ?? '';
      MatchPreferenceModel matchPreference = MatchPreferenceModel(
          minAgeRange: '',
          maxAgeRange: '',
          distanceRange: '',
          gender: '',
          searchingFor: '',
          heightFormat: '',
          smoking: '',
          alcohol: '',
          exercise: '',
          disability: '',
          isGlobalSearch: true);
      UserModel userModel = UserModel(
        uid: user.uid,
        email: email,
        phone: '',
        name: '',
        dob: '',
        gender: '',
        pronouns: '',
        location: '',
        religion: '',
        whoAreYou: '',
        hobbies: [],
        height: '',
        doYouSmoke: '',
        doYouDrinkAlcohol: '',
        doYouExercise: '',
        yourDisabilityType: '',
        describeDisability: '',
        profilePhotoUrls: [],
        whomToConnectWidth: '',
        whatAreYouSearchingFor: '',
        introVideoUrl: '',
        fcmToken: deviceToken,
        isOnCall: false,
        messageNotification: true,
        newMatchNotification: true,
        pushNotification: true,
        profileVerification: false,
        profileVisibility: true,
        isProfileBoosted: false,
        likedUsers: [],
        likedBy: [],
        superLike: [],
        superLikeBy: [],
        disLikedUsers: [],
        chatRoomsIdList: [],
        matchedUserList: [],
        blockedUsers: [],
        newConnectionList: [],
        profileComplete: false,
        isSubscriptionActive: false,
        profileVisitCount: 0,
        subscriptionStartDate: '',
        subscriptionEndDate: '',
        subscriptionPlan: SubscriptionPlan.Basic,
        totalSuperLikesPerDay: 2,
        totalLikesPerDay: 5,
        remainingSuperLikes: 2,
        remainingLikes: 5,
          ndisNumber: ""
      );
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set(userModel.toMap()); // Save user data
      await FirebaseFirestore.instance
          .collection('match_preferences')
          .doc(user.uid)
          .set(matchPreference.toMap()); // Save match preferences data
      MySnackBar.showSuccess(message: 'User information saved successfully!');
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      MySnackBar.showError(message: 'Error saving user data: $e');
    }
  }

  Future<void> removeFcmToken(String userId) async {
    try {
      DocumentReference userRef = _firestore.collection('users').doc(userId);
      // Update the FCM token field to an empty string
      await userRef.update({
        'fcmToken': '',
      });
      print('FCM token replaced with an empty string successfully!');
    } catch (e) {
      print('Error updating FCM token: $e');
    }
  }

  Future<void> signOutFromGoogle() async {
    try {
      User user = _auth.currentUser!;
      await removeFcmToken(user.uid);
      await _googleSignIn.signOut();
      await _auth.signOut();
      CallServiceInitializer.reset();
      ZegoUIKitPrebuiltCallInvitationService().uninit();
      MySnackBar.showSuccess(message: 'Signed out successfully.');
      Get.delete<SignUpScreenController>();
      Get.deleteAll();
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      MySnackBar.showError(message: 'Sign-out failed: $e');
    }
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  Exception _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return BadRequestException('The email address is already in use.');
      case 'invalid-email':
        return BadRequestException('The email address is not valid.');
      case 'weak-password':
        return BadRequestException('The password is too weak.');
      case 'user-not-found':
        return BadRequestException('No user found with this email.');
      case 'wrong-password':
        return BadRequestException('Incorrect password.');
      case 'user-disabled':
        return BadRequestException('This user account has been disabled.');
      case 'too-many-requests':
        return BadRequestException(
            'Too many requests. Please try again later.');
      case 'operation-not-allowed':
        return BadRequestException(
            'Operation not allowed. Please contact support.');
      case 'invalid-credential':
        return BadRequestException(
            'The provided credential is incorrect or expired.');
      case 'account-exists-with-different-credential':
        return BadRequestException(
            'An account already exists with this email, but with different credentials.');
      case 'invalid-verification-code':
        return BadRequestException('Invalid verification code.');
      case 'invalid-verification-id':
        return BadRequestException('Invalid verification ID.');
      case 'invalid-phone-number':
        return BadRequestException('The phone number is not valid.');
      case 'credential-already-in-use':
        return BadRequestException(
            'This credential is already associated with a different user account.');
      case 'session-expired':
        return BadRequestException(
            'The SMS code has expired. Please request a new one.');
      case 'missing-phone-number':
        return BadRequestException('Please provide a phone number.');
      case 'invalid-action-code':
        return BadRequestException(
            'The action code is invalid or has expired.');
      case 'invalid-password':
        return BadRequestException('The provided password is invalid.');
      case 'provider-already-linked':
        return BadRequestException(
            'The provider is already linked to the user account.');
      case 'requires-recent-login':
        return BadRequestException(
            'This operation requires a recent login. Please log in again.');
      case 'network-request-failed':
        return FetchDataException(
            'Network request failed. Please check your internet co nnection.');
      case 'timeout':
        return FetchDataException('The operation has timed out.');
      case 'missing-email':
        return BadRequestException('Please provide an email address.');
      case 'internal-error':
        return BadRequestException(
            'An internal error has occurred. Please try again later.');
      default:
        return Exception('An unexpected error occurred: ${e.message}');
    }
  }
}

// Future<void> initializeCallInvitationService(
//     String userID, String userName) async {
//   ZegoUIKitPrebuiltCallInvitationService().init(
//     appID: 1611486029,
//     appSign:
//         "ea6c0e8835e63a51f11c6878d93d3ff398b873081490ec1bd4cb581fe3589c8a",
//     userID: userID,
//     userName: userName,
//     plugins: [ZegoUIKitSignalingPlugin()],
//   );
//
//   print('Zego Call Invitation Service initialized for user: $userName');
// }

// bool _isSigningIn = false;

// Future<User?> signInWithGoogle() async {
//   signOutFromGoogle();
//   // Prevent multiple sign-in attempts
//   if (_isSigningIn) {
//     print('Sign-in is already in progress.');
//     return null;
//   }
//   _isSigningIn = true;
//
//   try {
//     print('Starting Google sign-in...');
//
//     // Initiate Google sign-in
//     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
//
//     // Check if the user canceled the sign-in
//     if (googleUser == null) {
//       print('Google sign-in was canceled.');
//       _isSigningIn = false;
//       return null;
//     }
//
//     print('Google user authenticated: ${googleUser.displayName}');
//
//     // Authenticate with Firebase using Google credentials
//     final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//     final AuthCredential credential = GoogleAuthProvider.credential(
//       accessToken: googleAuth.accessToken,
//       idToken: googleAuth.idToken,
//     );
//
//     // Sign in to Firebase
//     UserCredential userCredential = await _auth.signInWithCredential(credential);
//     User? user = userCredential.user;
//
//     if (user != null) {
//       print('User signed in: ${user.email}');
//
//       // Check if the user document exists in Firestore
//       DocumentSnapshot userDoc = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(user.uid)
//           .get();
//
//       if (userDoc.exists) {
//         // Fetch the profile completion status
//         bool profileComplete = userDoc['profileComplete'] ?? false;
//
//         if (profileComplete) {
//           print('Profile is complete. Navigating to home screen.');
//           Get.offAllNamed(Routes.NAVIGATION_SCREEN);
//         } else {
//           print('Profile incomplete. Navigating to registration screen.');
//           Get.to(() => RegistrationScreenView());
//         }
//       } else {
//         print('User not found in Firestore. Saving new user data.');
//         await saveUserToFirestore(user);
//         Get.to(() => RegistrationScreenView());
//       }
//     }
//
//     return user;
//   } on FirebaseAuthException catch (e) {
//     // Handle Firebase authentication errors
//     print('FirebaseAuthException: ${e.message}');
//     MySnackBar.showError(message: 'Firebase Authentication failed: ${e.message}');
//     throw _handleFirebaseAuthException(e);
//   } catch (e) {
//     // Handle general errors
//     print('Error during Google sign-in: $e');
//     MySnackBar.showError(message: 'Google Sign-In failed: $e');
//     return null;
//   } finally {
//     // Reset the sign-in state to allow future sign-ins
//     _isSigningIn = false;
//   }
// }

// class FirebaseAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn();
//   final Connectivity _connectivity = Connectivity();
//
//   // Method to check internet connectivity
//   Future<bool> _hasInternetConnection() async {
//     var connectivityResult = await _connectivity.checkConnectivity();
//     return connectivityResult != ConnectivityResult.none;
//   }
//
//   Future<User?> getCurrentUser() async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return null;
//     }
//     return _auth.currentUser;
//   }
//
//   Future<bool> isUserLoggedIn() async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return false;
//     }
//     try {
//       User? user = _auth.currentUser;
//       return user != null;
//     } catch (e) {
//       MySnackBar.showError(message: 'Failed to check login status: ${e.toString()}');
//       return false;
//     }
//   }
//
//   Future<void> registerWithEmail(String email, String password) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     if (!isValidEmail(email)) {
//       throw BadRequestException('The email address is not valid.');
//     }
//     try {
//       await _auth.createUserWithEmailAndPassword(email: email, password: password);
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       throw Exception(e.toString());
//     }
//   }
//
//   Future<void> sendEmailVerificationAndCheck({bool resend = false}) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     try {
//       User? user = FirebaseAuth.instance.currentUser;
//       if (user == null) {
//         throw Exception('No user is currently logged in.');
//       }
//       if (!user.emailVerified) {
//         await user.sendEmailVerification();
//         if (!resend) {
//           Get.toNamed(Routes.EAMIL_VERIFACTION_SCREEN, arguments: user.email);
//         }
//       } else {
//         return;
//       }
//       bool isVerified = false;
//       while (!isVerified) {
//         await Future.delayed(const Duration(seconds: 3)); // Wait before checking again
//         await user?.reload(); // Reload user data
//         user = FirebaseAuth.instance.currentUser; // Reload user object
//         isVerified = user?.emailVerified ?? false;
//       }
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<void> verifyPhoneNumber({String? phoneNumber}) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     try {
//       await _auth.verifyPhoneNumber(
//         phoneNumber: phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) async {
//           await _auth.currentUser?.linkWithCredential(credential);
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           throw e;
//         },
//         codeSent: (String verificationId, int? resendToken) async {
//           await Get.toNamed(Routes.OTP_VERIFICATION_SCEEN, arguments: {
//             'verificationId': verificationId,
//             'phoneNumber': phoneNumber,
//             'resendToken': resendToken
//           });
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {
//           print('Auto-retrieval timeout: $verificationId');
//         },
//       );
//     } on FirebaseAuthException catch (e) {
//       throw e;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<void> verifyOTP(String otp, var verificationId) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     String smsCode = otp.trim();
//     if (smsCode.isEmpty || smsCode.length != 6) {
//       Get.snackbar('Error', 'Please enter a valid 6-digit OTP.');
//       return;
//     }
//     try {
//       PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: verificationId,
//         smsCode: smsCode,
//       );
//       await _auth.currentUser?.linkWithCredential(credential);
//     } on FirebaseAuthException catch (e) {
//       throw e;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<void> resendOtp({required String phoneNumber, required int resendToken}) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     try {
//       await _auth.verifyPhoneNumber(
//         phoneNumber: phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) async {
//           await _auth.currentUser?.linkWithCredential(credential);
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           throw e;
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {
//           print('Auto-retrieval timeout: $verificationId');
//         },
//         forceResendingToken: resendToken,
//         codeSent: (String verificationId, int? forceResendingToken) {},
//       );
//     } on FirebaseAuthException catch (e) {
//       throw e;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<void> loginWithEmail(String email, String password) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     if (!isValidEmail(email)) {
//       throw BadRequestException('The email address is not valid.');
//     }
//     try {
//       UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
//       User? user = userCredential.user;
//       if (user != null) {
//         sendEmailVerificationAndCheck().then((value) async {
//           DocumentSnapshot userDoc = await FirebaseFirestore.instance
//               .collection('users')
//               .doc(user.uid)
//               .get();
//           if (userDoc.exists) {
//             bool profileComplete = userDoc['profileComplete'] ?? false;
//             if (profileComplete) {
//               Get.offAllNamed(Routes.NAVIGATION_SCREEN);
//             } else {
//               Get.to(() => RegistrationScreenView());
//             }
//           } else {
//             MySnackBar.showError(message: 'User data not found.');
//           }
//         });
//       }
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       throw Exception(e);
//     }
//   }
//
//   Future<void> sendPasswordResetEmail(String email) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     if (!isValidEmail(email)) {
//       throw BadRequestException('The email address is not valid.');
//     }
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       throw Exception('An unexpected error occurred.');
//     }
//   }
//
//   Future<User?> signInWithGoogle() async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return null;
//     }
//     try {
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
//       if (googleUser == null) {
//         return null; // The user canceled the sign-in
//       }
//       final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//       final AuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       UserCredential userCredential = await _auth.signInWithCredential(credential);
//       User? user = userCredential.user;
//
//       if (user != null) {
//         print('uuuuuuuuuu');
//
//         DocumentSnapshot userDoc = await FirebaseFirestore.instance
//             .collection('users')
//             .doc(user.uid)
//             .get();
//         if (userDoc.exists) {
//
//           bool profileComplete = userDoc['profileComplete'] ?? false;
//           if (profileComplete) {
//             Get.toNamed(Routes.NAVIGATION_SCREEN);
//           } else {
//             Get.to(() => RegistrationScreenView());
//           }
//         } else {
//           await saveUserToFirestore(user);
//           Get.to(() => RegistrationScreenView());
//         }
//       }
//
//       return user;
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       MySnackBar.showError(message: 'Google Sign-In failed: $e');
//       return null;
//     }
//   }
//
//   Future<void> saveUserToFirestore(User user) async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     try {
//       String email = user.email ?? '';
//       MatchPreferenceModel matchPreference = MatchPreferenceModel(
//         minAgeRange: '',
//         maxAgeRange: '',
//         distanceRange: '',
//         gender: '',
//         searchingFor: '',
//         heightFormat: '',
//         smoking: '',
//         alcohol: '',
//         exercise: '',
//         disability: '',
//       );
//       UserModel userModel = UserModel(
//         uid: user.uid,
//         email: email,
//         phone: '',
//         name: '',
//         dob: '',
//         gender: '',
//         pronouns: '',
//         location: '',
//         religion: '',
//         whoAreYou: '',
//         hobbies: [],
//         height: '',
//         doYouSmoke: '',
//         doYouDrinkAlcohol: '',
//         doYouExercise: '',
//         yourDisabilityType: '',
//         describeDisability: '',
//         profilePhotoUrls: [],
//         whomToConnectWidth: '',
//         whatAreYouSearchingFor: '',
//         likedUsers: [],
//         likedBy: [],
//         superLike: [],
//         superLikeBy: [],
//         disLikedUsers: [],
//         profileComplete: false,
//       );
//       await FirebaseFirestore.instance.collection('users').doc(user.uid).set(userModel.toMap());
//       await FirebaseFirestore.instance.collection('match_preferences').doc(user.uid).set(matchPreference.toMap());
//       MySnackBar.showSuccess(message: 'User information saved successfully!');
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       MySnackBar.showError(message: 'Error saving user data: $e');
//     }
//   }
//
//   Future<void> signOutFromGoogle() async {
//     if (!await _hasInternetConnection()) {
//       MySnackBar.showError(message: 'No internet connection.');
//       return;
//     }
//
//     try {
//       await _googleSignIn.signOut();
//       await _auth.signOut();
//       MySnackBar.showSuccess(message: 'Signed out successfully.');
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       MySnackBar.showError(message: 'Sign-out failed: $e');
//     }
//   }
//
//   bool isValidEmail(String email) {
//     final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
//     return emailRegex.hasMatch(email);
//   }
//
//   Exception _handleFirebaseAuthException(FirebaseAuthException e) {
//     switch (e.code) {
//       case 'email-already-in-use':
//         return BadRequestException('The email address is already in use.');
//       case 'invalid-email':
//         return BadRequestException('The email address is not valid.');
//       case 'weak-password':
//         return BadRequestException('The password is too weak.');
//       case 'user-not-found':
//         return BadRequestException('No user found with this email.');
//       case 'wrong-password':
//         return BadRequestException('Incorrect password.');
//       case 'user-disabled':
//         return BadRequestException('This user account has been disabled.');
//       case 'too-many-requests':
//         return BadRequestException('Too many requests. Please try again later.');
//       case 'operation-not-allowed':
//         return BadRequestException('Operation not allowed. Please contact support.');
//       case 'invalid-credential':
//         return BadRequestException('The provided credential is incorrect or expired.');
//       case 'account-exists-with-different-credential':
//         return BadRequestException('An account already exists with this email, but with different credentials.');
//       case 'invalid-verification-code':
//         return BadRequestException('Invalid verification code.');
//       case 'invalid-verification-id':
//         return BadRequestException('Invalid verification ID.');
//       case 'invalid-phone-number':
//         return BadRequestException('The phone number is not valid.');
//       case 'credential-already-in-use':
//         return BadRequestException('This credential is already associated with a different user account.');
//       case 'session-expired':
//         return BadRequestException('The SMS code has expired. Please request a new one.');
//       case 'missing-phone-number':
//         return BadRequestException('Please provide a phone number.');
//       case 'invalid-action-code':
//         return BadRequestException('The action code is invalid or has expired.');
//       case 'invalid-password':
//         return BadRequestException('The provided password is invalid.');
//       case 'provider-already-linked':
//         return BadRequestException('The provider is already linked to the user account.');
//       case 'requires-recent-login':
//         return BadRequestException('This operation requires a recent login. Please log in again.');
//       case 'network-request-failed':
//         return FetchDataException('Network request failed. Please check your internet connection.');
//       case 'timeout':
//         return FetchDataException('The operation has timed out.');
//       case 'missing-email':
//         return BadRequestException('Please provide an email address.');
//       case 'internal-error':
//         return BadRequestException('An internal error has occurred. Please try again later.');
//       default:
//         return Exception('An unexpected error occurred: ${e.message}');
//     }
//   }
// }
