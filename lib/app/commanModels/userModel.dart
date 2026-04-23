import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final bool marketingOptIn;
  final String phone;
  final String name;
  final String dob;
  final String gender;
  final String pronouns;
  final String location;
  final String religion;
  final String whoAreYou;
  final List<Hobby> hobbies;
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
  final bool profileVisibility;
  final bool profileVerification;
  final bool newMatchNotification;
  final bool messageNotification;
  final bool pushNotification;
  final bool isProfileBoosted;
  final List<String> blockedUsers;
  final List<String> newConnectionList;
  final String introVideoUrl;

  // Subscription and Profile Features
  final SubscriptionPlan subscriptionPlan;
  final String subscriptionStartDate;
  final String subscriptionEndDate;
  final bool isSubscriptionActive;
  final int profileVisitCount; // Number of profile visits
  final int totalLikesPerDay;
  final int totalSuperLikesPerDay;
  final int remainingLikes;
  final int remainingSuperLikes;
  final String ndisNumber;

  UserModel({
    required this.uid,
    required this.email,
    this.marketingOptIn = false,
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
    required this.whomToConnectWidth,
    required this.whatAreYouSearchingFor,
    required this.fcmToken,
    required this.isOnCall,
    required this.profilePhotoUrls,
    required this.likedUsers,
    required this.likedBy,
    required this.superLike,
    required this.superLikeBy,
    required this.disLikedUsers,
    required this.chatRoomsIdList,
    required this.matchedUserList,
    required this.profileComplete,
    required this.profileVisibility,
    required this.profileVerification,
    required this.newMatchNotification,
    required this.messageNotification,
    required this.pushNotification,
    required this.isProfileBoosted,
    required this.blockedUsers,
    required this.newConnectionList,
    required this.introVideoUrl,
    required this.subscriptionPlan,
    required this.subscriptionStartDate,
    required this.subscriptionEndDate,
    required this.isSubscriptionActive,
    required this.profileVisitCount,
    required this.totalLikesPerDay,
    required this.totalSuperLikesPerDay,
    required this.remainingLikes,
    required this.remainingSuperLikes,
    required this.ndisNumber, // New field added here

  });

  // Factory constructor to create a UserModel from Firestore data
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      marketingOptIn: map['marketingOptIn'] ?? false,
      phone: map['phone'] ?? '',
      name: map['name'] ?? '',
      dob: map['dob'] ?? '',
      gender: map['gender'] ?? '',
      pronouns: map['pronouns'] ?? '',
      location: map['location'] ?? '',
      religion: map['religion'] ?? '',
      whoAreYou: map['whoAreYou'] ?? '',
      hobbies: List<Hobby>.from(
          map['hobbies']?.map((hobbyMap) => Hobby.fromFirestore(hobbyMap)) ??
              []),
      // Corrected (Must be applied in your userModel.dart file)
      // hobbies: List<Hobby>.from(
      //     (map['hobbies'] as List<dynamic>?)?.map((rawHobbyMap) {
      //       // 1. Cast the raw element to Map.
      //       // 2. Use .cast() to create a compatible Map<String, dynamic> instance.
      //       final hobbyMap = (rawHobbyMap as Map).cast<String, dynamic>();
      //       return Hobby.fromFirestore(hobbyMap);
      //     }) ??
      //         []),
      height: map['height'] ?? '',
      doYouSmoke: map['doYouSmoke'] ?? '',
      doYouDrinkAlcohol: map['doYouDrinkAlcohol'] ?? '',
      doYouExercise: map['doYouExercise'] ?? '',
      yourDisabilityType: map['yourDisabilityType'] ?? '',
      describeDisability: map['describeDisability'] ?? '',
      whomToConnectWidth: map['whomToConnectWidth'] ?? '',
      whatAreYouSearchingFor: map['whatAreYouSearchingFor'] ?? '',
      fcmToken: map['fcmToken'] ?? '',
      isOnCall: map['isOnCall'] ?? false,
      profilePhotoUrls: List<String>.from(map['profilePhotoUrls'] ?? []),
      profileComplete: map['profileComplete'] ?? false,
      likedUsers: List<String>.from(map['likedUsers'] ?? []),
      likedBy: List<String>.from(map['likedBy'] ?? []),
      superLike: List<String>.from(map['superLike'] ?? []),
      superLikeBy: List<String>.from(map['superLikeBy'] ?? []),
      disLikedUsers: List<String>.from(map['disLikedUsers'] ?? []),
      chatRoomsIdList: List<String>.from(map['chatRoomsIdList'] ?? []),
      matchedUserList: List<String>.from(map['matchedUserList'] ?? []),
      profileVisibility: map['profileVisibility'] ?? true,
      profileVerification: map['profileVerification'] ?? false,
      newMatchNotification: map['newMatchNotification'] ?? true,
      messageNotification: map['messageNotification'] ?? true,
      pushNotification: map['pushNotification'] ?? true,
      isProfileBoosted: map['isProfileBoosted'] ?? false,
      blockedUsers: List<String>.from(map['blockedUsers'] ?? []),
      newConnectionList: List<String>.from(map['newConnectionList'] ?? []),
      introVideoUrl: map['introVideoUrl'] ?? '',

      // Subscription and Profile Features
      subscriptionPlan: SubscriptionPlanExtension.fromString(
          map['subscriptionPlan'] ?? 'Basic'),
      subscriptionStartDate: map['subscriptionStartDate'] ?? ' ',
      subscriptionEndDate: map['subscriptionEndDate'] ?? ' ',
      isSubscriptionActive: map['isSubscriptionActive'] ?? false,
      profileVisitCount: map['profileVisitCount'] ?? 0, // Default to 0
      totalLikesPerDay: map['totalLikesPerDay'] ?? 0, // Default to 0
      totalSuperLikesPerDay: map['totalSuperLikesPerDay'] ?? 0, // Default to 0
      remainingLikes: map['remainingLikes'] ?? 0, // Default to 0
      remainingSuperLikes: map['remainingSuperLikes'] ?? 0, // Default to 0
      ndisNumber: map['ndisNumber']?.toString() ?? '', // Retrieve NDIS number

    );
  }

  // Convert UserModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'marketingOptIn': marketingOptIn,
      'phone': phone,
      'name': name,
      'dob': dob,
      'gender': gender,
      'pronouns': pronouns,
      'location': location,
      'religion': religion,
      'whoAreYou': whoAreYou,
      'hobbies': hobbies.map((hobby) => hobby.toMap()).toList(),
      'height': height,
      'doYouSmoke': doYouSmoke,
      'doYouDrinkAlcohol': doYouDrinkAlcohol,
      'doYouExercise': doYouExercise,
      'yourDisabilityType': yourDisabilityType,
      'describeDisability': describeDisability,
      'whomToConnectWidth': whomToConnectWidth,
      'whatAreYouSearchingFor': whatAreYouSearchingFor,
      'fcmToken': fcmToken,
      'isOnCall': isOnCall,
      'profilePhotoUrls': profilePhotoUrls,
      'profileComplete': profileComplete,
      'likedUsers': likedUsers,
      'likedBy': likedBy,
      'superLike': superLike,
      'superLikeBy': superLikeBy,
      'disLikedUsers': disLikedUsers,
      'chatRoomsIdList': chatRoomsIdList,
      'matchedUserList': matchedUserList,
      'profileVisibility': profileVisibility,
      'profileVerification': profileVerification,
      'newMatchNotification': newMatchNotification,
      'messageNotification': messageNotification,
      'pushNotification': pushNotification,
      'isProfileBoosted': isProfileBoosted,
      'blockedUsers': blockedUsers,
      'newConnectionList': newConnectionList,
      'introVideoUrl': introVideoUrl,

      // Subscription and Profile Features
      'subscriptionPlan': subscriptionPlan.name,
      'subscriptionStartDate': subscriptionStartDate,
      'subscriptionEndDate': subscriptionEndDate,
      'isSubscriptionActive': isSubscriptionActive,
      'profileVisitCount': profileVisitCount,
      'totalLikesPerDay': totalLikesPerDay,
      'totalSuperLikesPerDay': totalSuperLikesPerDay,
      'remainingLikes': remainingLikes,
      'remainingSuperLikes': remainingSuperLikes,
      'ndisNumber': ndisNumber, // Add NDIS number to map

    };
  }

  // CopyWith method for making a new instance of UserModel with updated fields
  UserModel copyWith({
    String? uid,
    String? email,
    bool? marketingOptIn,
    String? phone,
    String? name,
    String? dob,
    String? gender,
    String? pronouns,
    String? location,
    String? religion,
    String? whoAreYou,
    List<Hobby>? hobbies,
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
    bool? profileVisibility,
    bool? profileVerification,
    bool? newMatchNotification,
    bool? messageNotification,
    bool? pushNotification,
    bool? isProfileBoosted,
    List<String>? blockedUsers,
    List<String>? newConnectionList,
    String? introVideoUrl,
    SubscriptionPlan? subscriptionPlan,
    String? subscriptionStartDate,
    String? subscriptionEndDate,
    bool? isSubscriptionActive,
    int? profileVisitCount,
    int? totalLikesPerDay,
    int? totalSuperLikesPerDay,
    int? remainingLikes,
    int? remainingSuperLikes,
    String? ndisNumber,

  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      marketingOptIn: marketingOptIn ?? this.marketingOptIn,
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
      whatAreYouSearchingFor:
          whatAreYouSearchingFor ?? this.whatAreYouSearchingFor,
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
      profileVisibility: profileVisibility ?? this.profileVisibility,
      profileVerification: profileVerification ?? this.profileVerification,
      newMatchNotification: newMatchNotification ?? this.newMatchNotification,
      messageNotification: messageNotification ?? this.messageNotification,
      pushNotification: pushNotification ?? this.pushNotification,
      isProfileBoosted: isProfileBoosted ?? this.isProfileBoosted,
      blockedUsers: blockedUsers ?? List.from(this.blockedUsers),
      newConnectionList: newConnectionList ?? List.from(this.newConnectionList),
      introVideoUrl: introVideoUrl ?? this.introVideoUrl,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      subscriptionStartDate:
          subscriptionStartDate ?? this.subscriptionStartDate,
      // String date
      subscriptionEndDate: subscriptionEndDate ?? this.subscriptionEndDate,
      // String date
      isSubscriptionActive: isSubscriptionActive ?? this.isSubscriptionActive,
      profileVisitCount: profileVisitCount ?? this.profileVisitCount,
      totalLikesPerDay: totalLikesPerDay ?? this.totalLikesPerDay,
      totalSuperLikesPerDay: totalSuperLikesPerDay ?? this.totalSuperLikesPerDay,
      remainingLikes: remainingLikes ?? this.remainingLikes,
      remainingSuperLikes: remainingSuperLikes ?? this.remainingSuperLikes,
      ndisNumber: ndisNumber ?? this.ndisNumber, // Add NDIS field to copyWith

    );
  }
}

