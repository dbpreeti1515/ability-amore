import 'package:ability_amore/app/commanModels/chatRoomModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;


  Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = currentUser.uid;

      DocumentReference docRef = FirebaseFirestore.instance.collection('chatRooms').doc();
      String chatRoomId = docRef.id;

      ChatRoomModel chatRoom = ChatRoomModel(
          chatRoomId: chatRoomId,
          lastMessage: LastMessage(
            createdAt: '',
            message: '',
            senderID: '',
          ),
          participants: [
            Participant(isUserBlock: false, userId: currentUserId),
            Participant(isUserBlock: false, userId: secondUserId),
          ]
      );

      await docRef.set(chatRoom.toMap());

      await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
        'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
      });

      await FirebaseFirestore.instance.collection('users').doc(secondUserId).update({
        'chatRoomsIdList': FieldValue.arrayUnion([chatRoomId])
      });

      return chatRoom;
    } catch (e) {
      print('Error creating chat room: $e');
      return null;
    }
  }


  Future<void> sendMessage(String chatRoomId, String messageText) async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = currentUser.uid;

      DocumentReference messageRef = FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .collection('messages')
          .doc();  // Auto-generate message ID

      MessageModel message = MessageModel(
        messageId: messageRef.id,
        createdAt: DateTime.now().toIso8601String(),
        message: messageText,
        senderID: currentUserId,
      );

      await messageRef.set(message.toMap());

      // Update the last message in the chat room
      await FirebaseFirestore.instance.collection('chatRooms').doc(chatRoomId).update({
        'lastMessage': message.toMap(),
      });

      print('Message sent successfully.');
    } catch (e) {
      print('Error sending message: $e');
    }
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


}
