class ChatRoomModel {
  String? chatRoomId;
  LastMessage? lastMessage;
  List<Participant>? participants;

  ChatRoomModel({
     this.chatRoomId,
     this.lastMessage,
     this.participants,
  });

  // Factory constructor to create a ChatRoomModel from Firestore data
  factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomModel(
      chatRoomId: map['chatRoomId'] ?? '',
      lastMessage: LastMessage.fromMap(map['lastMessage'] ?? {}),
      participants: List<Participant>.from(map['participants']?.map((x) => Participant.fromMap(x)) ?? []),
    );
  }


  // Method to convert a ChatRoomModel to a map
  Map<String, dynamic> toMap() {
    return {
      'chatRoomId': chatRoomId,
      'lastMessage': lastMessage?.toMap(),
      'participants': participants?.map((x) => x.toMap()).toList(),
    };
  }
}

class LastMessage {
  String createdAt;
  String message;
  String senderID;

  LastMessage({
    required this.createdAt,
    required this.message,
    required this.senderID,
  });

  factory LastMessage.fromMap(Map<String, dynamic> map) {
    return LastMessage(
      createdAt: map['createdAt'] ?? '',
      message: map['message'] ?? '',
      senderID: map['senderID'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'createdAt': createdAt,
      'message': message,
      'senderID': senderID,
    };
  }
}

class Participant {
  bool isUserBlock;
  String userId;

  Participant({
    required this.isUserBlock,
    required this.userId,
  });

  factory Participant.fromMap(Map<String, dynamic> map) {
    return Participant(
      isUserBlock: map['isUserBlock'] ?? false,
      userId: map['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isUserBlock': isUserBlock,
      'userId': userId,
    };
  }
}
class MessageModel {
  String messageId;
  String createdAt;
  String message;
  String senderID;
  Map<String, bool> isSeenBy;
  String? attachmentUrl;  // Optional for attachments (e.g., images)
  String? audioUrl;       // Optional for audio messages
  String? audioDuration;  // Optional for audio duration
  MessageType messageType; // Use MessageType enum for message type

  MessageModel({
    required this.messageId,
    required this.createdAt,
    required this.message,
    required this.senderID,
    required this.isSeenBy,
    this.attachmentUrl,
    this.audioUrl,
    this.audioDuration,
    required this.messageType, // Required enum type
  });

  // Factory constructor to create a MessageModel from a map (e.g., from Firestore)
  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      messageId: map['messageId'] ?? '',
      createdAt: map['createdAt'] ?? '',
      message: map['message'] ?? '',
      senderID: map['senderID'] ?? '',
      isSeenBy: Map<String, bool>.from(map['isSeenBy'] ?? {}),
      attachmentUrl: map['attachmentUrl'],
      audioUrl: map['audioUrl'],
      audioDuration: map['audioDuration'],
      messageType: _getMessageTypeFromString(map['messageType'] ?? 'text'), // Convert String to enum
    );
  }

  // Method to convert MessageModel to map (e.g., for saving to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'messageId': messageId,
      'createdAt': createdAt,
      'message': message,
      'senderID': senderID,
      'isSeenBy': isSeenBy,
      'attachmentUrl': attachmentUrl,
      'audioUrl': audioUrl,
      'audioDuration': audioDuration,
      'messageType': messageType.name, // Store enum as String
    };
  }

  // Helper method to convert string to enum
  static MessageType _getMessageTypeFromString(String type) {
    switch (type) {
      case 'audio':
        return MessageType.audio;
      case 'image':
        return MessageType.image;
      default:
        return MessageType.text;
    }
  }
}
enum MessageType {
  text,
  audio,
  image,
}

// class MessageModel {
//   String messageId;
//   String createdAt;
//   String message;
//   String senderID;
//   Map<String, bool> isSeenBy;  // Key: userId, Value: true if seen
//
//   MessageModel({
//     required this.messageId,
//     required this.createdAt,
//     required this.message,
//     required this.senderID,
//     required this.isSeenBy,  // Map to track seen status for each user
//   });
//
//   factory MessageModel.fromMap(Map<String, dynamic> map) {
//     return MessageModel(
//       messageId: map['messageId'] ?? '',
//       createdAt: map['createdAt'] ?? '',
//       message: map['message'] ?? '',
//       senderID: map['senderID'] ?? '',
//       isSeenBy: Map<String, bool>.from(map['isSeenBy'] ?? {}),
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'messageId': messageId,
//       'createdAt': createdAt,
//       'message': message,
//       'senderID': senderID,
//       'isSeenBy': isSeenBy,
//     };
//   }
// }

