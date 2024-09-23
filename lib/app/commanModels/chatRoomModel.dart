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

  MessageModel({
    required this.messageId,
    required this.createdAt,
    required this.message,
    required this.senderID,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      messageId: map['messageId'] ?? '',
      createdAt: map['createdAt'] ?? '',
      message: map['message'] ?? '',
      senderID: map['senderID'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'messageId': messageId,
      'createdAt': createdAt,
      'message': message,
      'senderID': senderID,
    };
  }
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
