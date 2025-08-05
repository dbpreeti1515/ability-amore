import 'dart:io';
import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class EditProfileController extends GetxController {
  static EditProfileController instance = Get.find();
  TextEditingController aboutBioController = TextEditingController();
  late TextEditingController nameController;
  TextEditingController heightController = TextEditingController();
  TextEditingController describeDisabilityController = TextEditingController();
  var heightType = 'Feet'.obs;
  RxBool isLoading = false.obs;
  RxList<Hobby> hobbiesList = <Hobby>[].obs;
  RxList<Hobby> selectedHobbies = <Hobby>[].obs;
  var selectedDate = ''.obs;
  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  Rx<UserModel?> currentUserData = Rx<UserModel?>(null);
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() async {
    getCurrentUser();
    super.onInit();
    for (int i = 0; i <= 5; i++) {
      imageList.add(Rx<XFile?>(null));
    }
    initialData();
  }

  void initialData() async {
    nameController = TextEditingController(text: currentUserData.value!.name);
    describeDisabilityController.text =
        currentUserData.value!.describeDisability;
    String heightString = currentUserData.value!.height;
    RegExp regExp = RegExp(r'([0-9.]+)\s*(\D+)');
    var match = regExp.firstMatch(heightString);
    if (match != null) {
      String number = match.group(1)!; // The number part
      String unit = match.group(2)!.trim(); // The string part (unit)
      heightController.text = number;
      heightType.value = unit;
    } else {
      print("Invalid input");
      MySnackBar.showToast(message: 'Invalid input');
    }
    hobbiesList.value = await UserRepository().fetchHobbiesFromFirestore();
    aboutBioController.text = currentUserData.value!.whoAreYou;
    selectedHobbies.assignAll(currentUserData.value!.hobbies);
  }

  void setSelectedDate(DateTime date) {
    selectedDate.value = DateFormat('yyyy-MM-dd').format(date);
    currentUserData.value =
        currentUserData.value!.copyWith(dob: selectedDate.value);
  }

  void removeImage(int index) {
    imageList[index].value = null;
  }

  Future<void> pickImage(int index) async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      imageList[index].value = XFile(pickedImage.path);
    }
  }

  void getCurrentUser() {
    UserModel originalUser = Get.arguments;
    currentUserData.value =
        originalUser.copyWith(); // Assuming a copy method exists in your model
  }

  Future uploadProfilePhotos() async {
    isLoading.value = true;
    User? user = FirebaseAuth.instance.currentUser;
    try {
      for (var i = 0; i < imageList.length; i++) {
        XFile? imageFile = imageList[i].value;
        if (imageFile != null) {
          String fileName = "userProfilePhotos/${user!.uid}/profilePhoto_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);
          UploadTask uploadTask = ref.putFile(File(imageFile.path));
          TaskSnapshot taskSnapshot = await uploadTask;
          String downloadUrl = await taskSnapshot.ref.getDownloadURL();
          currentUserData.value!.profilePhotoUrls[i] = downloadUrl;
          currentUserData.refresh();
        }
        await _firestore
            .collection('users')
            .doc(currentUserData.value!.uid)
            .set(currentUserData.value!.toMap());
        Get.find<GlobalUserController>().loadCurrentUser();
      }
      MySnackBar.showSuccess(message: 'Profit update Successfull');
      isLoading.value = false;
      Get.back();
    } catch (e) {
      isLoading.value = false;
      MySnackBar.showToast();
    }
  }

  // RxString videoUrl = ''.obs;
  RxBool isVideoUploading = false.obs;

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
      currentUserData.value =
          currentUserData.value!.copyWith(introVideoUrl: downloadUrl);
      // currentUserData.value.introVideoUrl = downloadUrl;
      print('Video uploaded! URL: $downloadUrl');
      return downloadUrl; // Return the video URL
    } catch (e) {
      isVideoUploading.value = false;
      print('Error uploading video: $e');
      return null;
    }
  }
}
//
// var profilePictures =
//     List<String?>.filled(6, null).obs; // Fixed list with 6 slots
// final ImagePicker _picker = ImagePicker();
//
// void addProfilePicture(int index, XFile picture) {
//   profilePictures[index] = picture.path;
// }
//
// void removeProfilePicture(int index) {
//   profilePictures[index] = null;
// }

// Future<void> takePicture(int index) async {
//   final XFile? pickedFile =
//       await _picker.pickImage(source: ImageSource.camera);
//   if (pickedFile != null) {
//     addProfilePicture(index, pickedFile);
//   }
// }

// currentUserData.value = UserModel(
//   uid: originalUser.uid,
//   email: originalUser.email,
//   phone: originalUser.phone,
//   name: originalUser.name,
//   dob: originalUser.dob,
//   gender: originalUser.gender,
//   pronouns: originalUser.pronouns,
//   location: originalUser.location,
//   religion: originalUser.religion,
//   whoAreYou: originalUser.whoAreYou,
//   hobbies: List.from(originalUser.hobbies),
//   height: originalUser.height,
//   doYouSmoke: originalUser.doYouSmoke,
//   doYouDrinkAlcohol: originalUser.doYouDrinkAlcohol,
//   doYouExercise: originalUser.doYouExercise,
//   yourDisabilityType: originalUser.yourDisabilityType,
//   describeDisability: originalUser.describeDisability,
//   profilePhotoUrls: List.from(originalUser.profilePhotoUrls),
//   chatRoomsIdList: List.from(originalUser.chatRoomsIdList),
//   matchedUserList: List.from(originalUser.matchedUserList),
//   profileComplete: originalUser.profileComplete,
//   fcmToken: originalUser.fcmToken,
//   likedUsers: List.from(originalUser.likedUsers),
//   likedBy: List.from(originalUser.likedBy),
//   superLike: List.from(originalUser.superLike),
//   superLikeBy: List.from(originalUser.superLikeBy),
//   disLikedUsers: List.from(originalUser.disLikedUsers),
//   whomToConnectWidth: originalUser.whomToConnectWidth,
//   whatAreYouSearchingFor: originalUser.whatAreYouSearchingFor,
//   isOnCall: originalUser.isOnCall,
//   messageNotification: originalUser.messageNotification,
//   newMatchNotification: originalUser.newMatchNotification,
//   profileVerification: originalUser.profileVerification,
//   profileVisibility: originalUser.profileVisibility,
//   pushNotification: originalUser.pushNotification
//
// );
