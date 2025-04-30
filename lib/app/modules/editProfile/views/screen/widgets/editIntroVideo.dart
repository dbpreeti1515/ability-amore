import 'dart:io';
import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';

class EditintrovideoScreen extends StatefulWidget {
  const EditintrovideoScreen({super.key});

  @override
  _SimpleVideoPlayerState createState() => _SimpleVideoPlayerState();
}

class _SimpleVideoPlayerState extends State<EditintrovideoScreen> {
  VideoPlayerController? _controller;
  File? selectedFile;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }


  EditProfileController controller = Get.put(EditProfileController());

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
      print(fileSize);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      const int maxFileSize = 20 * 1024 * 1024; // 5 MB in bytes

      if (fileSize > maxFileSize) {
        print('Selected video exceeds the 5 MB size limit.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video size should not exceed 5 MB.')),
        );
        return;
      }
      print('Picked video file: ${file.path}');
      selectedFile = file; // Dispose of any existing controller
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
                            if (selectedFile == null) return;
                            await controller
                                .uploadVideoToFirebase(selectedFile!);
                            // Get.find<EditProfileController>().getCurrentUser();
                            Get.back();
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
    final width =
        MediaQuery.of(context).size.width * 0.8; // 80% of screen width
    final height = MediaQuery.of(context).size.height; // 25% of screen height
    return SizedBox(
      height: height * 0.5,
      child: Center(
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
    );
  }
} //
