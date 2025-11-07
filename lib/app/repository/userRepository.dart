import 'dart:convert';
import 'dart:math';

import 'package:ability_amore/app/commanModels/gift_model.dart';
import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../commanModels/commentModel.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> updateIsOnCall(String userId, bool isOnCall) async {
    try {
      // Reference to the user document in Firestore
      DocumentReference userRef = _firestore.collection('users').doc(userId);

      // Update the 'isOnCall' field
      await userRef.update({
        'isOnCall': isOnCall,
      });

      print("User's isOnCall status updated to: $isOnCall");
    } catch (e) {
      print("Failed to update isOnCall: $e");
    }
  }

  Future<bool> getIsOnCallStatusForCurrentUser() async {
    try {
      // Get the current user from FirebaseAuth
      User? currentUser = _auth.currentUser;

      // Check if the user is logged in
      if (currentUser != null) {
        // Fetch the user's document from Firestore
        DocumentSnapshot userDoc =
            await _firestore.collection('users').doc(currentUser.uid).get();

        // Check if the document exists
        if (userDoc.exists) {
          // Get the 'isOnCall' field value
          bool isOnCall = userDoc.get('isOnCall') ??
              false; // Default to false if the field is null
          return isOnCall;
        } else {
          print('User not found');
          return false;
        }
      } else {
        print('No current user logged in');
        return false;
      }
    } catch (e) {
      print('Failed to get isOnCall status: $e');
      return false;
    }
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(message: 'No user is currently logged in.');
        return null;
      }
      // Fetch the user data by userId using the existing getUserById function
      return await getUserById(currentUserId);
    } catch (e) {
      MySnackBar.showError(message: 'Error fetching current user: $e');
      return null;
    }
  }

  Future<List<Hobby>> fetchHobbiesFromFirestore() async {
    List<Hobby> hobbiesList = [];
    try {
      // Fetching hobbies from the "hobbies" collection and "user_hobbies" document
      DocumentSnapshot hobbiesDocument = await FirebaseFirestore.instance
          .collection('hobbies')
          .doc('user_hobbies')
          .get();
      if (hobbiesDocument.exists) {
        print("______________________***********///////");
        Map<String, dynamic> data =
            hobbiesDocument.data() as Map<String, dynamic>;
        if (data.containsKey('Hobbies')) {
          List<dynamic> hobbiesArray = data['Hobbies'];
          for (var hobbyMap in hobbiesArray) {
            hobbiesList.add(Hobby.fromFirestore(hobbyMap));
          }
        }
      }
    } catch (e) {
      print("Error fetching hobbies: $e");
    }
    print(hobbiesList);
    return hobbiesList;
  }
  Future<List<GiftModel>> fetchGiftsFromFirestore() async {
    List<GiftModel> giftsList = [];
    try {
      // Fetching gifts from the "giftCollection" collection and "gift_collection" document
      DocumentSnapshot giftsDocument = await FirebaseFirestore.instance
          .collection('giftCollection')
          .doc('gift_collection')
          .get();

      if (giftsDocument.exists) {
        print("______________________***********///////");
        Map<String, dynamic> data = giftsDocument.data() as Map<String, dynamic>;

        if (data.containsKey('Gifts')) {
          List<dynamic> giftsArray = data['Gifts'];

          for (var giftMap in giftsArray) {
            giftsList.add(GiftModel.fromFirestore(giftMap));
          }
        }
      }
    } catch (e) {
      print("Error fetching gifts: $e");
    }

    print(giftsList);
    return giftsList;
  }

  // Function to fetch user data by userId and map it to UserModel
  Future<UserModel?> getUserById(String userId) async {
    try {
      DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(userId).get();
      if (userDoc.exists) {
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        return UserModel.fromMap(
            userData); // Convert Firestore document to UserModel
      } else {
        MySnackBar.showError(message: 'User not found');
        return null;
      }
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'permission-denied') {
        MySnackBar.showError(
            message: 'Permission denied. You do not have access to this data.');
      } else if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User data not found.');
      } else {
        MySnackBar.showError(
            message:
                'An error occurred while fetching user data: ${e.message}');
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
        MySnackBar.showError(
            message:
                'Permission denied. You do not have access to save this data.');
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
  Future<void> updateUser(
      String userId, Map<String, dynamic> updatedData) async {
    try {
      await _firestore.collection('users').doc(userId).update(updatedData);
      MySnackBar.showSuccess(message: 'User data updated successfully');
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User not found.');
      } else if (e.code == 'permission-denied') {
        MySnackBar.showError(
            message: 'Permission denied. You cannot update this data.');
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
        MySnackBar.showError(
            message: 'Permission denied. Cannot delete this data.');
      } else {
        MySnackBar.showError(message: 'Error deleting user data: ${e.message}');
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e');
    }
  }

  // Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
  //   List<UserModel> userList = [];
  //   try {
  //     final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  //
  //     if (currentUserId == null) {
  //       MySnackBar.showError(
  //           message: 'Error: Unable to retrieve current user.');
  //       return userList;
  //     }
  //
  //     // Fetch match preferences for the current user
  //     MatchPreferenceModel? userPreferences =
  //     await _fetchUserPreferences(currentUserId);
  //     if (userPreferences == null) {
  //       MySnackBar.showError(
  //           message: 'Error: Unable to retrieve user preferences.');
  //       return userList;
  //     }
  //     QuerySnapshot boostedSnapshot = await _firestore
  //         .collection('boosted_profiles')
  //         .get();
  //     // Convert boosted profiles to UserModel
  //     for (var doc in boostedSnapshot.docs) {
  //       String boostedUserId = doc['userId'];
  //       if (boostedUserId != currentUserId) {
  //         DocumentSnapshot userDoc = await _firestore
  //             .collection('users')
  //             .doc(boostedUserId)
  //             .get();
  //         if (userDoc.exists) {
  //           Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
  //           UserModel user = UserModel.fromMap(userData);
  //           UserModel? currentUser = await getCurrentUser();
  //           Position? currentUserPosition = await getCurrentUserLocation();
  //           Map<String, double>? userCoordinates =
  //           await getCoordinatesFromAddress(user.location);
  //           if (_matchesUserPreferences(user, userPreferences, currentUser!,
  //               currentUserPosition, userCoordinates)) {
  //             userList.add(user);
  //           }
  //         }
  //       }
  //     }
  //
  //     // Fetch regular profiles excluding boosted users
  //     List<String> boostedUserIds = boostedSnapshot.docs.map((doc) => doc['userId'] as String).toList();
  //
  //
  //     QuerySnapshot regularSnapshot = await _firestore
  //         .collection('users')
  //         .where('profileComplete', isEqualTo: true)
  //         .get();
  //
  //     for (var doc in regularSnapshot.docs) {
  //       if (!boostedUserIds.contains(doc.id) && doc.id != currentUserId) {
  //         Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
  //         UserModel user = UserModel.fromMap(userData);
  //         UserModel? currentUser = await getCurrentUser();
  //         Position? currentUserPosition = await getCurrentUserLocation();
  //         Map<String, double>? userCoordinates =
  //         await getCoordinatesFromAddress(user.location);
  //
  //         if (_matchesUserPreferences(user, userPreferences, currentUser!,
  //             currentUserPosition, userCoordinates)) {
  //           userList.add(user);
  //         }
  //       }
  //     }
  //
  //     return userList;
  //   } on FirebaseException catch (e) {
  //     if (e.code == 'permission-denied') {
  //       MySnackBar.showError(
  //           message:
  //           'Permission denied. You do not have access to fetch users.');
  //     } else {
  //       MySnackBar.showError(message: 'Error fetching users: ${e.message}');
  //     }
  //     return userList; // Return an empty list in case of error
  //   } catch (e) {
  //     MySnackBar.showError(message: 'Unexpected error: $e');
  //     return userList; // Return an empty list in case of error
  //   }
  // }

  Future<void> updateGlobalSearch() async {
    try {
      String? userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId != null) {
        // Reference to the document in the `match_preferences` collection
        DocumentReference userPreferencesRef = FirebaseFirestore.instance
            .collection('match_preferences')
            .doc(userId);

        // Update the `isGlobalSearch` field to `true`
        await userPreferencesRef.update({'isGlobalSearch': true});

        print("Global search enabled successfully.");
      } else {
        print("Error: User is not logged in.");
      }
    } catch (e) {
      print("Error updating global search: $e");
    }
  }

  Future<MatchPreferenceModel?> _fetchUserPreferences(String userId) async {
    try {
      DocumentSnapshot snapshot =
          await _firestore.collection('match_preferences').doc(userId).get();

      if (snapshot.exists) {
        return MatchPreferenceModel.fromMap(
            snapshot.data() as Map<String, dynamic>);
      }
    } catch (e) {
      MySnackBar.showError(message: 'Error fetching preferences: $e');
    }
    return null; // Return null if preferences are not found or an error occurs
  }

  bool isPermissionGranted = false;

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    isPermissionGranted = false;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings(); // Open location settings
      return false;
    }

    // Check location permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // isGlobalSearchEnabled = true;
      await updateGlobalSearch();
      _fetchUserPreferences(_auth.currentUser!.uid);
      return false;
    }

    // isGlobalSearchEnabled = false;
    isPermissionGranted = true;
    return true;
  }

