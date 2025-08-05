import 'dart:io';

import 'package:ability_amore/app/commanModels/chatRoomModel.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //     print('_________________***************** Current User: $currentUserId');
  //     print('_________________***************** Second User: $secondUserId');
  //
  //     // Query for chat rooms containing either currentUserId or secondUserId
  //     QuerySnapshot chatRoomSnapshot = await FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .where('participants', arrayContains: {'userId': currentUserId})
  //         .get();
  //
  //     print('_________________***************** Chat Room Query Complete');
  //
  //     // Loop through the chat rooms and check if second user exists in the participants
  //     for (var doc in chatRoomSnapshot.docs) {
  //       var participants = doc['participants'] as List<dynamic>;
  //
  //       print('_________________***************** Checking participants...');
  //
  //       // Check if both currentUserId and secondUserId exist in the participants list
  //       bool currentUserExists = participants.any((participant) => participant['userId'] == currentUserId);
  //       bool secondUserExists = participants.any((participant) => participant['userId'] == secondUserId);
  //
  //       print('Current user exists: $currentUserExists');
  //       print('Second user exists: $secondUserExists');
  //
  //       if (currentUserExists && secondUserExists) {
  //         print('_________________***************** Existing Chat Room Found');
  //         ChatRoomModel existingChatRoom = ChatRoomModel.fromMap(doc.data() as Map<String, dynamic>);
  //         return existingChatRoom;
  //       }
  //     }
  //
  //     print('_________________***************** No Chat Room Found, Creating New One');
  //
  //     // If no chat room exists, create a new one
  //     DocumentReference docRef = FirebaseFirestore.instance.collection('chatRooms').doc();
  //     String chatRoomId = docRef.id;
  //
  //     ChatRoomModel chatRoom = ChatRoomModel(
  //       chatRoomId: chatRoomId,
  //       lastMessage: LastMessage(
  //         createdAt: DateTime.now().toIso8601String(),
  //         message: 'No Messages yet',
  //         senderID: '',
  //       ),
  //       participants: [
  //         Participant(isUserBlock: false, userId: currentUserId),
  //         Participant(isUserBlock: false, userId: secondUserId),
  //       ],
  //     );
  //
  //     print('_________________***************** Saving New Chat Room to Firestore');
  //
  //     // Save the new chat room to Firestore
  //     await docRef.set(chatRoom.toMap());
  //
  //     // Update users with new chat room
  //     await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //
  //     await FirebaseFirestore.instance.collection('users').doc(secondUserId).update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //
  //     print('_________________***************** Chat Room Added to Users');
  //
  //     return chatRoom;
  //   } catch (e) {
  //     print('Error creating chat room: $e');
  //     return null;
  //   }
  // }

  Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }

      String currentUserId = currentUser.uid;

      // Step 1: Fetch current user's chatRoomsIdList
      DocumentSnapshot currentUserDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();



      List<String> currentUserChatRooms = List<String>.from(currentUserDoc['chatRoomsIdList'] ?? []);



      // Step 2: Check each chat room to see if both users are participants
      for (String chatRoomId in currentUserChatRooms) {
        DocumentSnapshot chatRoomDoc = await FirebaseFirestore.instance
            .collection('chatRooms')
            .doc(chatRoomId)
            .get();

        if (chatRoomDoc.exists) {
          Map<String, dynamic> chatRoomData =
              chatRoomDoc.data() as Map<String, dynamic>;
          List<Map<String, dynamic>> participants =
              List<Map<String, dynamic>>.from(chatRoomData['participants']);

          bool isSecondUserInRoom = participants
              .any((participant) => participant['userId'] == secondUserId);
          bool isCurrentUserInRoom = participants
              .any((participant) => participant['userId'] == currentUserId);

          // If both users are in the room, return the existing chat room
          if (isSecondUserInRoom && isCurrentUserInRoom) {
            await FirebaseFirestore.instance
                .collection('users')
                .doc(currentUserId)
                .update({
              'newConnectionList': FieldValue.arrayRemove([secondUserId])
            });
            await FirebaseFirestore.instance
                .collection('users')
                .doc(secondUserId)
                .update({
              'newConnectionList': FieldValue.arrayRemove([currentUserId])
            });

            return ChatRoomModel.fromMap(chatRoomData);
          }
        }
      }



      print("+++++++++++++++++++++++++++++++++Chat room created");

      // Step 3: If no chat room exists, create a new chat room
      DocumentReference docRef =
          FirebaseFirestore.instance.collection('chatRooms').doc();
      String chatRoomId = docRef.id;

      ChatRoomModel newChatRoom = ChatRoomModel(
        chatRoomId: chatRoomId,
        lastMessage: LastMessage(
          createdAt: DateTime.now().toIso8601String(),
          message: 'No Messages yet',
          senderID: '',
        ),
        participants: [
          Participant(isUserBlock: false, userId: currentUserId),
          Participant(isUserBlock: false, userId: secondUserId),
        ],
      );

      await docRef.set(newChatRoom.toMap());

      // Step 4: Update both users' chatRoomsIdList
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({
        'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
      });

      await FirebaseFirestore.instance
          .collection('users')
          .doc(secondUserId)
          .update({
        'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
      });

      // Step 5: Remove the users from each other's matchedUserList
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({
        'newConnectionList': FieldValue.arrayRemove([secondUserId])
      });

      await FirebaseFirestore.instance
          .collection('users')
          .doc(secondUserId)
          .update({
        'newConnectionList': FieldValue.arrayRemove([currentUserId])
      });

      return newChatRoom;
    } catch (e) {
      print('Error creating chat room: $e');
      return null;
    }
  }

  // Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //     print(
  //         '(((((((((((((((((((((((((((((((((((((object)))))))))))))))))))))))))))))))))))))');
  //
  //     // Check if a chat room already exists between these two users
  //     QuerySnapshot chatRoomSnapshot = await FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .where('participants', arrayContainsAny: [
  //       {'userId': currentUserId},
  //       {'userId': secondUserId},
  //     ]).get();
  //
  //     // If a chat room exists, return the existing chat room
  //     if (chatRoomSnapshot.docs.isNotEmpty) {
  //       // Assuming the first result is the chat room between the two users
  //       DocumentSnapshot existingChatRoomDoc = chatRoomSnapshot.docs.first;
  //       ChatRoomModel existingChatRoom = ChatRoomModel.fromMap(
  //           existingChatRoomDoc.data() as Map<String, dynamic>);
  //       return existingChatRoom;
  //     }
  //
  //     // Create a new chat room if no chat room exists
  //     DocumentReference docRef =
  //         FirebaseFirestore.instance.collection('chatRooms').doc();
  //     String chatRoomId = docRef.id;
  //
  //     ChatRoomModel chatRoom = ChatRoomModel(
  //       chatRoomId: chatRoomId,
  //       lastMessage: LastMessage(
  //         createdAt: DateTime.now().toIso8601String(),
  //         message: 'No Messages yet',
  //         senderID: '',
  //       ),
  //       participants: [
  //         Participant(isUserBlock: false, userId: currentUserId),
  //         Participant(isUserBlock: false, userId: secondUserId),
  //       ],
  //     );
  //
  //     await docRef.set(chatRoom.toMap());
  //
  //     // Update users with new chat room
  //     await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(currentUserId)
  //         .update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //
  //     await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(secondUserId)
  //         .update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //     await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(currentUserId)
  //         .update({
  //       'matchedUserList': FieldValue.arrayRemove([secondUserId])
  //     });
  //
  //     await FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(secondUserId)
  //         .update({
  //       'matchedUserList': FieldValue.arrayRemove([currentUserId])
  //     });
  //
  //     return chatRoom;
  //   } catch (e) {
  //     print('Error creating chat room: $e');
  //     return null;
  //   }
  // }

  // Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     DocumentReference docRef = FirebaseFirestore.instance.collection('chatRooms').doc();
  //     String chatRoomId = docRef.id;
  //
  //     ChatRoomModel chatRoom = ChatRoomModel(
  //         chatRoomId: chatRoomId,
  //         lastMessage: LastMessage(
  //           createdAt: '',
  //           message: '',
  //           senderID: '',
  //         ),
  //         participants: [
  //           Participant(isUserBlock: false, userId: currentUserId),
  //           Participant(isUserBlock: false, userId: secondUserId),
  //         ]
  //     );
  //
  //     await docRef.set(chatRoom.toMap());
  //
  //     await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //
  //     await FirebaseFirestore.instance.collection('users').doc(secondUserId).update({
  //       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
  //     });
  //
  //     return chatRoom;
  //   } catch (e) {
  //     print('Error creating chat room: $e');
  //     return null;
  //   }
  // }

  Future<void> sendMessage({
    required String chatRoomId,
    required String textMessage,
    File? imageFilePath, // Optional file attachment
    String? audioFilePath,
    String? audioDuration,
    required MessageType messageType,
    String? giftImageUrl, // Optional custom gift image URL
  }) async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = currentUser.uid;

      // Fetch participants
      DocumentSnapshot chatRoomSnapshot = await FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .get();
      List<dynamic> participants = chatRoomSnapshot['participants'];
      List<String> participantIds = participants.map((p) => p['userId'].toString()).toList();

      Map<String, bool> isSeenBy = {
        for (String id in participantIds) id: false
      };

      DocumentReference messageRef = FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .collection('messages')
          .doc(); // Auto-generate message ID

      // Determine message content (whether text, image, audio, or gift)
      String attachmentUrl = '';
      if (giftImageUrl != null && giftImageUrl.isNotEmpty) {
        attachmentUrl = giftImageUrl; // If it's a gift, use its URL directly
      } else if (imageFilePath != null) {
        // Upload the image file
        String fileName = imageFilePath.path.split('/').last;
        Reference storageRef = FirebaseStorage.instance
            .ref()
            .child('chat_images/$chatRoomId/$fileName');
        UploadTask uploadTask = storageRef.putFile(imageFilePath);
        TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
        attachmentUrl = await taskSnapshot.ref.getDownloadURL(); // Get the image URL
      } else if (audioFilePath != null) {
        // Handle audio file upload
        String fileName = audioFilePath.split('/').last;
        Reference storageRef = FirebaseStorage.instance
            .ref()
            .child('chat_audio/$chatRoomId/$fileName');
        UploadTask uploadTask = storageRef.putFile(File(audioFilePath));
        TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
        attachmentUrl = await taskSnapshot.ref.getDownloadURL(); // Get the audio URL
      }

      // Create the message object
      MessageModel message = MessageModel(
        messageId: messageRef.id,
        createdAt: DateTime.now().toIso8601String(),
        message: textMessage,
        senderID: currentUserId,
        isSeenBy: isSeenBy,
        attachmentUrl: attachmentUrl, // Include the image URL (whether it's a regular image or gift)
        audioUrl: attachmentUrl.isEmpty ? '' : attachmentUrl, // If it's an audio, use the same URL
        audioDuration: audioDuration ?? '',
        messageType: messageType,
      );

      // Perform Firestore transaction
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        transaction.set(messageRef, message.toMap());
        // Update last message in the chat room
        String lastMessage = textMessage.isNotEmpty
            ? textMessage
            : (imageFilePath != null
            ? 'Sent an image'
            : (audioFilePath != null ? 'Sent a voice message' : 'Sent a gift'));

        transaction.update(
            FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId),
            {
              'lastMessage': {
                'message': lastMessage,
                'createdAt': message.createdAt,
                'senderID': currentUserId,
                'messageId': messageRef.id,
                'isSeenBy': isSeenBy,
              },
            });
      });

      print('Message sent successfully.');

    } catch (e) {
      print('Error sending message: $e');
    }
  }


  // Future<void> sendMessage({
  //   required String chatRoomId,
  //   required String textMessage,
  //   File? imageFilePath, // Optional file attachment
  //   String? audioFilePath,
  //   String? audioDuration,
  //   required MessageType messageType,
  //   // Optional audio file
  // }) async
  // {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     // Fetch participants
  //     DocumentSnapshot chatRoomSnapshot = await FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .get();
  //     List<dynamic> participants = chatRoomSnapshot['participants'];
  //     List<String> participantIds = participants.map((p) => p['userId'].toString()).toList();
  //
  //     Map<String, bool> isSeenBy = {
  //       for (String id in participantIds) id: false
  //     };
  //
  //     DocumentReference messageRef = FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .collection('messages')
  //         .doc(); // Auto-generate message ID
  //
  //     // Create the messagep
  //     print(audioDuration);
  //     print('{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{');
  //     MessageModel message = MessageModel(
  //       messageId: messageRef.id,
  //       createdAt: DateTime.now().toIso8601String(),
  //       message: textMessage,
  //       senderID: currentUserId,
  //       isSeenBy: isSeenBy,
  //       attachmentUrl: '',
  //       // Set if there's a file
  //       audioUrl: '',
  //       audioDuration: audioDuration ?? '',
  //       messageType: messageType,
  //     );
  //
  //     await FirebaseFirestore.instance.runTransaction((transaction) async {
  //       transaction.set(messageRef, message.toMap());
  //       // Update last message in the chat room
  //       String lastMessage = textMessage.isNotEmpty
  //           ? textMessage
  //           : (imageFilePath != null
  //               ? 'Sent a file'
  //               : (audioFilePath != null ? 'Sent a voice message' : ''));
  //
  //       transaction.update(
  //           FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId),
  //           {
  //             'lastMessage': {
  //               'message': lastMessage,
  //               'createdAt': message.createdAt,
  //               'senderID': currentUserId,
  //               'messageId': messageRef.id,
  //               'isSeenBy': isSeenBy,
  //             },
  //           });
  //     });
  //
  //     if (messageType == MessageType.audio && audioFilePath != null) {
  //       // Upload the audio file
  //
  //       File audioFile = File(audioFilePath);
  //       String fileName = audioFile.path.split('/').last;
  //       Reference storageRef = FirebaseStorage.instance
  //           .ref()
  //           .child('chat_audio/$chatRoomId/$fileName');
  //       UploadTask uploadTask = storageRef.putFile(audioFile);
  //       TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
  //       String downloadUrl = await taskSnapshot.ref.getDownloadURL();
  //       // String fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.aac';
  //       // Reference storageRef = FirebaseStorage.instance
  //       //     .ref()
  //       //     .child('chat_audio/$chatRoomId/$fileName');
  //       //
  //       // UploadTask uploadTask = storageRef.putFile(File(audioFilePath));
  //       // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
  //       // String downloadUrl = await taskSnapshot.ref.getDownloadURL();
  //
  //       // Update the message with the audio URL after upload
  //       await messageRef.update({
  //         'audioUrl': downloadUrl,
  //       });
  //
  //       print('Audio uploaded and message updated successfully.');
  //     } else if (messageType == MessageType.image && imageFilePath != null) {
  //       // Upload the file
  //       String fileName = imageFilePath.path.split('/').last;
  //       Reference storageRef = FirebaseStorage.instance
  //           .ref()
  //           .child('chat_images/$chatRoomId/$fileName');
  //       UploadTask uploadTask = storageRef.putFile(imageFilePath);
  //       TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
  //       String downloadUrl = await taskSnapshot.ref.getDownloadURL();
  //       // String fileName = 'file_${DateTime.now().millisecondsSinceEpoch}';
  //       // Reference storageRef = FirebaseStorage.instance
  //       //     .ref()
  //       //     .child('chat_files/$chatRoomId/$fileName');
  //       //
  //       // UploadTask uploadTask = storageRef.putFile(File(imageFilePath));
  //       // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
  //       // String downloadUrl = await taskSnapshot.ref.getDownloadURL();
  //
  //       // Update the message with the file URL after upload
  //       await messageRef.update({
  //         'attachmentUrl': downloadUrl,
  //       });
  //
  //       print('File uploaded and message updated successfully.');
  //     }
  //
  //     print('Message sent successfully.');
  //   } catch (e) {
  //     print('Error sending message: $e');
  //   }
  // }

  // Future<void> sendMessage(String chatRoomId, String messageText) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     // Fetch participants
  //     DocumentSnapshot chatRoomSnapshot = await FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .get();
  //     List<dynamic> participants = chatRoomSnapshot['participants'];
  //     List<String> participantIds =
  //         participants.map((p) => p['userId'].toString()).toList();
  //
  //     Map<String, bool> isSeenBy = {
  //       for (String id in participantIds) id: false
  //     };
  //
  //     DocumentReference messageRef = FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .collection('messages')
  //         .doc(); // Auto-generate message ID
  //
  //     MessageModel message = MessageModel(
  //       messageId: messageRef.id,
  //       createdAt: DateTime.now().toIso8601String(),
  //       message: messageText,
  //       senderID: currentUserId,
  //       isSeenBy: isSeenBy,
  //     );
  //
  //     await FirebaseFirestore.instance.runTransaction((transaction) async {
  //       transaction.set(messageRef, message.toMap());
  //
  //       // Update last message in the chat room
  //       transaction.update(
  //           FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId),
  //           {
  //             'lastMessage': {
  //               'message': messageText,
  //               'createdAt': message.createdAt,
  //               'senderID': currentUserId,
  //               'messageId': messageRef.id,
  //               'isSeenBy': isSeenBy, // Initialize with false for all users
  //             },
  //           });
  //     });
  //
  //     print('Message sent successfully.');
  //   } catch (e) {
  //     print('Error sending message: $e');
  //   }
  // }

  // Future<void> sendMessage(String chatRoomId, String messageText) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     DocumentReference messageRef = FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .collection('messages')
  //         .doc();  // Auto-generate message ID
  //
  //     // Get participants from chat room document
  //     DocumentSnapshot chatRoomSnapshot = await FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId).get();
  //     List<dynamic> participants = chatRoomSnapshot['participants'];
  //     List<String> participantIds = participants.map((p) => p['userId'].toString()).toList();
  //
  //     Map<String, bool> isSeenBy = { for (String id in participantIds) id: false };
  //     MessageModel message = MessageModel(
  //       messageId: messageRef.id,
  //       createdAt: DateTime.now().toIso8601String(),
  //       message: messageText,
  //       senderID: currentUserId,
  //       isSeenBy: isSeenBy,
  //     );
  //
  //     await messageRef.set(message.toMap());
  //
  //
  //
  //
  //
  //
  //     // Update the last message field in the chat room document
  //     await FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId).update({
  //       'lastMessage': {
  //         'message': messageText,
  //         'createdAt': message.createdAt,
  //         'senderID': currentUserId,
  //         'messageId': messageRef.id,
  //         'isSeenBy': isSeenBy,  // Initialize with false for all users
  //       },
  //     });
  //
  //     print('Message sent successfully and last message updated in chat room.');
  //   } catch (e) {
  //     print('Error sending message: $e');
  //   }
  // }
  // Update the last message field when the user exits the chat detail screen
  Future<void> updateLastMessage(
      String chatRoomId, MessageModel lastMessage) async {
    try {
      await _firestore.collection('chatRooms').doc(chatRoomId).update({
        'lastMessage': {
          'message': lastMessage.message,
          'createdAt': lastMessage.createdAt,
          'senderID': lastMessage.senderID,
          'messageId': lastMessage.messageId,
          'isSeenBy': lastMessage.isSeenBy, // Pass the isSeenBy map
        },
      });

      print('Last message updated in chat room.');
    } catch (e) {
      print('Error updating last message: $e');
    }
  }


  Stream<List<String>> getMatchedUserListStream() {
    String? currentUserId = _auth.currentUser?.uid;
    List<String> previousList = [];
    return FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .snapshots()
        .map((snapshot) {
      // Check if the snapshot exists and if 'matchedUserList' field exists
      if (snapshot.exists && snapshot.data() != null) {
        final data = snapshot.data() as Map<String, dynamic>;
        if (data.containsKey('newConnectionList')) {
          final currentList =
              List<String>.from(data['newConnectionList'] as List<dynamic>);
          if (currentList.toString() != previousList.toString()) {
            previousList = currentList;
            return currentList;
          }
        }
      }
      return <String>[]; // Return an empty list of strings if no data is available.
    }).distinct(); // Ensures only distinct lists are emitted.
  }

  //
  // Stream<List<String>> getMatchedUserListStream() {
  //   String? currentUserId = _auth.currentUser?.uid;
  //   return FirebaseFirestore.instance
  //       .collection('users')
  //       .doc(currentUserId)
  //       .snapshots()
  //       .map((snapshot) {
  //     // Check if the snapshot exists and if 'matchedUserList' field exists
  //     if (snapshot.exists && snapshot.data() != null) {
  //       final data = snapshot.data() as Map<String, dynamic>;
  //       if (data.containsKey('matchedUserList')) {
  //         return List<String>.from(data['matchedUserList']);
  //       }
  //     }
  //     return [];
  //   });
  // }

  Future<void> markMessagesAsSeen(String chatRoomId) async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = currentUser.uid;

      QuerySnapshot messageSnapshot = await FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .collection('messages')
          .where('isSeenBy.$currentUserId', isEqualTo: false)
          .get();

      for (QueryDocumentSnapshot doc in messageSnapshot.docs) {
        await doc.reference.update({
          'isSeenBy.$currentUserId': true,
          // Mark message as seen for the current user
        });
      }

      // Update the last message in the chat room as seen by the current user
      await FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .update({
        'lastMessage.isSeenBy.$currentUserId': true,
      });

      print('Messages marked as seen for user $currentUserId.');
    } catch (e) {
      print('Error marking messages as seen: $e');
    }
  }

  Future<int> getUnreadMessageCount(
      String chatRoomId, String currentUserId) async {
    try {
      QuerySnapshot messageSnapshot = await FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .collection('messages')
          .where('isSeenBy.$currentUserId', isEqualTo: false)
          .get();

      return messageSnapshot.docs.length;
    } catch (e) {
      print('Error fetching unread message count: $e');
      return 0;
    }
  }

  // Future<void> sendMessage(String chatRoomId, String messageText) async {
  //   try {
  //     User? currentUser = FirebaseAuth.instance.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     DocumentReference messageRef = FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomId)
  //         .collection('messages')
  //         .doc();  // Auto-generate message ID
  //
  //     MessageModel message = MessageModel(
  //       messageId: messageRef.id,
  //       createdAt: DateTime.now().toIso8601String(),
  //       message: messageText,
  //       senderID: currentUserId,
  //     );
  //
  //     await messageRef.set(message.toMap());
  //
  //     // Update the last message in the chat room
  //     await FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId).update({
  //       'lastMessage': message.toMap(),
  //     });
  //
  //     print('Message sent successfully.');
  //   } catch (e) {
  //     print('Error sending message: $e');
  //   }
  // }

  Stream<List<MessageModel>> getMessages(String chatRoomId) {
    return _firestore
        .collection('chatRooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromMap(doc.data()))
            .toList());
  }

  // Stream<List<ChatRoomModel>> streamChatRoomsForCurrentUser() {
  //   try {
  //     User? currentUser = _auth.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //     print('+++++++++++++++++++++++++++++++++++++++ Fetching chat rooms for user: $currentUserId');
  //
  //     // Stream the current user's chatRoomsIdList from the users collection
  //     return _firestore.collection('users').doc(currentUserId).snapshots().asyncExpand((userSnapshot) {
  //       if (!userSnapshot.exists) {
  //         print('No user data found.');
  //         return Stream.value([]);
  //       }
  //
  //       // Extract chatRoomsIdList from user document
  //       List<dynamic> chatRoomIds = userSnapshot.data()?['chatRoomsIdList'] ?? [];
  //       if (chatRoomIds.isEmpty) {
  //         print('No chat rooms found for this user.');
  //         return Stream.value([]);
  //       }
  //
  //       print('User is part of chat rooms: $chatRoomIds');
  //       // Fetch all chat rooms by their IDs
  //       return _firestore
  //           .collection('chatRooms')
  //           .where(FieldPath.documentId, whereIn: chatRoomIds)
  //           .snapshots()
  //           .map((chatRoomSnapshot) {
  //         return chatRoomSnapshot.docs.map((doc) {
  //           return ChatRoomModel.fromMap(doc.data() as Map<String, dynamic>);
  //         }).toList();
  //       });
  //     });
  //   } catch (e) {
  //     print('Error fetching real-time chat rooms: $e');
  //     return Stream.value([]);
  //   }
  // }
  Stream<List<ChatRoomModel>> streamChatRoomsForCurrentUser() {
    try {
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = currentUser.uid;

      // Fetch the user document and get the chatRoomIds field
      return _firestore
          .collection('users')
          .doc(currentUserId)
          .snapshots()
          .asyncMap((userDoc) async {
        if (userDoc.exists && userDoc.data() != null) {
          // Get the list of chat room IDs from the user's document
          List<dynamic> chatRoomIds = userDoc['chatRoomsIdList'] ?? [];

          if (chatRoomIds.isEmpty) {
            return <ChatRoomModel>[]; // Return empty list if no chat rooms
          }

          // Now fetch all the chat rooms by their IDs
          QuerySnapshot chatRoomsSnapshot = await _firestore
              .collection('chatRooms')
              .where(FieldPath.documentId, whereIn: chatRoomIds)
              .get();
          // Convert the chat rooms data to model
          return chatRoomsSnapshot.docs.map((doc) {
            return ChatRoomModel.fromMap(doc.data() as Map<String, dynamic>);
          }).toList();
        } else {
          return <ChatRoomModel>[]; // Return empty list if user doc doesn't exist
        }
      });
    } catch (e) {
      print('Error fetching real-time chat rooms: $e');
      return Stream.value([]); // Return empty list on error
    }
  }

  // Stream<List<ChatRoomModel>> streamChatRoomsForCurrentUser() {
  //   try {
  //     User? currentUser = _auth.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('No current user found.');
  //     }
  //     String currentUserId = currentUser.uid;
  //
  //     // Stream the chat rooms where the current user is a participant
  //     print('+++++++++++++++++++++++++++++++++++++++');
  //
  //     return _firestore
  //         .collection('chatRooms')
  //         .where('participants',
  //             arrayContains: {'userId': currentUserId, 'isUserBlock': false})
  //         .snapshots()
  //         .map((snapshot) {
  //           return snapshot.docs.map((doc) {
  //             return ChatRoomModel.fromMap(doc.data() as Map<String, dynamic>);
  //           }).toList();
  //         });
  //   } catch (e) {
  //     print('Error fetching real-time chat rooms: $e');
  //     return Stream.empty();
  //   }
  // }
