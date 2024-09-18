import 'package:ability_amore/app/modules/signUpScreen/model/matchPreferencesModel.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../commanModels/commentModel.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Function to fetch user data by userId and map it to UserModel
  Future<UserModel?> getUserById(String userId) async {
    try {
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(userId).get();

      if (userDoc.exists) {
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        return UserModel.fromMap(userData);  // Convert Firestore document to UserModel
      } else {
        MySnackBar.showError(message: 'User not found');
        return null;
      }
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to this data.');
      } else if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User data not found.');
      } else {
        MySnackBar.showError(message: 'An error occurred while fetching user data: ${e.message}');
      }
      return null;
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e');
      return null;
    }
  }

  // Function to save or update user data
  Future<void> saveUser(UserModel userModel, String userId) async {
    try {
      await _firestore.collection('users').doc(userId).set(userModel.toMap());
      MySnackBar.showSuccess(message: 'User data saved successfully');
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to save this data.');
      } else if (e.code == 'resource-exhausted') {
        MySnackBar.showError(message: 'Quota exceeded. Try again later.');
      } else {
        MySnackBar.showError(message: 'Error saving user data: ${e.message}');
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e');
    }
  }

  // Function to update specific user fields
  Future<void> updateUser(String userId, Map<String, dynamic> updatedData) async {
    try {
      await _firestore.collection('users').doc(userId).update(updatedData);
      MySnackBar.showSuccess(message: 'User data updated successfully');
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User not found.');
      } else if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You cannot update this data.');
      } else {
        MySnackBar.showError(message: 'Error updating user data: ${e.message}');
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e');
    }
  }

  // Function to delete user data
  Future<void> deleteUser(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).delete();
      MySnackBar.showSuccess(message: 'User data deleted successfully');
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User not found. Cannot delete.');
      } else if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. Cannot delete this data.');
      } else {
        MySnackBar.showError(message: 'Error deleting user data: ${e.message}');
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e');
    }
  }
  // New function to fetch all users and store them in a list
  Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
    List<UserModel> userList = [];
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
     var u =  FirebaseAuthService().getCurrentUser();
      print('Current user ID: $currentUserId');

      if (currentUserId == null) {
        MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
        return userList;
      }
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('profileComplete', isEqualTo: true) // Only query completed profiles
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
        print(userData['uid']);
        print('Document ID: ${doc.id}');
        print('-----------------------------------------');
        if (doc.id != currentUserId) { // Filter out current user manually
          userList.add(UserModel.fromMap(userData));
        }
      }

      return userList;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to fetch users.');
      } else {
        MySnackBar.showError(message: 'Error fetching users: ${e.message}');
      }
      return userList; // Return an empty list in case of error
    } catch (e) {
      MySnackBar.showError(message: 'Unexpected error: $e');
      return userList; // Return an empty list in case of error
    }
  }

  Future<void> addCommentToImage({
    required String targetUserId, // The ID of the user whose post/image you're commenting on
    required String imageId,
    required String imageUrl,
    required String comment,
  }) async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
        return;
      }
      DocumentReference userCommentDoc = _firestore.collection('comments').doc(targetUserId);
      var serverTimestamp = await _firestore.collection('serverTime').add({ 'timestamp': FieldValue.serverTimestamp() });
      var serverTimestampValue = (await serverTimestamp.get()).data()?['timestamp'];
      CommentModel newComment = CommentModel(
        commenterId: currentUserId,
        commentText: comment,
        timestamp: (serverTimestampValue as Timestamp).toDate(),
      );
      DocumentSnapshot docSnapshot = await userCommentDoc.get();
      if (docSnapshot.exists) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<dynamic> images = data['images'] ?? [];
        bool imageFound = false;
        for (var image in images) {
          if (image['imageId'] == imageId) {
            (image['comments'] as List<dynamic>).add(newComment.toMap());
            imageFound = true;
            break;
          }
        }
        if (!imageFound) {
          images.add(ImageCommentModel(
            imageId: imageId,
            imageUrl: imageUrl,
            comments: [newComment],
          ).toMap());
        }
        await userCommentDoc.update({'images': images});
      } else {
        await userCommentDoc.set({
          'images': [
            ImageCommentModel(
              imageId: imageId,
              imageUrl: imageUrl,
              comments: [newComment],
            ).toMap()
          ]
        });
      }
      MySnackBar.showSuccess(message: 'Comment added successfully.');
    } catch (e) {
      print('Error adding comment: $e');
      MySnackBar.showError(message: 'Error adding comment: $e');
    }
  }

  Future<List<CommentModel>> fetchCommentsForImage({
    required String targetUserId, // The ID of the user whose image you want to fetch comments for
    required String imageId,
  }) async {
    try {
      // Reference to the target user's comment document
      DocumentReference userCommentDoc = _firestore.collection('comments').doc(targetUserId);

      // Fetch the document
      DocumentSnapshot docSnapshot = await userCommentDoc.get();

      if (docSnapshot.exists) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<dynamic> images = data['images'] ?? [];

        // Find the image by imageId
        for (var image in images) {
          if (image['imageId'] == imageId) {
            List<dynamic> comments = image['comments'] ?? [];

            // Convert the comments to a list of CommentModel
            return comments.map((comment) => CommentModel.fromMap(comment as Map<String, dynamic>)).toList();
          }
        }
        return []; // Return an empty list if the imageId was not found
      } else {
        print("No comments found for user $targetUserId.");
        return []; // Return an empty list if the document does not exist
      }
    } catch (e) {
      print('Error fetching comments: $e');
      MySnackBar.showError(message: 'Error fetching comments: $e');
      return [];
    }
  }

  // Future<void> addCommentToImage({
  //   required String targetUserId, // The ID of the user whose post/image you're commenting on
  //   required String imageId,
  //   required String imageUrl,
  //   required String comment,
  // }) async {
  //   try {
  //     String? currentUserId = _auth.currentUser?.uid;
  //
  //     if (currentUserId == null) {
  //       MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
  //       return;
  //     }
  //     DocumentReference userCommentDoc = _firestore.collection('comments').doc(targetUserId);
  //     var serverTimestamp = await _firestore.collection('serverTime').add({ 'timestamp': FieldValue.serverTimestamp() });
  //     var serverTimestampValue = (await serverTimestamp.get()).data()?['timestamp'];
  //     Map<String, dynamic> newComment = {
  //       'commentText': comment,
  //       'commenterId': currentUserId,
  //       'timestamp': serverTimestampValue,
  //     };
  //     DocumentSnapshot docSnapshot = await userCommentDoc.get();
  //     if (docSnapshot.exists) {
  //       Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
  //       List<dynamic> images = data['images'] ?? [];
  //       bool imageFound = false;
  //       for (var image in images) {
  //         if (image['imageId'] == imageId) {
  //           (image['comments'] as List<dynamic>).add(newComment);
  //           imageFound = true;
  //           break;
  //         }
  //       }
  //       if (!imageFound) {
  //         images.add({
  //           'imageId': imageId,
  //           'imageURL': imageUrl,
  //           'comments': [newComment],
  //         });
  //       }
  //       await userCommentDoc.update({'images': images});
  //     } else {
  //       await userCommentDoc.set({
  //         'images': [
  //           {
  //             'imageId': imageId,
  //             'imageURL': imageUrl,
  //             'comments': [newComment]
  //           }
  //         ]
  //       });
  //     }
  //
  //     MySnackBar.showSuccess(message: 'Comment added successfully.');
  //   } catch (e) {
  //     print('Error adding comment: $e');
  //     MySnackBar.showError(message: 'Error adding comment: $e');
  //   }
  // }






  Future<void> likeUser(String likedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference likedUserDoc = _firestore.collection('users').doc(likedUserId);

      // Perform both updates in a batch to ensure atomicity
      WriteBatch batch = _firestore.batch();

      // Update the current user's likedUsers list
      batch.update(currentUserDoc, {
        'likedUsers': FieldValue.arrayUnion([likedUserId]),
      });

      // Update the liked user's likedBy list
      batch.update(likedUserDoc, {
        'likedBy': FieldValue.arrayUnion([currentUserId]),
      });

      // Commit the batch
      await batch.commit();

      print("User liked successfully.");
    } catch (e) {
      print("Error liking user: $e");
    }
  }
  // Method to superlike a user
  Future<void> superLikeUser(String superLikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user and superliked user documents
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference superLikedUserDoc = _firestore.collection('users').doc(superLikedUserId);

      // Perform both updates in a batch to ensure atomicity
      WriteBatch batch = _firestore.batch();

      // Update the current user's superLike list
      batch.update(currentUserDoc, {
        'superLike': FieldValue.arrayUnion([superLikedUserId]),
      });

      // Update the superliked user's superLikeBy list
      batch.update(superLikedUserDoc, {
        'superLikeBy': FieldValue.arrayUnion([currentUserId]),
      });

      // Commit the batch
      await batch.commit();

      print("User superliked successfully.");
    } catch (e) {
      print("Error superliking user: $e");
    }
  }

  // Method to dislike a user

  Future<void> dislikeUser(String dislikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user document
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);

      // Fetch current user data
      DocumentSnapshot currentUserSnapshot = await currentUserDoc.get();
      Map<String, dynamic> currentUserData = currentUserSnapshot.data() as Map<String, dynamic>;

      // Check if dislikedUserId exists in likedBy or superLikeBy
      List<String> likedBy = List<String>.from(currentUserData['likedBy'] ?? []);
      List<String> superLikeBy = List<String>.from(currentUserData['superLikeBy'] ?? []);

      // Prepare updates for Firestore
      Map<String, dynamic> updates = {};

      if (likedBy.contains(dislikedUserId)) {
        updates['likedBy'] = FieldValue.arrayRemove([dislikedUserId]);
      }

      if (superLikeBy.contains(dislikedUserId)) {
        updates['superLikeBy'] = FieldValue.arrayRemove([dislikedUserId]);
      }

      // Add to disLikedUsers list
      updates['disLikedUsers'] = FieldValue.arrayUnion([dislikedUserId]);

      // Apply the updates to the current user document
      await currentUserDoc.update(updates);

      print("User disliked successfully and removed from likedBy/superLikeBy if they existed.");
    } catch (e) {
      print("Error disliking user: $e");
    }
  }



  // Future<void> dislikeUser(String dislikedUserId) async {
  //   try {
  //     // Get the current user's ID
  //     String? currentUserId = _auth.currentUser?.uid;
  //     if (currentUserId == null) {
  //       throw Exception("Current user not logged in.");
  //     }
  //     // Get the current user document
  //     DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
  //     // Update the current user's disLikedUsers list
  //     await currentUserDoc.update({
  //       'disLikedUsers': FieldValue.arrayUnion([dislikedUserId]),
  //     });
  //
  //     print("User disliked successfully.");
  //   } catch (e) {
  //     print("Error disliking user: $e");
  //   }
  // }




  Future<void> undoActionWithoutTracking(String targetUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user document
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      // Get the target user document
      DocumentReference targetUserDoc = _firestore.collection('users').doc(targetUserId);

      // Perform updates in a batch to ensure atomicity
      WriteBatch batch = _firestore.batch();

      // Attempt to remove the target user from the current user's likedUsers, superLike, and disLikedUsers lists
      batch.update(currentUserDoc, {
        'likedUsers': FieldValue.arrayRemove([targetUserId]),
        'superLike': FieldValue.arrayRemove([targetUserId]),
        'disLikedUsers': FieldValue.arrayRemove([targetUserId]),
      });

      // Attempt to remove the current user from the target user's likedBy and superLikeBy lists
      batch.update(targetUserDoc, {
        'likedBy': FieldValue.arrayRemove([currentUserId]),
        'superLikeBy': FieldValue.arrayRemove([currentUserId]),
      });

      // Commit the batch
      await batch.commit();

      print("Undo action completed successfully.");
    } catch (e) {
      print("Error undoing action: $e");
    }
  }

  Future<MatchPreferenceModel?> fetchMatchPreferences() async {
    try {
      // Get the current user ID
      String userId = _auth.currentUser!.uid;

      // Fetch the document from the match_preferences collection
      DocumentSnapshot doc = await _firestore
          .collection('match_preferences')
          .doc(userId)
          .get();

      // Check if the document exists
      if (doc.exists) {
        // Convert the document data to MatchPreferenceModel
        return MatchPreferenceModel.fromMap(doc.data() as Map<String, dynamic>);
      } else {
        // If the document does not exist, return null or handle accordingly
        MySnackBar.showError(message: 'Match preferences not found');
        return null;
      }
    } catch (e) {
      print('Error fetching match preferences: $e');
      MySnackBar.showError(message: 'Error fetching match preferences: $e');
      return null;
    }
  }

  Future<void> updateMatchPreferences(MatchPreferenceModel preferences) async {
    try {
      // Get the current user ID
      String userId = _auth.currentUser!.uid;

      // Convert MatchPreferenceModel to a map for Firestore
      Map<String, dynamic> preferencesMap = preferences.toMap();

      // Update the Firestore document in the match_preferences collection
      await _firestore.collection('match_preferences').doc(userId).update(preferencesMap);

      MySnackBar.showSuccess(message: 'Match preferences updated successfully');
    } catch (e) {
      print('Error updating match preferences: $e');
      MySnackBar.showError(message: 'Error updating match preferences: $e');
    }
  }

}