//   Future<bool> _handleLocationPermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;
// print("________*******%%%%%%55555555555555");
//     // Check if location services are enabled
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // Location services are not enabled, prompt the user to enable it in settings
//       print("PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP");
//       await Geolocator.openLocationSettings(); // Open location settings
//       return false;
//     }
//
//     // Check if app has location permissions
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       // Request location permission
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return false;
//       }
//     }
//
//
//     if (permission == LocationPermission.deniedForever) {
//       // Permissions are denied forever, open app settings
//       // await Geolocator.openAppSettings(); // Navigate to app settings
//       showAlertBox();
//       print("&&&&&&&7777777");
//       return false;
//     }
//
//     return true;
//   }

  // Function to get current location and convert it to an address
  Future<Position?> getCurrentUserLocation() async {
    // final hasPermission = await _handleLocationPermission();
    LocationPermission   permission = await Geolocator.checkPermission();

    if (permission ==  LocationPermission.denied) {
      // Handle the case where location permissions are not granted
      print("Location permissions are not granted");
      return null;
    }
    try {
      // Get the current location
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      print(
          "Current Location: Latitude: ${position.latitude}, Longitude: ${position.longitude}");
      return position;
    } catch (e) {
      print("Error getting current location or address: $e");
      return null;
    }
  }

  Future<Map<String, double>?> getCoordinatesFromAddress(String address) async {
    print(address);
    print("####################################################");
    final response = await http.get(Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?key=AIzaSyCx-cGRGxdiU0cYI0q5TdWvATXEsIXUYFY&address=$address'));
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      if (json['status'] == 'OK' && json['results'].isNotEmpty) {
        final lat = json['results'][0]['geometry']['location']['lat'];
        final lng = json['results'][0]['geometry']['location']['lng'];
        return {'latitude': lat, 'longitude': lng};
      } else {
        print('No results found for the address: $address');
      }
    } else {
      print('Failed to fetch coordinates: ${response.statusCode}');
    }

    return null;
  }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371; // Radius of Earth in kilometers
    double dLat = _degreesToRadians(lat2 - lat1);
    double dLon = _degreesToRadians(lon2 - lon1);

    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c; // Distance in kilometers
  }

  double _degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }



  // Future<List<UserModel>> getAllUsersWithCompletedProfiles({String? lastUserId}) async {
  //   List<UserModel> userList = [];
  //   try {
  //     final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  //     if (currentUserId == null) {
  //       MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
  //       return userList;
  //     }
  //
  //     // Fetch match preferences for the current user
  //     MatchPreferenceModel? userPreferences = await _fetchUserPreferences(currentUserId);
  //     if (userPreferences == null) {
  //       MySnackBar.showError(message: 'Error: Unable to retrieve user preferences.');
  //       return userList;
  //     }
  //
  //     // Initial query to get users with completed profiles
  //     Query query = _firestore.collection('users')
  //         .where('profileComplete', isEqualTo: true)
  //         .orderBy('uid') // Ensure the results are ordered by userId (or any other unique field)
  //         .limit(5); // Fetch 5 users at a time
  //
  //     // Apply pagination if lastUserId exists
  //     if (lastUserId != null) {
  //       query = query.startAfter([lastUserId]); // Continue after the last user fetched in the previous batch
  //     }
  //
  //     // Fetch boosted users first
  //     QuerySnapshot boostedUsersSnapshot = await query
  //         .where('isProfileBoosted', isEqualTo: true)
  //         .get();
  //     print("Boosted Users Fetched: ${boostedUsersSnapshot.docs.length}");
  //
  //     // Fetch non-boosted users (if any remaining)
  //     QuerySnapshot nonBoostedUsersSnapshot = await query
  //         .where('isProfileBoosted', isEqualTo: false)
  //         .get();
  //     print("Non-Boosted Users Fetched: ${nonBoostedUsersSnapshot.docs.length}");
  //
  //     // Add boosted users to the list first
  //     for (var doc in boostedUsersSnapshot.docs) {
  //       Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
  //       if (doc.id != currentUserId) { // Exclude the current user
  //         UserModel user = UserModel.fromMap(userData);
  //         UserModel? currentUser = await getCurrentUser();
  //         Position? currentUserPosition = await getCurrentUserLocation();
  //         Map<String, double>? userCoordinates = await getCoordinatesFromAddress(user.location);
  //
  //         // Apply additional filtering based on preferences
  //         if (_matchesUserPreferences(user, userPreferences, currentUser!, currentUserPosition, userCoordinates)) {
  //           print("Adding boosted user: ${user.uid}");
  //           userList.add(user);
  //         }
  //       }
  //     }
  //
  //     // Add non-boosted users to the list
  //     for (var doc in nonBoostedUsersSnapshot.docs) {
  //       Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
  //       if (doc.id != currentUserId) { // Exclude the current user
  //         UserModel user = UserModel.fromMap(userData);
  //         UserModel? currentUser = await getCurrentUser();
  //         Position? currentUserPosition = await getCurrentUserLocation();
  //         Map<String, double>? userCoordinates = await getCoordinatesFromAddress(user.location);
  //
  //         // Apply additional filtering based on preferences
  //         if (_matchesUserPreferences(user, userPreferences, currentUser!, currentUserPosition, userCoordinates)) {
  //           print("Adding non-boosted user: ${user.uid}");
  //           userList.add(user);
  //         }
  //       }
  //     }
  //
  //     // Log the total number of users added after filtering
  //     print("Total users added after filtering: ${userList.length}");
  //
  //     // If there are still fewer than 5 users, try to fetch more
  //     if (userList.length < 5) {
  //       print("Not enough users, fetching more...");
  //       String? lastFetchedUserId = boostedUsersSnapshot.docs.isNotEmpty
  //           ? boostedUsersSnapshot.docs.last.id
  //           : nonBoostedUsersSnapshot.docs.isNotEmpty
  //           ? nonBoostedUsersSnapshot.docs.last.id
  //           : null;
  //
  //       // Stop recursion if no more users are available
  //       if (lastFetchedUserId == null || (boostedUsersSnapshot.docs.isEmpty && nonBoostedUsersSnapshot.docs.isEmpty)) {
  //         print("No more users to fetch.");
  //         return userList; // Stop recursion if no more users are found
  //       }
  //
  //       print("Fetching more users...");
  //       return getAllUsersWithCompletedProfiles(lastUserId: lastFetchedUserId); // Continue fetching
  //     }
  //
  //     print("Final users added: ${userList.length}");
  //     return userList;
  //
  //   } on FirebaseException catch (e, s) {
  //     print(s);
  //     print(e);
  //     if (e.code == 'permission-denied') {
  //       MySnackBar.showError(message: 'Permission denied. You do not have access to fetch users.');
  //     } else {
  //       MySnackBar.showError(message: 'Error fetching users: ${e.message}');
  //     }
  //   } catch (e, s) {
  //     print(s);
  //     print(e);
  //     MySnackBar.showError(message: 'Unexpected error: $e');
  //   }
  //
  //   return userList; // Return the list even if no users found
  // }

  // Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
  //   List<UserModel> userList = [];
  //   try {
  //     final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  //
  //     if (currentUserId == null) {
  //       MySnackBar.showError(
  //           message: 'Error: Unable to retrieve current user.');
  //       return userList;
  //     }
  //
  //     // Fetch match preferences for the current user
  //     MatchPreferenceModel? userPreferences =
  //         await _fetchUserPreferences(currentUserId);
  //     if (userPreferences == null) {
  //       MySnackBar.showError(
  //           message: 'Error: Unable to retrieve user preferences.');
  //       return userList;
  //     }
  //
  //     // Query users based on profile completeness
  //     QuerySnapshot querySnapshot = await _firestore
  //         .collection('users')
  //         .where('profileComplete', isEqualTo: true)
  //         .get();
  //
  //     // Filter results based on user preferences
  //     for (var doc in querySnapshot.docs) {
  //       Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
  //       if (doc.id != currentUserId) {
  //         // Exclude the current user
  //         UserModel user = UserModel.fromMap(userData);
  //         UserModel? currentUser = await getCurrentUser();
  //         Position? currentUserPosition = await getCurrentUserLocation();
  //         Map<String, double>? userCoordinates =
  //             await getCoordinatesFromAddress(user.location);
  //
  //         // Apply additional filtering based on preferences
  //         if (_matchesUserPreferences(user, userPreferences, currentUser!,
  //             currentUserPosition, userCoordinates)) {
  //           userList.add(user);
  //         }
  //       }
  //     }
  //
  //     return userList;
  //   } on FirebaseException catch (e) {
  //     if (e.code == 'permission-denied') {
  //       MySnackBar.showError(
  //           message:
  //               'Permission denied. You do not have access to fetch users.');
  //     } else {
  //       MySnackBar.showError(message: 'Error fetching users: ${e.message}');
  //     }
  //     return userList; // Return an empty list in case of error
  //   } catch (e) {
  //     MySnackBar.showError(message: 'Unexpected error: $e');
  //     return userList; // Return an empty list in case of error
  //   }
  // }

