import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class DiscoveryPreferencesScreenController extends GetxController {
  GlobalUserController userController = Get.find<GlobalUserController>();
  Rxn<MatchPreferenceModel> matchPreferences = Rxn<MatchPreferenceModel>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  RxBool isLoading = false.obs;

  void bindCurrentUser() {
    ever(userController.matchPreferences, (user) {
      matchPreferences.value = user;
      matchPreferences.refresh();
    });
  }

  Future<void> fetchPreferencesrData() async {
    matchPreferences.value = userController.matchPreferences.value;
    bindCurrentUser();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchPreferencesrData();
  }

  var minAge = 24.0.obs;
  var maxAge = 30.0.obs;
  var distanceRange = 10.0.obs;
  var goGlobal = false.obs;
  var minAgeIndex = 0.0.obs;
  var maxAgeIndex = 4.0.obs;

  var ageRange = 26.0.obs;
  var gender = ''.obs;
  var searchingFor = ''.obs;
  var height = ''.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;

  void updateRange(double min, double max) {
    matchPreferences.value =
        matchPreferences.value!.copyWith(minAgeRange: min.toString());
    matchPreferences.value =
        matchPreferences.value!.copyWith(maxAgeRange: max.toString());
    // maxAgeRange.value = max;
  }

  void updateDistanceRange(double value) {
    matchPreferences.value = matchPreferences.value!.copyWith(distanceRange: value.toString());
    print("match distance -- 00 --- ${matchPreferences.value}");
  }

  Future updateOnDatabase() async {
    User? user = await FirebaseAuthService().getCurrentUser();
    isLoading.value = true;
    try {
      await _firestore
          .collection('match_preferences')
          .doc(user!.uid)
          .set(matchPreferences.value!.toMap());
      isLoading.value = false;
      MySnackBar.showSuccess(message: 'Preferences Updated');
      userController.loadUserMatchPreferences();
      Get.back();
    } catch (e) {
      isLoading.value = false;
    }
  }
}
