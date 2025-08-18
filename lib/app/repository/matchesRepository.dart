import 'package:ability_amore/app/commanModels/commentModel.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
class MatchesRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<List<UserModel>> getLikedByUsers() async {
    return _fetchUsersByField('likedBy');
  } Future<List<UserModel>> getAllUsers() async {
    return _fetchUsersByField('likedBy');
  }
  Future<List<UserModel>> superLikeByUser() async {
    return _fetchUsersByField('superLikeBy');
  }
  Future<List<UserModel>> _fetchUsersByField(String field) async {
    try {
      // Get the current user ID from Firebase Auth
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No user currently logged in.');
      }
      String currentUserId = currentUser.uid;
      // Fetch the current user's document from Firestore
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUserId).get();
      if (!userDoc.exists) {
        print('User document not found.');
        return [];
      }
      List<dynamic>? userIds = userDoc.get(field) as List<dynamic>?;
      if (userIds == null || userIds.isEmpty) {
        print('No users found for field $field.');
        return [];
      }
      // Fetch user details for each user ID
      List<UserModel> users = [];
      for (String userId in userIds) {
        UserModel? user = await UserRepository().getUserById(userId);
        if (user != null) {
          users.add(user);
        }
      }
      return users;
    } catch (e) {
      print('Error fetching users by $field: $e');
      return [];
    }
  }
  Future<List<ImageCommentModel>> fetchImagesWithComments() async {
    try {
      // Get the current user's UID from FirebaseAuth (assuming you're using Firebase Auth for authentication)
      String currentUserUid = FirebaseAuth.instance.currentUser!.uid;

      // Reference to the current user's comment document
      DocumentReference userCommentDoc = _firestore.collection('comments').doc(currentUserUid);

      // Fetch the document
      DocumentSnapshot docSnapshot = await userCommentDoc.get();

      if (docSnapshot.exists) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<dynamic> images = data['images'] ?? [];

        // Convert each image entry to ImageCommentModel
        return images.map((image) => ImageCommentModel.fromMap(image as Map<String, dynamic>)).toList();
      } else {
        print("No comments found for current user $currentUserUid.");
        return []; // Return an empty list if the document does not exist
      }
    } catch (e) {
      print('Error fetching images with comments: $e');
      MySnackBar.showError(message: 'Error fetching images with comments: $e');
      return [];
    }
  }
  Future<void> updateIsSeenForImage(String imageId) async {
    try {
      // Get the current user's UID from FirebaseAuth
      String currentUserUid = FirebaseAuth.instance.currentUser!.uid;

      // Reference to the current user's comment document
      DocumentReference userCommentDoc = _firestore.collection('comments').doc(currentUserUid);

      // Fetch the document
      DocumentSnapshot docSnapshot = await userCommentDoc.get();

      if (docSnapshot.exists) {
        // Get data from the document
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<dynamic> images = data['images'] ?? [];

        bool imageFound = false;

        // Iterate over the images to find the correct image by imageId
        for (var image in images) {
          if (image['imageId'] == imageId) {
            // Set isSeen to true for this image
            image['isSeen'] = true;
            imageFound = true;
            break;
          }
        }

        if (imageFound) {
          // Update the document with the modified images list
          await userCommentDoc.update({'images': images});
          print("isSeen updated to true for image $imageId.");
        } else {
          print("Image with ID $imageId not found.");
        }
      } else {
        print("No comments found for current user $currentUserUid.");
      }
    } catch (e) {
      print('Error updating isSeen for image: $e');
      MySnackBar.showError(message: 'Error updating isSeen for image: $e');
    }
  }
  Future<void> likeUser(String likedUserId) async {
    try {
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No user currently logged in.');
      }
      String currentUserId = currentUser.uid;

      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference likedUserDoc = _firestore.collection('users').doc(likedUserId);

      DocumentSnapshot currentUserSnapshot = await currentUserDoc.get();
      DocumentSnapshot likedUserSnapshot = await likedUserDoc.get();

      if (!currentUserSnapshot.exists || !likedUserSnapshot.exists) {
        throw Exception('User document not found.');
      }

      // Extract lists to check for duplicates
      List<dynamic> currentUserMatchedList = currentUserSnapshot.get('matchedUserList') ?? [];
      List<dynamic> currentUserNewConnectionList = currentUserSnapshot.get('newConnectionList') ?? [];
      List<dynamic> likedUserMatchedList = likedUserSnapshot.get('matchedUserList') ?? [];
      List<dynamic> likedUserNewConnectionList = likedUserSnapshot.get('newConnectionList') ?? [];

      WriteBatch batch = _firestore.batch();

      // Only add likedUserId if it does not already exist in currentUser's matchedUserList and newConnectionList
      if (!currentUserMatchedList.contains(likedUserId)) {
        if (!currentUserNewConnectionList.contains(likedUserId)) {
          batch.update(currentUserDoc, {
            'newConnectionList': FieldValue.arrayUnion([likedUserId]),
          });
        }
        batch.update(currentUserDoc, {
          'matchedUserList': FieldValue.arrayUnion([likedUserId]),
        });
      }

      batch.update(currentUserDoc, {
        'likedBy': FieldValue.arrayRemove([likedUserId]),
      });

      // Only add currentUserId if it does not already exist in likedUser's matchedUserList and newConnectionList
      if (!likedUserMatchedList.contains(currentUserId)) {
        if (!likedUserNewConnectionList.contains(currentUserId)) {
          batch.update(likedUserDoc, {
            'newConnectionList': FieldValue.arrayUnion([currentUserId]),
          });
        }
        batch.update(likedUserDoc, {
          'matchedUserList': FieldValue.arrayUnion([currentUserId]),
        });
      }

      batch.update(likedUserDoc, {
        'likedUsers': FieldValue.arrayRemove([currentUserId]),
      });

      await batch.commit();

      print('It\'s a match! Both users added to each other’s matches list and removed from liked lists.');
    } catch (e) {
      print('Error liking user: $e');
    }
  }




  Future<void> superLikeUser(String superLikedUserId) async {
    try {
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No user currently logged in.');
      }
      String currentUserId = currentUser.uid;

      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference superLikedUserDoc = _firestore.collection('users').doc(superLikedUserId);

      DocumentSnapshot currentUserSnapshot = await currentUserDoc.get();
      DocumentSnapshot superLikedUserSnapshot = await superLikedUserDoc.get();

      if (!currentUserSnapshot.exists || !superLikedUserSnapshot.exists) {
        throw Exception('User document not found.');
      }

      // Extract lists to check for duplicates
      List<dynamic> currentUserMatchedList = currentUserSnapshot.get('matchedUserList') ?? [];
      List<dynamic> currentUserNewConnectionList = currentUserSnapshot.get('newConnectionList') ?? [];
      List<dynamic> superLikedUserMatchedList = superLikedUserSnapshot.get('matchedUserList') ?? [];
      List<dynamic> superLikedUserNewConnectionList = superLikedUserSnapshot.get('newConnectionList') ?? [];

      WriteBatch batch = _firestore.batch();

      // Only add superLikedUserId if it does not already exist in currentUser's matchedUserList and newConnectionList
      if (!currentUserMatchedList.contains(superLikedUserId)) {
        if (!currentUserNewConnectionList.contains(superLikedUserId)) {
          batch.update(currentUserDoc, {
            'newConnectionList': FieldValue.arrayUnion([superLikedUserId]),
          });
        }
        batch.update(currentUserDoc, {
          'matchedUserList': FieldValue.arrayUnion([superLikedUserId]),
        });
      }

      batch.update(currentUserDoc, {
        'superLikeBy': FieldValue.arrayRemove([superLikedUserId]),
      });

      // Only add currentUserId if it does not already exist in superLikedUser's matchedUserList and newConnectionList
      if (!superLikedUserMatchedList.contains(currentUserId)) {
        if (!superLikedUserNewConnectionList.contains(currentUserId)) {
          batch.update(superLikedUserDoc, {
            'newConnectionList': FieldValue.arrayUnion([currentUserId]),
          });
        }
        batch.update(superLikedUserDoc, {
          'matchedUserList': FieldValue.arrayUnion([currentUserId]),
        });
      }

      batch.update(superLikedUserDoc, {
        'superLike': FieldValue.arrayRemove([currentUserId]),
      });

      await batch.commit();
      print('It\'s a super match! Both users added to each other’s matches list and removed from super-like lists.');
    } catch (e) {
      print('Error super-liking user: $e');
    }
  }


}

