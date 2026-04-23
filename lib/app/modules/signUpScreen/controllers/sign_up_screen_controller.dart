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
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../../data/services/callServiceInitializer.dart';

class SignUpScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController NDISNumber = TextEditingController();
  RxBool isLoading = false.obs;
  RxBool marketingOptIn = false.obs;
  String completePhoneNumber = '';
  bool isProfileComplete = false;

  void printAllData() {
    // print("========= SIGN UP CONTROLLER DATA =========");
    // print("Email: ${emailController.text}");
    // print("Phone: ${phoneController.text}");
    // print("Password: ${passwordController.text}");
    // print("Complete Phone: $completePhoneNumber");
    // print("Is Profile Complete: $isProfileComplete");
    //
    // print("Name: ${nameController.text}");
    // print("DOB: ${selectedDob.value}");
    // print("Gender: $selectedGender");
    // print("Pronouns: $selectPronouns");
    // print("Location: ${selectLocation.value}");
    // print("Religion: $selectReligion");
    //
    // print("Who Are You: ${whoAreYouController.text}");
    // print("Height: ${heightController.text} ${heightType.value}");
    // print("Do you Smoke: $doYouSmoke");
    // print("Do you Drink Alcohol: $doYouDrinkAlcohol");
    // print("Do you Exercise: $doYouExercise");
    // print("Disability Type: $yourDisabilityType");
    // print("Describe Disability: ${describeDisabilityController.text}");
    //
    // print("Min Age Range: ${minAgeRange.value}");
    // print("Max Age Range: ${maxAgeRange.value}");
    // print("Distance Range: ${distanceRange.value}");
    //
    // print("Height Format: ${heightFormat.value}");
    // print("Smoking: ${smoking.value}");
    // print("Alcohol: ${alcohol.value}");
    // print("Exercise: ${exercise.value}");
    // print("Disability: ${disability.value}");
    //
    // print("Whom to Connect With: ${whomToConnectWidth.value}");
    // print("What are you searching for: ${whatAreYouSearchingFor.value}");
    //
    // print("Photos: $photoUrls");
    // print("Video URL: ${videoUrl.value}");
    // print("==========================================");
  }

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
          print("@@@@@@@@@@@@32232");
          saveToFirestore();
        }).catchError((e) {
          print("2121121212121");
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

  TextEditingController heightController = TextEditingController();
  var heightType = 'cm'.obs;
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

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    Get.delete<SignUpScreenController>();
  }

  void clearData() {
    smoking.value = '';
    alcohol.value = '';
    exercise.value = '';
    disability.value = '';
    isGlobalSearch.value = false;
    smoking.refresh();
  }

  void updateRange(double min, double max) {
    minAgeRange.value = min;
    maxAgeRange.value = max;
  }

  var minAgeRange = 25.0.obs;
  var maxAgeRange = 30.0.obs;
  var distanceRange = 30.0.obs;
  var isGlobalSearch = false.obs;
  TextEditingController height = TextEditingController();
  var heightFormat = 'cm'.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;
  var exercise = ''.obs;
  var disability = ''.obs;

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
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel

  Future<void> saveToFirestore() async {
    String? deviceToken = await NotificationService().getToken();
    bool appStatus = await _getAppStatus();
    isLoading.value = true;
    String prefCompleteHeight = '';
    if (height.text.isNotEmpty) {
      prefCompleteHeight = '${height.text.trim()} ${heightFormat.value}';
    }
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
            heightFormat: prefCompleteHeight,
            smoking: smoking.value,
            alcohol: alcohol.value,
            exercise: exercise.value,
            disability: disability.value,
            isGlobalSearch: isGlobalSearch.value);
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

        // print(
        //     "######################################_________________________________________________________");
        // print(email);
        // print(nameController.text.trim());
        // print(phoneController.text.trim());
        // print(selectedDob.value);
        // print(selectedGender);
        // print(selectPronouns);
        // print(selectLocation.value);
        // print(selectReligion);
        // print(whoAreYouController.text.trim());
        // print(selectedHobbies.value);
        // print(heightController.text.trim());
        // print(heightType.value);
        // print(doYouSmoke);
        // print(doYouDrinkAlcohol);
        // print(doYouExercise);
        // print(yourDisabilityType);
        // print(describeDisabilityController.text.trim());
        // print(photoUrls);
        // print(isProfileComplete);
        // print(whatAreYouSearchingFor.value);
        UserModel userModel = UserModel(
            uid: user.uid,
            email: email,
            marketingOptIn: marketingOptIn.value,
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
            introVideoUrl: videoUrl.value,
            messageNotification: true,
            newMatchNotification: true,
            pushNotification: true,
            profileVerification: false,
            profileVisibility: true,
            isOnCall: false,
            isProfileBoosted: false,
            fcmToken: deviceToken ?? '',
            disLikedUsers: [],
            likedBy: [],
            likedUsers: [],
            superLike: [],
            superLikeBy: [],
            chatRoomsIdList: [],
            matchedUserList: [],
            blockedUsers: [],
            newConnectionList: [],
            //Subscription
            isSubscriptionActive: false,
            profileVisitCount: 0,
            subscriptionStartDate: '',
            subscriptionEndDate: '',
            subscriptionPlan: SubscriptionPlan.Basic,
            remainingLikes: 5,
            remainingSuperLikes: 2,
            totalLikesPerDay: 5,
            totalSuperLikesPerDay: 2,
            ndisNumber: NDISNumber.text);
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set(userModel.toMap()); // Save user data
        await FirebaseFirestore.instance
            .collection('match_preferences')
            .doc(user.uid)
            .set(matchPreference.toMap()); // Save user data
        print('User information saved successfully!');
        userData.value = userModel;
        isLoading.value = false;
        if (isProfileComplete) {
          // initializeCallInvitationService(user.uid, user.displayName!);

          // CallServiceInitializer.initialize(
          //     user.uid, nameController.text.trim());
          if (appStatus) {
            Get.offAllNamed(Routes.NAVIGATION_SCREEN);
          } else {
            Get.toNamed(Routes.temp_Bottom);
          }
          MySnackBar.showSuccess(
              message: 'User information saved successfully!');
        }
      } else {
        print('No authenticated user found.');
        MySnackBar.showError(message: 'No authenticated user found.');
        isLoading.value = false;
      }
    } catch (e) {
      print(e.toString());
      print('Error saving user data: $e');
      MySnackBar.showError(message: 'Error saving user data: $e');
      isLoading.value = false;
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

  RxString videoUrl = ''.obs;
  RxBool isVideoUploading = false.obs;
  Rx<File?> selectedVideoFile = Rx<File?>(null);

  Future<void> pickVideoFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.video);
      if (result == null || result.files.single.path == null) {
        selectedVideoFile.value = null; // User canceled the picker
        return;
      }
      final file = File(result.files.single.path!);
      if (!file.existsSync()) {
        print('Picked file does not exist: ${file.path}');
        return;
      }
      selectedVideoFile.value = file;
      print('Selected video file: ${selectedVideoFile.value?.path}');
    } catch (e) {
      selectedVideoFile.value = null; // Handle error
      print('Error picking video: $e');
    }
  }

  Future<String?> uploadVideoToFirebase(File videoFile) async {
    isVideoUploading.value = true;
    try {
      final fileName = videoFile.path.split('/').last;

      // Upload video to Firebase Storage
      final storageRef =
          FirebaseStorage.instance.ref().child('videos/$fileName');
      final uploadTask = storageRef.putFile(videoFile);

      // Wait for upload to complete
      final snapshot = await uploadTask.whenComplete(() {});
      final downloadUrl = await snapshot.ref.getDownloadURL();
      isVideoUploading.value = false;
      videoUrl.value = downloadUrl;
      print('Video uploaded! URL: $downloadUrl');
      return downloadUrl; // Return the video URL
    } catch (e) {
      isVideoUploading.value = false;
      print('Error uploading video: $e');
      return null;
    }
  }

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

