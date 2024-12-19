import 'dart:io';
import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/data/services/pushNotification.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/bio_screen_view.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import '../../../data/services/callServiceInitializer.dart';

class SignUpScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  RxBool isLoading = false.obs;
  String completePhoneNumber = '';
  bool isProfileComplete = false;

  Future<void> registerUser() {
    String phoneNumber = completePhoneNumber.trim();
    isLoading.value = true;
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    return FirebaseAuthService()
        .registerWithEmail(email, password)
        .then((_) async {
      isLoading.value = false;
      saveToFirestore();
      MySnackBar.showSuccess(message: 'Email Send to your email');
      await FirebaseAuthService().sendEmailVerificationAndCheck().then((_) {
        MySnackBar.showSuccess(message: 'Email verification Complete');
        FirebaseAuthService()
            .verifyPhoneNumber(phoneNumber: phoneNumber)
            .then((_) {
          saveToFirestore();
        }).catchError((e) {
          isLoading.value = false;
          MySnackBar.showError(message: e.toString());
        });
      }).catchError((e) {
        isLoading.value = false;
        MySnackBar.showError(message: e.toString());
      });
    }).catchError((e) {
      isLoading.value = false;
      MySnackBar.showError(message: e.toString());
    });
  }

  TextEditingController nameController = TextEditingController();
  var selectedDob = ''.obs;
  String selectedGender = '';
  String selectPronouns = '';
  RxString selectLocation = ''.obs;
  String selectReligion = '';

  void setSelectedDate(DateTime date) {
    selectedDob.value = DateFormat('yyyy-MM-dd').format(date);
  }

  TextEditingController whoAreYouController = TextEditingController();

  // RxList<Map<String, dynamic>> selectedHobbies = <Map<String, dynamic>>[].obs;
  // RxList<Map<String, dynamic>> hobbies = <Map<String, dynamic>>[].obs;

  // Future<void> fetchHobbies() async {
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot =
  //         await FirebaseFirestore.instance.collection('hobbies').get();
  //     hobbies.clear();
  //     for (var doc in snapshot.docs) {
  //       if (doc.data().containsKey('Hobbies') &&
  //           doc.data()['Hobbies'] is List) {
  //         List<dynamic> hobbiesArray = doc.data()['Hobbies'];
  //
  //         for (var hobby in hobbiesArray) {
  //           if (hobby is Map<String, dynamic>) {
  //             hobbies.add({
  //               'id': doc.id,
  //               'HobbiesName': hobby['HobbiesName'] ?? '',
  //               'url': hobby['url'] ?? '',
  //             });
  //           }
  //         }
  //       }
  //     }
  //     hobbies.forEach((hobby) {
  //       print('Hobby Name: ${hobby['HobbiesName']}');
  //       print('Icon Link: ${hobby['url']}');
  //     });
  //
  //     print('Hobbies length: ${hobbies.length}');
  //   } catch (e) {
  //     print('Error fetching hobbies data: $e');
  //   }
  // }
  TextEditingController heightController = TextEditingController();
  var heightType = 'Feet'.obs;
  String doYouSmoke = '';
  String doYouDrinkAlcohol = '';
  String doYouExercise = '';
  String yourDisabilityType = '';
  TextEditingController describeDisabilityController = TextEditingController();
  RxString whomToConnectWidth = ''.obs;
  RxString whatAreYouSearchingFor = ''.obs;

  static SignUpScreenController instance = Get.find();
  var minAgeIndex = 0.0.obs;
  var maxAgeIndex = 3.0.obs;

  // void updateRange(double min, double max) {
  //   minAgeIndex.value = min;
  //   maxAgeIndex.value = max;
  // }

  void clearData() {
    smoking.value = '';
    alcohol.value = '';
    exercise.value = '';
    disability.value = '';
    smoking.refresh();
  }

  void updateRange(double min, double max) {
    minAgeRange.value = min;
    maxAgeRange.value = max;
  }

  var minAgeRange = 25.0.obs;
  var maxAgeRange = 30.0.obs;
  var distanceRange = 30.0.obs;
  TextEditingController height = TextEditingController();
  var heightFormat = 'Feet'.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;
  var exercise = ''.obs;
  var disability = ''.obs;

  // void updateAgeRange(double minAge, double maxAge) {
  //   minAgeRange.value = minAge;
  //   maxAgeRange.value = maxAge;
  // }

  void updateDistanceRange(double value) {
    distanceRange.value = value;
  }

  List<String> photoUrls = [];
  RxBool isPhotoUploading = false.obs;

  Future<List<String>> uploadProfilePhotos() async {
    isPhotoUploading.value = true;
    User? user = FirebaseAuth.instance.currentUser;

    try {
      List<Future<String>> uploadTasks = [];
      for (var i = 0; i < imageList.length; i++) {
        XFile? imageFile = imageList[i].value;
        if (imageFile != null) {
          String fileName = "userProfilePhotos/${user!.uid}/profilePhoto_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // Create an upload task and add it to the list
          UploadTask uploadTask = ref.putFile(File(imageFile.path));

          // Use then() to capture the download URL once the upload completes
          uploadTasks.add(uploadTask.then((taskSnapshot) async {
            return await taskSnapshot.ref.getDownloadURL();
          }));
        }
      }

      // Wait for all uploads to complete
      photoUrls = await Future.wait(uploadTasks);

      isPhotoUploading.value = false;
      Get.to(BioScreenView());
    } catch (e) {
      isPhotoUploading.value = false;
      print("Error uploading photos: $e");
    }

    return photoUrls;
  }

  // Future<List<String>> uploadProfilePhotos() async {
  //   isPhotoUploading.value = true;
  //   User? user = FirebaseAuth.instance.currentUser;
  //   try {
  //     for (var i = 0; i < imageList.length; i++) {
  //       XFile? imageFile = imageList[i].value;
  //       if (imageFile != null) {
  //         String fileName = "userProfilePhotos/${user!.uid}/profilePhoto_$i";
  //         Reference ref = FirebaseStorage.instance.ref().child(fileName);
  //         UploadTask uploadTask = ref.putFile(File(imageFile.path));
  //         TaskSnapshot taskSnapshot = await uploadTask;
  //         String downloadUrl = await taskSnapshot.ref.getDownloadURL();
  //         photoUrls.add(downloadUrl);
  //       }
  //     }
  //     isPhotoUploading.value = false;
  //     Get.to(BioScreenView());
  //   } catch (e) {
  //     isPhotoUploading.value = false;
  //     print("Error uploading photos: $e");
  //   }
  //
  //   return photoUrls;
  // }

  Future<void> saveToFirestore() async {
    String deviceToken = await NotificationServices().getDeviceToken();
    print(
        "________________________________________________________________________");
    print(deviceToken);
    isLoading.value = true;
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        MatchPreferenceModel matchPreference = MatchPreferenceModel(
            minAgeRange: minAgeRange.value.toString(),
            maxAgeRange: maxAgeRange.value.toString(),
            distanceRange: distanceRange.value.toString(),
            gender: whomToConnectWidth.value,
            searchingFor: whatAreYouSearchingFor.value,
            // Example input
            heightFormat:
                '${heightController.text.trim()} ${heightFormat.value}',
            smoking: smoking.value,
            alcohol: alcohol.value,
            exercise: exercise.value,
            disability: disability.value,
            isGlobalSearch: true);
        DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        Map<String, dynamic>? existingUserData =
            userSnapshot.data() as Map<String, dynamic>?;
        // If email already exists, keep the old email value
        String email =
            existingUserData != null && existingUserData['email'] != null
                ? existingUserData['email'] as String
                : emailController.text.trim();
        UserModel userModel = UserModel(
            uid: user.uid,
            email: email,
            phone: phoneController.text.trim(),
            name: nameController.text.trim(),
            dob: selectedDob.value,
            gender: selectedGender,
            pronouns: selectPronouns,
            location: selectLocation.value,
            religion: selectReligion,
            whoAreYou: whoAreYouController.text.trim(),
            hobbies: selectedHobbies.value,
            height: "${heightController.text.trim()} ${heightType.value}",
            doYouSmoke: doYouSmoke,
            doYouDrinkAlcohol: doYouDrinkAlcohol,
            doYouExercise: doYouExercise,
            yourDisabilityType: yourDisabilityType,
            describeDisability: describeDisabilityController.text.trim(),
            profilePhotoUrls: photoUrls,
            profileComplete: isProfileComplete,
            whatAreYouSearchingFor: whatAreYouSearchingFor.value,
            whomToConnectWidth: whomToConnectWidth.value,
            messageNotification: true,
            newMatchNotification: true,
            pushNotification: true,
            profileVerification: false,
            profileVisibility: true,
            isOnCall: false,
            fcmToken: deviceToken,
            disLikedUsers: [],
            likedBy: [],
            likedUsers: [],
            superLike: [],
            superLikeBy: [],
            chatRoomsIdList: [],
            matchedUserList: [],
            blockedUsers: [],
            newConnectionList: []);
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set(userModel.toMap()); // Save user data
        await FirebaseFirestore.instance
            .collection('match_preferences')
            .doc(user.uid)
            .set(matchPreference.toMap()); // Save user data
        print('User information saved successfully!');
        isLoading.value = false;
        if (isProfileComplete) {
          // initializeCallInvitationService(user.uid, user.displayName!);
          CallServiceInitializer.initialize(user.uid, user.displayName!);

          Get.offAllNamed(Routes.NAVIGATION_SCREEN);
          MySnackBar.showSuccess(
              message: 'User information saved successfully!');
        }
      } else {
        print('No authenticated user found.');
        MySnackBar.showError(message: 'No authenticated user found.');
        isLoading.value = false;
      }
    } catch (e) {
      print('Error saving user data: $e');
      MySnackBar.showError(message: 'Error saving user data: $e');
      isLoading.value = false;
    }
  }

  // Future<void> initializeCallInvitationService(
  //     String userID, String userName) async {
  //   ZegoUIKitPrebuiltCallInvitationService().init(
  //     appID: 1611486029,
  //     appSign:
  //     "ea6c0e8835e63a51f11c6878d93d3ff398b873081490ec1bd4cb581fe3589c8a",
  //     userID: userID,
  //     userName: userName,
  // //     plugins: [ZegoUIKitSignalingPlugin()],
  // //   );
  //
  //   print('Zego Call Invitation Service initialized for user: $userName');
  // }

  RxList<Hobby> hobbiesList = <Hobby>[].obs;
  RxList<Hobby> selectedHobbies = <Hobby>[].obs;

  @override
  void onInit() async {
    super.onInit();
    // print(fetchHobbies());
    hobbiesList.value = await UserRepository().fetchHobbiesFromFirestore();

    for (int i = 0; i <= 5; i++) {
      imageList.add(Rx<XFile?>(null));
    }
  }

  //remove image
  void removeImage(int index) {
    imageList[index].value = null;
  }

  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  bool _isImagePickerActive = false;

  Future<void> pickMultipleImages() async {
    // Check if image picker is already active
    if (_isImagePickerActive) {
      print("Image picker is already active.");
      return; // Exit if already picking images
    }
    try {
      _isImagePickerActive = true; // Set the flag to true
      // Count how many images have already been selected (i.e., are not null)
      int selectedImagesCount =
          imageList.where((element) => element.value != null).length;

      // Calculate how many more images can be selected
      int remainingSlots = 6 - selectedImagesCount;

      if (remainingSlots <= 0) {
        print("You can only select a maximum of 6 images.");
        return;
      }

      // Pick multiple images
      final List<XFile>? pickedImages = await picker.pickMultiImage();
      if (pickedImages != null && pickedImages.isNotEmpty) {
        // Trim the selected images to the available remaining slots
        List<XFile> imagesToAdd = pickedImages.take(remainingSlots).toList();

        int index = 0;
        // Fill the empty slots in imageList with the selected images
        for (int i = 0; i < imageList.length; i++) {
          if (imageList[i].value == null && index < imagesToAdd.length) {
            imageList[i].value = imagesToAdd[index];
            index++;
          }
        }
      }
    } catch (e) {
      print("Error picking images: $e");
    } finally {
      _isImagePickerActive =
          false; // Reset the flag after image picking is done
    }
  }

  // Future<void> pickMultipleImages() async {
  //   // Check if image picker is already active
  //   if (_isImagePickerActive) {
  //     print("Image picker is already active.");
  //     return; // Exit if already picking images
  //   }
  //
  //   try {
  //     _isImagePickerActive = true; // Set the flag to true
  //
  //     // Count how many images have already been selected (i.e., are not null)
  //     int selectedImagesCount = imageList.where((element) => element.value != null).length;
  //
  //     // Calculate how many more images can be selected
  //     int remainingSlots = 6 - selectedImagesCount;
  //
  //     if (remainingSlots <= 0) {
  //       print("You can only select a maximum of 6 images.");
  //       MySnackBar.showToast(message: "You can only select a maximum of 6 images");
  //       return;
  //     }
  //
  //     // Pick multiple images with the limit of remaining slots
  //     final List<XFile>? pickedImages = await picker.pickMultiImage();
  //
  //     if (pickedImages != null && pickedImages.isNotEmpty) {
  //       // If the user picks more than the allowed number of remaining slots, restrict it
  //       if (pickedImages.length > remainingSlots) {
  //         print("You can only select $remainingSlots more images.");
  //         MySnackBar.showToast(message: "You can only select $remainingSlots more images");
  //         return;
  //       }
  //
  //       // Add the selected images to the list
  //       int index = 0;
  //       for (int i = 0; i < imageList.length; i++) {
  //         if (imageList[i].value == null && index < pickedImages.length) {
  //           imageList[i].value = pickedImages[index];
  //           index++;
  //         }
  //       }
  //     }
  //   } catch (e) {
  //     print("Error picking images: $e");
  //   } finally {
  //     _isImagePickerActive = false; // Reset the flag after image picking is done
  //   }
  // }

  void changeSelectedItems(
    var selectedItems,
    Map<String, dynamic> item,
  ) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
  }
}
// List<TagModel> listOfTage = [
//   TagModel(text: 'Reading', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Gardening', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Photography', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Cooking', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Drawing', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Music', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Yoga', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Traveling', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Board Games', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Movie/web series', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Video game', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Long Drive', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Riding', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Camping', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Dancing', image: "assets/percnalityTags/yoga (1).svg"),
//   TagModel(text: 'Skin care', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Writing', image: "assets/icons/insta_icon.svg"),
//   TagModel(text: 'Trading', image: "assets/icons/insta_icon.svg"),
// ];
// List<TagModel> listOfTage =
