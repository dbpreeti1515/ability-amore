
class UserModel {
  final String uid;
  final String email;
  final String phone;
  final String name;
  final String dob;
  final String gender;
  final String pronouns;
  final String location;
  final String religion;
  final String whoAreYou;
  final List<Map<String, dynamic>> hobbies;
  final String height;
  final String doYouSmoke;
  final String doYouDrinkAlcohol;
  final String doYouExercise;
  final String yourDisabilityType;
  final String describeDisability;
  final String whomToConnectWidth;
  final String whatAreYouSearchingFor;
  final String fcmToken;
  final bool isOnCall;
  final List<String> profilePhotoUrls;
  final List<String> likedUsers;
  final List<String> likedBy;
  final List<String> superLike;
  final List<String> superLikeBy;
  final List<String> disLikedUsers;
  final List<String> chatRoomsIdList;
  final List<String> matchedUserList;
  final bool profileComplete;

  UserModel({
    required this.uid,
    required this.email,
    required this.phone,
    required this.name,
    required this.dob,
    required this.gender,
    required this.pronouns,
    required this.location,
    required this.religion,
    required this.whoAreYou,
    required this.hobbies,
    required this.height,
    required this.doYouSmoke,
    required this.doYouDrinkAlcohol,
    required this.doYouExercise,
    required this.yourDisabilityType,
    required this.describeDisability,
    required this.profilePhotoUrls,
    required this.whomToConnectWidth,
    required this.whatAreYouSearchingFor,
    required this.fcmToken,
    required this.profileComplete,
    required this.likedUsers,
    required this.likedBy,
    required this.superLike,
    required this.superLikeBy,
    required this.disLikedUsers,
    required this.chatRoomsIdList,
    required this.matchedUserList,
    required this.isOnCall,
  });

