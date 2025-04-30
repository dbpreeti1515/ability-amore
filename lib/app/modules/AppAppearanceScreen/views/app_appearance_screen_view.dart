import 'package:ability_amore/app/modules/AppAppearanceScreen/controllers/app_appearance_screen_controller.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_brightness/screen_brightness.dart';



class AppAppearanceScreenView extends StatelessWidget {
  final AppAppearanceScreenController controller =
  Get.put(AppAppearanceScreenController());

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    return Scaffold(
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
          'App Appearance',
          style: TextStyle(
            fontSize: width * 0.045,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.01,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Magnification Header
            MySubHeadingText(text: "Text Magnification",color: Colors.black,fontWeight: FontWeight.w800,fontSize: width*0.048,),
            // Text(
            //   'Text Magnification',
            //   style: TextStyle(
            //     fontSize: width * 0.05,
            //     fontWeight: FontWeight.w600,
            //     color: Colors.black,
            //   ),
            // ),
            SizedBox(height: height * 0.03),

            // Text Magnification Controls
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Decrease Button
                  IconButton(
                    onPressed: () {
                      controller.decreaseTextScale();
                    },
                    icon: Icon(
                      Icons.remove,
                      size: width * 0.07,
                    ),
                    tooltip: 'Decrease Magnification',
                  ),
                  SizedBox(width: width * 0.05),

                  // Current Text Scale Display
                  Obx(() {
                    String text = "Normal"; // Default to Normal
                    if (controller.currentValue.value == 1.2) {
                      text = "Mid";
                    } else if (controller.currentValue.value == 1.3) {
                      text = "Large";
                    }
                    return Text(
                      text,
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    );
                  }),
                  SizedBox(width: width * 0.05),

                  // Increase Button
                  IconButton(
                    onPressed: () {
                      controller.increaseTextScale();
                    },
                    icon: Icon(
                      Icons.add,
                      size: width * 0.07,
                    ),
                    tooltip: 'Increase Magnification',
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.04),
            // Brightness Control Header
            MySubHeadingText(text: "Screen Brightness",color: Colors.black,fontWeight: FontWeight.w800,fontSize: width*0.048,),


            SizedBox(height: height * 0.03),

            // Brightness Slider
            Obx(() {
              return Slider(
                value: controller.brightnessValue.value,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                label:
                '${(controller.brightnessValue.value * 100).toStringAsFixed(0)}%',
                onChanged: (value) {
                  controller.setBrightness(value);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}


// class AppAppearanceScreenView extends StatelessWidget {
//   final AppAppearanceScreenController controller =
//   Get.put(AppAppearanceScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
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
//         centerTitle: true,
//         title: Text(
//           'App Appearance',
//           style:
//           TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Text Magnification Header
//             Text(
//               'Text Magnification',
//               style: TextStyle(
//                   fontSize: width * 0.05,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black),
//             ),
//             SizedBox(height: 20),
//
//             // Text Magnification Controls
//             Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Decrease Button
//                   IconButton(
//                     onPressed: () {
//                       controller.decreaseTextScale();
//                     },
//                     icon: Icon(Icons.remove, size: 28),
//                     tooltip: 'Decrease Magnification',
//                   ),
//                   SizedBox(width: 20),
//
//                   // Current Text Scale Display
//                   Obx(() {
//                     String text = "Normal"; // Default to Normal
//                     if (controller.currentValue.value == 1.2) {
//                       text = "Mid";
//                     } else if (controller.currentValue.value == 1.3) {
//                       text = "Large";
//                     }
//                     return Text(
//                       text,
//                       style: TextStyle(
//                         fontSize: width * 0.045,
//                         fontWeight: FontWeight.w700,
//                         color: Colors.black,
//                       ),
//                     );
//                   }),
//                   SizedBox(width: 20),
//
//                   // Increase Button
//                   IconButton(
//                     onPressed: () {
//                       controller.increaseTextScale();
//                     },
//                     icon: Icon(Icons.add, size: 28),
//                     tooltip: 'Increase Magnification',
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 40),
//
//             // Brightness Control Header
//             Text(
//               'Screen Brightness',
//               style: TextStyle(
//                   fontSize: width * 0.05,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black),
//             ),
//             SizedBox(height: 20),
//
//             // Brightness Slider
//             Obx(() {
//               return Slider(
//                 value: controller.brightnessValue.value,
//                 min: 0.0,
//                 max: 1.0,
//                 divisions: 10,
//                 label: (controller.brightnessValue.value * 100)
//                     .toStringAsFixed(0) +
//                     "%",
//                 onChanged: (value) {
//                   controller.setBrightness(value);
//                 },
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }


class BrightnessControl extends StatefulWidget {
  @override
  _BrightnessControlState createState() => _BrightnessControlState();
}

class _BrightnessControlState extends State<BrightnessControl> {
  double _brightness = 0.5;

  @override
  void initState() {
    super.initState();
    _getBrightness();
  }

  Future<void> _getBrightness() async {
    double brightness = await ScreenBrightness().current;
    setState(() {
      _brightness = brightness;
    });
  }

  Future<void> _setBrightness(double brightness) async {
    await ScreenBrightness().setScreenBrightness(brightness);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("In-App Brightness"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Adjust Brightness"),
          Slider(
            value: _brightness,
            min: 0.0,
            max: 1.0,
            divisions: 10,
            label: (_brightness * 100).toStringAsFixed(0) + "%",
            onChanged: (value) {
              setState(() {
                _brightness = value;
              });
              _setBrightness(value);
            },
          ),
        ],
      ),
    );
  }
}
