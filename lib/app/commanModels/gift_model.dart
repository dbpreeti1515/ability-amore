class GiftModel {
  final bool active;
  final String id;
  final String imageUrl;

  GiftModel({
    required this.active,
    required this.id,
    required this.imageUrl,
  });

  // Factory method to create a Gift from Firestore data
  factory GiftModel.fromFirestore(Map<String, dynamic> map) {
    return GiftModel(
      active: map['active'] ?? false,
      id: map['id'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
    );
  }

  // Convert Gift to a Map for Firestore storage
  Map<String, dynamic> toMap() {
    return {
      'active': active,
      'id': id,
      'imageUrl': imageUrl,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GiftModel && other.id == id; // Compare based on unique id
  }

  // Override hashCode to be consistent with the equality
  @override
  int get hashCode => id.hashCode;
}
