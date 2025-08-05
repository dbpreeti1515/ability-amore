import 'package:get/get.dart';

class AudioCallScreenController extends GetxController {
  // Example call duration - replace with real-time updates as needed
  var callDuration = '06:25'.obs;

  // Here you can add logic to update the callDuration, like starting a timer
  @override
  void onInit() {
    super.onInit();
    // Example of starting a timer to update the call duration
    // Timer.periodic(Duration(seconds: 1), (timer) {
    //   // Update callDuration here
    // });
  }
}
