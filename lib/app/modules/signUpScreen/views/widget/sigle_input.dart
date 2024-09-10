import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/customeButtons/customeElevatedButton.dart';
import '../../../../utils/customeText/myText.dart';
import '../../../../widgets/customeDropDownWidget.dart';
import '../../controllers/sign_up_screen_controller.dart';

class SingleInput extends StatelessWidget {
  const SingleInput({
    super.key,
    required this.title,
    required this.subtitle,
    required this.list,
    required this.onPressed,
    required this.hintText,
    required this.onSelected, // Add onSelected callback
  });

  final String title, subtitle, hintText;
  final List<CustomDropdownModel> list;
  final VoidCallback onPressed;
  final Function(String value) onSelected; // Callback for selected value

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final controller = SignUpScreenController.instance;

    return SizedBox(
      height: height,
      child: Scaffold(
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
        ),
        body: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: width * 0.9,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyHeadingText(
                    text: title,
                  ),
                  SizedBox(height: height * 0.015),
                  MySubHeadingText(
                    text: subtitle,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.05),
                  CustomeDropDownWidget(
                    downIcon: Icons.keyboard_arrow_down,
                    hint: hintText,
                    list: list,
                    onSelected: (String value, IconData? icon) {
                      // Use the onSelected callback to pass the selected value
                      onSelected(value);
                    },
                  ),
                  SizedBox(height: height * 0.01),
                  CustomButton(
                    text: 'Next',
                    onPressed: onPressed,
                    horizontalPadding: width * 0.15,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../../../utils/customeButtons/customeElevatedButton.dart';
// import '../../../../utils/customeText/myText.dart';
// import '../../../../widgets/customeDropDownWidget.dart';
// import '../../controllers/sign_up_screen_controller.dart';
//
// class SingleInput extends StatelessWidget {
//   const SingleInput({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.list,
//     required this.onPressed, required this.hintText,
//   });
//
//   final String title, subtitle,hintText;
//   final List<CustomDropdownModel> list;
//   final VoidCallback onPressed;
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     final controller = SignUpScreenController.instance;
//
//     return SizedBox(
//       height: height,
//       child: Scaffold(
//           backgroundColor: Colors.white,
//           appBar: AppBar(
//             leading: IconButton(
//                 onPressed: () {
//                   Get.back();
//                 },
//                 icon: Icon(
//                   Icons.arrow_back_ios_new_outlined,
//                   size: width * 0.05,
//                 )),
//           ),
//           body: SingleChildScrollView(
//             child: Center(
//               child: SizedBox(
//                 width: width * 0.9,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     MyHeadingText(
//                       text: title,
//                     ),
//                     SizedBox(height: height * 0.015),
//                     MySubHeadingText(
//                       text: subtitle,
//                       color: Colors.black,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     SizedBox(height: height * 0.05),
//                     CustomeDropDownWidget(
//                       downIcon: Icons.keyboard_arrow_down,
//                       hint: hintText,
//                       list: list,
//                       onSelected: (String value, IconData? icon) {
//                         print(value);
//                       },
//                     ),
//                     SizedBox(height: height * 0.01),
//                     CustomButton(
//                       text: 'Next',
//                       onPressed: onPressed,
//                       horizontalPadding: width * 0.15,
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           )),
//     );
//   }
// }