// Future<List<ChatRoomModel>> getChatRoomsForCurrentUser() async {
//   try {
//     User? currentUser = _auth.currentUser;
//     if (currentUser == null) {
//       throw Exception('No current user found.');
//     }
//     String currentUserId = currentUser.uid;
//
//     DocumentSnapshot userDoc =
//     await _firestore.collection('users').doc(currentUserId).get();
//
//     if (!userDoc.exists) {
//       throw Exception('User document not found.');
//     }
//
//     List<dynamic> chatRoomIds = userDoc['chatRoomsIdList'] ?? [];
//
//     if (chatRoomIds.isEmpty) {
//       return [];
//     }
//
//     // Fetch chat rooms from Firestore
//     List<ChatRoomModel> chatRooms = [];
//     for (String chatRoomId in chatRoomIds) {
//       DocumentSnapshot chatRoomDoc =
//       await _firestore.collection('chatRooms').doc(chatRoomId).get();
//
//       if (chatRoomDoc.exists) {
//         ChatRoomModel chatRoom = ChatRoomModel.fromMap(
//             chatRoomDoc.data() as Map<String, dynamic>);
//         chatRooms.add(chatRoom);
//       }
//     }
//     return chatRooms;
//   } catch (e) {
//     print('Error fetching chat rooms: $e');
//     return [];
//   }
// }
}

// Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
//   try {
//     User? currentUser = _auth.currentUser;
//     if (currentUser == null) {
//       throw Exception('No current user found. Please log in.');
//     }
//     String currentUserId = currentUser.uid;
//
//     DocumentReference docRef = _firestore.collection('chatRooms').doc();
//     String chatRoomId = docRef.id;
//
//     List<MessageModel> initialMessages = [];
//
//     ChatRoomModel chatRoom = ChatRoomModel(
//       chatRoomId: chatRoomId,
//       lastMessage: LastMessage(
//         createdAt: '',
//         message: '',
//         senderID: '',
//       ),
//       messListRoomId: '',
//       participants: [
//         Participant(isUserBlock: false, userId: currentUserId),
//         Participant(isUserBlock: false, userId: secondUserId),
//       ],
//       messages: initialMessages,
//     );
//
//     await docRef.set(chatRoom.toMap());
//
//     CollectionReference messagesSubCollection = docRef.collection('messages');
//     for (MessageModel message in initialMessages) {
//       await messagesSubCollection.doc(message.messageId).set(message.toMap());
//     }
//     await _firestore.collection('users').doc(currentUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//     await _firestore.collection('users').doc(secondUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//     print('Chat Room created successfully with ID: $chatRoomId');
//     return chatRoom;  // Return the chat room model
//   } catch (e) {
//     print('Error creating chat room with participants: $e');
//     return null;  // Return null if an error occurs
//   }
// }

// Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
//   try {
//     // Get the current user's ID
//     User? currentUser = _auth.currentUser;
//     if (currentUser == null) {
//       throw Exception('No current user found. Please log in.');
//     }
//     String currentUserId = currentUser.uid;
//
//     // Create a new document reference for the chat room
//     DocumentReference docRef = _firestore.collection('chatRooms').doc();
//     String chatRoomId = docRef.id;
//
//     // Define the chat room model with participants
//     ChatRoomModel chatRoom = ChatRoomModel(
//       chatRoomId: chatRoomId,
//       lastMessage: LastMessage(
//         createdAt: '',
//         message: '',
//         senderID: '',
//       ),
//       messListRoomId: '',
//       participants: [
//         Participant(isUserBlock: false, userId: currentUserId),
//         Participant(isUserBlock: false, userId: secondUserId),
//       ],
//     );
//
//     // Save the chat room in Firestore
//     await docRef.set(chatRoom.toMap());
//
//     // Update the chatRoomsIdList for both current user and second user
//     await _firestore.collection('users').doc(currentUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//
//     await _firestore.collection('users').doc(secondUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//
//     print('Chat Room created successfully with ID: $chatRoomId');
//     return chatRoom;  // Return the chat room model
//   } catch (e) {
//     print('Error creating chat room with participants: $e');
//     return null;  // Return null if an error occurs
//   }
// }

// Future<void> createChatRoom(String secondUserId) async {
//   try {
//     User? currentUser = _auth.currentUser;
//     if (currentUser == null) {
//       throw Exception('No current user found. Please log in.');
//     }
//     String currentUserId = currentUser.uid;
//     DocumentReference docRef = _firestore.collection('chatRooms').doc();
//     String chatRoomId = docRef.id;
//     ChatRoomModel chatRoom = ChatRoomModel(
//       chatRoomId: chatRoomId,
//       lastMessage: LastMessage(
//         createdAt: '',
//         message: '',
//         senderID: '',
//       ),
//       messListRoomId: '',
//       participants: [
//         Participant(isUserBlock: false, userId: currentUserId),
//         Participant(isUserBlock: false, userId: secondUserId),
//       ],
//     );
//
//     await docRef.set(chatRoom.toMap());
//
//     await _firestore.collection('users').doc(currentUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//
//     await _firestore.collection('users').doc(secondUserId).update({
//       'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
//     });
//
//     print('Chat Room created successfully with ID: $chatRoomId');
//   } catch (e) {
//     print('Error creating chat room with participants: $e');
//   }
// }
