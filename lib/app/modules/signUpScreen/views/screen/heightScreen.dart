import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/smoke_screen.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';

class HeightScreen extends GetView<SignUpScreenController> {
  SignUpScreenController controller = Get.put(SignUpScreenController());

  HeightScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(
                Icons.arrow_back_ios_new_outlined,
                size: width * 0.05,
              )),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: width * 0.9,
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const MyHeadingText(
                      text: 'Your Height',
                    ),
                    SizedBox(height: height * 0.015),
                    const MySubHeadingText(
                      text: "Tell us about your height!",
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: height * 0.05),
                    Obx(
                      () => MyTextFeild(
                        controller: controller.heightController,
                        hintText: 'Height',
                        heightFormat: controller.heightType.value,
                        keyboardType: TextInputType.number,
                        suffix: Container(
                            margin: EdgeInsets.only(top: height * 0.025),
                            width: width * 0.25,

                            child: CustomeDropDownForHeightWidget(
                              hint: 'cm',
                              list: CommonList.heightType,
                              onSelected: (p0, p1) {
                                print(p0);
                                controller.heightType.value = p0;
                                print('oooooooooo');
                                print(controller.heightType.value);
                              },
                            )),
                        validator: 'Height',
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    CustomButton(
                      text: 'Next',
                      onPressed: () {
                        if (formKey.currentState!.validate()) {


                          controller.doYouSmoke = '';
                          Get.to(() => SmokeScreen());
                        }
                      },
                      horizontalPadding: width * 0.15,
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
