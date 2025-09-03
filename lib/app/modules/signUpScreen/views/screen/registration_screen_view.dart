import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/NDIS_number_screen.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/introvideoScreen.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/uplode_photo_screen_view.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/currentLocationPicker.dart';
import 'package:ability_amore/app/widgets/customeDatePicker.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/list.dart';

class RegistrationScreenView extends GetView<SignUpScreenController> {
  RegistrationScreenView({super.key, this.fromWare, this.userName});

  String? fromWare;
  String? userName;

  final formKey = GlobalKey<FormState>();
SignUpScreenController controller = Get.put(SignUpScreenController());
  @override
  Widget build(BuildContext context) {

    controller.nameController.text = userName??'';
    Get.put(SignUpScreenController());
    controller.printAllData();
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
              child: Form(
                key: formKey,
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
                    if(fromWare?.isEmpty??false ||fromWare != 'Apple')...[
                    MyTextFeild(
                      hintText: 'Name',
                      validator: "Name",
                      controller: controller.nameController,
                    ),
                    SizedBox(height: height * 0.02),
                    ],
                    Obx(() => CustomDatePicker(
                          hintText: controller.selectedDob.value.isNotEmpty
                              ? controller.selectedDob.value
                              : 'Birthday',
                          onDateChanged: (pickedDate) {
                            controller.setSelectedDate(pickedDate);
                            print(pickedDate);
                          },
                          iconSize: width *
                              0.05, // Adjust icon size based on your design
                        )),
                    SizedBox(height: height * 0.02),
                    CustomeDropDownWidget(
                      list: CommonList.genderList,
                      hint: 'Gender',
                      onSelected: (String value, IconData? icon) {
                        controller.selectedGender = value;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    CustomeDropDownWidget(
                      hint: 'Pronouns',
                      list: CommonList.pronounsList,
                      onSelected: (String value, IconData? icon) {
                        print(value);
                        controller.selectPronouns = value;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    Obx(() => CurrentLocationPicker(
                          hintText: controller.selectLocation.value.isNotEmpty
                              ? controller.selectLocation.value
                              : 'Location',
                          onAddressChanged: (address) {
                            controller.selectLocation.value = address;
                          },
                          iconSize: width *
                              0.05, // Adjust icon size based on your design
                        )),
                    SizedBox(height: height * 0.02),
                    CustomeDropDownWidget(
                      hint: 'Religion',
                      list: CommonList.religionList,
                      onSelected: (String value, IconData? icon) {
                        controller.selectReligion = value;
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    CustomButton(
                      text: 'Next',
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          if (controller.selectedDob.isNotEmpty) {
                            if (controller.selectedGender.isNotEmpty) {
                              if (true) {
                                if (true) {
                                  if (true) {
                                    print(controller.selectedGender);
                                    print(controller.selectPronouns);
                                    print(controller.selectLocation);
                                    print(controller.selectReligion);
                                    print(controller.selectedDob);
                                    print(controller.nameController.text);

                                    // Get.to(UplodePhotoScreenView());
                                    // Get.to(SimpleVideoPlayer());
                                    Get.to(NDISNumberScreen());
                                  } else {
                                    MySnackBar.showToast(
                                        message: "Please select your Religion");
                                  }
                                } else {
                                  MySnackBar.showToast(
                                      message: "Please select your Location");
                                }
                              } else {
                                MySnackBar.showToast(
                                    message: "Please select your Pronouns");
                              }
                            } else {
                              MySnackBar.showToast(
                                  message: "Please Select Gender");
                            }
                          } else {
                            MySnackBar.showToast(
                                message: "Please select your Date of Birth");
                          }
                        }
                      },
                    ),
                    SizedBox(height: height * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
