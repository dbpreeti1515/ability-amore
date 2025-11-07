import 'package:ability_amore/app/data/services/callServiceInitializer.dart';
import 'package:ability_amore/app/data/services/pushNotification.dart';
import 'package:ability_amore/app/data/services/userPrefrences.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/NDIS_number_screen.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';


class SplashScreenController extends GetxController {
  RxDouble opacity = 0.0.obs;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // GlobalUserController userController = Get.put(GlobalUserController(),permanent: true);

  String deviceToken = '';

  void startFadeAnimation() async {
    await Future.delayed(const Duration(seconds: 2));
    opacity.value = 1.0;

    // Fetch appStatus before proceeding with other logic
    bool appStatus = await _getAppStatus();

    bool? value = await UserPreferenceStorage.getIsFirstTime();
    if (value == null) {
      // Redirect to Onboarding if first time
      if(appStatus) {
        Get.offNamed(Routes.ON_BOARDING_SCREEN);
      }else{
        Get.offNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);

      }
    } else {
      bool loggedIn = await FirebaseAuthService().isUserLoggedIn();
      print(loggedIn);

      if (loggedIn) {
        User? user = _auth.currentUser;
        bool isProfileComplete = await _isProfileComplete();
        print(isProfileComplete);
        print('_______________________________******************************');
        if (isProfileComplete) {
          // If profile is complete, navigate to the main app
          updateFcmToken(user!.uid);
          // await CallServiceInitializer.initialize(user.uid, user.displayName ?? "Guest");

          // Navigate based on appStatus
          if (appStatus) {
            // Navigate to main app screen if appStatus is true
            Get.offAllNamed(Routes.NAVIGATION_SCREEN);
          } else {
            // Navigate to a different screen (temp_Bottom) if appStatus is false
            Get.offAllNamed(Routes.temp_Bottom);
          }
        } else {
          // If profile is incomplete, navigate to the profile completion screen
          Get.offNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
        }
      } else {
        // If the user is not logged in, navigate to login screen
        Get.offNamed(Routes.LOGIN_WITH_EMAIL_SCREEN);
      }
    }
  }


  Future<bool> _isProfileComplete() async {
    try {
      // Get the currently logged-in user
      var user = await FirebaseAuthService().getCurrentUser();
      if (user != null) {
        print('Fetching profile for user: ${user.uid}');

        // Fetch the user document from Firestore
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        if (userDoc.exists) {
          print('User doc exists: ${userDoc.data()}');
          // Check if the profileComplete field exists in Firestore
          bool isComplete = userDoc['profileComplete'] ?? false;
          print('Is profile complete: $isComplete');
          return isComplete;
        } else {
          print('User document does not exist');
          return false;
        }
      } else {
        print('No user logged in');
        return false;
      }
    } catch (e, stacktrace) {
      print("*******************************");
      // Log the error for better clarity
      print('Error while checking if profile is complete: $e');
      print('Stacktrace: $stacktrace');
      return false; // Return false in case of any error
    }
  }

  // Future<bool> _isProfileComplete() async {
  //   // Get the currently logged-in user
  //
  //   var user = await FirebaseAuthService().getCurrentUser();
  //   if (user != null) {
  //     print('{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}');
  //     print('+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++');
  //     // Fetch the user document from Firestore
  //     DocumentSnapshot userDoc = await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(user.uid)
  //         .get();
  //     if (userDoc.exists) {
  //       // Check if the profileComplete field exists in Firestore, default to false
  //       return userDoc['profileComplete'] ?? false;
  //     }
  //   }
  //   return false; // If the user is not logged in or no doc exists, profile is incomplete
  // }
  // final NotificationServices _notificationServices = NotificationServices();

  Future<void> initializeNotifications(BuildContext context) async {
    // _notificationServices.setUpFirebaseNotifications(context);
    // _notificationServices.initNotifications(context);
    // await _notificationServices.requestNotificationPermission();
    //
    // _notificationServices.firebaseInit(context);
    //
    // _notificationServices.setupInteractMessage(context);
    try {
      deviceToken = await NotificationService().getToken();
      print(
          "________________________________________________________________________");
      print(deviceToken);
      if (kDebugMode) {
        print("Device Token: $deviceToken");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error getting device token: $e");
      }
    }
  }



  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> updateFcmToken(String userId) async {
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

  @override
  void onInit() {
    super.onInit();
    startFadeAnimation();
    _getAppStatus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initializeNotifications(Get.context!);
    });
    // addHobbiesToFirestore();
  }

  Future<void> addHobbiesToFirestore() async {
    // Reference to Firestore collection
    CollectionReference hobbiesCollection =
        FirebaseFirestore.instance.collection('hobbies');

    // Data structure for the hobbies
    List<Map<String, dynamic>> hobbies = [
      {
        'HobbiesName': 'Reading',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Gardening',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Cycling',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Playing',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Gaming',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Cooking',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Drawing',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Dancing',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Singing',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
      {
        'HobbiesName': 'Writing',
        'url':
            'https://firebasestorage.googleapis.com/v0/b/abilityamore-bf309.appspot.com/o/hobbies%2Freading%201%20(1).png?alt=media&token=becb46ba-9981-4971-95cc-e12b0b483bfe'
      },
    ];

    // Add document to Firestore
    await hobbiesCollection.doc('user_hobbies').set({
      'Hobbies': hobbies,
    }).then((_) {
      print("Hobbies added to Firestore");
    }).catchError((error) {
      print("Failed to add hobbies: $error");
    });
  }
  // Fetch appStatus from Firestore
  // Fetch appStatus from Firestore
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


}
