class PrivacyPolicyModel {
  final String content;
  final String pageName;
  final bool status;

  PrivacyPolicyModel({
    required this.content,
    required this.pageName,
    required this.status,
  });

  // Factory constructor to create the model from Firestore data
  factory PrivacyPolicyModel.fromMap(Map<String, dynamic> map) {
    return PrivacyPolicyModel(
      content: map['content'] ?? '',
      pageName: map['pageName'] ?? '',
      status: map['status'] ?? false,
    );
  }

  // Method to convert the model into a map (for saving in Firestore)
  Map<String, dynamic> toMap() {
    return {
      'content': content,
      'pageName': pageName,
      'status': status,
    };
  }
}
