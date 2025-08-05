import 'package:ability_amore/app/repository/textToSpeechController.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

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

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VolumeText extends StatefulWidget {
  final String text; // Visible text in the UI
  final String holeText; // Full text to be spoken
  final double? textSize;
  final FontWeight fontWeight;
  final Color color;
  final Color iconColor;

  const VolumeText({
    Key? key,
    required this.text,
    required this.holeText,
    this.textSize,
    this.fontWeight = FontWeight.w600,
    this.iconColor = Colors.purple,
    this.color = Colors.black,
  }) : super(key: key);

  @override
  _VolumeTextState createState() => _VolumeTextState();
}

enum TtsState { playing, stopped, paused }

class _VolumeTextState extends State<VolumeText> {
  late FlutterTts flutterTts;
  TtsState ttsState = TtsState.stopped;

  @override
  void initState() {
    super.initState();
    initTts();
  }

  void initTts() {
    flutterTts = FlutterTts();

    // Handlers for TTS state
    flutterTts.setStartHandler(() {
      setState(() {
        ttsState = TtsState.playing;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        ttsState = TtsState.stopped;
      });
      print("TTS Error: $msg");
    });

    flutterTts.awaitSpeakCompletion(true);
  }

  Future<void> _speak() async {
    if (widget.holeText.isNotEmpty) {
      await flutterTts.speak(widget.holeText);
    }
  }

  Future<void> _stop() async {
    await flutterTts.stop();
    setState(() {
      ttsState = TtsState.stopped;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }





  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(


    icon: SvgPicture.asset(
            AppSvg.volume,
            color: widget.iconColor,
          ),
          iconSize: Get.width * 0.03,
          // icon: Icon(
          //   ttsState == TtsState.playing ? Icons.stop : Icons.play_arrow,
          // ),
          // color: widget.iconColor,
          onPressed: () {
            if (ttsState == TtsState.playing) {
              _stop();
            } else {
              _speak();
            }
          },
        ),
        Flexible(
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: widget.textSize,
              fontWeight: widget.fontWeight,
              color: widget.color,
            ),
          ),
        ),
      ],
    );
  }
}

