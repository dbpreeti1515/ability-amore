import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/constants/list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/theme.dart';
import '../../../widgets/customeDropDownWidget.dart';
import '../../signUpScreen/views/screen/match_preference_screen.dart';
import '../controllers/discovery_preferences_screen_controller.dart';

class DiscoveryPreferencesScreenView extends GetView<DiscoveryPreferencesScreenController> {
  @override
  final controller = Get.put(DiscoveryPreferencesScreenController());
  DiscoveryPreferencesScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {Get.back();},
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title:  Text('Discovery Preferences',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.03),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: Text('Connect With', style: TextStyle(color: Colors.black, fontSize: width*0.038,fontWeight: FontWeight.w600),),
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: Text(
                "Let's define who you're interested in meeting on our platform!",
                style: TextStyle(color: Colors.grey, fontSize: width*0.03),
              ),
            ),
            SizedBox(height: height * 0.01),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: CustomeDropDownWidget(
                downIcon: Icons.keyboard_arrow_down,
                hint: "Connect with....",
                list: CommonList.searchTypeList,
                onSelected: (String value, IconData? icon) {
                  print(value);
                },
              ),
            ),              SizedBox(height: height * 0.03),
            Obx(() => buildRangeSlider(
              'Age Range',
              controller.minAgeIndex.value,
              controller.maxAgeIndex.value,
              0,
              4,
                  (min, max) {
                controller.updateAgeRange(min, max);
              },
            )),
            SizedBox(height: height * 0.025),
            Obx(() => buildSlider(
              'Distance Range',
              controller.distanceRange.value,
              0,
              100,
                  (value) => controller.updateDistanceRange(value),
            )),
            SizedBox(height: height * 0.03),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Go Global',
                    style: TextStyle(color: Colors.black, fontSize: width*0.045),
                  ),
                  Obx(() => Switch(
                    value: controller.goGlobal.value,
                     activeColor: Colors.white,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: Colors.black,
                     activeTrackColor: AppColor.appColorDartPink,
                    focusColor: Colors.green,
                    onChanged: (value) {
                      controller.goGlobal.value = value;
                    },
                  )),

                ],
              ),
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: Text("Going global will allow you to see people from all over the world.",
                style: TextStyle(color: Colors.grey, fontSize: width*0.035),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSlider(String label, double value, double min, double max,
      ValueChanged<double> onChanged) {
    List<String> customLabels = [
      '10',
      '20',
      '30',
      '40',
      '50',
      '50>'
    ]; // Custom labels to display

    // Calculate divisions based on customLabels
    int divisions = customLabels.length - 1;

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
            value: value.clamp(min, max), // Ensure value is within min and max range
            min: min,
            max: max,
            divisions: divisions,
            label: customLabels[(value.toInt() - min.toInt()) ~/ ((max - min) /
                    divisions)], // Display custom label based on current value
            onChanged: onChanged,
            activeColor: AppColor.appColorPink,
            inactiveColor: AppColor.lightBlue,
          ),
        ),
        DividerRange(customLabels: customLabels),
      ],
    );
  }
  Widget buildRangeSlider(String label, double startValue, double endValue,
      double min, double max, void Function(double, double) onChanged) {
    List<String> customLabels = [
      '24',
      '26',
      '28',
      '30',
      '30>'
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
