import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionModel {
  final String id;
  final List<dynamic> description;
  final String like;
  final String price;
  final bool status;
  final String superLike;
  final String type;

  SubscriptionModel({
    required this.id,
    required this.description,
    required this.like,
    required this.price,
    required this.status,
    required this.superLike,
    required this.type,
  });

  factory SubscriptionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SubscriptionModel(
      id: doc.id,
      description: data['description'] ?? [],
      like: data['like'] ?? '0',
      price: data['price'] ?? '0',
      status: data['status'] ?? false,
      superLike: data['superLike'] ?? '0',
      type: data['type'] ?? '',
    );
  }
}

