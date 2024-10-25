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

  // Factory method to create a Hobby from Firestore data
  factory Hobby.fromFirestore(Map<String, dynamic> map) {
    return Hobby(
      hobbiesName: map['HobbiesName'] ?? '',
      active: map['active'] ?? false,
      id: map['id'] ?? '',
      url: map['url'] ?? '',
    );
  }

  // Convert Hobby to a Map
  Map<String, dynamic> toMap() {
    return {
      'HobbiesName': hobbiesName,
      'active': active,
      'id': id,
      'url': url,
    };
  }
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Hobby &&
        other.hobbiesName == hobbiesName &&
        other.id == id; // Compare based on unique id and hobby name
  }

  // Override hashCode to be consistent with the equality
  @override
  int get hashCode => hobbiesName.hashCode ^ id.hashCode;
}
