import 'package:ability_amore/app/commanModels/privacy_policy_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class TermaAndCondationScreenController extends GetxController {
  var privacyPolicy = PrivacyPolicyModel(content: '', pageName: '', status: false).obs;
  RxBool isLoading = false.obs;


  // Fetch data from Firestore
  Future<void> fetchTermsAndCondation() async {
    try {
      isLoading.value = true;
      // Reference to Firestore document
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('cms')
          .doc('terms-condition') // Document ID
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
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchTermsAndCondation();
  }
}
