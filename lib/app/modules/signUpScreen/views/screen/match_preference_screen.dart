import 'package:ability_amore/app/utils/constants/app_text.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../../../utils/customeButtons/customeElevatedButton.dart';
import '../../../../utils/customeText/myText.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../../../widgets/customeDropDownWidget.dart';
import '../../controllers/sign_up_screen_controller.dart';
class MatchPreferencesScreen extends StatelessWidget {
   MatchPreferencesScreen({super.key});
  final controller = Get.put(SignUpScreenController());
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final controller = SignUpScreenController.instance;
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
                Obx(() =>
                    buildRangeSlider(
                      'Age Range',
                      controller.minAgeIndex.value,
                      controller.maxAgeIndex.value,
                      0,
                      3,
                      (min, max) {
                        controller.updateRange(min, max);
                      },
                    )),
                SizedBox(height: height * 0.025),
                Obx(() => buildSlider(
                      'Distance Range',
                      controller.distanceRange.value,
                     10,
                      50,
                      (value) => controller.updateDistanceRange(value),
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
                          Obx(() => buildDropdown(
                                AppText.searchingFor,
                            CommonList.searchForList,
                                controller.whatAreYouSearchingFor.value,
                                (String value, IconData? icon) {
                              print(value);
                              controller.whatAreYouSearchingFor.value = value;
                            },
                              )),
                          Text(
                            AppText.height,
                            style: TextStyle(color: Colors.pink, fontSize: 16),
                          ),
                          Form(
                            key:formKey,
                            child: MyTextFeild(
                              controller: controller.height,
                              hintText: '${AppText.height}....',
                              keyboardType: TextInputType.number,
                              suffix: Container(
                                  margin: EdgeInsets.only(top: height * 0.025),
                                  width: width * 0.25,
                                  child: CustomeDropDownForHeightWidget(
                                    hint: 'Feet',
                                    list: CommonList.heightType,
                                    onSelected: (p0, p1) {
                                      print(p0);
                                      controller.heightFormat.value = p0;
                                    },
                                  )),
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                          // Obx(() => buildDropdown(
                          //       'Height',
                          //       ['< 5 ft', '5-5.5 ft', '5.5-6 ft', '> 6 ft'],
                          //       controller.height.value,
                          //       (value) => controller.updateHeight(value!),
                          //     )),
                          Obx(() => buildDropdown(
                                AppText.smoking,
                               CommonList.smokeTypeList,
                                controller.smoking.value,
                                (String value, IconData? icon) {
                              print(value);
                              controller.smoking.value = value;
                            },
                              )),
                          Obx(() => buildDropdown(
                                AppText.alcohol,
                                CommonList.alcoholTypeList,
                                controller.alcohol.value,
                                (String value, IconData? icon) {
                                  print('rrrrrrrrrrrr');
                              print(value);
                              controller.alcohol.value = value;
                            },
                              )),    Obx(() => buildDropdown(
                                AppText.exercise,
                                CommonList.exerciseTypeList,
                                controller.exercise.value,
                                (String value, IconData? icon) {
                              print(value);

                              controller.exercise.value = value;

                            },
                              )),    Obx(() => buildDropdown(
                                AppText.disability,
                                CommonList.disabilityTypeList,
                                controller.disability.value,
                                (String value, IconData? icon) {
                              print(value);
                              controller.disability.value = value;
                            },
                              )),
                          SizedBox(height: height * 0.01),
                          Center(
                            child: CustomButton(
                              text: 'Submit',
                              onPressed: (){
                                if(controller.whomToConnectWidth.isNotEmpty){
                                  if(controller.whatAreYouSearchingFor.isNotEmpty){
                                    if(formKey.currentState!.validate()){
                                      if(controller.smoking.value.isNotEmpty){
                                        if(controller.alcohol.value.isNotEmpty){
                                          if(controller.exercise.value.isNotEmpty){
                                            if(controller.disability.value.isNotEmpty) {
                                              controller.isProfileComplete = true;
                                              controller.saveUserToFirestore();

                                            }else{
                                              MySnackBar.showToast(message: 'Please select Disability');
                                            }

                                            }else{
                                            MySnackBar.showToast(message: 'Please select Exercise');
                                          }
                                        }else{
                                          MySnackBar.showToast(message: 'Please select Alcohol');
                                        }

                                      }else{
                                        MySnackBar.showToast(message: 'Please select Smoking');
                                      }

                                    }else{
                                      MySnackBar.showToast(message: 'Please select Height');
                                    }

                                  }else{
                                    MySnackBar.showToast(message: 'Please select Searching For');

                                  }

                                }
                                else{
                                  MySnackBar.showToast(message: 'Please select Gender');
                                }
                              },

                              horizontalPadding: width * 0.15,
                            ),
                          ),
                          SizedBox(height: Get.height * 0.035 ),
                        ],
                      ),
                    )),
              ],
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
             style: theme.textTheme.bodyLarge!.copyWith(color: theme.primaryColor),
           ),
         ),
         Padding(
           padding: EdgeInsets.symmetric(
             horizontal: Get.width * 0.005,
           ),
           child: Slider(
             value: value.clamp(min, max), // Ensure value is within min and max range
             min: min,
             max: max,
             divisions: divisions,
             label: getLabelForValue(value), // Display custom label based on current value
             onChanged: (newValue) {
               // Snap the slider value to the nearest division
               // double snappedValue = (newValue / (max - min) * divisions).round() * (max - min) / divisions + min;
               // Print the corresponding custom label (e.g., "20", "30", etc.)
               print('Distancetttt: $newValue');
               String label = getLabelForValue(newValue);
               // print('Distance: $label');
               // Call the provided onChanged callback with the snapped value
               //parse lable to double
                onChanged(double.parse(label),);
               // onChanged(label);
             },
             activeColor: AppColor.appColorPink,
             inactiveColor: AppColor.lightBlue,
           ),
         ),
         DividerRange(customLabels: customLabels),
       ],
     );
   }

   Widget buildRangeSlider(String label, double startValue, double endValue, double min, double max, void Function(double, double) onChanged) {
    List<String> customLabels = [
      '24',
      '26',
      '28',
      '30',
    ]; // Custom labels to display
    int divisions = customLabels.length - 1; // Number of divisions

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
            divisions: divisions,
            labels: RangeLabels(
              customLabels[startValue.round()],
              customLabels[endValue.round()],
            ),
            onChanged: (values) {
              onChanged(values.start, values.end);
              double minValue = double.parse(customLabels[values.start.round()]);
              double maxValue = double.parse(customLabels[values.end.round()]);
              print('Min: $minValue, Max: $maxValue');
              controller.updateAgeRange(minValue, maxValue);
            },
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

Widget buildDropdown(String label, List<CustomDropdownModel> items, String? value,
Function(String, IconData?) onSelected) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(color: Colors.pink, fontSize: 16),
      ),
      CustomeDropDownWidget(
        downIcon: Icons.keyboard_arrow_down,
        hint:  value!.isNotEmpty ? value! : "${label}......",
        list:  items,
        onSelected: onSelected
      ),
      SizedBox(height: Get.height * 0.02 ),
    ],
  );
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../utils/constants/app_text.dart';
// import '../../../../utils/customeText/myText.dart';
// import '../../controllers/sign_up_screen_controller.dart';
//
// class MatchPreferencesScreen extends StatelessWidget {
//   final controller = SignUpScreenController.instance;
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     final controller = SignUpScreenController.instance;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back_ios_new_outlined,
//             size: width * 0.05,
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.1),
//         child: ListView(
//           children: <Widget>[
//             MyHeadingText(
//               text: AppText.matchPreferences,
//             ),
//             SizedBox(height: height * 0.015),
//             Text(
//               AppText.perfectMatch,
//               style: TextStyle(fontSize: 16, fontFamily: 'Lato'),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 24),
//             Obx(() => buildRangeSlider(
//               'Age Range',
//               controller.minAge.value,
//               controller.maxAge.value,
//               18,
//               60,
//                   (min, max) {
//                 controller.updateAgeRange(min, max);
//               },
//             )),
//             // Other widgets like Dropdowns, etc.
//           ],der(String label, double value, double min, double max, ValueChanged<double> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(color: Colors.pink, fontSize: 16),
//         ),
//         Slider(
//           value: value,
//           min: min,
//           max: max,
//
//           divisions: (max - min).toInt(),
//           label: value.round().toString(),
//           onChanged: onChanged,
//           activeColor: AppColor.lightBlue,
//           inactiveColor: AppColor.lightBlue,
//         ),
//         SizedBox(height: 16),
//       ],
//     );
//   }
//
//   Widget buildDropdown(String label, List<String> items, String? value, ValueChanged<String?> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(color: Colors.pink, fontSize: 16),
//         ),
//         DropdownButtonFormField<String>(
//           decoration: InputDecoration(
//             enabledBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: Colors.pink),
//             ),
//             focusedBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: Colors.pink),
//             ),
//           ),
//           value: value == '' ? null : value,
//           isExpanded: true,
//           items: items.map<DropdownMenuItem<String>>((String item) {
//             return DropdownMenuItem<String>(
//               value: item,
//               child: Text(item),
//             );
//           }).toList(),
//           onChanged: onChanged,
//         ),
//         SizedBox(height: 16),
//       ],
//     );
//   }
// }
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// //
// // import '../../../../utils/constants/app_text.dart';
// // import '../../../../utils/customeText/myText.dart';
// // import '../../controllers/sign_up_screen_controller.dart';
// //
// // class MatchPreferencesScreen extends StatelessWidget {
// //   final controller = SignUpScreenController.instance;
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     var height = MediaQuery.of(context).size.height;
// //     var width = MediaQuery.of(context).size.width;
// //     final controller = SignUpScreenController.instance;
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         leading: IconButton(
// //           onPressed: () {
// //             Get.back();
// //           },
// //           icon: Icon(
// //             Icons.arrow_back_ios_new_outlined,
// //             size: width * 0.05,
// //           ),
// //         ),
// //       ),
// //       body: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: width * 0.1),
// //         child: ListView(
// //           children: <Widget>[
// //             MyHeadingText(
// //               text: AppText.matchPreferences,
// //             ),
// //             SizedBox(height: height * 0.015),
// //             Text(
// //               AppText.perfectMatch,
// //               style: TextStyle(fontSize: 16, fontFamily: 'Lato'),
// //               textAlign: TextAlign.center,
// //             ),
// //             SizedBox(height: 24),
// //             Obx(() => buildRangeSlider(
// //               'Age Range',
// //               controller.minAge.value,
// //               controller.maxAge.value,
// //               18,
// //               60,
// //                   (min, max) {
// //                 controller.updateAgeRange(min, max);
// //               },
// //             )),
// //             // Other widgets like Dropdowns, etc.
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget buildRangeSlider(String label, double startValue, double endValue, double min, double max, void Function(double, double) onChanged) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(
//         ),
//       ),
//     );
//   }
//
//   Widget buildRangeSlider(String label, double startValue, double endValue, double min, double max, void Function(double, double) onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(color: Colors.pink, fontSize: 16),
//         ),
//         RangeSlider(
//           values: RangeValues(startValue, endValue),
//           min: min,
//           max: max,
//           divisions: (max - min).toInt(),
//           labels: RangeLabels(
//             startValue.round().toString(),
//             endValue.round().toString(),
//           ),
//           onChanged: (values) {
//             onChanged(values.start, values.end);
//           },
//           activeColor: Colors.pink,
//           inactiveColor: Colors.lightBlue,
//         ),
//         SizedBox(height: 16),
//       ],
//     );
//   }
// }
//
