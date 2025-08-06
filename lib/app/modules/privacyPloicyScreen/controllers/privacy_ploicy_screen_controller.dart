import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../commanModels/privacy_policy_model.dart';  // Assuming PrivacyPolicyModel is in this path

class PrivacyPloicyScreenController extends GetxController {
  var privacyPolicy = PrivacyPolicyModel(content: '', pageName: '', status: false).obs;
RxBool isLoading = false.obs;
  // Fetch data from Firestore
  Future<void> fetchPrivacyPolicy() async {
    try {
      isLoading.value = true;
      // Reference to Firestore document
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('cms')
          .doc('privacy-policy') // Document ID
          .get();

      if (snapshot.exists) {
        // Convert Firestore data to PrivacyPolicyModel
        var policy = PrivacyPolicyModel.fromMap(snapshot.data() as Map<String, dynamic>);
        privacyPolicy.value = policy;  // Update the controller with fetched data
        print(privacyPolicy.value);
        print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      } else {
        print('No privacy policy found');
      }
      isLoading.value = false;
    } catch (e) {
      print('Error fetching privacy policy: $e');
      isLoading.value = false;

    }
  }
}

// import 'package:ability_amore/app/commanModels/userModel.dart';
// import 'package:ability_amore/app/global_controllers/globalUserController.dart';
// import 'package:get/get.dart';
//
// class PrivacyPloicyScreenController extends GetxController {
//
//
// }
