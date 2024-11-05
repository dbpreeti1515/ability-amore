import 'package:ability_amore/app/modules/HelpSupportScreen/controllers/help_support_screen_controller.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportScreenView extends GetView<HelpSupportScreenController> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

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
          'Help & Support',
          style:
              TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SvgPicture.asset(
              'assets/svg/images/helpAndSupport.svg',
              height: height * 0.3,
              fit: BoxFit.fill,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05, vertical: height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How we can help you?',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.04,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Text(
                    'Your Guide to Navigating and Maximizing Your Experience',
                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  ListTile(
                    leading: Icon(Icons.chat, size: width * 0.05),
                    title: Text(
                      'Send Message To Contact',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      _showCommentInputBottomSheet(context);
                      // Get.toNamed(Routes.LIVECHAT_SCREEN);
                      // Handle the tap for live chat
                    },
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.1,
                  ),
                  ListTile(
                    leading: Icon(Icons.email, size: width * 0.05),
                    title: Text(
                      'Sent us an E-Mail',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      _sendEmail();

                      // Handle the tap to send email
                    },
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.1,
                  ),
                  ListTile(
                    leading: Icon(Icons.help_outline, size: width * 0.05),
                    title: Text(
                      'FAQ',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      Get.toNamed(Routes.F_A_Q_SCREEN);
                      // Handle the tap for FAQ
                    },
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.1,
                  ),
                  ListTile(
                    leading: Icon(Icons.description, size: width * 0.05),
                    title: Text(
                      'Terms & Conditions',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      Get.toNamed(Routes.TERMA_AND_CONDATION_SCREEN);
                      // Handle the tap for Terms & Conditions
                    },
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.1,
                  ),
                  ListTile(
                    leading: Icon(Icons.privacy_tip, size: width * 0.05),
                    title: Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05),
                    onTap: () {
                      Get.toNamed(Routes.PRIVACY_PLOICY_SCREEN);
                      // Handle the tap for Privacy Policy
                    },
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.1,
                  ),
                  ListTile(
                    leading: Icon(Icons.star_rate, size: width * 0.05),
                    title: Text(
                      'Rate us',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      // Handle the tap for Rate us
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCommentInputBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColor.chatScreenBlue,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(0),
          topRight: Radius.circular(0),
        ),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom, // Adjust for the keyboard height
          ),
          child: _buildCommentInput(),
        );
      },
    );
  }

  // Comment input widget
  Widget _buildCommentInput() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.pink[50], // Light pink background for input area
            ),
            child: MyTextFeild(
              controller: controller.supportChatController,
              hintText: 'Send Message......',
              maxLines: 5,
              maxLength: 250,
            ),
          ),
          SizedBox(height: Get.height * 0.035),
          CustomButton(
            text: 'Send',
            onPressed: () async {
              await _sendMessageToContact();
            },
          ),
          SizedBox(height: Get.height * 0.01),
        ],
      ),
    );
  }

  // Function to handle sending the message
  Future<void> _sendMessageToContact() async {
    String message = controller.supportChatController.text.trim();

    if (message.isNotEmpty) {
      try {
        // Fetch the current user ID from the controller (assuming it’s available)
        String userId = controller.userController.currentUser.value?.uid ?? '';

        // Reference to the Firestore collection
        CollectionReference supportMessages =
            FirebaseFirestore.instance.collection('supportMessages');

        // Save the message with user ID and timestamp
        await supportMessages.add({
          'userId': userId,
          'message': message,
          'timestamp': FieldValue.serverTimestamp(),
        });

        // Clear the text field after sending
        controller.supportChatController.clear();

        // Close the bottom sheet and show a success message
        Get.back();
        MySnackBar.showSuccess(
            message: 'Your message has been sent successfully.');
        // Get.snackbar('Message Sent', 'Your message has been sent successfully.', snackPosition: SnackPosition.BOTTOM);
      } catch (error) {
        // Show an error message if the send fails
        Get.snackbar('Error', 'Failed to send the message. Please try again.',
            snackPosition: SnackPosition.BOTTOM);
      }
    } else {
      // Notify user if the input field is empty
      Get.snackbar('Error', 'Please enter a message before sending.',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  void _sendEmail() async {
    const String email = 'dbtrilok@gmail.com';
    final String subject = Uri.encodeComponent('Help & Support Request');
    final String body = Uri.encodeComponent('Hello, I need assistance with...');
    final Uri emailUri = Uri.parse('mailto:$email?subject=$subject&body=$body');
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      print("Error: Could not open email client for URL: $emailUri");
      MySnackBar.showWarning(message: 'No Email Client Found');
    }
  }
// void _sendEmail() async {
//     final Uri emailUri = Uri(
//       scheme: 'mailto',
//       path: 'dbtrilok@gmail.com', // Replace with your support email
//       queryParameters: {
//         'subject': 'Help & Support Request',
//         'body': 'Hello, I need assistance with...',
//       },
//     );
//
//     if (await canLaunchUrl(emailUri)) {
//       await launchUrl(emailUri);
//     } else {
//       print("Error', 'Could not open email client");
//       Get.snackbar('Error', 'Could not open email client.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
}
