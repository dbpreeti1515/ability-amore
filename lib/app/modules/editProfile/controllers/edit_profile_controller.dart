import 'dart:io';
import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class EditProfileController extends GetxController {
  static EditProfileController instance = Get.find();
  var name = ''.obs;
  var gender = ''.obs;
  var pronouns = ''.obs;
  var height = 0.0.obs;
  var religion = ''.obs;
  var hobbies = <String>[].obs;

  TextEditingController aboutBioController = TextEditingController();
  late TextEditingController nameController;
  TextEditingController heightController = TextEditingController();
  TextEditingController describeDisabilityController = TextEditingController();
  var heightType = 'Feet'.obs;
  RxBool isLoading = false.obs;

  void addHobby(String hobby) {
    hobbies.add(hobby);
  }

  RxList<Hobby> hobbiesList = <Hobby>[].obs;
  RxList<Hobby> selectedHobbies = <Hobby>[].obs;

  void initiladData() async {
    nameController = TextEditingController(text: currentUserData.value!.name);
    describeDisabilityController.text =
        currentUserData.value!.describeDisability;
    print(currentUserData.value!.height);
    String heightString = currentUserData.value!.height;
    RegExp regExp = RegExp(r'([0-9.]+)\s*(\D+)');
    var match = regExp.firstMatch(heightString);

    if (match != null) {
      String number = match.group(1)!; // The number part
      String unit = match.group(2)!.trim(); // The string part (unit)

      print("Number: $number");
      print("Unit: $unit");
      heightController.text = number;
      heightType.value = unit;
      hobbiesList.value = await UserRepository().fetchHobbiesFromFirestore();
      aboutBioController.text = currentUserData.value!.whoAreYou;
    } else {
      print("Invalid input");
    }
  }

  @override
  void onInit() async {
    getCurrentUser();
    super.onInit();
    for (int i = 0; i <= 5; i++) {
      imageList.add(Rx<XFile?>(null));
    }
    initiladData();
  }

  void removeHobby(String hobby) {
    hobbies.remove(hobby);
  }

  var profilePictures =
      List<String?>.filled(6, null).obs; // Fixed list with 6 slots
  final ImagePicker _picker = ImagePicker();

  void addProfilePicture(int index, XFile picture) {
    profilePictures[index] = picture.path;
  }

  void removeProfilePicture(int index) {
    profilePictures[index] = null;
  }

  Future<void> takePicture(int index) async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      addProfilePicture(index, pickedFile);
    }
  }

  var selectedDate = ''.obs;

  void setSelectedDate(DateTime date) {
    selectedDate.value = DateFormat('yyyy-MM-dd').format(date);
    currentUserData.value =
        currentUserData.value!.copyWith(dob: selectedDate.value);
  }

  void removeImage(int index) {
    imageList[index].value = null;
  }

  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;

  Future<void> pickImage(int index) async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      imageList[index].value = XFile(pickedImage.path);
    }
  }

  Rx<UserModel?> currentUserData = Rx<UserModel?>(null);

  void getCurrentUser() {
    UserModel originalUser = Get.arguments;

    currentUserData.value = UserModel(
      uid: originalUser.uid,
      email: originalUser.email,
      phone: originalUser.phone,
      name: originalUser.name,
      dob: originalUser.dob,
      gender: originalUser.gender,
      pronouns: originalUser.pronouns,
      location: originalUser.location,
      religion: originalUser.religion,
      whoAreYou: originalUser.whoAreYou,
      hobbies: List.from(originalUser.hobbies),
      // Deep copy of hobbies
      height: originalUser.height,
      doYouSmoke: originalUser.doYouSmoke,
      doYouDrinkAlcohol: originalUser.doYouDrinkAlcohol,
      doYouExercise: originalUser.doYouExercise,
      yourDisabilityType: originalUser.yourDisabilityType,
      describeDisability: originalUser.describeDisability,
      profilePhotoUrls: List.from(originalUser.profilePhotoUrls),
      // Deep copy of profile photos
      chatRoomsIdList: List.from(originalUser.chatRoomsIdList),
      // Deep copy of chat rooms list
      matchedUserList: List.from(originalUser.matchedUserList),
      // Deep copy of matched user list
      profileComplete: originalUser.profileComplete,
      fcmToken: originalUser.fcmToken,
      likedUsers: List.from(originalUser.likedUsers),
      likedBy: List.from(originalUser.likedBy),
      superLike: List.from(originalUser.superLike),
      superLikeBy: List.from(originalUser.superLikeBy),
      disLikedUsers: List.from(originalUser.disLikedUsers),
      whomToConnectWidth: originalUser.whomToConnectWidth,
      whatAreYouSearchingFor: originalUser.whatAreYouSearchingFor,
      isOnCall: originalUser.isOnCall,
    );
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  RxBool isPhotoUploading = false.obs;
  List<String> photoUrls = [];

  Future<List<String>> uploadProfilePhotos() async {
    isLoading.value = true;
    isPhotoUploading.value = true;
    User? user = FirebaseAuth.instance.currentUser;
    try {
      for (var i = 0; i < imageList.length; i++) {
        XFile? imageFile = imageList[i].value;
        print(imageFile != null);
        print('_+________________________________');
        if (imageFile != null) {
          String fileName = "userProfilePhotos/${user!.uid}/profilePhoto_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);
          UploadTask uploadTask = ref.putFile(File(imageFile.path));
          TaskSnapshot taskSnapshot = await uploadTask;
          String downloadUrl = await taskSnapshot.ref.getDownloadURL();
          currentUserData.value!.profilePhotoUrls[i] = downloadUrl;
          currentUserData.refresh();

          // photoUrls.add(downloadUrl);
        }
        await _firestore
            .collection('users')
            .doc(currentUserData.value!.uid)
            .set(currentUserData.value!.toMap());
        Get.find<GlobalUserController>().loadCurrentUser();
      }
      isPhotoUploading.value = false;
      isLoading.value = false;
      // Get.to(BioScreenView());
    } catch (e) {
      isPhotoUploading.value = false;
      print("Error uploading photos: $e");
      isLoading.value = false;
    }

    return photoUrls;
  }
}
