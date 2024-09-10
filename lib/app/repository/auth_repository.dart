import 'dart:async';
import 'package:ability_amore/app/exception/exception.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/matchPreferencesModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/registration_screen_view.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<User?> getCurrentUser() async {
    return _auth.currentUser;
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

  Future<void> sendEmailVerificationAndCheck({bool resend = false}) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('No user is currently logged in.');
      }
      if (!user.emailVerified) {
        await user.sendEmailVerification();
        if (!resend) {
          Get.toNamed(Routes.EAMIL_VERIFACTION_SCREEN, arguments: user.email);
        }
      } else {
        // MySnackBar.showError(message: 'Email is already verified');
        return;
      }
      bool isVerified = false;
      while (!isVerified) {
        await Future.delayed(
            const Duration(seconds: 3)); // Wait before checking again
        await user?.reload(); // Reload user data
        user = FirebaseAuth.instance.currentUser; // Reload user object
        isVerified = user?.emailVerified ?? false;
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> verifyPhoneNumber({String? phoneNumber}) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.currentUser?.linkWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          throw e;
        },
        codeSent: (String verificationId, int? resendToken) async {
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
      throw e;
    } catch (e) {
      throw e;
    }
  }

  Future<void> verifyOTP(String otp, var verificationId) async {
    String smsCode = otp.trim();
    if (smsCode.isEmpty || smsCode.length != 6) {
      Get.snackbar('Error', 'Please enter a valid 6-digit OTP.');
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
      {required String phoneNumber, required int resendToken}) async {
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
        forceResendingToken: resendToken,
        codeSent: (String verificationId, int? forceResendingToken) {},
      );
    } on FirebaseAuthException catch (e) {
      throw e;
    } catch (e) {
      throw e;
    }
  }

  Future<void> loginWithEmail(String email, String password) async {
    if (!isValidEmail(email)) {
      throw BadRequestException('The email address is not valid.');
    }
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
              Get.toNamed(Routes.NAVIGATION_SCREEN);
            } else {
              Get.to(() => RegistrationScreenView());
            }
          } else {
            MySnackBar.showError(message: 'User data not found.');
          }
        });
      }
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception(e);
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
    try {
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
            Get.toNamed(Routes.NAVIGATION_SCREEN);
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

  Future<void> saveUserToFirestore(User user) async {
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
      );
      UserModel userModel = UserModel(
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
        profileComplete: false,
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

  Future<void> signOutFromGoogle() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      MySnackBar.showSuccess(message: 'Signed out successfully.');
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
            'Network request failed. Please check your internet connection.');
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

// class FirebaseAuthService{
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   Future<User?> getCurrentUser() async {
//     return _auth.currentUser;
//   }
//
//   Future<void> registerWithEmail(String email, String password) async {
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
//     try {
//       User? user = FirebaseAuth.instance.currentUser;
//       if (user == null) {
//         throw Exception('No user is currently logged in.');
//       }
//       if (!user.emailVerified) {
//         await user.sendEmailVerification();
//         if(!resend){
//           Get.toNamed(Routes.EAMIL_VERIFACTION_SCREEN, arguments: user.email);
//         }
//       }
//       else{
//         MySnackBar.showWarning(message: 'Email is already verified');
//         return;
//       }
//       bool isVerified = false;
//       while (!isVerified) {
//         await Future.delayed(const Duration(seconds: 3)); // Wait before checking again
//         // Reload user data
//         await user?.reload();
//         user = FirebaseAuth.instance.currentUser; // Reload user object
//         // Check if email is verified
//         isVerified = user?.emailVerified ?? false;
//       }
//       // Email verified
//     } catch (e) {
//       throw e;
//
//     }
//   }
//
//   Future<void> verifyPhoneNumber({String? phoneNumber}) async {
//     try {
//       await _auth.verifyPhoneNumber(phoneNumber: phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) async {await _auth.currentUser?.linkWithCredential(credential);},
//         verificationFailed: (FirebaseAuthException e) {
//          throw e;
//         },
//         codeSent: (String verificationId, int? resendToken) async {
//         await  Get.toNamed(Routes.OTP_VERIFICATION_SCEEN, arguments: {'verificationId':verificationId,'phoneNumber':phoneNumber,'resendToken':resendToken});
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {
//           print('Auto-retrieval timeout: $verificationId');
//         },
//       );
//     } catch (e) {
//       throw e;
//
//     }
//   }
//
//   Future<void> verifyOTP(String otp, var verificationId) async {
//     String smsCode = otp.trim();
//
//     if (smsCode.isEmpty || smsCode.length != 6) {
//       Get.snackbar('Error', 'Please enter a valid 6-digit OTP.');
//       return;
//     }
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
//     } on FirebaseAuthException catch (e) {
//       throw e;
//
//     }catch(e){
//       throw e;
//     }
//   }
//
//   Future<void> resendOtp({
//     required String phoneNumber,
//     required int resendToken,
//   }) async {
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
//
//         codeSent: (String verificationId, int? forceResendingToken) {  }, // Add resendToken to resend OTP
//       );
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<void> loginWithEmail(String email, String password) async {
//     if (!isValidEmail(email)) {
//       throw BadRequestException('The email address is not valid.');
//     }
//     try {
//       await _auth.signInWithEmailAndPassword(email: email, password: password);
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       throw Exception('An unexpected error occurred.');
//     }
//   }
//   Future<void> sendPasswordResetEmail(String email) async {
//     if (!isValidEmail(email)) {
//       throw BadRequestException('The email address is not valid.');
//     }
//
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//     } on FirebaseAuthException catch (e) {
//       throw _handleFirebaseAuthException(e);
//     } catch (e) {
//       throw Exception('An unexpected error occurred.');
//     }
//   }
//
//
//
//
//   Future<void> signOut() async {
//     try {
//       await _auth.signOut();
//     } catch (e) {
//       throw Exception('An unexpected error occurred.');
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
//         return BadRequestException('No user found for that email.');
//       case 'wrong-password':
//         return BadRequestException('Wrong password provided.');
//       case 'too-many-requests':
//         return BadRequestException('Too many requests. Please try again later.');
//       case 'network-request-failed':
//         return FetchDataException('Network request failed. Please check your internet connection.');
//       default:
//         return Exception('An unexpected error occurred.');
//     }
//   }
// }

// Future<void> verifyPhoneNumber({
//   required String phoneNumber,
//   required void Function(PhoneAuthCredential) verificationCompleted,
//   required void Function(FirebaseAuthException) verificationFailed,
//   required void Function(String, int?) codeSent,
//   required void Function(String) codeAutoRetrievalTimeout,
// }) async {
//   try {
//     await _auth.verifyPhoneNumber(
//       phoneNumber: phoneNumber,
//       verificationCompleted: verificationCompleted,
//       verificationFailed: verificationFailed,
//       codeSent: codeSent,
//       codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
//     );
//   } on FirebaseAuthException catch (e) {
//     throw _handleFirebaseAuthException(e);
//   } catch (e) {
//     throw Exception('An unexpected error occurred.');
//   }
// }

// Future<void> registerWithEmailAndVerifyPhone(String email, String password, String phoneNumber) async {
//   if (!isValidEmail(email)) {
//     throw BadRequestException('The email address is not valid.');
//   }
//
//   try {
//     // Register with email and password
//     UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
//       email: email,
//       password: password,
//     );
//     User? user = userCredential.user;
//
//     // Optionally, send email verification
//     // if (user != null && !user.emailVerified) {
//     //   await user.sendEmailVerification();
//     //   print('Verification email sent to ${user.email}');
//     // }
//
//     // Proceed to phone number verification
//     await verifyPhoneNumber(
//       phoneNumber: phoneNumber,
//       verificationCompleted: (PhoneAuthCredential credential) async {
//         // Automatically sign in and link the phone number to the email account
//         await user?.linkWithCredential(credential);
//         print('Phone number automatically verified and linked to user.');
//       },
//       verificationFailed: (FirebaseAuthException e) {
//         print('Phone number verification failed: ${e.message}');
//         throw _handleFirebaseAuthException(e);
//       },
//       codeSent: (String verificationId, int? resendToken) {
//         // Handle the OTP screen navigation
//         Get.toNamed(Routes.OTP_VERIFICATION_SCEEN, arguments: verificationId);
//       },
//       codeAutoRetrievalTimeout: (String verificationId) {
//         print('Auto-retrieval timeout: $verificationId');
//       },
//     );
//   } on FirebaseAuthException catch (e) {
//     print('Error during registration and phone verification: ${e.message}');
//     throw _handleFirebaseAuthException(e);
//   } catch (e) {
//     throw Exception('An unexpected error occurred.');
//   }
// }