  // Factory constructor to create a UserModel from Firestore data
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      name: map['name'] ?? '',
      dob: map['dob'] ?? '',
      gender: map['gender'] ?? '',
      pronouns: map['pronouns'] ?? '',
      location: map['location'] ?? '',
      religion: map['religion'] ?? '',
      whoAreYou: map['whoAreYou'] ?? '',
      isOnCall: map['isOnCall'] ?? '',
      hobbies: List<Map<String, dynamic>>.from(map['hobbies'] ?? []),
      height: map['height'] ?? '',
      doYouSmoke: map['doYouSmoke'] ?? '',
      doYouDrinkAlcohol: map['doYouDrinkAlcohol'] ?? '',
      doYouExercise: map['doYouExercise'] ?? '',
      yourDisabilityType: map['yourDisabilityType'] ?? '',
      describeDisability: map['describeDisability'] ?? '',
      whomToConnectWidth: map['whomToConnectWidth'] ?? '',
      whatAreYouSearchingFor: map['whatAreYouSearchingFor'] ?? '',
      fcmToken: map['fcmToken'],
      profilePhotoUrls: List<String>.from(map['profilePhotoUrls'] ?? []),
      profileComplete: map['profileComplete'] ?? false,
      likedUsers: List<String>.from(map['likedUsers'] ?? []),
      likedBy: List<String>.from(map['likedBy'] ?? []),
      superLike: List<String>.from(map['superLike'] ?? []),
      superLikeBy: List<String>.from(map['superLikeBy'] ?? []),
      disLikedUsers: List<String>.from(map['disLikedUsers'] ?? []),
      chatRoomsIdList: List<String>.from(map['chatRoomsIdList'] ?? []),
      matchedUserList: List<String>.from(map['matchedUserList'] ?? []),
    );
  }

  // Convert UserModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'phone': phone,
      'name': name,
      'dob': dob,
      'gender': gender,
      'pronouns': pronouns,
      'location': location,
      'religion': religion,
      'whoAreYou': whoAreYou,
      'hobbies': hobbies,
      'height': height,
      'doYouSmoke': doYouSmoke,
      'doYouDrinkAlcohol': doYouDrinkAlcohol,
      'doYouExercise': doYouExercise,
      'yourDisabilityType': yourDisabilityType,
      'describeDisability': describeDisability,
      'whomToConnectWidth': whomToConnectWidth,
      'fcmToken': fcmToken,
      'isOnCall': isOnCall,
      'profilePhotoUrls': profilePhotoUrls,
      'whatAreYouSearchingFor': whatAreYouSearchingFor,
      'profileComplete': profileComplete,
      'likedUsers': likedUsers,
      'likedBy': likedBy,
      'superLike': superLike,
      'superLikeBy': superLikeBy,
      'disLikedUsers': disLikedUsers,
      'chatRoomsIdList': chatRoomsIdList,
      'matchedUserList': matchedUserList,
    };
  }

  // Add copyWith method
  UserModel copyWith({
    String? uid,
    String? email,
    String? phone,
    String? name,
    String? dob,
    String? gender,
    String? pronouns,
    String? location,
    String? religion,
    String? whoAreYou,
    List<Map<String, dynamic>>? hobbies,
    String? height,
    String? doYouSmoke,
    String? doYouDrinkAlcohol,
    String? doYouExercise,
    String? yourDisabilityType,
    String? describeDisability,
    String? whomToConnectWidth,
    String? whatAreYouSearchingFor,
    String? fcmToken,
    bool? isOnCall,
    List<String>? profilePhotoUrls,
    List<String>? likedUsers,
    List<String>? likedBy,
    List<String>? superLike,
    List<String>? superLikeBy,
    List<String>? disLikedUsers,
    List<String>? chatRoomsIdList,
    List<String>? matchedUserList,
    bool? profileComplete,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      pronouns: pronouns ?? this.pronouns,
      location: location ?? this.location,
      religion: religion ?? this.religion,
      whoAreYou: whoAreYou ?? this.whoAreYou,
      hobbies: hobbies ?? List.from(this.hobbies),
      height: height ?? this.height,
      doYouSmoke: doYouSmoke ?? this.doYouSmoke,
      doYouDrinkAlcohol: doYouDrinkAlcohol ?? this.doYouDrinkAlcohol,
      doYouExercise: doYouExercise ?? this.doYouExercise,
      yourDisabilityType: yourDisabilityType ?? this.yourDisabilityType,
      describeDisability: describeDisability ?? this.describeDisability,
      whomToConnectWidth: whomToConnectWidth ?? this.whomToConnectWidth,
      whatAreYouSearchingFor: whatAreYouSearchingFor ?? this.whatAreYouSearchingFor,
      fcmToken: fcmToken ?? this.fcmToken,
      isOnCall: isOnCall ?? this.isOnCall,
      profilePhotoUrls: profilePhotoUrls ?? List.from(this.profilePhotoUrls),
      likedUsers: likedUsers ?? List.from(this.likedUsers),
      likedBy: likedBy ?? List.from(this.likedBy),
      superLike: superLike ?? List.from(this.superLike),
      superLikeBy: superLikeBy ?? List.from(this.superLikeBy),
      disLikedUsers: disLikedUsers ?? List.from(this.disLikedUsers),
      chatRoomsIdList: chatRoomsIdList ?? List.from(this.chatRoomsIdList),
      matchedUserList: matchedUserList ?? List.from(this.matchedUserList),
      profileComplete: profileComplete ?? this.profileComplete,
    );
  }
}

