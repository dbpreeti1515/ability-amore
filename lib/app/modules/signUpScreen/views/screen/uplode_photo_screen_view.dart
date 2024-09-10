import 'dart:io';

import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/bio_screen_view.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UplodePhotoScreenView extends GetView<SignUpScreenController> {
  UplodePhotoScreenView({super.key});

  SignUpScreenController controller = Get.put(SignUpScreenController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Scaffold(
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: width * 0.7,
                        child: Column(
                          children: [
                            const MyHeadingText(
                              text: 'Show Your Best Self',
                            ),
                            SizedBox(height: height * 0.015),
                            const MySubHeadingText(
                              text:
                                  "Make a Great First Impression with Your Photos",
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: height * 0.03, horizontal: width * 0.03),
                        child: SizedBox(
                          height: height * 0.44, // Define a height
                          width: double.infinity, // Define a width
                          child: GridView.builder(
                            itemCount: 6,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: width * 0.0017,
                              crossAxisSpacing: width * 0.05,
                              mainAxisSpacing: width * 0.05,
                              crossAxisCount: 3,
                            ),
                            itemBuilder: (context, index) {
                              return InkWell(
                                  onTap: () {
                                    controller.pickImage(index);
                                  },
                                  child: Obx(() =>
                                      controller.imageList[index].value == null
                                          ? CustomePhotoContainer(height, width)
                                          : CustomePhotoContainerWithImage(
                                              height, width, index))
                                  // CustomePhotoContainer(height, width)
                                  );
                            },
                          ),
                        ),
                      ),
                      CustomButton(
                        text: 'Next',
                        onPressed: () {

                          if (controller.imageList[0].value != null &&
                              controller.imageList[1].value != null &&
                              controller.imageList[2].value != null &&
                              controller.imageList[3].value != null &&
                              controller.imageList[4].value != null &&
                              controller.imageList[5].value != null) {

                            controller.uploadProfilePhotos();

                          } else {
                            MySnackBar.showToast(message: "Please select 6 images");
                          }
                        },
                        horizontalPadding: width * 0.2,
                      )
                    ],
                  ),
                ),
              ),
            )),
        Obx(() => controller.isPhotoUploading.value
            ? Container(
          width: width,
          height: height,
          color: Colors.black.withOpacity(0.5),
          child: Center(
            child: CircularProgressIndicator(
              color: AppColor.appColorDartPink,
              strokeWidth: width * 0.0025,
            ),
          ),
        )
            : const SizedBox()),
      ],
    );
  }

  Widget CustomePhotoContainer(double height, double width) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Center(
        child: Icon(
          Icons.add,
          size: width * 0.07,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget CustomePhotoContainerWithImage(double height, double width, index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.03),
            child: Image.file(
              File(controller.imageList[index].value!.path),
              // width: width * 0.25,

              fit: BoxFit.fill,
              height: height * 0.2,
              width: width * 0.3,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: InkWell(
              onTap: () {
                controller.removeImage(index);
              },
              child: Container(
                  width: width * 0.07,
                  height: width * 0.07,
                  decoration: BoxDecoration(
                    color: AppColor.appColorPink, // Background color
                    shape: BoxShape.circle, // Shape of the container
                  ),
                  child: Center(
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: width * 0.045,
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }
}
