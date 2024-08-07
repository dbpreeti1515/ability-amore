import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController{

  var name = ''.obs;
  var birthday = DateTime.now().obs;
  var gender = ''.obs;
  var pronouns = ''.obs;
  var height = 0.0.obs;
  var religion = ''.obs;
  var hobbies = <String>[].obs;



  void addHobby(String hobby) {
    hobbies.add(hobby);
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
}