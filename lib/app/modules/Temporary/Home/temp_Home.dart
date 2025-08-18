import 'package:ability_amore/app/modules/Temporary/Notification/tempNotification.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/customImage/custom_image_view.dart';
import '../../../utils/customeText/myText.dart';
import '../../home/controllers/home_controller.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/customImage/custom_image_view.dart';
import '../../../utils/customeText/myText.dart';
import '../../home/controllers/home_controller.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/customImage/custom_image_view.dart';
import '../../../utils/customeText/myText.dart';
import '../../home/controllers/home_controller.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/customImage/custom_image_view.dart';
import '../../../utils/customeText/myText.dart';
import '../../home/controllers/home_controller.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure the HomeController is initialized
    final HomeController controller = Get.put(HomeController());

    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      appBar: _buildAppBar(controller, height, width),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No data found"));
          }
          // Filter out the current user

          // Return a GridView with the fetched users' data
          List<Map<String, dynamic>> usersData = snapshot.data!;
          final currentUserId = FirebaseAuth.instance.currentUser?.uid;
          if (currentUserId != null) {
            usersData = usersData.where((user) => user['uid'] != currentUserId).toList();
          }

          return
            GridView.builder(
              padding: EdgeInsets.all(10),
              itemCount: usersData.where((user) {
                // Only include users with a profile image
                final profileImage = (user['profilePhotoUrls'] != null && user['profilePhotoUrls'].isNotEmpty);
                return profileImage; // Filter out users without a profile image
              }).toList().length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 items per row
                crossAxisSpacing: 10.0, // Horizontal space between items
                mainAxisSpacing: 10.0, // Vertical space between items
              ),
              itemBuilder: (context, index) {
                // Get the filtered list of users with profile images
                final filteredUsers = usersData.where((user) {
                  final profileImage = (user['profilePhotoUrls'] != null && user['profilePhotoUrls'].isNotEmpty);
                  return profileImage;
                }).toList();

                final user = filteredUsers[index];
                final profileImage = user['profilePhotoUrls'][0]; // Assuming profilePhotoUrls is a list of URLs

                return Container(
                  height: height * 0.25, // Increased height to accommodate the button
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.3), width: 1), // Border around the container
                    borderRadius: BorderRadius.circular(10), // Rounded corners for the container
                  ),
                  child: InkWell(
                    onTap: () {
                      // Implement the action when a user taps on an image
                      // Get.toNamed(Routes.USER_DETAIL_SCREEN, arguments: user);
                    },
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            // Image covering the full container
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10), // Apply border radius to image
                              child: CustomImageView(
                                imagePath: profileImage,
                                width: double.infinity, // Make the image fill the container
                                height: height * 0.15, // Adjust the height as per your layout
                                fit: BoxFit.fill, // Image should cover the container
                              ),
                            ),
                            // Positioned name at the bottom
                            Positioned(
                              bottom: 10, // Position the name 10 pixels from the bottom
                              left: 0,
                              right: 0,
                              child: Text(
                                user['name'] ?? 'Unknown', // Show the user's name
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white, // White text color for visibility
                                  fontSize: width * 0.05, // Adjust font size
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Add Friend Button below the image
                        SizedBox(height: 8), // Add spacing between image and button
                        ElevatedButton(
                          onPressed: () {
                            print('Start chat button clicked for ${user['uid']}');
                            sendChatRequest(user['uid'],controller,usersData);
                            // Add functionality to add friend
                            print('Start chat button clicked for ${user['uid']}');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red, // Button color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          ),
                          child: Text(
                            "Start Chat",
                            style: TextStyle(
                              color: Colors.white, // Text color
                              fontSize: width * 0.04, // Adjust font size
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );


        },
      ),
    );
  }
  void sendChatRequest(String userId,controller,List<Map<String, dynamic>> usersData) async {
    final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) {
      print('User is not logged in');
      return;
    }

    // Get the current user name (assuming you have it stored in your user data)
    String senderName = controller.userData.value?.name ?? ''; // Replace with the actual sender's name

    // Prepare the notification data
    Map<String, dynamic> notificationData = {
      'senderId': currentUserId,
      'senderName': senderName,
      'requestMessage': "Hello, I want to connect with you.",
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'pending', // Default status of the request
      'receiverID':userId
    };

    try {
      // Add the notification to the 'notifications' collection
      await FirebaseFirestore.instance.collection('temporaryNotification').add(notificationData);

      // Print to confirm the request was sent
      print("Chat request notification sent from $currentUserId to $userId");
      // Show success message using Get.snackbar
      Get.snackbar(
        'Chat Request Sent',
        'Your request has been successfully sent.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      // Hide the user from the list (mark them as requested)
      usersData.forEach((user) {
        if (user['uid'] == userId) {
          user['isRequested'] = true; // Mark user as requested
        }
      });
      // Optionally, after sending the notification, remove the user from the list or refresh the UI
      // You can remove the user from the list here or call a method to update the UI
    } catch (e) {
      print("Error sending chat request notification: $e");
    }
  }

  Future<List<Map<String, dynamic>>> fetchUsers() async {
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
        // Handle case where user is not logged in
        return [];
      }

      // Fetch all users from the 'users' collection
      QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('users').get();

      if (snapshot.docs.isEmpty) {
        return [];
      }

      // Return the raw Firestore data as a list of maps
      return snapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();
    } catch (e) {
      print("Error fetching users: $e");
      return [];
    }
  }

  PreferredSizeWidget _buildAppBar(HomeController controller, double height, double width) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: _buildAppBarTitle(controller, height, width),
    );
  }

  Widget _buildAppBarTitle(HomeController controller, double height, double width) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: Row(
            children: [
              // Show a loading indicator while the data is being fetched
              CircularProgressIndicator(
                color: AppColor.appColorDartPink,
                strokeWidth: width * 0.003, // Adjust size as needed
              ),
            ],
          ),
        );
      }

      // When data is loaded, show the profile image and text
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        child: Row(
          children: [
            // Display the profile image only if it exists
            if (controller.userData.value?.profilePhotoUrls.isNotEmpty == true)
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: CustomImageView(
                  imagePath: controller.userData.value?.profilePhotoUrls[0] ?? '',
                  width: width * 0.12,
                  height: height * 0.06,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.006),
                Text("Hello", style: Get.textTheme.bodyLarge),
                SizedBox(
                  width: width * 0.5,
                  child: MySubHeadingText(
                    text: controller.userData.value?.name ?? '',
                    color: AppColor.appColorDartPink,
                    fontSize: width * 0.053,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
            SizedBox(width: 50),
            GestureDetector(
              onTap: (){
                Get.to(Tempnotification());
              },
                child: Icon(Icons.notification_add_rounded,color: Colors.red,size: 30,))

          ],
        ),
      );
    });
  }
}



