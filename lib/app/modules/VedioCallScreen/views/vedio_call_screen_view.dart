import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/vedio_call_screen_controller.dart';

class VedioCallScreenView extends GetView<VedioCallScreenController> {
  const VedioCallScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                    'https://images.unsplash.com/photo-1599566150163-29194dcaad36'), // Replace with your background image URL
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Name and call duration
          Positioned(
            top: height * 0.1,
            left: width * 0.1,
            right: width * 0.1,
            child: Column(
              children: [

                MySubHeadingText(text: 'Margaret',fontSize: width*.05,fontWeight: FontWeight.w600,),
                SizedBox(height: height*0.005),

                MySubHeadingText(text: '06:25',fontSize: width*.038,),

              ],
            ),
          ),
          // Caller thumbnail image
          Positioned(
            bottom: height * 0.15,
            right: width * 0.05,
            child: Container(
              width: width * 0.25,
              height: height * 0.18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(
                      'https://images.unsplash.com/photo-1599566150163-29194dcaad36'), // Replace with your thumbnail image URL
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Call control buttons
          Positioned(
            bottom: height * 0.05,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Mute audio button
                CircleAvatar(
                  backgroundColor: Colors.black54,
                  radius: 30,
                  child: IconButton(
                    icon: Icon(
                      Icons.volume_up,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Handle mute audio
                    },
                  ),
                ),
                // Toggle camera button
                CircleAvatar(
                  backgroundColor: Colors.black54,
                  radius: 30,
                  child: IconButton(
                    icon: Icon(
                      Icons.videocam,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Handle toggle camera
                    },
                  ),
                ),
                // Mute microphone button
                CircleAvatar(
                  backgroundColor: Colors.black54,
                  radius: 30,
                  child: IconButton(
                    icon: Icon(
                      Icons.mic_off,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Handle mute microphone
                    },
                  ),
                ),
                // End call button
                CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 30,
                  child: IconButton(
                    icon: Icon(
                      Icons.call_end,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Get.back();
                      // Handle end call
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
