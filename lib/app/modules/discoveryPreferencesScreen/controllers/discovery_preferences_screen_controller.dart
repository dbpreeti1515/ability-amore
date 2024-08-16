import 'package:get/get.dart';

class DiscoveryPreferencesScreenController extends GetxController {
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

  void updateAgeRange(double min, double max) {
    minAgeIndex.value = min;
    maxAgeIndex.value = max;
  }
  void updateRange(double value) => ageRange.value = value;
  void updateDistanceRange(double value) => distanceRange.value = value;
  void updateGender(String value) => gender.value = value;
  void updateSearchingFor(String value) => searchingFor.value = value;
  void updateHeight(String value) => height.value = value;
  void updateSmoking(String value) => smoking.value = value;
  void updateAlcohol(String value) => alcohol.value = value;
}
