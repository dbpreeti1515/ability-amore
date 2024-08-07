import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../../theme/theme.dart';
import '../../../../../utils/constants/app_text.dart';
import '../../../../../utils/customeButtons/customeElevatedButton.dart';
import '../../../../../utils/customeText/myText.dart';
import '../../../../../utils/customeTextField/myTextField.dart';
import '../../../controllers/edit_profile_controller.dart';
class EditBio extends StatelessWidget {
  const EditBio({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = EditProfileController.instance;
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        backgroundColor: Colors.white,
   appBar: AppBar(
      shadowColor: Colors.black,
      elevation: 1.5,
      centerTitle: true,
      title: const Text('Who Are You?'),
      titleTextStyle: theme.textTheme.headlineSmall,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          size: width * 0.04,
          weight: 3,
        ),
        onPressed: () {
          Get.back();
        },
      ),
    ),
        body: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: width * 0.9,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  SizedBox(height: height * 0.02),

                  MyTextFeild(
                    controller: controller.editProfileController,
                    hintText: 'Write About Yourself',
                    maxLines: 7,
                    maxLength: 250,
                  ),
                  SizedBox(height: height * 0.01),
                  CustomButton(
                    text: 'Save Changes',
                    onPressed: () {
                      Get.back();
                    },
                    horizontalPadding: width * 0.12,
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
