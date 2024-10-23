class Hobby {
  final String hobbiesName;
  final bool active;
  final String id;
  final String url;

  Hobby({
    required this.hobbiesName,
    required this.active,
    required this.id,
    required this.url,
  });

  // Factory method to create a Hobby from Firebase data
  factory Hobby.fromFirestore(Map<String, dynamic> map) {
    return Hobby(
      hobbiesName: map['HobbiesName'] ?? '',
      active: map['active'] ?? false,
      id: map['id'] ?? '',
      url: map['url'] ?? '',
    );
  }
}