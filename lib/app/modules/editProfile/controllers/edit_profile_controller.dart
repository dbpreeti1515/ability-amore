import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class EditProfileController extends GetxController{
  static EditProfileController instance = Get.find();
  var name = ''.obs;
  var birthday = DateTime.now().obs;
  var gender = ''.obs;
  var pronouns = ''.obs;
  var height = 0.0.obs;
  var religion = ''.obs;
  var hobbies = <String>[].obs;
TextEditingController editProfileController = TextEditingController();
  void addHobby(String hobby) {
    hobbies.add(hobby);
  }
  @override
  void onInit() {
    editProfileController.text = 'Tell us about yourself! Your bio helps potential matches get to know the real you.';
    super.onInit();
    for (int i = 0; i <= 5; i++) {
      imageList.add(Rx<XFile?>(null));
    }
  }
  void removeHobby(String hobby) {
    hobbies.remove(hobby);
  }
  var profilePictures = List<String?>.filled(6, null).obs; // Fixed list with 6 slots
  final ImagePicker _picker = ImagePicker();

  void addProfilePicture(int index, XFile picture) {
    profilePictures[index] = picture.path;
  }
  void removeProfilePicture(int index) {
    profilePictures[index] = null;
  }
  Future<void> takePicture(int index) async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      addProfilePicture(index, pickedFile);
    }
  }
  var smokingHabits = ''.obs;
  var drinkingHabits = ''.obs;
  var workout = ''.obs;
  void updateSmokingHabits(String value) {
    smokingHabits.value = value;
  }
  void updateDrinkingHabits(String value) {
    drinkingHabits.value = value;
  }

  void updateWorkout(String value) {
    workout.value = value;
  }

  var selectedDate = ''.obs;
  void setSelectedDate(DateTime date) {
    selectedDate.value = DateFormat('yyyy-MM-dd').format(date);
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
}