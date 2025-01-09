import 'dart:math';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:particles_flutter/particles_engine.dart'; // Import the particles_flutter package
import 'package:particles_flutter/component/particle/particle.dart'; // Import particle component
import 'package:shimmer/shimmer.dart';
import '../controllers/congrats_screen_controller.dart';

class CongratsScreenView extends GetView<CongratsScreenController> {
  const CongratsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    controller.onInit();
    controller.currentUser.value = Get.arguments['currentUser'];
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/itsMatch.png',
            width: width,
            height: height,
            fit: BoxFit.cover,
          ),

          // Sparkle Effect using Particles from particles_flutter
          Positioned.fill(
            child: Particles(
              awayRadius: 150,
              // Spread of particles
              particles: _createParticles(),
              // Custom sparkle particles
              height: height,
              // Full screen height
              width: width,
              // Full screen width
              onTapAnimation: true,
              // Tap to trigger sparkle animation
              awayAnimationDuration: const Duration(milliseconds: 500),
              // Animation duration
              awayAnimationCurve: Curves.easeOut,
              // Smooth ease-out animation
              enableHover: false,
              // Disable hover (optional)
              hoverRadius: 100,
              // Radius for hover interaction
              connectDots: false,

              // No particle connections
            ),
          ),

          // UI Content
          Padding(
            padding: EdgeInsets.only(
                right: width * 0.05, left: width * 0.05, top: height * 0.1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const MyHeadingText(
                  text: 'Congrats',
                ),
                SizedBox(height: height * 0.05),
                Container(
                  // height: width * 0.5,
                  // width: width * 0.9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.appColorPink.withOpacity(0.5),
                        spreadRadius: 50,
                        blurRadius: 150,
                        offset:
                            const Offset(0, 0), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // First Rotated Profile Image
                      Obx(
                        () => _buildRotatedProfileImage(
                            controller.currentUser.value, width, height, -0.3),
                      ), // Left tilted
                      SizedBox(width: width * 0.05),
                      // Second Rotated Profile Image
                      Obx(
                        () => _buildRotatedProfileImage(
                            controller.userData.value!.profilePhotoUrls[0],
                            width,
                            height,
                            0.3),
                      ), // Center
                      // _buildRotatedProfileImage(
                      //     controller.userData.value!.profilePhotoUrls[0],
                      //     width,
                      //     height,
                      //     0.3), // Right tilted
                    ],
                  ),
                ),
                SizedBox(height: height * 0.02),
                const MyHeadingText(text: "You're a Match!"),
                SizedBox(height: height * 0.02),
                SizedBox(
                  width: width * 0.75,
                  child: MySubHeadingText(
                    text:
                        'Great news! You and Margaret both swiped right. Start chatting and get to know each other better!',
                    color: Colors.black,
                    fontSize: width * 0.037,
                  ),
                ),
                SizedBox(height: height * 0.2),
                CustomButton(
                    text: 'Send a Message',
                    verticalPadding: height * 0.035,
                    horizontalPadding: width * 0.15,
                    onPressed: () async {
                      await controller.createChatRoom(
                          controller.userData.value!.uid,
                          controller.userData.value!.name);
                    }),
                SizedBox(height: height * 0.02),
                CustomButton(
                  transparent: true,
                  text: 'Back',
                  onPressed: () {
                    Get.back();
                  },
                  verticalPadding: height * 0.035,
                  horizontalPadding: width * 0.23,
                ),
              ],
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
      ),
    );
  }

  // Function to create particles for sparkle effect
  List<Particle> _createParticles() {
    var rng = Random();
    List<Particle> particles = [];

    for (int i = 0; i < 100; i++) {
      particles.add(Particle(
        color: AppColor.white, // Sparkle color
        size: rng.nextDouble() * 8, // Random size of particles
        velocity: Offset(rng.nextDouble() * 200 * _randomSign(),
            rng.nextDouble() * 200 * _randomSign()), // Random velocity
      ));
    }

    return particles;
  }

  // Function to generate random sign for particle direction
  double _randomSign() {
    var rng = Random();
    return rng.nextBool() ? 1 : -1;
  }

  // Rotated profile image widget with both rotation and scale animation

  Widget _buildRotatedProfileImage(
      String imagePath, double width, double height, double initialAngle) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0.8, end: 1.0), // Scale from 0.8 to 1.0
      duration: const Duration(milliseconds: 2000), // Animation duration
      curve: Curves.easeOut, // Ease out animation curve
      builder: (context, double scale, child) {
        return TweenAnimationBuilder(
          tween: Tween<double>(begin: 0.0, end: initialAngle),
          // Rotate from initial angle to 0
          duration: const Duration(milliseconds: 1000),
          // Rotation duration
          curve: Curves.easeInOut,
          builder: (context, double angle, child) {
            return Transform.scale(
              scale: scale,
              child: Transform.rotate(
                angle: angle, // Apply rotation
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: Image.network(
                    imagePath,
                    width: width * 0.37,
                    height: height * 0.25,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child; // Show image once loaded
                      }
                      // Show shimmer effect while loading
                      return Shimmer.fromColors(
                        baseColor: Colors.purple[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.37,
                          height: height * 0.25,
                          color: Colors.purple[300],
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
