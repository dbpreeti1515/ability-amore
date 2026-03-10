import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/constants/app_text.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../../../utils/customeButtons/customeElevatedButton.dart';
import '../../../../utils/customeText/myText.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../../../widgets/customeDropDownWidget.dart';

class MatchPreferencesScreen extends StatelessWidget {
  String fromWhere = '';
  FirebaseAuthService repo = FirebaseAuthService();

  MatchPreferencesScreen({
    Key? key,
    required this.controller,
    required this.fromWhere, // Accept controller dynamically
  }) : super(key: key);

  // MatchPreferencesScreen({super.key});
  // final controller = Get.put(SignUpScreenController());
  final formKey = GlobalKey<FormState>();

  // final GlobalKey<FormState> formKey;
  final dynamic controller; // Dynamic controller type

  @override
  Widget build(BuildContext context) {
    bool appStatus = repo.AppStatus?.value ?? true;

    bool goldAndPlatinum = true;
    if (fromWhere == 'HOME') {
      goldAndPlatinum = controller.userData.value?.subscriptionPlan == SubscriptionPlan.Platinum ||
          controller.userData.value?.subscriptionPlan == SubscriptionPlan.Gold;
    }
    // subscriptionPlan.value = controller.userData.value?.subscriptionPlan;
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    // final controller = SignUpScreenController.instance;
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
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.08,
                    ),
                    child: ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        MyHeadingText(
                          text: AppText.matchPreferences,
                        ),
                        SizedBox(height: height * 0.015),
                        MySubHeadingText(
                          text: AppText.perfectMatch,
                          color: Colors.black,
                        ),
                        SizedBox(height: height * 0.03),
                      ],
                    ),
                  ),
                  if (goldAndPlatinum) ...[
                    Obx(() => buildRangeSlider(
                          'Age Range',
                          controller.minAgeRange.value,
                          controller.maxAgeRange.value,
                          (min, max) {
                            controller.updateRange(min, max);
                          },
                        )),
                  ],
                  SizedBox(height: height * 0.025),
                  Obx(() => Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.05,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Search Globally',
                                  style: theme.textTheme.bodyLarge!
                                      .copyWith(color: theme.primaryColor),
                                ),
                                Switch(
                                  value: controller.isGlobalSearch.value,
                                  onChanged: (value) {
                                    controller.isGlobalSearch.value = value;
                                  },
                                  activeColor: AppColor.appColorPink,
                                ),
                              ],
                            ),
                          ),
                          buildSlider(
                            'Distance Range In km',
                            controller.distanceRange.value,
                            10,
                            50,
                            !controller.isGlobalSearch.value,
                            (value) => controller.updateDistanceRange(value),
                          ),
                        ],
                      )),
                  SizedBox(height: height * 0.025),
                  Obx(() => Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildDropdown(
                              AppText.gender,
                              CommonList.connectWithList,
                              controller.whomToConnectWidth.value,
                              (String value, IconData? icon) {
                                print(value);
                                controller.whomToConnectWidth.value = value;
                              },
                            ),

                            if (goldAndPlatinum) ...[
                              Obx(() => buildDropdown(
                                    AppText.searchingFor,
                                    appStatus
                                        ? CommonList.searchTypeList1
                                        : CommonList.searchTypeList,
                                    controller.whatAreYouSearchingFor.value,
                                    (String value, IconData? icon) {
                                      print(value);
                                      controller.whatAreYouSearchingFor.value =
                                          value;
                                    },
                                  )),
                            ],
                            Text(
                              AppText.height,
                              style:
                                  TextStyle(color: Colors.pink, fontSize: 16),
                            ),

                            Obx(
                              () => Form(
                                key: formKey,
                                child: MyTextFeild(
                                  controller: controller.height,
                                  hintText: '${AppText.height}....',
                                  keyboardType: TextInputType.number,
                                  heightFormat: controller.heightFormat.value,
                                  suffix: Container(
                                      margin:
                                          EdgeInsets.only(top: height * 0.025),
                                      width: width * 0.25,
                                      child: CustomeDropDownForHeightWidget(
                                        hint: controller
                                                .heightFormat.value.isNotEmpty
                                            ? controller.heightFormat.value
                                            : 'cm',
                                        list: CommonList.heightType,
                                        onSelected: (p0, p1) {
                                          print(p0);
                                          controller.heightFormat.value = p0;
                                        },
                                      )),
                                  validator: 'Height',
                                ),
                              ),
                            ),
                            SizedBox(height: height * 0.02),
                            // Obx(() => buildDropdown(
                            //       'Height',
                            //       ['< 5 ft', '5-5.5 ft', '5.5-6 ft', '> 6 ft'],
                            //       controller.height.value,
                            //       (value) => controller.updateHeight(value!),
                            //     )),
                            Obx(() {
                              print("____________TRILOK");
                              print(
                                controller.smoking.value,
                              );
                              return buildDropdown(
                                AppText.smoking,
                                CommonList.smokeTypeList,
                                controller.smoking.value,
                                (String value, IconData? icon) {
                                  print(value);
                                  controller.smoking.value = value;
                                },
                              );
                            }),
                            Obx(() => buildDropdown(
                                  AppText.alcohol,
                                  CommonList.alcoholTypeList,
                                  controller.alcohol.value,
                                  (String value, IconData? icon) {
                                    print('rrrrrrrrrrrr');
                                    print(value);
                                    controller.alcohol.value = value;
                                  },
                                )),
                            Obx(() => buildDropdown(
                                  AppText.exercise,
                                  CommonList.exerciseTypeList,
                                  controller.exercise.value,
                                  (String value, IconData? icon) {
                                    print(value);
                                    controller.exercise.value = value;
                                  },
                                )),

                            if (goldAndPlatinum) ...[
                              Obx(() => buildDropdown(
                                    AppText.disability,
                                    CommonList.disabilityTypeList,
                                    controller.disability.value,
                                    (String value, IconData? icon) {
                                      print(value);
                                      controller.disability.value = value;
                                    },
                                  )),
                            ],

                            SizedBox(height: height * 0.01),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CustomButton(
                                  transparent: true,
                                  text: 'Clear',
                                  onPressed: () {
                                    controller.clearData();
                                    // controller.smoking.refresh();

                                    controller
                                        .update(); // Ensure the controller's observables refresh
                                  },
                                  horizontalPadding: width * 0.1,
                                ),
                                CustomButton(
                                  text: 'Submit',
                                  onPressed: () {
                                    print('pppppppppppppp');
                                    print(controller.whomToConnectWidth);
                                    if (controller
                                        .whomToConnectWidth.value.isNotEmpty) {
                                      if (controller.whatAreYouSearchingFor
                                          .value.isNotEmpty) {
                                        controller.isProfileComplete = true;
                                        controller.saveToFirestore();
                                        // if (formKey.currentState!.validate()) {
                                        //
                                        //   // if (controller.smoking.value.isNotEmpty) {
                                        //   //
                                        //   //
                                        //   //
                                        //   //   if (controller.alcohol.value.isNotEmpty) {
                                        //   //     if (controller
                                        //   //         .exercise.value.isNotEmpty) {
                                        //   //       if (controller.disability.value.isNotEmpty) {
                                        //   //         // controller.isProfileComplete = true;
                                        //   //         // controller.saveToFirestore();
                                        //   //       } else {
                                        //   //         MySnackBar.showToast(
                                        //   //             message:
                                        //   //                 'Please select Disability');
                                        //   //       }
                                        //   //     } else {
                                        //   //       MySnackBar.showToast(
                                        //   //           message:
                                        //   //               'Please select Exercise');
                                        //   //     }
                                        //   //   } else {
                                        //   //     MySnackBar.showToast(
                                        //   //         message: 'Please select Alcohol');
                                        //   //   }
                                        //   // } else {
                                        //   //   MySnackBar.showToast(
                                        //   //       message: 'Please select Smoking');
                                        //   // }
                                        // }
                                      } else {
                                        MySnackBar.showToast(
                                            message:
                                                'Please select Searching For');
                                      }
                                    } else {
                                      MySnackBar.showToast(
                                          message: 'Please select Gender');
                                    }
                                  },
                                  horizontalPadding: width * 0.1,
                                ),
                              ],
                            ),
                            SizedBox(height: Get.height * 0.035),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ),
        ),
        Obx(() => controller.isLoading.value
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

  Widget buildSlider(
    String label,
    double value,
    double min,
    double max,
    bool isEnabled,
    ValueChanged<double> onChanged,
  ) {
    List<String> customLabels = [
      '10',
      '20',
      '30',
      '40',
      '50',
    ]; // Custom labels to display

    int divisions = customLabels.length - 1;

    // Map the slider value to the nearest custom label
    String getLabelForValue(double sliderValue) {
      int index = ((sliderValue - min) / (max - min) * divisions).round();
      return customLabels[index];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.width * 0.05,
          ),
          child: Text(
            label,
            style:
                theme.textTheme.bodyLarge!.copyWith(color: theme.primaryColor),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.width * 0.005,
          ),
          child: Slider(
            value: value.clamp(min, max),
            // Ensure value is within min and max range
            min: min,
            max: max,
            divisions: divisions,
            label: getLabelForValue(value),
            // Display custom label based on current value
            onChanged: isEnabled
                ? (newValue) {
                    // Snap the slider value to the nearest division
                    // double snappedValue = (newValue / (max - min) * divisions).round() * (max - min) / divisions + min;
                    // Print the corresponding custom label (e.g., "20", "30", etc.)
                    print('Distancetttt: $newValue');
                    String label = getLabelForValue(newValue);
                    // print('Distance: $label');
                    // Call the provided onChanged callback with the snapped value
                    //parse lable to double
                    onChanged(
                      double.parse(label),
                    );
                    // onChanged(label);
                  }
                : null,
            activeColor: AppColor.appColorPink,
            inactiveColor: AppColor.lightBlue,
          ),
        ),
        DividerRange(customLabels: customLabels),
      ],
    );
  }

  Widget buildRangeSlider(String label, double startValue, double endValue,
      void Function(double, double) onChanged) {
    List<String> customLabels =
        List.generate(8, (index) => (15 + index * 5).toString());

    // List<String> customLabels = [
    //   '15',
    //   '20',
    //   '24',
    //   '26',
    //   '28',
    //   '30',
    //   '32',
    //   '34',
    //   '36',
    //   '38',
    //   '40',
    //   '42',
    //   '44',
    //   '46',
    //   '48',
    //   '50',
    // ];
    double min = double.parse(customLabels[0]);
    double max = double.parse(customLabels[customLabels.length - 1]);
    // int divisions = customLabels.length - 1; // Number of divisions

    int divisions =
        customLabels.length - 1; // Number of divisions between labels

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.width * 0.05,
          ),
          child: Text(
            label,
            style:
                theme.textTheme.bodyLarge!.copyWith(color: theme.primaryColor),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.width * 0.02,
          ),
          child: RangeSlider(
            values: RangeValues(startValue, endValue),
            min: min,
            max: max,
            //divisions: (max - min).toInt(),
            divisions: divisions,
            // Number of divisions based on the range
            labels: RangeLabels(
              startValue.toStringAsFixed(0), // Show actual min value
              endValue.toStringAsFixed(0), // Show actual max value
            ),
            // divisions: divisions,
            // labels: RangeLabels(customLabels[startValue.round()], customLabels[endValue.round()],),
            onChanged: (values) {
              onChanged(
                  values.start, values.end); // Return actual values for updates
            },
            // onChanged: (values) {
            //   onChanged(values.start, values.end);
            //   double minValue = double.parse(customLabels[values.start.round()]);
            //   double maxValue = double.parse(customLabels[values.end.round()]);
            //   print('Min: $minValue, Max: $maxValue');
            //   controller.updateAgeRange(minValue, maxValue);
            // },
            activeColor: AppColor.appColorPink,
            inactiveColor: AppColor.lightBlue,
          ),
        ),
        DividerRange(customLabels: customLabels),
      ],
    );
  }
}

