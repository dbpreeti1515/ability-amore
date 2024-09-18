import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MatchesRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<List<UserModel>> getLikedByUsers() async {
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
}

// import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
// import 'package:ability_amore/app/repository/userRepository.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// class MatchesRepository {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   Future<List<UserModel>> getLikedByUsers() async {
//     try {
//       // Get the current user ID from Firebase Auth
//       User? currentUser = _auth.currentUser;
//       if (currentUser == null) {
//         throw Exception('No user currently logged in.');
//       }
//       String currentUserId = currentUser.uid;
//
//       // Fetch the current user's document from Firestore
//       DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUserId).get();
//
//       if (!userDoc.exists) {
//         print('User document not found.');
//         return [];
//       }
//
//       List<dynamic>? likedBy = userDoc.get('likedBy') as List<dynamic>?;
//
//       if (likedBy == null || likedBy.isEmpty) {
//         print('No users have liked the current user.');
//         return [];
//       }
//
//       // Fetch user details for each likedBy user ID
//       List<UserModel> likedByUsers = [];
//       for (String userId in likedBy) {
//         UserModel? user = await UserRepository().getUserById(userId);
//         if (user != null) {
//           likedByUsers.add(user);
//         }
//       }
//       return likedByUsers;
//     } catch (e) {
//       print('Error fetching liked by users: $e');
//       return [];
//     }
//   }
//   Future<List<UserModel>> superLikeByUser() async {
//     try {
//       // Get the current user ID from Firebase Auth
//       User? currentUser = _auth.currentUser;
//       if (currentUser == null) {
//         throw Exception('No user currently logged in.');
//       }
//       String currentUserId = currentUser.uid;
//
//       DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUserId).get();
//       if (!userDoc.exists) {
//         print('User document not found.');
//         return [];
//       }
//       List<dynamic>? likedBy = userDoc.get('superLikeBy') as List<dynamic>?;
//
//       if (likedBy == null || likedBy.isEmpty) {
//         print('No users have liked the current user.');
//         return [];
//       }
//
//       // Fetch user details for each likedBy user ID
//       List<UserModel> likedByUsers = [];
//       for (String userId in likedBy) {
//         UserModel? user = await UserRepository().getUserById(userId);
//         if (user != null) {
//           likedByUsers.add(user);
//         }
//       }
//       return likedByUsers;
//     } catch (e) {
//       print('Error fetching liked by users: $e');
//       return [];
//     }
//   }
// }