// enum TtsState { playing, stopped, paused, continued }
//
// class VolumeText extends StatefulWidget {
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   const VolumeText({
//     Key? key,
//     required this.text,
//     required this.holeText,
//     this.textSize,
//     this.fontWeight = FontWeight.w600,
//     this.iconColor = Colors.purple,
//     this.color = Colors.black,
//   }) : super(key: key);
//
//   @override
//   _MyAppState createState() => _MyAppState();
// }
//
// class _MyAppState extends State<VolumeText> {
//   late FlutterTts flutterTts;
//
//   // String? _newVoiceText;
//   TtsState ttsState = TtsState.stopped;
//
//   bool get isPlaying => ttsState == TtsState.playing;
//
//   bool get isStopped => ttsState == TtsState.stopped;
//
//   @override
//   initState() {
//     super.initState();
//     initTts();
//   }
//
//   dynamic initTts() {
//     flutterTts = FlutterTts();
//     _setAwaitOptions();
//     flutterTts.setStartHandler(() {
//       setState(() {
//         print("Playing");
//         ttsState = TtsState.playing;
//       });
//     });
//     flutterTts.setCompletionHandler(() {
//       setState(() {
//         print("Complete");
//         ttsState = TtsState.stopped;
//       });
//     });
//     flutterTts.setCancelHandler(() {
//       setState(() {
//         print("Cancel");
//         ttsState = TtsState.stopped;
//       });
//     });
//     flutterTts.setPauseHandler(() {
//       setState(() {
//         print("Paused");
//         ttsState = TtsState.paused;
//       });
//     });
//     flutterTts.setContinueHandler(() {
//       setState(() {
//         print("Continued");
//         ttsState = TtsState.continued;
//       });
//     });
//     flutterTts.setErrorHandler((msg) {
//       setState(() {
//         print("error: $msg");
//         ttsState = TtsState.stopped;
//       });
//     });
//   }
//
//   Future<void> _speak() async {
//     if (widget.holeText != null) {
//       if (widget.holeText!.isNotEmpty) {
//         await flutterTts.speak(widget.holeText!);
//       }
//     }
//   }
//
//   Future<void> _setAwaitOptions() async {
//     await flutterTts.awaitSpeakCompletion(true);
//   }
//
//   Future<void> _stop() async {
//     var result = await flutterTts.stop();
//     if (result == 1) setState(() => ttsState = TtsState.stopped);
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     flutterTts.stop();
//   }
//
//   // void _onChange(String text) {
//   //   setState(() {
//   //     widget.holeText = text;
//   //   });
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return _btnSection();
//   }
//
//   Widget _btnSection() {
//     return Container(
//       padding: EdgeInsets.only(top: 50.0),
//       child: _buildPlayPauseButton(),
//     );
//   }
//
//   Widget _buildPlayPauseButton() {
//     IconData icon;
//     String label;
//     Function func;
//     if (isPlaying) {
//       icon = Icons.pause;
//       label = 'PAUSE';
//       func = _stop;
//     } else {
//       icon = Icons.play_arrow;
//       label = 'PLAY';
//       func = _speak;
//     }
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         IconButton(
//           icon: Icon(icon),
//           color: Colors.green,
//           splashColor: Colors.greenAccent,
//           onPressed: () => func(),
//         ),
//         Container(
//           margin: const EdgeInsets.only(top: 8.0),
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12.0,
//               fontWeight: FontWeight.w400,
//               color: Colors.green,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _inputSection() => Container(
//       alignment: Alignment.topCenter,
//       padding: EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
//       child: TextField(
//         maxLines: 11,
//         minLines: 6,
//         onChanged: (String value) {
//           // _onChange(value);
//         },
//       ));
//
// // Widget _inputSection() => Container(
// //     alignment: Alignment.topCenter,
// //     padding: EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
// //     child: TextField(
// //       maxLines: 11,
// //       minLines: 6,
// //       onChanged: (String value) {
// //         _onChange(value);
// //       },
// //     ));
// }

// class VolumeText extends StatelessWidget {
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   const VolumeText({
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
//   Widget build(BuildContext context) {
//     final VolumeController controller = Get.put(VolumeController());
//     controller.setText('$text $holeText'); // Set initial speech text
//
//     return GetBuilder<VolumeController>(
//       builder: (controller) {
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               text,
//               style: Theme.of(context).textTheme.headlineSmall!.copyWith(
//                 color: color,
//                 fontSize: textSize ?? MediaQuery.of(context).size.width * 0.061,
//                 fontWeight: fontWeight,
//               ),
//             ),
//             IconButton(
//               icon: Icon(
//                 controller.isPlaying ? Icons.pause : Icons.play_arrow,
//                 color: controller.isPlaying ? Colors.red : iconColor,
//               ),
//               onPressed: () {
//                 if (controller.isPlaying) {
//                   controller.stop();
//                 } else {
//                   controller.speak();
//                 }
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
//
// enum TtsState { playing, stopped, paused, continued }
//
// class VolumeController extends GetxController {
//   final FlutterTts flutterTts = FlutterTts();
//   var ttsState = TtsState.stopped.obs;
//   String? textToSpeak;
//
//   bool get isPlaying => ttsState.value == TtsState.playing;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _initTts();
//   }
//
//   void _initTts() {
//     flutterTts.setStartHandler(() {
//       ttsState.value = TtsState.playing;
//       update(); // Force UI update
//     });
//
//     flutterTts.setCompletionHandler(() {
//       ttsState.value = TtsState.stopped;
//       update();
//     });
//
//     flutterTts.setCancelHandler(() {
//       ttsState.value = TtsState.stopped;
//       update();
//     });
//
//     flutterTts.setPauseHandler(() {
//       ttsState.value = TtsState.paused;
//       update();
//     });
//
//     flutterTts.setContinueHandler(() {
//       ttsState.value = TtsState.continued;
//       update();
//     });
//
//     flutterTts.setErrorHandler((msg) {
//       ttsState.value = TtsState.stopped;
//       update();
//       print("TTS Error: $msg");
//     });
//
//     flutterTts.awaitSpeakCompletion(true);
//   }
//
//   void setText(String text) {
//     textToSpeak = text;
//     update();
//   }
//
//   Future<void> speak() async {
//     if (textToSpeak != null && textToSpeak!.isNotEmpty) {
//       await flutterTts.speak(textToSpeak!);
//       ttsState.value = TtsState.playing;
//       update();
//     }
//   }
//
//   Future<void> stop() async {
//     await flutterTts.stop();
//     ttsState.value = TtsState.stopped;
//     update();
//   }
//
//   @override
//   void onClose() {
//     flutterTts.stop();
//     super.onClose();
//   }
// }
//
// import 'package:get/get.dart';
// import 'package:flutter_tts/flutter_tts.dart';
//
// class VolumeController extends GetxController {
//   final FlutterTts _flutterTts = FlutterTts();
//   var _isPlaying = false.obs;
//
//   bool get isPlaying => _isPlaying.value;
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Set up the completion handler to manage state when the speech is completed
//     _flutterTts.setCompletionHandler(() async {
//       _isPlaying.value = false;
//       print("Speech completed, _isPlaying = $_isPlaying");
//     });
//   }
//
//   // Method to start speaking
//   void speak(String text) async {
//     if (_isPlaying.value) return; // prevent re-starting if already speaking
//
//     _isPlaying.value = true;
//     await _flutterTts.speak(text);
//     print("Started speaking, _isPlaying = $_isPlaying,");
//   }
//
//   // Method to stop speaking
//   void stop() async {
//     if (!_isPlaying.value) return;
//
//     await _flutterTts.stop();
//     _isPlaying.value = false;
//     print("Stopped speaking, _isPlaying = $_isPlaying");
//   }
// }
//
//
// class VolumeText extends StatelessWidget {
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   const VolumeText({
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
//   Widget build(BuildContext context) {
//     final VolumeController controller = Get.put(VolumeController());
//
//     return GetBuilder<VolumeController>(
//       builder: (controller) {
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               text,
//               style: Theme.of(context).textTheme.headlineSmall!.copyWith(
//                 color: color,
//                 fontSize: textSize ?? MediaQuery.of(context).size.width * 0.061,
//                 fontWeight: fontWeight,
//               ),
//             ),
//             IconButton(onPressed: (){
//               print("Button pressed: _isPlaying = ${controller.isPlaying}");
//
//               // Only stop if speech is currently playing
//               if (controller.isPlaying) {
//                 print("Stopping the speech...");
//                 controller.stop();
//               }
//               // Only start speaking if it has completed previously
//               else {
//                 print("Starting the speech...");
//                 controller.speak('$text $holeText');
//               }
//             }, icon: Icon(Icons.add)),
//             InkWell(
//               onTap: () {
//                 print("Button pressed: _isPlaying = ${controller.isPlaying}");
//
//                 // Only stop if speech is currently playing
//                 if (controller.isPlaying) {
//                   print("Stopping the speech...");
//                   controller.stop();
//                 }
//                 // Only start speaking if it has completed previously
//                 else {
//                   print("Starting the speech...");
//                   controller.speak('$text $holeText');
//                 }
//               },
//               child: SvgPicture.asset(
//                 'assets/icons/volume.svg', // Replace with your actual path
//                 // color: iconColor,
//                 width: MediaQuery.of(context).size.width * 0.05,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
//
//
//
// class VolumeText extends StatefulWidget {
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//
//   const VolumeText({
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
//   State<VolumeText> createState() => _VolumeTextState();
// }
//
// class _VolumeTextState extends State<VolumeText> {
//   final FlutterTts _flutterTts = FlutterTts();
//   bool _isPlaying = false;
//
//   @override
//   void initState() {
//     super.initState();
//     // Set up the completion handler to manage state when the speech is completed
//     _flutterTts.setCompletionHandler(()  {
//
//         setState(() {
//           _isPlaying = false;
//         });
//         print("Speech completed, _isPlaying = $_isPlaying");
//     });
//   }
//
//   void _speak() async {
//     // Ensure to update state first
//     if (_isPlaying) return; // prevent re-starting if already speaking
//
//     setState(() {
//       _isPlaying = true;
//     });
//     await _flutterTts.speak('${widget.text} ${widget.holeText}');
//     print("Started speaking, _isPlaying = $_isPlaying,");
//   }
//
//   void _stop() async {
//     print("Stoppppedd $_isPlaying");
//     // Only stop if speech is actually playing
//     if (!_isPlaying) return;
//
//     await _flutterTts.stop();
//     setState(() {
//       _isPlaying = false;
//     });
//     print("Stopped speaking, _isPlaying = $_isPlaying");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     print("Set State worked ---------------${_isPlaying}");
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           widget.text,
//           style: Theme.of(context).textTheme.headlineSmall!.copyWith(
//             color: widget.color,
//             fontSize: widget.textSize ??
//                 MediaQuery.of(context).size.width * 0.061,
//             fontWeight: widget.fontWeight,
//           ),
//         ),
//         InkWell(
//           onTap: () {
//             print("Button pressed: _isPlaying = $_isPlaying");
//
//             // Only stop if speech is currently playing
//             if (_isPlaying) {
//               print("Stopping the speech...");
//               _stop();
//             }
//             // Only start speaking if it has completed previously
//             else {
//               print("Starting the speech...");
//               _speak();
//             }
//           },
//           child: SvgPicture.asset(
//             AppSvg.volume,
//             color: widget.iconColor,
//             width: Get.width * 0.05,
//           ),
//         ),
//       ],
//     );
//   }
// }

class TTSController extends GetxController {
  final FlutterTts _flutterTts = FlutterTts();
  final RxBool _isPlaying = false.obs; // Private reactive variable

  TTSController() {
    _flutterTts.setCompletionHandler(() {
      print('Speech completed!');
      isPlaying = false; // Using setter method
    });
  }

  // Getter for checking the playing state
  bool get isPlaying => _isPlaying.value;

  // Setter for updating the playing state
  set isPlaying(bool value) {
    _isPlaying.value = value;
  }

  Future<void> speak(String text) async {
    if (!isPlaying) {
      isPlaying = true;
      await _flutterTts.speak(text);
    }
  }

  Future<void> stop() async {
    if (isPlaying) {
      await _flutterTts.stop();
      isPlaying = false;
    }
  }
}

//__________

// class VolumeText extends StatelessWidget {
//   VolumeText({
//     super.key,
//     required this.text,
//     required this.holeText,
//     this.textSize,
//     this.fontWeight = FontWeight.w600,
//     this.iconColor = AppColor.appColorPurple,
//     this.color = AppColor.black,
//   });
//
//   final String text;
//   final String holeText;
//   final double? textSize;
//   final FontWeight fontWeight;
//   final Color color;
//   final Color iconColor;
//   final TTSController ttsController = Get.put(TTSController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           text,
//           style: theme.textTheme.headlineSmall!.copyWith(
//             color: color,
//             fontSize: textSize ?? Get.width * 0.061,
//             fontWeight: fontWeight,
//           ),
//         ),
//
//         // GestureDetector(
//         //   onTap: () {
//         //     print("//////////////////////////////////////////////");
//         //     print(ttsController.isPlaying.value);
//         //     if (ttsController.isPlaying.value) {
//         //       ttsController.stop();
//         //     } else {
//         //       ttsController.speak('$text $holeText');
//         //     }
//         //   },
//         //   child: SvgPicture.asset(
//         //     AppSvg.volume,
//         //     color: iconColor,
//         //   ),
//         // )
//         IconButton(
//           onPressed: () {
//             print(ttsController.isPlaying.value);
//             print("#####################################");
//             if (ttsController.isPlaying.value) {
//               ttsController.stop();
//             } else {
//               ttsController.speak('$text $holeText');
//             }
//           },
//           icon: SvgPicture.asset(
//             AppSvg.volume,
//             color: iconColor,
//           ),
//           iconSize: Get.width * 0.05,
//         ),
//       ],
//     );
//   }
// }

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
