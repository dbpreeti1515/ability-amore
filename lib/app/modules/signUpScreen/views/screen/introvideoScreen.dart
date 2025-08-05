import 'dart:io';
import 'package:ability_amore/app/modules/signUpScreen/controllers/sign_up_screen_controller.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/uplode_photo_screen_view.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';

class SimpleVideoPlayer extends StatefulWidget {
  const SimpleVideoPlayer({super.key});
  @override
  _SimpleVideoPlayerState createState() => _SimpleVideoPlayerState();
}
class _SimpleVideoPlayerState extends State<SimpleVideoPlayer> {
  VideoPlayerController? _controller;
  File? selectedFile;
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
  Future<void> pickAndPlayVideo() async {
    try {
      // Use FilePicker to pick a video file
      final result = await FilePicker.platform.pickFiles(type: FileType.video);
      if (result == null || result.files.single.path == null) {
        print("No video selected.");
        return;
      }
      final file = File(result.files.single.path!);
      if (!file.existsSync()) {
        print('File does not exist: ${file.path}');
        return;
      }
      // Validate file size (5 MB = 5 * 1024 * 1024 bytes)
      final int fileSize = file.lengthSync();
      const int maxFileSize = 10 * 1024 * 1024; // 5 MB in bytes

      if (fileSize > maxFileSize) {
        print('Selected video exceeds the 5 MB size limit.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video size should not exceed 5 MB.')),
        );
        return;
      }
      print('Picked video file: ${file.path}');
      selectedFile = file;      // Dispose of any existing controller
      _controller?.dispose();
      _controller = VideoPlayerController.file(file);
      _controller!.addListener(() {
        if (_controller!.value.hasError) {
          print('Video Player Error: ${_controller!.value.errorDescription}');
        }
      });
      // Initialize the video player
      await _controller!.initialize().then((_) {
        print('Video player initialized successfully.');
        setState(() {}); // Rebuild the UI
      }).catchError((e) {
        print('Error initializing video player: $e');
      });
    } catch (e) {
      print('Error picking video: $e');
    }
  }
  // Future<void> pickAndPlayVideo() async {
  //   try {
  //     final result = await FilePicker.platform.pickFiles(type: FileType.video);
  //     if (result == null || result.files.single.path == null) {
  //       print("No video selected.");
  //       return;
  //     }
  //
  //     final file = File(result.files.single.path!);
  //     if (!file.existsSync()) {
  //       print('File does not exist: ${file.path}');
  //       return;
  //     }
  //
  //     print('Picked video file: ${file.path}');
  //     selectedFile = file;
  //
  //     _controller?.dispose(); // Dispose any existing controller
  //     _controller = VideoPlayerController.file(file);
  //
  //     _controller!.addListener(() {
  //       if (_controller!.value.hasError) {
  //         print('Video Player Error: ${_controller!.value.errorDescription}');
  //       }
  //     });
  //
  //     await _controller!.initialize().then((_) {
  //       print('Video player initialized successfully.');
  //       setState(() {}); // Rebuild the UI
  //       // Initially keep the video paused.
  //     }).catchError((e) {
  //       print('Error initializing video player: $e');
  //     });
  //   } catch (e) {
  //     print('Error picking video: $e');]'
  //   }
  // }
  SignUpScreenController controller = Get.find<SignUpScreenController>();
  void removeVideo() {
    setState(() {
      selectedFile = null;
      _controller?.dispose();
      _controller = null;
      print('Video removed.');
    });
  }

  @override
  Widget build(BuildContext context) {
    controller.printAllData();

    var width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height; // 25% of screen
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
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
            
                SizedBox(
                  width: width * 0.8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const MyHeadingText(
                        text: 'Show the Real You!',
                      ),
                      SizedBox(height: height * 0.005),
                      const MySubHeadingText(
                        text:
                            "Upload a short video to introduce yourself and let your personality shine.",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.015),
                if (_controller != null && _controller!.value.isInitialized)
                  Center(
                    child: Column(
                      children: [
                        SizedBox(
                          height: height * 0.68,
                          child: AspectRatio(
                            aspectRatio: _controller!.value.aspectRatio,
                            child: Stack(
                              children: [
                                Center(
                                    child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.05),
                                        child: VideoPlayer(_controller!))),
                                Center(
                                  child: IconButton(
                                    icon: Icon(
                                      _controller!.value.isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      color: Colors.white,
                                      size: 50,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (_controller!.value.isPlaying) {
                                          _controller!.pause();
                                        } else {
                                          _controller!.play();
                                        }
                                      });
                                    },
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                    margin: EdgeInsets.all(width * 0.05),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.5),
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                        onPressed: removeVideo,
                                        icon: Icon(
                                          Icons.close,
                                          color: Colors.white,
                                        )),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomButton(
                          text: 'Upload Video',
                          onPressed: () async {
                            if(selectedFile == null) return;
                            await controller.uploadVideoToFirebase(selectedFile!);
                            Get.to(UplodePhotoScreenView());
                          },
                        )
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.05, vertical: height * 0.1),
                    child: DottedBorderPicker(
                      onTap: () {
                        pickAndPlayVideo();
                      },
                    ),
                  ),
                // else if (selectedFile != null)
                //   const Center(child: CircularProgressIndicator()),
                // if (_controller != null && _controller!.value.isInitialized)
                //   Row(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       ElevatedButton(
                //         onPressed: () {
                //           setState(() {
                //             if (_controller!.value.isPlaying) {
                //               _controller!.pause();
                //             } else {
                //               _controller!.play();
                //             }
                //           });
                //         },
                //         child: Text(
                //           _controller!.value.isPlaying ? 'Pause' : 'Play',
                //           style: const TextStyle(color: Colors.white),
                //         ),
                //       ),
                //       const SizedBox(width: 10),
                //       ElevatedButton(
                //         onPressed: removeVideo,
                //         style: ElevatedButton.styleFrom(
                //           backgroundColor: Colors.red,
                //         ),
                //         child: const Text('Remove Video',
                //             style: TextStyle(color: Colors.white)),
                //       ),
                //     ],
                //   )
              ],
            ),
          ),
        ),
        Obx(() => controller.isVideoUploading.value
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
}
class DottedBorderPicker extends StatelessWidget {
  final VoidCallback onTap;
  const DottedBorderPicker({Key? key, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.8; // 80% of screen width
    final height = MediaQuery.of(context).size.height; // 25% of screen height
    return Container(
      constraints: BoxConstraints(maxHeight: height * 0.52), // Adjust as needed

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: GestureDetector(
              onTap: onTap,
              child: DottedBorder(
                color: AppColor.appColorPink,
                strokeWidth: 3,
                dashPattern: [8, 4],
                borderType: BorderType.RRect,
                radius: Radius.circular(16),
                child: Container(
                  width: width,
                  height: height * 0.25,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.video_library,
                        color: AppColor.appColorPink,
                        size: 50,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Pick a Video',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Select a video file to upload',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          CustomButton(
            text: "Skip",
            onPressed: () {
              Get.to(UplodePhotoScreenView());
            },
          )
        ],
      ),
    );
  }
} // class RxVideoPlayer extends StatefulWidget {
//   final Rx<File?> selectedFile;
//
//   const RxVideoPlayer({Key? key, required this.selectedFile}) : super(key: key);
//
//   @override
//   _RxVideoPlayerState createState() => _RxVideoPlayerState();
// }
//
// class _RxVideoPlayerState extends State<RxVideoPlayer> {
//   VideoPlayerController? _controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     widget.selectedFile.listen((file) {
//       if (file != null) {
//         _initializePlayer(file);
//       } else {
//         _disposePlayer();
//       }
//     });
//   }
//
//   void _initializePlayer(File file) async {
//     try {
//       _disposePlayer();
//
//       _controller = VideoPlayerController.file(file);
//
//       _controller!.addListener(() {
//         if (_controller!.value.hasError) {
//           print('Video Player Error: ${_controller!.value.errorDescription}');
//         }
//       });
//
//       await _controller!.initialize().then((_) {
//         print('Video player initialized successfully.');
//         setState(() {});
//         _controller!.play();
//       }).catchError((e) {
//         print('Error initializing video player: $e');
//       });
//     } catch (e) {
//       print('Unexpected error initializing video player: $e');
//     }
//   }
//
//   void _disposePlayer() {
//     _controller?.dispose();
//     _controller = null;
//   }
//
//   @override
//   void dispose() {
//     _disposePlayer();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final file = widget.selectedFile.value;
//       if (file == null) {
//         return const Center(child: Text('No video selected'));
//       }
//       return Center(
//         child: _controller != null && _controller!.value.isInitialized
//             ? AspectRatio(
//           aspectRatio: _controller!.value.aspectRatio,
//           child: VideoPlayer(_controller!),
//         )
//             : const CircularProgressIndicator(),
//       );
//     });
//   }
// }

//
// class UplodeVideoScreenView extends GetView<SignUpScreenController> {
//   UplodeVideoScreenView({super.key});
//
//   SignUpScreenController controller = Get.put(SignUpScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     return Stack(
//       children: [
//         Scaffold(
//             backgroundColor: Colors.white,
//             appBar: AppBar(
//               leading: IconButton(
//                   onPressed: () {
//                     Get.back();
//                   },
//                   icon: Icon(
//                     Icons.arrow_back_ios_new_outlined,
//                     size: width * 0.05,
//                   )),
//             ),
//             body: SingleChildScrollView(
//               child: Center(
//                 child: SizedBox(
//                   width: width * 0.92,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SizedBox(
//                         width: width * 0.7,
//                         child: Column(
//                           children: [
//                             const MyHeadingText(
//                               text: 'Show Your Best Self',
//                             ),
//                             SizedBox(height: height * 0.015),
//                             const MySubHeadingText(
//                               text:
//                                   "Make a Great First Impression with Your Photos",
//                               color: Colors.black,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: height * 0.03),
//                       Padding(
//                         padding: EdgeInsets.symmetric(
//                             vertical: height * 0.03, horizontal: width * 0.03),
//                         child: SizedBox(
//                           height: height * 0.44, // Define a height
//                           width: double.infinity, // Define a width
//                           child: Obx(
//                               () => controller.selectedVideoFile.value == null
//                                   ? CustomePhotoContainer(height, width)
//                                   : VideoFilePlayer(
//                                       selectedVideoFile:
//                                           controller.selectedVideoFile,
//                                     )),
//                         ),
//                       ),
//                       CustomButton(
//                         text: 'Next',
//                         onPressed: () {
//                           // Get.to(UplodePhotoScreenView());
//                           // Get.to(VideoPlayerScreen(
//                           //   videoUrl:
//                           //       'https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/videos%2F1000000186.mp4?alt=media&token=e85bba84-c776-4ec9-8092-7a46134e05ed',
//                           // )
//                           // );
//
//                           // if (controller.imageList[0].value != null &&
//                           //     controller.imageList[1].value != null &&
//                           //     controller.imageList[2].value != null &&
//                           //     controller.imageList[3].value != null &&
//                           //     controller.imageList[4].value != null &&
//                           //     controller.imageList[5].value != null) {
//                           //   controller.uploadProfilePhotos();
//                           //
//                           // } else {
//                           //   MySnackBar.showToast(message: "Please select 6 images");
//                           // }
//                         },
//                         horizontalPadding: width * 0.2,
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             )),
//         Obx(() => controller.isVideoUploading.value
//             ? Container(
//                 width: width,
//                 height: height,
//                 color: Colors.black.withOpacity(0.5),
//                 child: Center(
//                   child: CircularProgressIndicator(
//                     color: AppColor.appColorDartPink,
//                     strokeWidth: width * 0.0025,
//                   ),
//                 ),
//               )
//             : const SizedBox()),
//       ],
//     );
//   }
//
//   Widget CustomePhotoContainer(double height, double width) {
//     return InkWell(
//       onTap: () {
//         controller.pickVideoFile();
//         // controller.uploadVideoToFirebase();
//         // controller.pickImage(index);
//         // controller.pickMultipleImages();
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.grey.shade300,
//           borderRadius: BorderRadius.circular(width * 0.03),
//         ),
//         child: Center(
//           child: Icon(
//             Icons.add,
//             size: width * 0.07,
//             color: Colors.grey.shade700,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget CustomePhotoContainerWithImage(double height, double width, index) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey.shade300,
//         borderRadius: BorderRadius.circular(width * 0.03),
//       ),
//       child: Stack(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(width * 0.03),
//             child: Image.file(
//               File(controller.imageList[index].value!.path),
//               // width: width * 0.25,
//               fit: BoxFit.fill,
//               height: height * 0.2,
//               width: width * 0.3,
//             ),
//           ),
//           Align(
//             alignment: Alignment.topRight,
//             child: InkWell(
//               onTap: () {
//                 controller.removeImage(index);
//               },
//               child: Container(
//                   width: width * 0.07,
//                   height: width * 0.07,
//                   decoration: BoxDecoration(
//                     color: AppColor.appColorPink, // Background color
//                     shape: BoxShape.circle, // Shape of the container
//                   ),
//                   child: Center(
//                     child: Icon(
//                       Icons.close,
//                       color: Colors.white,
//                       size: width * 0.045,
//                     ),
//                   )),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
//
//
// class VideoFilePlayer extends StatefulWidget {
//   final Rx<File?> selectedVideoFile;
//
//   const VideoFilePlayer({Key? key, required this.selectedVideoFile})
//       : super(key: key);
//
//   @override
//   _VideoFilePlayerState createState() => _VideoFilePlayerState();
// }
//
// class _VideoFilePlayerState extends State<VideoFilePlayer> {
//   VideoPlayerController? _controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Listen to changes in the selectedVideoFile observable
//     widget.selectedVideoFile.listen((file) {
//       if (file != null) {
//         _initializePlayer(file);
//       } else {
//         _disposePlayer();
//       }
//     });
//   }
//
//   void _initializePlayer(File file) async {
//     try {
//       _disposePlayer(); // Dispose of any existing controller
//       if (!file.existsSync()) {
//         print('File does not exist: ${file.path}');
//         return;
//       }
//
//       print('Initializing video player for file: ${file.path}');
//       _controller = VideoPlayerController.file(file);
//
//       _controller?.addListener(() {
//         if (_controller?.value.hasError == true) {
//           print('Video Player Error: ${_controller?.value.errorDescription}');
//         }
//       });
//
//       await _controller?.initialize().timeout(Duration(seconds: 10), onTimeout: () {
//         print('Video player initialization timed out.');
//         throw Exception('Initialization timed out.');
//       });
//
//       print('Video player initialized successfully.');
//       setState(() {});
//       _controller?.play();
//     } catch (e) {
//       print('Unexpected error during video player setup: $e');
//     }
//   }
//
//   void _disposePlayer() {
//     if (_controller != null) {
//       print('Disposing video player controller.');
//       _controller?.dispose();
//       _controller = null;
//     }
//   }
//
//   @override
//   void dispose() {
//     _disposePlayer();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     print('Building VideoFilePlayer...');
//     return Obx(() {
//       final file = widget.selectedVideoFile.value;
//       if (file == null) {
//         print('No video file selected.');
//         return const Center(
//           child: Text(
//             'No video selected',
//             style: TextStyle(fontSize: 18),
//           ),
//         );
//       }
//
//       print('Selected video file path: ${file.path}');
//       return Stack(
//         children: [
//           Center(
//             child: _controller != null && _controller!.value.isInitialized
//                 ? AspectRatio(
//               aspectRatio: _controller!.value.aspectRatio,
//               child: VideoPlayer(_controller!),
//             )
//                 : Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 CircularProgressIndicator(),
//                 SizedBox(height: 10),
//                 Text('Initializing video...'),
//               ],
//             ),
//           ),
//           if (_controller != null && _controller!.value.isInitialized)
//             Center(
//               child: IconButton(
//                 onPressed: () {
//                   setState(() {
//                     if (_controller!.value.isPlaying) {
//                       _controller!.pause();
//                     } else {
//                       _controller!.play();
//                     }
//                   });
//                 },
//                 icon: Icon(
//                   _controller!.value.isPlaying
//                       ? Icons.pause
//                       : Icons.play_arrow,
//                   color: Colors.white,
//                   size: 50,
//                 ),
//               ),
//             ),
//         ],
//       );
//     });
//   }
//
// }

