import 'package:get/get.dart';

import '../controllers/account_and_security_screen_controller.dart';

class AccountAndSecurityScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountAndSecurityScreenController>(
      () => AccountAndSecurityScreenController(),
    );
  }
}