class DividerRange extends StatelessWidget {
  const DividerRange({
    super.key,
    required this.customLabels,
  });

  final List<String> customLabels;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Get.width * 0.05,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: customLabels.map((label) {
              return Text(
                label,
                style: theme.textTheme.titleSmall!
                    .copyWith(fontWeight: FontWeight.bold),
              );
            }).toList(),
          ),
          SizedBox(height: Get.height * 0.012),
          Divider(
            color: AppColor.appColorPink,
            thickness: 1.5,
            height: 5,
          )
        ],
      ),
    );
  }
}

Widget buildDropdown(String label, List<CustomDropdownModel> items,
    String? value, Function(String, IconData?) onSelected) {
  print("${label}...");
  print(value!.isNotEmpty);
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      MySubHeadingText(
        text: label,
        color: AppColor.appColorDartPink,
        fontWeight: FontWeight.w600,
      ),
      // Text(
      //   label,
      //   style: TextStyle(color: Colors.pink, fontSize: 16),
      // ),

      CustomeDropDownForMatchPrefWidget(
        downIcon: Icons.keyboard_arrow_down,
        hint: value!.isNotEmpty ? value! : "${label}...",
        // hint:  "${label}...",
        isGrey: true,
        list: items,
        onSelected: onSelected,
      ),
      SizedBox(height: Get.height * 0.02),
    ],
  );
}
