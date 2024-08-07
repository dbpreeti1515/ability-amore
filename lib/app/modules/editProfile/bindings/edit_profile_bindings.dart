import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:get/get.dart';

class EditProfileBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<EditProfileController>(
          () => EditProfileController(),
    );
  }
}