// class VideoPlayerScreen extends StatefulWidget {
//   final String videoUrl;
//   final SignUpScreenController controller;
//
//   const VideoPlayerScreen({
//     Key? key,
//     required this.videoUrl,
//     required this.controller,
//   }) : super(key: key);
//
//   @override
//   _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
// }
//
// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late VideoPlayerController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize the video player controller
//     _controller = VideoPlayerController.network(widget.videoUrl)
//       ..initialize().then((_) {
//         setState(() {}); // Update UI once video is initialized
//       })
//       ..addListener(() {
//         // Pause the video when it ends
//         if (_controller.value.position == _controller.value.duration) {
//           setState(() {
//             _controller.pause();
//           });
//         }
//       });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose the controller when not in use
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           Center(
//             child: _controller.value.isInitialized
//                 ? SizedBox(
//               width: screenWidth * 0.9, // Make the video fit within 90% of the screen width
//               height: screenHeight * 0.6, // Use 60% of the screen height
//               child: AspectRatio(
//                 aspectRatio: 9 / 16, // Fixed aspect ratio for portrait mode
//                 child: VideoPlayer(_controller),
//               ),
//             )
//                 : const CircularProgressIndicator(), // Show a loader while video initializes
//           ),
//           // Play/Pause Button
//           Center(
//             child: IconButton(
//               onPressed: () {
//                 setState(() {
//                   if (_controller.value.isPlaying) {
//                     _controller.pause();
//                   } else {
//                     _controller.play();
//                   }
//                 });
//               },
//               icon: Icon(
//                 _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
//                 color: Colors.white,
//                 size: screenWidth * 0.1,
//               ),
//             ),
//           ),
//           // Close Button
//           Align(
//             alignment: Alignment.topRight,
//             child: IconButton(
//               onPressed: () {
//                 widget.controller.videoUrl.value = '';
//               },
//               icon: Icon(
//                 Icons.close,
//                 color: Colors.white,
//                 size: screenWidth * 0.1,
//               ),
//             ),
//           ),
//           // Progress Indicator
//           if (_controller.value.isInitialized)
//             Positioned(
//               bottom: 20,
//               left: 20,
//               right: 20,
//               child: Slider(
//                 value: _controller.value.position.inSeconds.toDouble(),
//                 max: _controller.value.duration.inSeconds.toDouble(),
//                 onChanged: (value) {
//                   _controller.seekTo(Duration(seconds: value.toInt()));
//                 },
//                 activeColor: Colors.red,
//                 inactiveColor: Colors.white,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

//
// class VideoPlayerScreen extends StatefulWidget {
//   final String videoUrl;
//   final SignUpScreenController controller;
//
//   const VideoPlayerScreen(
//       {Key? key, required this.videoUrl, required this.controller})
//       : super(key: key);
//
//   @override
//   _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
// }
//
// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late VideoPlayerController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize the video player controller
//
//     _controller = VideoPlayerController.network(widget.videoUrl)
//       ..initialize().then((_) {
//         setState(() {}); // Update UI once video is initialized
//       });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose the controller when not in use
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Center(
//           child: _controller.value.isInitialized
//               ? AspectRatio(
//                   aspectRatio: _controller.value.aspectRatio * 1.5,
//                   child: VideoPlayer(_controller),
//                 )
//               : CircularProgressIndicator(), // Show a loader while video initializes
//         ),
//         Center(
//           child: IconButton(
//             onPressed: () {
//               setState(() {
//                 _controller.value.isPlaying
//                     ? _controller.pause()
//                     : _controller.play();
//               });
//             },
//             icon: Icon(
//               _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
//               color: Colors.white,
//               size: width * 0.1,
//             ),
//           ),
//         ),
//         Align(
//             alignment: Alignment.topRight,
//             child: IconButton(
//               onPressed: () {
//                 widget.controller.videoUrl.value = '';
//               },
//               icon: Icon(
//                 Icons.close,
//                 color: Colors.white,
//                 size: width * 0.1,
//               ),
//             ))
//       ],
//     );
//   }
// }