// Helper function to filter users based on match preferences





/// this is thee original code
  Future<List<UserModel>> getAllUsersWithoutMatch() async {
    List<UserModel> userListAll = [];
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;

      if (currentUserId == null) {
        MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
        return userListAll;
      }

      print("Fetching all users...");

      // Fetch all users from the 'users' collection without filtering
      QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('users').get();

      // Check if any documents exist in the collection
      if (snapshot.docs.isEmpty) {
        print("No users found in Firestore.");
        MySnackBar.showError(message: 'No users found.');
        return userListAll;
      }

      print("FetchedHomeTAp ${snapshot.docs.length} users from Firestore.");

      // Map Firestore data to UserModel
      userListAll = snapshot.docs.map((doc) {
        print("User data: ${doc.data()}"); // Debug print statement
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();

      print("Successfully fetched ${userListAll.length} users.");
      return userListAll;
    } catch (e) {
      print("Error fetching users: ${e.toString()}");
      MySnackBar.showError(message: 'Error fetching users: $e');
      return userListAll;
    }
  }
  Map<String, dynamic> convertToMapOfStringDynamic(dynamic input) {
    if (input is Map) {
      return input.map((key, value) => MapEntry(
          key.toString(),
          value is Map || value is List ? convertToMapOfStringDynamic(value) : value
      ));
    } else if (input is List) {
      return {
        'list': input.map((e) => e is Map || e is List ? convertToMapOfStringDynamic(e) : e).toList()
      };
    } else {
      throw Exception("Expected Map or List, got ${input.runtimeType}");
    }
  }


  //*********
  // Future<List<UserModel>> getAllUsersWithCompletedProfiles({bool debug = true}) async {
  //   try {
  //     if (debug) print("STEP 1 → ENTER getAllUsersWithCompletedProfiles");
  //
  //     final callable = FirebaseFunctions.instanceFor(region: 'us-central1')
  //         .httpsCallable(
  //       'fetchFilteredMatches',
  //       options:  HttpsCallableOptions(timeout: Duration(seconds: 30)),
  //     );
  //
  //     if (debug) print("STEP 2 → calling Cloud Function fetchFilteredMatches");
  //
  //     final result = await callable.call({
  //       "preferences": {},
  //       "latitude": 0,
  //       "longitude": 0,
  //       "debug": debug,
  //     });
  //
  //     if (debug) print("STEP 3 → function raw response: ${result.data}");
  //
  //     if (result.data == null) {
  //       if (debug) print("ERROR → result.data is null");
  //       return [];
  //     }
  //
  //     if (result.data is! List) {
  //       if (debug) print("ERROR → result.data is not list → ${result.data.runtimeType}");
  //       return [];
  //     }
  //
  //
  //     final List<dynamic> rawUsers = result.data;
  //
  //     final List<UserModel> users = rawUsers.map((u) {
  //       // Ensure 'u' is treated as a generic Map first
  //       final rawMap = u as Map;
  //
  //       // 1. Create a new, empty Map<String, dynamic>
  //       final Map<String, dynamic> map = {};
  //
  //       // 2. Iterate over the raw map's entries (which are Object?/Object?)
  //       // 3. For each entry, explicitly assign the key/value to the new map.
  //       //    This forces the structure to conform to Map<String, dynamic>.
  //       rawMap.forEach((key, value) {
  //         if (key is String) {
  //           map[key] = value;
  //         } else {
  //           // Handle cases where a key might unexpectedly NOT be a String
  //           // Though highly unlikely for Cloud Function response, it's safer.
  //           print('Warning: Skipping map entry with non-string key: $key');
  //         }
  //       });
  //
  //       return UserModel.fromMap(map);
  //     }).toList();
  //
  //     if (debug) print("STEP 5 → parsed user count: ${users.length}");
  //
  //     return users;
  //   } catch (e, st) {
  //     print("🔥 FUNCTION ERROR => $e");
  //     print("STACK TRACE => $st");
  //     return [];
  //   }
  // }

  //+++++++++++++++++++++++++
  // Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
  //   print("STEP 1: ENTER getAllUsersWithCompletedProfiles");
  //
  //   try {
  //     final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  //     print("STEP 2: currentUserId = $currentUserId");
  //     if (currentUserId == null) {
  //       print("ERROR: User Not Authenticated");
  //       MySnackBar.showError(message: 'Error: User not authenticated.');
  //       return [];
  //     }
  //
  //     // 1. Fetch user preferences
  //     print("STEP 3: Fetching user preferences...");
  //     MatchPreferenceModel? userPreferences = await _fetchUserPreferences(currentUserId);
  //     print("STEP 4: userPreferences = ${userPreferences?.toMap()}");
  //     if (userPreferences == null) {
  //       print("ERROR: userPreferences null");
  //       return [];
  //     }
  //
  //     // 2. Location
  //     print("STEP 5: Getting User Location...");
  //     Position? currentUserPosition = await getCurrentUserLocation();
  //     print("STEP 6: currentUserPosition = ${currentUserPosition?.latitude} , ${currentUserPosition?.longitude}");
  //
  //     final dataToSend = {
  //       'preferences': userPreferences.toMap(),
  //       'latitude': currentUserPosition?.latitude ?? 28.6139,
  //       'longitude': currentUserPosition?.longitude ?? 77.2090,
  //     };
  //
  //     print("STEP 7: Data Sending to Cloud Function => $dataToSend");
  //
  //     // 3. Call Cloud Function
  //     print("STEP 8: Calling Cloud Function...");
  //     final HttpsCallable callable = FirebaseFunctions.instanceFor(region: 'us-central1')
  //         .httpsCallable(
  //       'fetchFilteredMatches',
  //       options: HttpsCallableOptions(timeout: Duration(seconds: 30)),
  //     );
  //
  //     final HttpsCallableResult result = await callable.call(dataToSend);
  //     print("STEP 9: Cloud Function Response Raw => ${result.data}");
  //
  //     // 4. Process result
  //     final List<dynamic> rawUserList = result.data as List<dynamic>;
  //     print("STEP 10: rawUserList length => ${rawUserList.length}");
  //
  //     List<UserModel> userList = rawUserList
  //         .map((userData) => UserModel.fromMap(userData as Map<String, dynamic>))
  //         .toList();
  //
  //     print("STEP 11: FINAL USER LIST => $userList");
  //
  //     return userList;
  //
  //   } on FirebaseFunctionsException catch (e) {
  //     print("STEP ERROR FirebaseFunctionsException => code: ${e.code} , message: ${e.message} , details: ${e.details}");
  //     MySnackBar.showError(message: 'Function Error: ${e.code} - ${e.message}');
  //     return [];
  //   } catch (e) {
  //     print("STEP ERROR Unexpected => $e");
  //     MySnackBar.showError(message: 'Unexpected error: $e');
  //     return [];
  //   }
  // }

  Future<List<UserModel>> getAllUsersWithCompletedProfiles( ) async {
    List<UserModel> userList = [];
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(
            message: 'Error: Unable to retrieve current user.');
        return userList;
      }
      // Fetch match preferences for the current user
      MatchPreferenceModel? userPreferences =
      await _fetchUserPreferences(currentUserId);
      if (userPreferences == null) {
        MySnackBar.showError(
            message: 'Error: Unable to retrieve user preferences.');
        return userList;
      }

      // Fetch boosted users first
      QuerySnapshot boostedUsersSnapshot = await _firestore
          .collection('users')
          .where('profileComplete', isEqualTo: true)
          .where('isProfileBoosted', isEqualTo: true)
          .get();

      // Fetch non-boosted users
      QuerySnapshot nonBoostedUsersSnapshot = await _firestore
          .collection('users')
          .where('profileComplete', isEqualTo: true)
          .where('isProfileBoosted', isEqualTo: false)
          .get();

      // Add boosted users to the list first
      for (var doc in boostedUsersSnapshot.docs) {
        Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
        if (doc.id != currentUserId) {
          // Exclude the current user
          UserModel user = UserModel.fromMap(userData);
          UserModel? currentUser = await getCurrentUser();
          Position? currentUserPosition = await getCurrentUserLocation();
          Map<String, double>? userCoordinates =
          await getCoordinatesFromAddress(user.location);

          // Apply additional filtering based on preferences
          if (_matchesUserPreferences(user, userPreferences, currentUser!,
              currentUserPosition, userCoordinates)) {
            userList.add(user);
          }
        }
      }

      // Add non-boosted users to the list
      for (var doc in nonBoostedUsersSnapshot.docs) {
        Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
        if (doc.id != currentUserId) {
          // Exclude the current user
          UserModel user = UserModel.fromMap(userData);
          UserModel? currentUser = await getCurrentUser();
          Position? currentUserPosition = await getCurrentUserLocation();
          print("121212121212121212");
          Map<String, double>? userCoordinates =
          await getCoordinatesFromAddress(user.location);
          print("!!!!!!!!!!!!!!!!!!!!!");

          // Apply additional filtering based on preferences
          if(currentUser !=null)
          if (_matchesUserPreferences(user, userPreferences, currentUser,
              currentUserPosition, userCoordinates)) {
            userList.add(user);
          }
        }
      }

      return userList;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        MySnackBar.showError(
            message:
            'Permission denied. You do not have access to fetch users.');
      } else {
        MySnackBar.showError(message: 'Error fetching users: ${e.message}');
      }
      return userList; // Return an empty list in case of error
    } catch (e,s) {
      print(e);
      print(s);
      print("@@@@@@@@@@@@@@@@@@@@@@");
      MySnackBar.showError(message: 'Unexpected error: $e');
      return userList; // Return an empty list in case of error
    }
  }



  bool _matchesUserPreferences(UserModel user, MatchPreferenceModel preferences,
      UserModel currentUser, var currentUserPosition, var userCoordinates)
  {
    // Check if the user's profile is visible
    if (!user.profileVisibility) {
      print('Profile visibility is set to false, excluding user: ${user.uid}');
      return false;
    }
    bool isBlocked = currentUser.blockedUsers.contains(user.uid);
    bool isLiked = currentUser.likedUsers.contains(user.uid);
    bool isLikedBy = currentUser.likedBy.contains(user.uid);
    bool isSuperLiked = currentUser.superLike.contains(user.uid);
    bool isSuperLikedBy = currentUser.superLikeBy.contains(user.uid);
    bool isMatched = currentUser.matchedUserList.contains(user.uid);
    bool isDisliked = currentUser.disLikedUsers.contains(user.uid);

    //subscriptionPlan

    bool goldAndPlatinum =
        currentUser.subscriptionPlan == SubscriptionPlan.Platinum ||
            currentUser.subscriptionPlan == SubscriptionPlan.Gold;

    if (isBlocked ||
        isLiked ||
        isLikedBy ||
        isSuperLiked ||
        isSuperLikedBy ||
        isMatched ||
        isDisliked) {
      print(
          'User ${user.uid} is excluded from results due to the following reasons:');
      if (isBlocked) print('- User is in the blocked list.');
      if (isLiked) print('- User is in the liked list.');
      if (isLikedBy) print('- User is in the likedBy list.');
      if (isSuperLiked) print('- User is in the superLiked list.');
      if (isSuperLikedBy) print('- User is in the superLikedBy list.');
      if (isMatched) print('- User is in the matched list.');
      if (isDisliked) print('- User is in the disliked list.');
      return false;
    }

    // Calculate the distance between currentUser and user
    double distance = 0.0;
    print(
        "-------------------++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");


    // print( userCoordinates['latitude']?? '');
    // print(userCoordinates['longitude']?? '');




    if (!preferences.isGlobalSearch && isPermissionGranted && userCoordinates != null) {
      distance = calculateDistance(
        currentUserPosition.latitude,
        currentUserPosition.longitude,
        userCoordinates['latitude'] ?? '',
        userCoordinates['longitude'] ?? '',
      );
      // Parse the search radius from preferences and apply as the maximum allowed distance
      double searchRadius = double.tryParse(preferences.distanceRange) ??
          50.0; // Default to 50 km if parsing fails

      // Filter out users who are outside the search radius
      if (distance > searchRadius) {
        print(
            'User ${user.uid} is outside the search radius: ${distance.toStringAsFixed(2)} km > ${searchRadius} km');
        return false;
      }

      print(
          'Distance from current user to ${user.uid}: ${distance.toStringAsFixed(2)} km (within ${searchRadius} km)');
    } else {
      print(
          'Global search is enabled, skipping distance filter for user: ${user.uid}');
    }

    // Parse age from dob
    bool ageMatches = true;
    if (goldAndPlatinum) {
      int userAge = _calculateAge(user.dob);
      int minAge = _parseToInt(preferences.minAgeRange, defaultValue: 0);
      int maxAge = _parseToInt(preferences.maxAgeRange, defaultValue: 100);
      ageMatches = userAge >= minAge && userAge <= maxAge;
    }

    // Gender preference (if specified, filter by it; otherwise include all)
    // bool genderMatches = preferences.gender.isEmpty || user.gender == preferences.gender;
    bool genderMatches = preferences.gender.isEmpty ||
        preferences.gender == "Everyone" ||
        user.gender == preferences.gender;

    // "Searching For" preference (if specified, filter by it; otherwise include all)
    // bool searchingForMatches = preferences.searchingFor.isEmpty || user.whatAreYouSearchingFor == preferences.searchingFor;
    bool searchingForMatches = true;
    if (goldAndPlatinum) {
      searchingForMatches = preferences.searchingFor.trim().isEmpty ||
          user.whatAreYouSearchingFor.trim().toLowerCase() ==
              preferences.searchingFor.trim().toLowerCase() ||
          "Explore All Options".toLowerCase() ==
              preferences.searchingFor.trim().toLowerCase();
    }
    // Height preference (include users with height <= preference height)
// Check if user.height or preferences.heightFormat are null or empty before parsing
    bool heightMatches = false;

    if ((user.height.isEmpty || preferences.heightFormat.isEmpty)) {
      // If either user height or preference height is null/empty, assume it's a match
      heightMatches = true;
    } else {
      // Parse the heights if both are non-empty
      double userHeight = _parseHeight(user.height);
      double prefHeight = _parseHeight(preferences.heightFormat);

      // Compare heights if both are valid
      heightMatches = userHeight == prefHeight || prefHeight == 0.0;
    }


    // Smoking, Drinking, Exercise, and Disability preferences (filter if specified)
    bool smokeMatches = preferences.smoking.isEmpty || user.doYouSmoke == preferences.smoking;
    bool drinkMatches = preferences.alcohol.isEmpty ||
        user.doYouDrinkAlcohol == preferences.alcohol;
    bool exerciseMatches = preferences.exercise.isEmpty ||
        user.doYouExercise == preferences.exercise;

    bool disabilityMatches = true;
    if (goldAndPlatinum) {
      disabilityMatches = preferences.disability.isEmpty ||
          user.yourDisabilityType == preferences.disability ||
          preferences.disability == 'Non Disabled';
    }
    print(user.name);
    // Print values for debugging
    // print(
    //     'User Age: $userAge, Min Age: $minAge, Max Age: $maxAge, Age Matches: $ageMatches');

    print("ageMatches: $ageMatches");
    print(
        'User Gender: ${user.gender}, Preference Gender: ${preferences.gender}, Gender Matches: $genderMatches');
    print(
        'User Searching For: ${user.whatAreYouSearchingFor}, Preference Searching For: ${preferences.searchingFor}, Searching For Matches: $searchingForMatches');

    print("heightMatches: $heightMatches");
    // print(
    //     'User Height: $userHeight, Preference Height: $prefHeight, Height Matches: $heightMatches');
    print(
        'User Smoking: ${user.doYouSmoke}, Preference Smoking: ${preferences.smoking}, Smoking Matches: $smokeMatches');
    print(
        'User Drinking: ${user.doYouDrinkAlcohol}, Preference Drinking: ${preferences.alcohol}, Drinking Matches: $drinkMatches');
    print(
        'User Exercise: ${user.doYouExercise}, Preference Exercise: ${preferences.exercise}, Exercise Matches: $exerciseMatches');
    print(
        'User Disability: ${user.yourDisabilityType}, Preference Disability: ${preferences.disability}, Disability Matches: $disabilityMatches');

    // Combine all conditions (union-style flexibility for optional filters)
    bool allMatches = ageMatches &&
        genderMatches &&
        searchingForMatches &&
        heightMatches &&
        smokeMatches &&
        drinkMatches &&
        exerciseMatches &&
        disabilityMatches;

    // print('All Conditions Match: $allMatches');

    return allMatches;
  }

  int _calculateAge(String dob) {
    try {
      DateTime birthDate = DateTime.parse(dob);
      DateTime today = DateTime.now();
      int age = today.year - birthDate.year;
      if (today.month < birthDate.month ||
          (today.month == birthDate.month && today.day < birthDate.day)) {
        age--;
      }
      return age;
    } catch (e) {
      print("Error parsing date of birth: $dob, defaulting to 0");
      return 0; // Default age if parsing fails
    }
  }

