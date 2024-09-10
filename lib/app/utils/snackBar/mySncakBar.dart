import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/AppDebouncer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

var height = MediaQuery.of(Get.context!).size.height;
var width = MediaQuery.of(Get.context!).size.width;
final AppDebouncer _debouncer = AppDebouncer(milliseconds: 1000);

class MySnackBar {
  static void showSuccess(
      {String title = 'Action Completed',
      required String message,
      int durationInSeconds = 5}) {
    _debouncer.run(() {
      Get.rawSnackbar(
        messageText: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.04),
            border: Border.all(color: Colors.green),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.3),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.025),
                child: Row(
                  children: [
                    SizedBox(
                      width: width * 0.03,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MySubHeadingText(
                              text: title,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.005,
                        ),
                        SizedBox(
                          width: width * 0.65,
                          child: MySubHeadingText(
                            text: message,
                            fontWeight: FontWeight.w400,
                            fontSize: width * 0.03,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.closeCurrentSnackbar();
                    },
                    icon: Icon(Icons.clear,
                        color: Colors.black,
                        size: width * 0.052)),
              )
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
        duration: Duration(seconds: durationInSeconds),
        snackPosition: SnackPosition.TOP,
      );
    });
  }

  static void showWarning({String title = 'Check Your Input', required String message, int durationInSeconds = 5}) {
    _debouncer.run(() {
      Get.rawSnackbar(
        messageText: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.04),
            border: Border.all(color: AppColor.appColorDartPink),
            boxShadow: [
              BoxShadow(
                color: AppColor.appColorDartPink.withOpacity(0.3),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.018),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/bottombarIcons/warningSnackBarIcon.svg',
                      width: width * 0.11,
                    ),
                    SizedBox(
                      width: width * 0.03,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MySubHeadingText(
                              text: title,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.005,
                        ),
                        SizedBox(
                          width: width * 0.65,
                          child: MySubHeadingText(
                            text: message,
                            fontWeight: FontWeight.w400,
                            fontSize: width * 0.03,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.closeCurrentSnackbar();
                    },
                    icon: Icon(Icons.clear,
                        color: AppColor.appColorDartPink,
                        size: width * 0.052)),
              )
            ],
          ),
        ),
        backgroundColor: Colors.white,
        duration: Duration(seconds: durationInSeconds),
        snackPosition: SnackPosition.TOP,
      );
    });
  }

  static void showError({String title = 'Action Failed', required String message, int durationInSeconds = 5}) {
    _debouncer.run((){
      Get.rawSnackbar(
        messageText: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.04),
            border: Border.all(color: Colors.red),
            boxShadow: [
              BoxShadow(
                color: Colors.red.withOpacity(0.3),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.018),
                child: Row(
                  children: [
                    // SvgPicture.asset(
                    //   'assets/bottombarIcons/errorSnackBarIcon.svg',
                    //   width: width * 0.11,
                    // ),
                    SizedBox(
                      width: width * 0.03,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MySubHeadingText(
                                text: title,
                                fontWeight: FontWeight.w600,
                                color: Colors.red,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.005,
                        ),
                        SizedBox(
                          width: width * 0.65,
                          child: MySubHeadingText(
                            text: message,
                            fontWeight: FontWeight.w400,
                            fontSize: width * 0.03,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.closeCurrentSnackbar();
                    },
                    icon: Icon(Icons.clear,
                        color: Colors.black,
                        size: width * 0.052)),
              )
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
        duration: Duration(seconds: durationInSeconds),
        snackPosition: SnackPosition.TOP,
      );

    });
  }

  static void showToast(
      {String message = 'Some thing went wrong. Please try again later.'}) {
    _debouncer.run(() {
      Fluttertoast.showToast(
          msg: message,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.grey.shade900,
          textColor: Colors.white,
          fontSize: Get.width * 0.03);
    });
  }
}
