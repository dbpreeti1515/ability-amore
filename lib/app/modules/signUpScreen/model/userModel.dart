class UserModel {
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
  final List<String> profilePhotoUrls;
  final bool profileComplete; // Add profile completion status

  UserModel({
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
    required this.profileComplete, // Initialize profileComplete
  });

  // Convert UserModel to a Map
  Map<String, dynamic> toMap() {
    return {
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
      'profilePhotoUrls': profilePhotoUrls,
      'profileComplete': profileComplete, // Save profile completion status
    };
  }
}
