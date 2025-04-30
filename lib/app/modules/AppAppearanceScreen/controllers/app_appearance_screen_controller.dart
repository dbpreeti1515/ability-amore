import 'package:ability_amore/app/data/services/userPrefrences.dart';
import 'package:ability_amore/main.dart';
import 'package:get/get.dart';
import 'package:screen_brightness/screen_brightness.dart';

class AppAppearanceScreenController extends GetxController {
  final List<double> allowedValues = [1.0, 1.2, 1.3]; // Allowed text magnification values
  RxDouble currentValue = 1.0.obs;
  RxDouble brightnessValue = 0.5.obs; // Brightness control value

  @override
  void onInit() {
    super.onInit();
    loadTextScaleFactor(); // Load saved text scale factor
    loadBrightness(); // Load saved brightness
  }

  // Load the text scale factor from SharedPreferences
  Future<void> loadTextScaleFactor() async {
    double? savedValue = await UserPreferenceStorage.getTextScaleFactor();
    if (savedValue != null && allowedValues.contains(savedValue)) {
      currentValue.value = savedValue;
      globalTextScaleFactor.value = savedValue;
    }
  }

  // Save the text scale factor to SharedPreferences
  void saveTextScaleFactor() {
    UserPreferenceStorage.saveTextScaleFactor(globalTextScaleFactor.value);
  }

  // Increase the text scale factor
  void increaseTextScale() {
    int currentIndex = allowedValues.indexOf(globalTextScaleFactor.value);
    if (currentIndex < allowedValues.length - 1) {
      globalTextScaleFactor.value = allowedValues[currentIndex + 1];
      currentValue.value = allowedValues[currentIndex + 1];
      saveTextScaleFactor();
    }
  }

  // Decrease the text scale factor
  void decreaseTextScale() {
    int currentIndex = allowedValues.indexOf(globalTextScaleFactor.value);
    if (currentIndex > 0) {
      globalTextScaleFactor.value = allowedValues[currentIndex - 1];
      currentValue.value = allowedValues[currentIndex - 1];
      saveTextScaleFactor();
    }
  }

  // Load the brightness value
  Future<void> loadBrightness() async {
    double brightness = await ScreenBrightness().current;
    brightnessValue.value = brightness;
  }

  // Set the brightness value
  Future<void> setBrightness(double brightness) async {
    await ScreenBrightness().setScreenBrightness(brightness);
    brightnessValue.value = brightness;
  }
}
