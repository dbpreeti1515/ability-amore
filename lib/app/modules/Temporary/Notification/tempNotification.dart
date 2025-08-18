import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../repository/chatRepo.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/application_colors.dart';
import '../../../utils/customImage/custom_image_view.dart';
import '../../../utils/customeText/myText.dart';

class Tempnotification extends StatefulWidget {
  const Tempnotification({super.key});

  @override
  State<Tempnotification> createState() => _TempnotificationState();
}

class _TempnotificationState extends State<Tempnotification> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification")),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchNotifications(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No notifications found"));
          }

          final notifications = snapshot.data!;

          return ListView.builder(
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              var notification = notifications[index];
              var senderId = notification['senderId'];
              var receiverId = notification['receiverID']; // Correct field name for receiverId
              var senderName = notification['senderName'];
              var requestMessage = notification['requestMessage'];
              var status = notification['status'];
              var notificationId = notification['id']; // Use 'id' field directly

              return
                Card(
                  elevation: 4,
                  margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  child: ListTile(
                    title: Text('$senderName sent a request'),
                    subtitle: Column( // Use Column to stack message text and buttons
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(requestMessage), // Display the request message
                        SizedBox(height: 10), // Add some space between the text and buttons
                        status == 'pending' && receiverId == currentUserId
                            ? Row(
                          // mainAxisSize: MainAxisSize.min, // Prevent the buttons from taking full width
                          children: [

                            ElevatedButton(
                              onPressed: () async {
                                // Update the status to 'accepted'
                                if (notificationId.isNotEmpty) {
                                  await _firestore
                                      .collection('temporaryNotification')
                                      .doc(notificationId) // Use notificationId here
                                      .update({
                                    'status': 'accepted',
                                  });
                                  await createChatRoom(senderId, senderName);
                                  setState(() {}); // Refresh the UI after accepting
                                }

                              },
                              child: Text("Accept",style: TextStyle(
                                  color: AppColor.black
                              ),),
                            ),
                            SizedBox(width: 5),
                            ElevatedButton(
                              onPressed: () async {
                                // Update the status to 'rejected'
                                if (notificationId.isNotEmpty) {
                                  await _firestore
                                      .collection('temporaryNotification')
                                      .doc(notificationId)
                                      .update({
                                    'status': 'rejected',
                                  });
                                  setState(() {}); // Refresh the UI after rejecting
                                }
                              },
                              child: Text("Reject",style: TextStyle(
                                color: AppColor.black
                              ),),
                            ),
                          ],
                        )
                            : Text("Status: $status"), // Display status when not pending
                      ],
                    ),
                  ),
                )

              ;
            },
          );
        },
      ),
    );
  }

  Future<List<Map<String, dynamic>>> fetchNotifications() async {
    try {
      if (currentUserId == null) {
        // Handle case where user is not logged in
        return [];
      }

      // Fetch notifications where the current user is the sender
      var senderNotifications = await _firestore
          .collection('temporaryNotification')
          .where('senderId', isEqualTo: currentUserId)
          .get();

      // Fetch notifications where the current user is the receiver
      var receiverNotifications = await _firestore
          .collection('temporaryNotification')
          .where('receiverID', isEqualTo: currentUserId) // Corrected field name for receiverId
          .get();

      // Combine both lists of notifications
      List<Map<String, dynamic>> allNotifications = [];

      // Add sender notifications
      for (var doc in senderNotifications.docs) {
        var data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id; // Add the document ID to the map
        allNotifications.add(data);
      }

      // Add receiver notifications
      for (var doc in receiverNotifications.docs) {
        var data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id; // Add the document ID to the map
        allNotifications.add(data);
      }

      return allNotifications;
    } catch (e) {
      print("Error fetching notifications: $e");
      return [];
    }
  }

  Future createChatRoom(String userID, String UserName) async {
    try {
      ChatRepository().createChatRoom(userID).then((value) {
        print('Chat Room created successfully with ID: $value');
        Get.offNamed(Routes.CHATE_DETAIL_SCREEN, arguments: {'Value': value, 'UserName': UserName},
        );
      }).catchError((e) {
        print('Error creating chat room with participants: $e');
      });
    } catch (e) {
      print('Error creating chat room with participants: $e');
    }
  }
}
