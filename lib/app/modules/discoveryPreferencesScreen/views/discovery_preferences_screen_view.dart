import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/theme.dart';
import '../../../widgets/customeDropDownWidget.dart';
import '../../signUpScreen/views/screen/match_preference_screen.dart';
import '../controllers/discovery_preferences_screen_controller.dart';

class DiscoveryPreferencesScreenView
    extends GetView<DiscoveryPreferencesScreenController> {
  @override
  final controller = Get.put(DiscoveryPreferencesScreenController());

  DiscoveryPreferencesScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
              ),
            ),
            centerTitle: true,
            title: Text(
              'Discovery Preferences',
              style: TextStyle(
                  fontSize: width * 0.045, fontWeight: FontWeight.w600),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.03),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Text(
                    'Connect With',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: width * 0.038,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Text(
                    "Let's define who you're interested in meeting on our platform!",
                    style:
                        TextStyle(color: Colors.grey, fontSize: width * 0.03),
                  ),
                ),
                SizedBox(height: height * 0.01),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: CustomeDropDownWidget(
                    downIcon: Icons.keyboard_arrow_down,
                    hint: (controller.matchPreferences.value?.searchingFor
                                ?.isEmpty ??
                            true)
                        ? 'Connect with...'
                        : controller.matchPreferences.value!.searchingFor,
                    // hint: "Connect with....",
                    isGrey: true,
                    list: CommonList.searchTypeList,
                    onSelected: (String value, IconData? icon) {
                      controller.matchPreferences.value = controller
                          .matchPreferences.value!
                          .copyWith(searchingFor: value);
                    },
                  ),
                ),
                SizedBox(height: height * 0.03),
                Obx(() => buildRangeSlider(
                      'Age Range',
                      double.parse(
                          controller.matchPreferences.value!.minAgeRange),
                      double.parse(
                          controller.matchPreferences.value!.maxAgeRange),
                      // distanceRange.value = double.parse(matchPreferences.value!.distanceRange);
                      (min, max) {
                        controller.updateRange(min, max);
                      },
                    )),
                SizedBox(height: height * 0.025),
                Obx(() => buildSlider(
                      'Distance Range In km',
                      double.parse(
                          controller.matchPreferences.value!.distanceRange),
                      10,
                      50,
                      (value) => controller.updateDistanceRange(value),
                    )),
                SizedBox(height: height * 0.025),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Go Global',
                        style: TextStyle(
                            color: Colors.black, fontSize: width * 0.045),
                      ),
                      Obx(() => Switch(
                            value: controller
                                .matchPreferences.value!.isGlobalSearch,
                            activeColor: Colors.white,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: Colors.black,
                            activeTrackColor: AppColor.appColorDartPink,
                            focusColor: Colors.green,
                            onChanged: (value) {
                              controller.matchPreferences.value = controller
                                  .matchPreferences.value!
                                  .copyWith(isGlobalSearch: value);
                              // controller.goGlobal.value = value;
                            },
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Text(
                    "Going global will allow you to see people from all over the world.",
                    style:
                        TextStyle(color: Colors.grey, fontSize: width * 0.035),
                  ),
                ),
                SizedBox(
                  height: height * 0.06,
                ),
                Align(
                  alignment: Alignment.center,
                  child: CustomButton(
                    text: 'Update',
                    onPressed: () {
                      controller.updateOnDatabase();
                    },
                  ),
                ),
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
            onChanged: (newValue) {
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
            },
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