enum SubscriptionPlan {
  Basic,
  Gold,
  Platinum,
}

extension SubscriptionPlanExtension on SubscriptionPlan {
  String get name {
    switch (this) {
      case SubscriptionPlan.Basic:
        return "Basic";
      case SubscriptionPlan.Gold:
        return "Gold";
      case SubscriptionPlan.Platinum:
        return "Platinum";
    }
  }

  static SubscriptionPlan fromString(String plan) {
    switch (plan) {
      case "Basic":
        return SubscriptionPlan.Basic;
      case "Gold":
        return SubscriptionPlan.Gold;
      case "Platinum":
        return SubscriptionPlan.Platinum;
      default:
        return SubscriptionPlan.Basic; // Default to Basic
    }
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
//   final List<Hobby> hobbies;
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
//   final bool profileComplete;
//   final bool profileVisibility;
//   final bool profileVerification;
//   final bool newMatchNotification;
//   final bool messageNotification;
//   final bool pushNotification;
//   final bool isProfileBoosted;
//   final List<String> blockedUsers;
//   final List<String> newConnectionList;
//   final String introVideoUrl; // New intro video URL field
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
//     required this.whomToConnectWidth,
//     required this.whatAreYouSearchingFor,
//     required this.fcmToken,
//     required this.isOnCall,
//     required this.profilePhotoUrls,
//     required this.likedUsers,
//     required this.likedBy,
//     required this.superLike,
//     required this.superLikeBy,
//     required this.disLikedUsers,
//     required this.chatRoomsIdList,
//     required this.matchedUserList,
//     required this.profileComplete,
//     required this.profileVisibility,
//     required this.profileVerification,
//     required this.newMatchNotification,
//     required this.messageNotification,
//     required this.pushNotification,
//     required this.isProfileBoosted,
//     required this.blockedUsers,
//     required this.newConnectionList,
//     required this.introVideoUrl, // Initialize intro video URL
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
//       hobbies: List<Hobby>.from(
//           map['hobbies']?.map((hobbyMap) => Hobby.fromFirestore(hobbyMap)) ??
//               []),
//       height: map['height'] ?? '',
//       doYouSmoke: map['doYouSmoke'] ?? '',
//       doYouDrinkAlcohol: map['doYouDrinkAlcohol'] ?? '',
//       doYouExercise: map['doYouExercise'] ?? '',
//       yourDisabilityType: map['yourDisabilityType'] ?? '',
//       describeDisability: map['describeDisability'] ?? '',
//       whomToConnectWidth: map['whomToConnectWidth'] ?? '',
//       whatAreYouSearchingFor: map['whatAreYouSearchingFor'] ?? '',
//       fcmToken: map['fcmToken'] ?? '',
//       isOnCall: map['isOnCall'] ?? false,
//       profilePhotoUrls: List<String>.from(map['profilePhotoUrls'] ?? []),
//       profileComplete: map['profileComplete'] ?? false,
//       likedUsers: List<String>.from(map['likedUsers'] ?? []),
//       likedBy: List<String>.from(map['likedBy'] ?? []),
//       superLike: List<String>.from(map['superLike'] ?? []),
//       superLikeBy: List<String>.from(map['superLikeBy'] ?? []),
//       disLikedUsers: List<String>.from(map['disLikedUsers'] ?? []),
//       chatRoomsIdList: List<String>.from(map['chatRoomsIdList'] ?? []),
//       matchedUserList: List<String>.from(map['matchedUserList'] ?? []),
//       profileVisibility: map['profileVisibility'] ?? true,
//       profileVerification: map['profileVerification'] ?? false,
//       newMatchNotification: map['newMatchNotification'] ?? true,
//       messageNotification: map['messageNotification'] ?? true,
//       pushNotification: map['pushNotification'] ?? true,
//       isProfileBoosted: map['isProfileBoosted'] ?? false,
//       blockedUsers: List<String>.from(map['blockedUsers'] ?? []),
//       newConnectionList: List<String>.from(map['newConnectionList'] ?? []),
//       introVideoUrl: map['introVideoUrl'] ?? '', // Parse intro video URL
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
//       'hobbies': hobbies.map((hobby) => hobby.toMap()).toList(),
//       'height': height,
//       'doYouSmoke': doYouSmoke,
//       'doYouDrinkAlcohol': doYouDrinkAlcohol,
//       'doYouExercise': doYouExercise,
//       'yourDisabilityType': yourDisabilityType,
//       'describeDisability': describeDisability,
//       'whomToConnectWidth': whomToConnectWidth,
//       'whatAreYouSearchingFor': whatAreYouSearchingFor,
//       'fcmToken': fcmToken,
//       'isOnCall': isOnCall,
//       'profilePhotoUrls': profilePhotoUrls,
//       'profileComplete': profileComplete,
//       'likedUsers': likedUsers,
//       'likedBy': likedBy,
//       'superLike': superLike,
//       'superLikeBy': superLikeBy,
//       'disLikedUsers': disLikedUsers,
//       'chatRoomsIdList': chatRoomsIdList,
//       'matchedUserList': matchedUserList,
//       'profileVisibility': profileVisibility,
//       'profileVerification': profileVerification,
//       'newMatchNotification': newMatchNotification,
//       'messageNotification': messageNotification,
//       'pushNotification': pushNotification,
//       'isProfileBoosted': isProfileBoosted,
//       'blockedUsers': blockedUsers,
//       'newConnectionList': newConnectionList,
//       'introVideoUrl': introVideoUrl, // Add intro video URL to the map
//     };
//   }
//
//   // Add copyWith method
//   UserModel copyWith({
//     String? uid,
//     String? email,
//     String? phone,
//     String? name,
//     String? dob,
//     String? gender,
//     String? pronouns,
//     String? location,
//     String? religion,
//     String? whoAreYou,
//     List<Hobby>? hobbies,
//     String? height,
//     String? doYouSmoke,
//     String? doYouDrinkAlcohol,
//     String? doYouExercise,
//     String? yourDisabilityType,
//     String? describeDisability,
//     String? whomToConnectWidth,
//     String? whatAreYouSearchingFor,
//     String? fcmToken,
//     bool? isOnCall,
//     List<String>? profilePhotoUrls,
//     List<String>? likedUsers,
//     List<String>? likedBy,
//     List<String>? superLike,
//     List<String>? superLikeBy,
//     List<String>? disLikedUsers,
//     List<String>? chatRoomsIdList,
//     List<String>? matchedUserList,
//     bool? profileComplete,
//     bool? profileVisibility,
//     bool? profileVerification,
//     bool? newMatchNotification,
//     bool? messageNotification,
//     bool? pushNotification,
//     bool? isProfileBoosted,
//     List<String>? blockedUsers,
//     List<String>? newConnectionList,
//     String? introVideoUrl, // New parameter in copyWith
//   }) {
//     return UserModel(
//       uid: uid ?? this.uid,
//       email: email ?? this.email,
//       phone: phone ?? this.phone,
//       name: name ?? this.name,
//       dob: dob ?? this.dob,
//       gender: gender ?? this.gender,
//       pronouns: pronouns ?? this.pronouns,
//       location: location ?? this.location,
//       religion: religion ?? this.religion,
//       whoAreYou: whoAreYou ?? this.whoAreYou,
//       hobbies: hobbies ?? List.from(this.hobbies),
//       height: height ?? this.height,
//       doYouSmoke: doYouSmoke ?? this.doYouSmoke,
//       doYouDrinkAlcohol: doYouDrinkAlcohol ?? this.doYouDrinkAlcohol,
//       doYouExercise: doYouExercise ?? this.doYouExercise,
//       yourDisabilityType: yourDisabilityType ?? this.yourDisabilityType,
//       describeDisability: describeDisability ?? this.describeDisability,
//       whomToConnectWidth: whomToConnectWidth ?? this.whomToConnectWidth,
//       whatAreYouSearchingFor:
//       whatAreYouSearchingFor ?? this.whatAreYouSearchingFor,
//       fcmToken: fcmToken ?? this.fcmToken,
//       isOnCall: isOnCall ?? this.isOnCall,
//       profilePhotoUrls: profilePhotoUrls ?? List.from(this.profilePhotoUrls),
//       likedUsers: likedUsers ?? List.from(this.likedUsers),
//       likedBy: likedBy ?? List.from(this.likedBy),
//       superLike: superLike ?? List.from(this.superLike),
//       superLikeBy: superLikeBy ?? List.from(this.superLikeBy),
//       disLikedUsers: disLikedUsers ?? List.from(this.disLikedUsers),
//       chatRoomsIdList: chatRoomsIdList ?? List.from(this.chatRoomsIdList),
//       matchedUserList: matchedUserList ?? List.from(this.matchedUserList),
//       profileComplete: profileComplete ?? this.profileComplete,
//       profileVisibility: profileVisibility ?? this.profileVisibility,
//       profileVerification: profileVerification ?? this.profileVerification,
//       newMatchNotification: newMatchNotification ?? this.newMatchNotification,
//       messageNotification: messageNotification ?? this.messageNotification,
//       pushNotification: pushNotification ?? this.pushNotification,
//       isProfileBoosted: isProfileBoosted ?? this.isProfileBoosted,
//       blockedUsers: blockedUsers ?? List.from(this.blockedUsers),
//       newConnectionList:
//       newConnectionList ?? List.from(this.newConnectionList),
//       introVideoUrl: introVideoUrl ?? this.introVideoUrl, // Add intro video URL
//     );
//   }
// }
