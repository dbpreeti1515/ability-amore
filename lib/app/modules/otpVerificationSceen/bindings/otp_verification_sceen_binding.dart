import 'package:get/get.dart';

import '../controllers/otp_verification_sceen_controller.dart';

class OtpVerificationSceenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpVerificationSceenController>(
      () => OtpVerificationSceenController(),
    );
  }
}