// Utility to parse height from a string format like "5.5" or "5.5 feet"
  double _parseHeight(String heightString) {
    try {

      print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
      print(heightString);
      // Normalize the height string by taking only the numeric part and unit
      String normalizedHeight = heightString.toLowerCase().trim();

      if (normalizedHeight.contains("cm")) {
        // Extract numeric part and convert from cm to feet
        double heightInCm =
            double.parse(normalizedHeight.split(' ').first.trim());
        return heightInCm / 30.48; // Convert cm to feet (1 foot = 30.48 cm)
      } else if (normalizedHeight.contains("feet") ||
          normalizedHeight.contains("ft")) {
        // Extract numeric part assuming it's already in feet
        return double.parse(normalizedHeight.split(' ').first.trim());
      } else {
        // Default case: Assume input is in feet if no unit is specified
        return double.parse(normalizedHeight);
      }
    } catch (e) {
      print("Error parsing height: $heightString, defaulting to 0.0");
      return 0.0; // Default to 0.0 if parsing fails
    }
  }

  int _parseToInt(String value, {int defaultValue = 0}) {
    try {
      // Try parsing as double first, then convert to int
      return double.parse(value).toInt();
    } catch (e) {
      print("Error parsing integer: $value, defaulting to $defaultValue");
      return defaultValue;
    }
  }

  Future<void> addCommentToImage({
    required String
        targetUserId, // The ID of the user whose post/image you're commenting on
    required String imageId,
    required String imageUrl,
    required String comment,
  }) async
  {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(
            message: 'Error: Unable to retrieve current user.');
        return;
      }
      DocumentReference userCommentDoc =
          _firestore.collection('comments').doc(targetUserId);
      var serverTimestamp = await _firestore
          .collection('serverTime')
          .add({'timestamp': FieldValue.serverTimestamp()});
      var serverTimestampValue =
          (await serverTimestamp.get()).data()?['timestamp'];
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
            image['isSeen'] = false;
            imageFound = true;
            break;
          }
        }
        if (!imageFound) {
          images.add(ImageCommentModel(
            imageId: imageId,
            imageUrl: imageUrl,
            comments: [newComment],
            isSeen: false, // Set isSeen to false for the new image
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

  Future<void> likeUser(String likedUserId) async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }
      DocumentReference currentUserDoc =
          _firestore.collection('users').doc(currentUserId);
      DocumentReference likedUserDoc =
          _firestore.collection('users').doc(likedUserId);
      WriteBatch batch = _firestore.batch();
      batch.update(currentUserDoc, {
        'likedUsers': FieldValue.arrayUnion([likedUserId]),
      });
      batch.update(likedUserDoc, {
        'likedBy': FieldValue.arrayUnion([currentUserId]),
      });
      await batch.commit();
      print("User liked successfully.");
    } catch (e) {
      print("Error liking user: $e");
    }
  }

  Future<void> superLikeUser(String superLikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user and superliked user documents
      DocumentReference currentUserDoc =
          _firestore.collection('users').doc(currentUserId);
      DocumentReference superLikedUserDoc =
          _firestore.collection('users').doc(superLikedUserId);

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

  Future<void> dislikeUser(String dislikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }
      // Get the current user document
      DocumentReference currentUserDoc =
          _firestore.collection('users').doc(currentUserId);
      // Fetch current user data
      DocumentSnapshot currentUserSnapshot = await currentUserDoc.get();
      Map<String, dynamic> currentUserData =
          currentUserSnapshot.data() as Map<String, dynamic>;

      // Check if dislikedUserId exists in likedBy or superLikeBy
      List<String> likedBy =
          List<String>.from(currentUserData['likedBy'] ?? []);
      List<String> superLikeBy =
          List<String>.from(currentUserData['superLikeBy'] ?? []);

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

      print(
          "User disliked successfully and removed from likedBy/superLikeBy if they existed.");
    } catch (e) {
      print("Error disliking user: $e");
    }
  }

  Future<void> undoActionWithoutTracking(String targetUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user document
      DocumentReference currentUserDoc =
          _firestore.collection('users').doc(currentUserId);
      // Get the target user document
      DocumentReference targetUserDoc =
          _firestore.collection('users').doc(targetUserId);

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
      DocumentSnapshot doc =
          await _firestore.collection('match_preferences').doc(userId).get();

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
      await _firestore
          .collection('match_preferences')
          .doc(userId)
          .update(preferencesMap);

      MySnackBar.showSuccess(message: 'Match preferences updated successfully');
    } catch (e) {
      print('Error updating match preferences: $e');
      MySnackBar.showError(message: 'Error updating match preferences: $e');
    }
  }


  Future<void> updateRemainingLikes(int remainingLikes) async {
    try {
      final currentUser =_auth.currentUser;
      if (currentUser == null) throw Exception("No user is currently signed in");

      final userRef = FirebaseFirestore.instance.collection('users').doc(currentUser.uid);

      await userRef.update({
        'remainingLikes': remainingLikes,
      });

      print('✅ Remaining Likes updated to $remainingLikes');
    } catch (e) {
      print('❌ Error updating remaining likes: $e');
    }
  }

  Future<void> updateRemainingSuperLikes(int remainingSuperLikes) async {
    try {
      final currentUser =_auth.currentUser;
      if (currentUser == null) throw Exception("No user is currently signed in");

      final userRef = FirebaseFirestore.instance.collection('users').doc(currentUser.uid);

      await userRef.update({
        'remainingSuperLikes': remainingSuperLikes,
      });

      print('✅ Remaining Super Likes updated to $remainingSuperLikes');
    } catch (e) {
      print('❌ Error updating remaining super likes: $e');
    }
  }
}
//   bool _matchesUserPreferences(UserModel user, MatchPreferenceModel preferences) {
//     // Parse age from dob
//     if (!user.profileVisibility) {
//       print('Profile visibility is set to false, excluding user: ${user.uid}');
//       return false; // Exclude users with profileVisibility set to false
//     }
//     int userAge = _calculateAge(user.dob);
//     int minAge = _parseToInt(preferences.minAgeRange, defaultValue: 0);
//     int maxAge = _parseToInt(preferences.maxAgeRange, defaultValue: 100);
//     bool ageMatches = userAge >= minAge && userAge <= maxAge;
//
//     // Gender preference (if specified, filter by it; otherwise include all)
//     bool genderMatches = preferences.gender.isEmpty || user.gender == preferences.gender;
//
//     // "Searching For" preference (if specified, filter by it; otherwise include all)
//     bool searchingForMatches = preferences.searchingFor.isEmpty || user.whatAreYouSearchingFor == preferences.searchingFor;
//
//     // Height preference (include users with height <= preference height)
//     double userHeight = _parseHeight(user.height);
//     double prefHeight = _parseHeight(preferences.heightFormat);
//     bool heightMatches = userHeight <= prefHeight;
//
//     // Smoking, Drinking, Exercise, and Disability preferences (filter if specified)
//     bool smokeMatches = preferences.smoking.isEmpty || user.doYouSmoke == preferences.smoking;
//     bool drinkMatches = preferences.alcohol.isEmpty || user.doYouDrinkAlcohol == preferences.alcohol;
//     bool exerciseMatches = preferences.exercise.isEmpty || user.doYouExercise == preferences.exercise;
//     bool disabilityMatches = preferences.disability.isEmpty || user.yourDisabilityType == preferences.disability;
//
//     // Print values for debugging
//     print('User Age: $userAge, Min Age: $minAge, Max Age: $maxAge, Age Matches: $ageMatches');
//     print('User Gender: ${user.gender}, Preference Gender: ${preferences.gender}, Gender Matches: $genderMatches');
//     print('User Searching For: ${user.whatAreYouSearchingFor}, Preference Searching For: ${preferences.searchingFor}, Searching For Matches: $searchingForMatches');
//     print('User Height: $userHeight, Preference Height: $prefHeight, Height Matches: $heightMatches');
//     print('User Smoking: ${user.doYouSmoke}, Preference Smoking: ${preferences.smoking}, Smoking Matches: $smokeMatches');
//     print('User Drinking: ${user.doYouDrinkAlcohol}, Preference Drinking: ${preferences.alcohol}, Drinking Matches: $drinkMatches');
//     print('User Exercise: ${user.doYouExercise}, Preference Exercise: ${preferences.exercise}, Exercise Matches: $exerciseMatches');
//     print('User Disability: ${user.yourDisabilityType}, Preference Disability: ${preferences.disability}, Disability Matches: $disabilityMatches');
//
//     // Combine all conditions (union-style flexibility for optional filters)
//     bool allMatches = ageMatches &&
//         genderMatches &&
//         searchingForMatches &&
//         heightMatches &&
//         smokeMatches &&
//         drinkMatches &&
//         exerciseMatches &&
//         disabilityMatches;
//
//     print('All Conditions Match: $allMatches');
//
//     return allMatches;
//   }