// class UserModel {
//   final String uid;
//   final String email;
//   final String phone;
//   final String name;
//   final String dob;
//   final String gender;
//   final String pronouns;
//   final String location;
//   final String religion;
//   final String whoAreYou;
//   final List<Map<String, dynamic>> hobbies;
//   final String height;
//   final String doYouSmoke;
//   final String doYouDrinkAlcohol;
//   final String doYouExercise;
//   final String yourDisabilityType;
//   final String describeDisability;
//   final String whomToConnectWidth;
//   final String whatAreYouSearchingFor;
//   final String fcmToken;
//   final bool isOnCall;
//   final List<String> profilePhotoUrls;
//   final List<String> likedUsers;
//   final List<String> likedBy;
//   final List<String> superLike;
//   final List<String> superLikeBy;
//   final List<String> disLikedUsers;
//   final List<String> chatRoomsIdList;
//   final List<String> matchedUserList;
//
//   final bool profileComplete;
//
//   UserModel({
//     required this.uid,
//     required this.email,
//     required this.phone,
//     required this.name,
//     required this.dob,
//     required this.gender,
//     required this.pronouns,
//     required this.location,
//     required this.religion,
//     required this.whoAreYou,
//     required this.hobbies,
//     required this.height,
//     required this.doYouSmoke,
//     required this.doYouDrinkAlcohol,
//     required this.doYouExercise,
//     required this.yourDisabilityType,
//     required this.describeDisability,
//     required this.profilePhotoUrls,
//     required this.whomToConnectWidth,
//     required this.whatAreYouSearchingFor,
//     required this.fcmToken,
//     required this.profileComplete,
//     required this.likedUsers,
//     required this.likedBy,
//     required this.superLike,
//     required this.superLikeBy,
//     required this.disLikedUsers,
//     required this.chatRoomsIdList,
//     required this.matchedUserList,
//     required this.isOnCall
//   });
//
//   // Factory constructor to create a UserModel from Firestore data
//   factory UserModel.fromMap(Map<String, dynamic> map) {
//     return UserModel(
//       uid: map['uid'] ?? '',
//       email: map['email'] ?? '',
//       phone: map['phone'] ?? '',
//       name: map['name'] ?? '',
//       dob: map['dob'] ?? '',
//       gender: map['gender'] ?? '',
//       pronouns: map['pronouns'] ?? '',
//       location: map['location'] ?? '',
//       religion: map['religion'] ?? '',
//       whoAreYou: map['whoAreYou'] ?? '',
//       isOnCall: map['isOnCall'] ?? '',
//       hobbies: List<Map<String, dynamic>>.from(map['hobbies'] ?? []),
//       height: map['height'] ?? '',
//       doYouSmoke: map['doYouSmoke'] ?? '',
//       doYouDrinkAlcohol: map['doYouDrinkAlcohol'] ?? '',
//       doYouExercise: map['doYouExercise'] ?? '',
//       yourDisabilityType: map['yourDisabilityType'] ?? '',
//       describeDisability: map['describeDisability'] ?? '',
//       whomToConnectWidth: map['whomToConnectWidth'] ?? '',
//       whatAreYouSearchingFor: map['whatAreYouSearchingFor'] ?? '',
//       fcmToken: map['fcmToken'],
//       profilePhotoUrls: List<String>.from(map['profilePhotoUrls'] ?? []),
//       profileComplete: map['profileComplete'] ?? false,
//       likedUsers: List<String>.from(map['likedUsers'] ?? []),
//       likedBy: List<String>.from(map['likedBy'] ?? []),
//       superLike: List<String>.from(map['superLike'] ?? []),
//       superLikeBy: List<String>.from(map['superLikeBy'] ?? []),
//       disLikedUsers: List<String>.from(map['disLikedUsers'] ?? []),
//       chatRoomsIdList: List<String>.from(map['chatRoomsIdList'] ?? []),
//       matchedUserList: List<String>.from(map['matchedUserList'] ?? []),
//     );
//   }
//
//   // Convert UserModel to a Map
//   Map<String, dynamic> toMap() {
//     return {
//       'uid': uid,
//       'email': email,
//       'phone': phone,
//       'name': name,
//       'dob': dob,
//       'gender': gender,
//       'pronouns': pronouns,
//       'location': location,
//       'religion': religion,
//       'whoAreYou': whoAreYou,
//       'hobbies': hobbies,
//       'height': height,
//       'doYouSmoke': doYouSmoke,
//       'doYouDrinkAlcohol': doYouDrinkAlcohol,
//       'doYouExercise': doYouExercise,
//       'yourDisabilityType': yourDisabilityType,
//       'describeDisability': describeDisability,
//       'whomToConnectWidth': whomToConnectWidth,
//       'fcmToken': fcmToken,
//       'isOnCall': isOnCall,
//       'profilePhotoUrls': profilePhotoUrls,
//       'whatAreYouSearchingFor': whatAreYouSearchingFor,
//       'profileComplete': profileComplete,
//       'likedUsers': likedUsers,
//       'likedBy': likedBy,
//       'superLike': superLike,
//       'superLikeBy': superLikeBy,
//       'disLikedUsers': disLikedUsers,
//       'chatRoomsIdList': chatRoomsIdList,
//       'matchedUserList': matchedUserList,
//     };
//   }
// }
