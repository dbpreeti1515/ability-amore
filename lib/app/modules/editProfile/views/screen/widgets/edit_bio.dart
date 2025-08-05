import 'package:ability_amore/app/widgets/About_Bio_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/edit_profile_controller.dart';

class EditBio extends GetView<EditProfileController> {
  EditBio({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BioFormWidget(
        textController: controller.aboutBioController,
        onNextPressed: () {
          controller.currentUserData.value = controller.currentUserData.value!
              .copyWith(whoAreYou: controller.aboutBioController.text);
          Get.back();
        },
        formKey: _formKey);
  }
}
