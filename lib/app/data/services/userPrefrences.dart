import 'package:shared_preferences/shared_preferences.dart';

class UserPreferenceStorage {
  static const String _isFirstTime = 'isFirstTime';
  static const String _textScaleKey = 'textScaleFactor';
  static Future<bool?> getIsFirstTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isFirstTime);
  }
  static Future<void> saveIsFirstTime(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFirstTime, value);
  }
  static Future<void> removeIsFirstTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isFirstTime);
  }
  static Future<double?> getTextScaleFactor() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_textScaleKey);
  }
  static Future<void> saveTextScaleFactor(double value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_textScaleKey, value);
  }
  static Future<void> removeTextScaleFactor() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_textScaleKey);
  }
}

// class UserPreferenceStorage {
//   static const String _isFirstTime = 'isFirstTime';
//
//   // Use getBool to retrieve the boolean value
//   static Future<bool?> getIsFirstTime() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getBool(_isFirstTime); // getBool instead of getString
//   }
//
//   // Saving the boolean value
//   static Future<void> saveIsFirstTime(bool value) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setBool(_isFirstTime, value);
//   }
//
//   // Removing the value
//   static Future<void> removeIsFirstTime() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_isFirstTime);
//   }
// }
