import 'package:ability_amore/app/repository/textToSpeechController.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tts/flutter_tts.dart';

// class VolumeText extends StatefulWidget {
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   VolumeText({
//     super.key,
//     required this.text,
//     required this.holeText,
//     this.textSize,
//     this.fontWeight = FontWeight.w600,
//     this.iconColor = Colors.purple,
//     this.color = Colors.black,
//   });
//
//   @override
//   _VolumeTextState createState() => _VolumeTextState();
// }
//
// class _VolumeTextState extends State<VolumeText> {
//   final FlutterTts _flutterTts = FlutterTts();
//   bool _isPlaying = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeTTS();
//   }
//
//   void _initializeTTS() {
//     _flutterTts.setCompletionHandler(() {
//       _onSpeechComplete();
//     });
//
//     _flutterTts.setCancelHandler(() {
//       _onSpeechComplete();
//     });
//   }
//
//   void _onSpeechComplete() {
//     _stop();
//     // setState(() {
//     //   _isPlaying = false;
//     //   _flutterTts.stop();
//     //   print("#########################################");
//     //   print("Speech Completed. _isPlaying: $_isPlaying");
//     // });
//   }
//
//
//
//
//   Future<void> _speak() async {
//     setState(() {
//       _isPlaying = true;
//     });
//     await _flutterTts.speak('${widget.text} ${widget.holeText}');
//   }
//
//   Future<void> _stop() async {
//     await _flutterTts.stop();
//     setState(() {
//       _isPlaying = false;
//     });
//   }
//
//   @override
//   void dispose() {
//     _flutterTts.stop();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           widget.text,
//           style: Theme.of(context).textTheme.headlineSmall!.copyWith(
//                 color: widget.color,
//                 fontSize: widget.textSize ??
//                     MediaQuery.of(context).size.width * 0.061,
//                 fontWeight: widget.fontWeight,
//               ),
//         ),
//         IconButton(
//           onPressed: () async {
//             print("*******************************************");
//             print("Button Pressed. _isPlaying: $_isPlaying");
//             if (_isPlaying) {
//               await _stop();
//             } else {
//               await _speak();
//             }
//           },
//           icon: SvgPicture.asset(
//             'assets/icons/volume.svg', // Replace with your actual asset path
//             color: widget.iconColor,
//           ),
//           iconSize: MediaQuery.of(context).size.width * 0.05,
//         ),
//       ],
//     );
//   }
// }

class VolumeText extends StatelessWidget {
  VolumeText({
    super.key,
    required this.text,
    required this.holeText,
    this.textSize,
    this.fontWeight = FontWeight.w600,
    this.iconColor = AppColor.appColorPurple,
    this.color = AppColor.black,
  });

  final String text;
  final String holeText;
  final double? textSize;
  final FontWeight fontWeight;
  final Color color;
  final Color iconColor;
  final TTSController ttsController = Get.put(TTSController());

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: theme.textTheme.headlineSmall!.copyWith(
            color: color,
            fontSize: textSize ?? Get.width * 0.061,
            fontWeight: fontWeight,
          ),
        ),
      
        // GestureDetector(
        //   onTap: () {
        //     print("//////////////////////////////////////////////");
        //     print(ttsController.isPlaying.value);
        //     if (ttsController.isPlaying.value) {
        //       ttsController.stop();
        //     } else {
        //       ttsController.speak('$text $holeText');
        //     }
        //   },
        //   child: SvgPicture.asset(
        //     AppSvg.volume,
        //     color: iconColor,
        //   ),
        // )
        IconButton(
          onPressed: () {
            if (ttsController.isPlaying.value) {
              ttsController.stop();
            } else {
              ttsController.speak('$text $holeText');
            }
          },
          icon: SvgPicture.asset(
            AppSvg.volume,
            color: iconColor,
          ),
          iconSize: Get.width * 0.05,
        ),
      ],
    );
  }
}

// class VolumeText extends StatelessWidget {
//   VolumeText(
//       {super.key,
//       required this.text,
//       required this.holeText,
//       this.textSize,
//       this.fontWeight = FontWeight.w600,
//       this.iconColor = AppColor.appColorPurple,
//       this.color = AppColor.black});
//
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   @override
//   Widget build(BuildContext context) {
//     TTSController ttsController = Get.put(TTSController());
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           text,
//           style: theme.textTheme.headlineSmall!.copyWith(
//               color: color,
//               fontSize: textSize ?? Get.width * .061,
//               fontWeight: fontWeight),
//         ),
//         IconButton(
//           onPressed: () {
//             if (ttsController.isPlaying.value) {
//               ttsController.speak('$text$holeText');
//               ttsController.isPlaying.value = false;
//             } else {
//               ttsController.stop();
//               ttsController.isPlaying.value = true;
//             }
//           },
//           icon: SvgPicture.asset(
//             AppSvg.volume,
//             color: iconColor,
//           ),
//           iconSize: Get.width * 0.03,
//         ),
//       ],
//     );
//   }
// }
