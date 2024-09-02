import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/uplode_photo_screen_view.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/widgets/customeDatePicker.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';

class RegistrationScreenView extends GetView<SignUpScreenController> {
  RegistrationScreenView({super.key});

  SignUpScreenController controller = Get.put(SignUpScreenController());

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
              width: width * 0.92,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: width * 0.7,
                    child: Column(
                      children: [
                        const MyHeadingText(
                          text: 'Profile Essentials',
                        ),
                        SizedBox(height: height * 0.02),
                        const MySubHeadingText(
                          text:
                              "Complete your basic details to enhance your profile ",
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.035),
                  MyTextFeild(
                    hintText: 'Name',
                    validator: "Name",
                  ),
                  SizedBox(height: height * 0.02),
                  Obx(() => CustomDatePicker(
                    hintText: 'Birthday',
                    controller: TextEditingController(text: controller.selectedDate.value),
                    onDateChanged: (pickedDate) {
                      controller.setSelectedDate(pickedDate); // Update selected date
                    },
                    iconSize: width * 0.05, // Adjust icon size based on your design
                  )),
                  // Obx(() => MyTextFeild(
                  //       hintText: 'Birthday',
                  //       keyboardType: TextInputType.datetime,
                  //       controller: TextEditingController(
                  //           text: controller.selectedDate.value),
                  //       suffix: IconButton(
                  //         onPressed: () async {
                  //           DateTime? pickedDate = await showDatePicker(
                  //             context: context,
                  //             initialDate: DateTime.now(),
                  //             firstDate: DateTime(1900),
                  //             lastDate: DateTime.now(),
                  //           );
                  //           if (pickedDate != null) {
                  //             controller.setSelectedDate(
                  //                 pickedDate); // Update selected date
                  //           }
                  //         },
                  //         icon: Icon(
                  //           Icons.calendar_today_outlined,
                  //           size: width * 0.05,
                  //         ),
                  //       ),
                  //     )),
                  SizedBox(height: height * 0.02),
                  CustomeDropDownWidget(
                    list: CommonList.genderList,
                    hint: 'Gender',
                    onSelected: (String value, IconData? icon) {
                      print(value);
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  CustomeDropDownWidget(
                    hint: 'Pronouns',
                    list: CommonList.pronounsList,
                    onSelected: (String value, IconData? icon) {
                      print(value);
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  CustomeDropDownWidget(
                    downIcon: Icons.my_location,
                    hint: 'Location',
                    list: CommonList.religionList,
                    onSelected: (String value, IconData? icon) {
                      print(value);
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  CustomeDropDownWidget(
                    hint: 'Religion',
                    list: CommonList.religionList,
                    onSelected: (String value, IconData? icon) {
                      print(value);
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    text: 'Sign Up',
                    onPressed: () {
                      Get.to(UplodePhotoScreenView());
                    },
                  ),
                  SizedBox(height: height * 0.03),
                ],
              ),
            ),
          ),
        ));
  }
}
