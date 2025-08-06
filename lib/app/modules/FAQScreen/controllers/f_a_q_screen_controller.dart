
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class FAQScreenController extends GetxController {
  // List to manage the state of the expanded tiles
  var expandedTile = <bool>[].obs;

  // List to hold the fetched FAQs
  var faqs = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFAQs();
  }

  // Method to fetch FAQs from Firestore
  void fetchFAQs() async {
    final querySnapshot = await FirebaseFirestore.instance.collection('faqs').get();

    // Convert fetched data to a list of maps
    faqs.value = querySnapshot.docs.map((doc) {
      return {
        'question': doc['question'],
        'answer': doc['answer'],
        'createdAt': doc['createdAt'],
        'updatedAt': doc['updatedAt'],
        'status': doc['status'],
      };
    }).toList();

    // Initialize expandedTile with the same length as faqs
    expandedTile.value = List.generate(faqs.length, (index) => false);
  }

  // Method to toggle the expanded state of a tile
  void toggleTile(int index) {
    print(index);
    expandedTile[index] = !expandedTile[index];
    expandedTile.refresh();
  }
}

// import 'package:get/get.dart';
//
// class FAQScreenController extends GetxController {
//   // List to manage the state of the expanded tiles
//   var expandedTile = [false, false, false, false].obs;
//
//   // Method to toggle the expanded state of a tile
//   void toggleTile(int index) {
//     expandedTile[index] = !expandedTile[index];
//   }
// }
