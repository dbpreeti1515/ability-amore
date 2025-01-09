import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/search_screen.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';
import '../widget/sigle_input.dart';
import 'alcohol_screen.dart';
import 'personality_tags_screen_view.dart';

class ConnectScreen extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());

  ConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return SingleInput(
      title: 'Who Do You Want to Connect With?',
      subtitle:
          "Let's define who you're interested in meeting on our platform!",
      list: CommonList.connectWithList,
      onSelected: (value) {
        controller.whomToConnectWidth.value = value;
        print(controller.whomToConnectWidth);
      },

      onPressed: () {
        if (controller.whomToConnectWidth.isNotEmpty) {
          print(controller.whomToConnectWidth);
          controller.whatAreYouSearchingFor.value = '';
          Get.to(SearchScreen());
        } else {
          MySnackBar.showToast(message: 'Please select an option');
        }
      },
      hintText: 'Connect with.....',
    );
  }
}