// RxString videoUrl = ''.obs;
//
// RxBool isVideoUploading = false.obs;
//
//
// Future<String?> uploadVideoToFirebase() async {
//   isVideoUploading.value = true;
//   try {
//     // Pick a video file
//     final result = await FilePicker.platform.pickFiles(type: FileType.video);
//     if (result == null || result.files.single.path == null) {
//       return null; // User canceled the picker
//     }
//
//     final filePath = result.files.single.path!;
//     final fileName = result.files.single.name;
//
//     // Upload video to Firebase Storage
//     final storageRef =
//         FirebaseStorage.instance.ref().child('videos/$fileName');
//     final uploadTask = storageRef.putFile(File(filePath));
//
//     // Wait for upload to complete
//     final snapshot = await uploadTask.whenComplete(() {});
//     final downloadUrl = await snapshot.ref.getDownloadURL();
//     isVideoUploading.value = false;
//     videoUrl.value = downloadUrl;
//     print('Video uploaded! URL: $downloadUrl');
//     return downloadUrl; // Return the video URL
//   } catch (e) {
//     isVideoUploading.value = false;
//     print('Error uploading video: $e');
//     return null;
//   }
// }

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
// void updateRange(double min, double max) {
//   minAgeIndex.value = min;
//   maxAgeIndex.value = max;
// }
// void updateAgeRange(double minAge, double maxAge) {
//   minAgeRange.value = minAge;
//   maxAgeRange.value = maxAge;
// }