// class MessageModel {
//   String messageId;
//   String createdAt;
//   String message;
//   String senderID;
//
//   MessageModel({
//     required this.messageId,
//     required this.createdAt,
//     required this.message,
//     required this.senderID,
//   });
//
//   factory MessageModel.fromMap(Map<String, dynamic> map) {
//     return MessageModel(
//       messageId: map['messageId'] ?? '',
//       createdAt: map['createdAt'] ?? '',
//       message: map['message'] ?? '',
//       senderID: map['senderID'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'messageId': messageId,
//       'createdAt': createdAt,
//       'message': message,
//       'senderID': senderID,
//     };
//   }
// }



class ChatRoomDisplayModel {
  ChatRoomModel chatRoom;  // This holds the entire ChatRoomModel
  String userName;
  String userProfileUrl;
  int unreadCount;

  ChatRoomDisplayModel({
    required this.chatRoom,
    required this.userName,
    required this.userProfileUrl,
    required this.unreadCount,
  });

  // Factory constructor for creating a new instance from a map
  factory ChatRoomDisplayModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomDisplayModel(
      chatRoom: ChatRoomModel.fromMap(map['chatRoom'] ?? {}),
      userName: map['userName'] ?? '',
      userProfileUrl: map['userProfileUrl'] ?? '',
      unreadCount: map['unreadCount'] ?? 0,
    );
  }

  // Method to convert the instance to a map
  Map<String, dynamic> toMap() {
    return {
      'chatRoom': chatRoom.toMap(),
      'userName': userName,
      'userProfileUrl': userProfileUrl,
      'unreadCount': unreadCount,
    };
  }

  // Convenience getters to access properties of chatRoom's last message
  String get lastMessage => chatRoom.lastMessage?.message ?? 'No messages yet';
  String get lastMessageTime => chatRoom.lastMessage?.createdAt ?? '';
  bool get isSeen => chatRoom.lastMessage?.senderID == 'your_user_id'; // Compare with current user ID
}


// class ChatRoomModel {
//   String chatRoomId;
//   LastMessage lastMessage;
//   String messListRoomId;
//   List<Participant> participants;
//   List<MessageModel> messages;  // Added a list of messages
//
//   ChatRoomModel({
//     required this.chatRoomId,
//     required this.lastMessage,
//     required this.messListRoomId,
//     required this.participants,
//     required this.messages,  // Added messages to the constructor
//   });
//
//   // Factory constructor for creating a new instance from a map
//   factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
//     return ChatRoomModel(
//       chatRoomId: map['chatRoomId'] ?? '',
//       lastMessage: LastMessage.fromMap(map['lastMessage'] ?? {}),
//       messListRoomId: map['messListRoomId'] ?? '',
//       participants: List<Participant>.from(map['participants']?.map((x) => Participant.fromMap(x)) ?? []),
//       messages: List<MessageModel>.from(map['messages']?.map((x) => MessageModel.fromMap(x)) ?? []),
//     );
//   }
//
//   // Method to convert the instance to a map
//   Map<String, dynamic> toMap() {
//     return {
//       'chatRoomId': chatRoomId,
//       'lastMessage': lastMessage.toMap(),
//       'messListRoomId': messListRoomId,
//       'participants': participants.map((x) => x.toMap()).toList(),
//       'messages': messages.map((x) => x.toMap()).toList(),  // Convert messages to a list of maps
//     };
//   }
// }
//
// class MessageModel {
//   String messageId;
//   String createdAt;
//   String message;
//   String senderID;
//
//   MessageModel({
//     required this.messageId,
//     required this.createdAt,
//     required this.message,
//     required this.senderID,
//   });
//
//   factory MessageModel.fromMap(Map<String, dynamic> map) {
//     return MessageModel(
//       messageId: map['messageId'] ?? '',
//       createdAt: map['createdAt'] ?? '',
//       message: map['message'] ?? '',
//       senderID: map['senderID'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'messageId': messageId,
//       'createdAt': createdAt,
//       'message': message,
//       'senderID': senderID,
//     };
//   }
// }
//
// class LastMessage {
//   String createdAt;
//   String message;
//   String senderID;
//
//   LastMessage({
//     required this.createdAt,
//     required this.message,
//     required this.senderID,
//   });
//
//   factory LastMessage.fromMap(Map<String, dynamic> map) {
//     return LastMessage(
//       createdAt: map['createdAt'] ?? '',
//       message: map['message'] ?? '',
//       senderID: map['senderID'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'createdAt': createdAt,
//       'message': message,
//       'senderID': senderID,
//     };
//   }
// }
//
// class Participant {
//   bool isUserBlock;
//   String userId;
//
//   Participant({
//     required this.isUserBlock,
//     required this.userId,
//   });
//
//   factory Participant.fromMap(Map<String, dynamic> map) {
//     return Participant(
//       isUserBlock: map['isUserBlock'] ?? false,
//       userId: map['userId'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'isUserBlock': isUserBlock,
//       'userId': userId,
//     };
//   }
// }
