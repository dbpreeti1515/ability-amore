class MatchPreferenceModel {
  final String  minAgeRange;
  final String maxAgeRange;
  final String distanceRange;
  final String gender;
  final String searchingFor; // What the user is searching for (relationship, friendship, etc.)
  final String heightFormat;
  final String smoking;
  final String alcohol;
  final String exercise;
  final String disability;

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
    );
  }
}
