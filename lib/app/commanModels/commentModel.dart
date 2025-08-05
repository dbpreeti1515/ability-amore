import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String commenterId;
  final String commentText;
  final DateTime timestamp;

  CommentModel({
    required this.commenterId,
    required this.commentText,
    required this.timestamp,
  });

  // Factory constructor to create a CommentModel from Firestore data
  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      commenterId: map['commenterId'] ?? '',
      commentText: map['commentText'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }

  // Convert CommentModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'commenterId': commenterId,
      'commentText': commentText,
      'timestamp': timestamp,
    };
  }
}
class ImageCommentModel {
  final String imageId;
  final String imageUrl;
  final List<CommentModel> comments;
  final bool isSeen; // New field to track if the image's comments have been seen

  ImageCommentModel({
    required this.imageId,
    required this.imageUrl,
    required this.comments,
    this.isSeen = false, // Default to false if not provided
  });

  // Factory constructor to create an ImageCommentModel from Firestore data
  factory ImageCommentModel.fromMap(Map<String, dynamic> map) {
    return ImageCommentModel(
      imageId: map['imageId'] ?? '',
      imageUrl: map['imageURL'] ?? '',
      comments: (map['comments'] as List<dynamic>)
          .map((comment) => CommentModel.fromMap(comment as Map<String, dynamic>))
          .toList(),
      isSeen: map['isSeen'] ?? false, // Extracting isSeen from map, default to false
    );
  }

  // Convert ImageCommentModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'imageId': imageId,
      'imageURL': imageUrl,
      'comments': comments.map((comment) => comment.toMap()).toList(),
      'isSeen': isSeen, // Adding isSeen to the map
    };
  }
}

// class ImageCommentModel {
//   final String imageId;
//   final String imageUrl;
//   final List<CommentModel> comments;
//
//   ImageCommentModel({
//     required this.imageId,
//     required this.imageUrl,
//     required this.comments,
//   });
//
//   factory ImageCommentModel.fromMap(Map<String, dynamic> map) {
//     return ImageCommentModel(
//       imageId: map['imageId'] ?? '',
//       imageUrl: map['imageURL'] ?? '',
//       comments: (map['comments'] as List<dynamic>)
//           .map((comment) => CommentModel.fromMap(comment as Map<String, dynamic>))
//           .toList(),
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'imageId': imageId,
//       'imageURL': imageUrl,
//       'comments': comments.map((comment) => comment.toMap()).toList(),
//     };
//   }
// }
