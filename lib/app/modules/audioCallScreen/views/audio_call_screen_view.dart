import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/audio_call_screen_controller.dart';

class AudioCallScreenView extends GetView<AudioCallScreenController> {
  const AudioCallScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Image.asset(
            'assets/svg/images/Audio_Call.png',
            width: width,
            height: height,
            fit: BoxFit.cover, // Adjust how the image scales to fit the screen
          ),

          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Profile Picture and Info
              Column(
                children: [
                  CircleAvatar(
                    radius: width * 0.15, // Responsive radius
                    child: Image.asset('assets/svg/images/dp.png'), // Replace with actual image path
                  ),
                  SizedBox(height: height * 0.03), // Responsive spacing
                  // Name
                  Text(
                    'Margaret',
                    style: TextStyle(
                      fontSize: width * 0.07, // Responsive font size
                      fontWeight: FontWeight.bold,
                      color: Colors.pink.shade600,
                    ),
                  ),
                  SizedBox(height: height * 0.015), // Responsive spacing
                  // Call Duration
                  Obx(
                        () => Text(
                      controller.callDuration.value,
                      style: TextStyle(
                        fontSize: width * 0.055, // Responsive font size
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              // Call Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Speaker Button
                  _buildActionButton(
                    icon: Icons.volume_up,
                    size: width * 0.15, // Responsive size
                    onPressed: () {
                      // Handle speaker action
                    },
                  ),
                  SizedBox(width: width * 0.08), // Responsive spacing
                  // Mute Button
                  _buildActionButton(
                    icon: Icons.mic_off,
                    size: width * 0.15, // Responsive size
                    onPressed: () {
                      // Handle mute action
                    },
                  ),
                  SizedBox(width: width * 0.08), // Responsive spacing
                  // End Call Button
                  _buildActionButton(
                    icon: Icons.call_end,
                    color: Colors.red,
                    size: width * 0.15, // Responsive size
                    onPressed: () {
                      // Handle end call action
                      Get.back(); // Go back to the previous screen
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Method to build the action buttons with consistent styling
  Widget _buildActionButton({
    required IconData icon,
    required double size, // Size parameter added
    Color color = Colors.grey,
    required Function() onPressed,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.1), // Light background color for button
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: size * 0.5), // Responsive icon size
        onPressed: onPressed,
      ),
    );
  }
}
