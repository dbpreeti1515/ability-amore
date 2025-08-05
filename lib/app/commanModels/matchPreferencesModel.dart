class MatchPreferenceModel {
  final String minAgeRange;
  final String maxAgeRange;
  final String distanceRange;
  final String gender;
  final String searchingFor; // What the user is searching for (relationship, friendship, etc.)
  final String heightFormat;
  final String smoking;
  final String alcohol;
  final String exercise;
  final String disability;
  final bool isGlobalSearch; // New field for global search

  MatchPreferenceModel({
    required this.minAgeRange,
    required this.maxAgeRange,
    required this.distanceRange,
    required this.gender,
    required this.searchingFor,
    required this.heightFormat,
    required this.smoking,
    required this.alcohol,
    required this.exercise,
    required this.disability,
    required this.isGlobalSearch,
  });

  // Convert MatchPreferenceModel to a Map to store in Firestore
  Map<String, dynamic> toMap() {
    return {
      'minAgeRange': minAgeRange,
      'maxAgeRange': maxAgeRange,
      'distanceRange': distanceRange,
      'gender': gender,
      'searchingFor': searchingFor,
      'heightFormat': heightFormat,
      'smoking': smoking,
      'alcohol': alcohol,
      'exercise': exercise,
      'disability': disability,
      'isGlobalSearch': isGlobalSearch,
    };
  }

  // Convert a Map to a MatchPreferenceModel object
  factory MatchPreferenceModel.fromMap(Map<String, dynamic> map) {
    return MatchPreferenceModel(
      minAgeRange: map['minAgeRange'],
      maxAgeRange: map['maxAgeRange'],
      distanceRange: map['distanceRange'],
      gender: map['gender'],
      searchingFor: map['searchingFor'],
      heightFormat: map['heightFormat'],
      smoking: map['smoking'],
      alcohol: map['alcohol'],
      exercise: map['exercise'],
      disability: map['disability'],
      isGlobalSearch: map['isGlobalSearch'] ?? false,
    );
  }

  // CopyWith method for immutability and to easily modify fields
  MatchPreferenceModel copyWith({
    String? minAgeRange,
    String? maxAgeRange,
    String? distanceRange,
    String? gender,
    String? searchingFor,
    String? heightFormat,
    String? smoking,
    String? alcohol,
    String? exercise,
    String? disability,
    bool? isGlobalSearch,
  }) {
    return MatchPreferenceModel(
      minAgeRange: minAgeRange ?? this.minAgeRange,
      maxAgeRange: maxAgeRange ?? this.maxAgeRange,
      distanceRange: distanceRange ?? this.distanceRange,
      gender: gender ?? this.gender,
      searchingFor: searchingFor ?? this.searchingFor,
      heightFormat: heightFormat ?? this.heightFormat,
      smoking: smoking ?? this.smoking,
      alcohol: alcohol ?? this.alcohol,
      exercise: exercise ?? this.exercise,
      disability: disability ?? this.disability,
      isGlobalSearch: isGlobalSearch ?? this.isGlobalSearch,
    );
  }
}

// class MatchPreferenceModel {
//   final String minAgeRange;
//   final String maxAgeRange;
//   final String distanceRange;
//   final String gender;
//   final String searchingFor; // What the user is searching for (relationship, friendship, etc.)
//   final String heightFormat;
//   final String smoking;
//   final String alcohol;
//   final String exercise;
//   final String disability;
//   final bool isGlobalSearch; // New field for global search
//
//   MatchPreferenceModel({
//     required this.minAgeRange,
//     required this.maxAgeRange,
//     required this.distanceRange,
//     required this.gender,
//     required this.searchingFor,
//     required this.heightFormat,
//     required this.smoking,
//     required this.alcohol,
//     required this.exercise,
//     required this.disability,
//     required this.isGlobalSearch, // New field initialization
//   });
//
//   // Convert MatchPreferenceModel to a Map to store in Firestore
//   Map<String, dynamic> toMap() {
//     return {
//       'minAgeRange': minAgeRange,
//       'maxAgeRange': maxAgeRange,
//       'distanceRange': distanceRange,
//       'gender': gender,
//       'searchingFor': searchingFor,
//       'heightFormat': heightFormat,
//       'smoking': smoking,
//       'alcohol': alcohol,
//       'exercise': exercise,
//       'disability': disability,
//       'isGlobalSearch': isGlobalSearch, // New field added to map
//     };
//   }
//
//   // Convert a Map to a MatchPreferenceModel object
//   factory MatchPreferenceModel.fromMap(Map<String, dynamic> map) {
//     return MatchPreferenceModel(
//       minAgeRange: map['minAgeRange'],
//       maxAgeRange: map['maxAgeRange'],
//       distanceRange: map['distanceRange'],
//       gender: map['gender'],
//       searchingFor: map['searchingFor'],
//       heightFormat: map['heightFormat'],
//       smoking: map['smoking'],
//       alcohol: map['alcohol'],
//       exercise: map['exercise'],
//       disability: map['disability'],
//       isGlobalSearch: map['isGlobalSearch'] ?? false, // Default to false if not present
//     );
//   }
// }