// Utility to calculate age from date of birth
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
// New function to fetch all users and store them in a list
//   Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
//     List<UserModel> userList = [];
//     try {
//       final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
//
//       if (currentUserId == null) {
//         MySnackBar.showError(
//             message: 'Error: Unable to retrieve current user.');
//         return userList;
//       }
//
//       // Fetch match preferences for the current user
//       MatchPreferenceModel? userPreferences =
//           await _fetchUserPreferences(currentUserId);
//       if (userPreferences == null) {
//         MySnackBar.showError(
//             message: 'Error: Unable to retrieve user preferences.');
//         return userList;
//       }
//
//       // Query users based on profile completeness
//       QuerySnapshot querySnapshot = await _firestore
//           .collection('users')
//           .where('profileComplete', isEqualTo: true)
//           .get();
//
//       // Filter results based on user preferences
//       for (var doc in querySnapshot.docs) {
//         Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
//         if (doc.id != currentUserId) {
//           // Exclude the current user
//           UserModel user = UserModel.fromMap(userData);
//
//           // Apply additional filtering based on preferences
//           if (_matchesUserPreferences(user, userPreferences)) {
//             userList.add(user);
//           }
//         }
//       }
//
//       return userList;
//     } on FirebaseException catch (e) {
//       if (e.code == 'permission-denied') {
//         MySnackBar.showError(
//             message:
//                 'Permission denied. You do not have access to fetch users.');
//       } else {
//         MySnackBar.showError(message: 'Error fetching users: ${e.message}');
//       }
//       return userList; // Return an empty list in case of error
//     } catch (e) {
//       MySnackBar.showError(message: 'Unexpected error: $e');
//       print(e);
//       return userList; // Return an empty list in case of error
//     }
//   }
//
// // Helper function to fetch user preferences
//   Future<MatchPreferenceModel?> _fetchUserPreferences(String userId) async {
//     try {
//       DocumentSnapshot snapshot =
//           await _firestore.collection('match_preferences').doc(userId).get();
//
//       if (snapshot.exists) {
//         return MatchPreferenceModel.fromMap(
//             snapshot.data() as Map<String, dynamic>);
//       }
//     } catch (e) {
//       MySnackBar.showError(message: 'Error fetching preferences: $e');
//     }
//     return null; // Return null if preferences are not found or an error occurs
//   }
//
// // Helper function to filter users based on match preferences
//   bool _matchesUserPreferences(
//       UserModel user, MatchPreferenceModel preferences) {
//     // Calculate age from dob
//     int userAge = _calculateAge(user.dob);
//     int minAge = int.parse(preferences.minAgeRange);
//     int maxAge = int.parse(preferences.maxAgeRange);
//
//     // Age preference (allow users within the range)
//     bool ageMatches = userAge >= minAge && userAge <= maxAge;
//
//     // Gender preference (if specified, filter by it; otherwise include all)
//     bool genderMatches =
//         preferences.gender.isEmpty || user.gender == preferences.gender;
//
//     // "Searching For" preference (if specified, filter by it; otherwise include all)
//     bool searchingForMatches = preferences.searchingFor.isEmpty ||
//         user.whatAreYouSearchingFor == preferences.searchingFor;
//
//     // Height preference (include users with height <= preference height)
//     // double userHeight = _parseHeight(user.height);
//     // double prefHeight = _parseHeight(preferences.heightFormat);
//     // bool heightMatches = userHeight <= prefHeight;
//
//     // Smoking, Drinking, Exercise, and Disability preferences (filter if specified)
//     bool smokeMatches =
//         preferences.smoking.isEmpty || user.doYouSmoke == preferences.smoking;
//     bool drinkMatches = preferences.alcohol.isEmpty ||
//         user.doYouDrinkAlcohol == preferences.alcohol;
//     bool exerciseMatches = preferences.exercise.isEmpty ||
//         user.doYouExercise == preferences.exercise;
//     bool disabilityMatches = preferences.disability.isEmpty ||
//         user.yourDisabilityType == preferences.disability;
//
//     // Combine all conditions (union-style flexibility for optional filters)
//     return ageMatches &&
//         genderMatches &&
//         searchingForMatches &&
//         // heightMatches &&
//         smokeMatches &&
//         drinkMatches &&
//         exerciseMatches &&
//         disabilityMatches;
//   }
//
// // Utility to calculate age from date of birth
//   int _calculateAge(String dob) {
//     DateTime birthDate = DateTime.parse(dob);
//     DateTime today = DateTime.now();
//     int age = today.year - birthDate.year;
//     if (today.month < birthDate.month ||
//         (today.month == birthDate.month && today.day < birthDate.day)) {
//       age--;
//     }
//     return age;
//   }
//
// // Utility to parse height from a string format like "5.5 feet"
//   double _parseHeight(String heightString) {
//     try {
//       // Trim whitespace and handle any trailing units
//       String normalizedHeight = heightString.split(' ').first.trim();
//       return double.parse(normalizedHeight);
//     } catch (e) {
//       print("Error parsing height: $heightString, defaulting to 0.0");
//       return 0.0; // Default to 0.0 if parsing fails
//     }
//   }

// Future<List<UserModel>> getAllUsersWithCompletedProfiles() async {
//   List<UserModel> userList = [];
//   try {
//     final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
//    var u =  FirebaseAuthService().getCurrentUser();
//     print('Current user ID: $currentUserId');
//
//     if (currentUserId == null) {
//       MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
//       return userList;
//     }
//     QuerySnapshot querySnapshot = await _firestore
//         .collection('users')
//         .where('profileComplete', isEqualTo: true) // Only query completed profiles
//         .get();
//
//     for (var doc in querySnapshot.docs) {
//       Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
//       print(userData['uid']);
//       print('Document ID: ${doc.id}');
//       if (doc.id != currentUserId) { // Filter out current user manually
//         userList.add(UserModel.fromMap(userData));
//         print('-----------------------------------------');
//
//       }
//     }
//
//     return userList;
//   } on FirebaseException catch (e) {
//     if (e.code == 'permission-denied') {
//       MySnackBar.showError(message: 'Permission denied. You do not have access to fetch users.');
//     } else {
//       MySnackBar.showError(message: 'Error fetching users: ${e.message}');
//     }
//     return userList; // Return an empty list in case of error
//   } catch (e) {
//
//
//     print(StackTrace.fromString(e.toString()));
//     MySnackBar.showError(message: 'Unexpected error: $e');
//     return userList; // Return an empty list in case of error
//   }
// }
//   double _parseHeight(String heightString) {
//     try {
//       // Take only numeric part (ignores any units or trailing characters)
//       String normalizedHeight = heightString.split(' ').first.trim();
//       return double.parse(normalizedHeight);
//     } catch (e) {
//       print("Error parsing height: $heightString, defaulting to 0.0");
//       return 0.0; // Default to 0.0 if parsing fails
//     }
//   }

// Utility to parse integers with a default fallback
