// import 'package:ability_amore/app/commanModels/userModel.dart';
// import 'package:ability_amore/app/global_controllers/globalUserController.dart';
// import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';
// import 'package:square_in_app_payments/in_app_payments.dart';
// import 'package:square_in_app_payments/models.dart';
//
// import '../../../commanModels/subscription_model.dart';
//
// class SubscriptionScreenController extends GetxController {
//   Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel
//   GlobalUserController userController = Get.find<GlobalUserController>();
//
//   @override
//   onInit() {
//     super.onInit();
//     fetchUserData();
//     fetchSubscriptions(); // auto fetch on init
//
//   }
//
//   RxList<SubscriptionModel> subscriptions = <SubscriptionModel>[].obs;
//   RxBool isLoading = false.obs;
//
//
//   Future<void> fetchSubscriptions() async {
//     try {
//       isLoading.value = true;
//       QuerySnapshot snapshot =
//       await FirebaseFirestore.instance.collection('subscriptions').get();
//
//       final List<SubscriptionModel> subs = snapshot.docs
//           .map((doc) => SubscriptionModel.fromFirestore(doc))
//           .toList();
//
//       subscriptions.assignAll(subs);
//     } catch (e) {
//       print("Error fetching subscriptions: $e");
//       subscriptions.clear();
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//
//
//   Future<void> fetchUserData() async {
//     userData.value = userController.currentUser.value;
//     bindCurrentUser();
//   }
//
//   void bindCurrentUser() {
//     ever(userController.currentUser, (user) {
//       userData.value = user;
//
//       userData.refresh();
//     });
//   }
//
//   Future<void> updateUserSubscription({
//     required SubscriptionPlan plan, // Enum for "basic", "gold", or "platinum"
//   }) async
//   {
//     // Get the current user's ID
//     final userId = userData.value?.uid;
//
//     try {
//       final now = DateTime.now();
//       final startDate = now;
//       final endDate = startDate.add(Duration(days: 30)); // 30 days from now
//
//       int totalLikesPerDay = 0;
//       int totalSuperLikesPerDay = 0;
//
//       // Assign likes and super likes per plan
//       switch (plan) {
//         case SubscriptionPlan.Basic:
//           totalLikesPerDay = 2;
//           totalSuperLikesPerDay = 0;
//           break;
//         case SubscriptionPlan.Gold:
//           totalLikesPerDay = 3;
//           totalSuperLikesPerDay = 0;
//           break;
//         case SubscriptionPlan.Platinum:
//           totalLikesPerDay = 1000000; // Use a large number for unlimited likes
//           totalSuperLikesPerDay = 5; // Adjust as per your plan for platinum
//           boostUserProfile();
//           break;
//       }
//
//       // Create a reference to the user's Firestore document
//       final userRef =
//           FirebaseFirestore.instance.collection('users').doc(userId);
//
//       // Update the user's subscription details
//       await userRef.update({
//         'subscriptionPlan': plan.name,
//         // Store the plan as a string
//         'subscriptionStartDate': startDate.toIso8601String(),
//         'subscriptionEndDate': endDate.toIso8601String(),
//         'isSubscriptionActive': true,
//         'totalLikesPerDay': totalLikesPerDay,
//         'totalSuperLikesPerDay': totalSuperLikesPerDay,
//         'remainingLikes': totalLikesPerDay,
//         // Reset remaining likes to max
//         'remainingSuperLikes': totalSuperLikesPerDay,
//         // Reset remaining super likes to max
//       });
//
//       Get.find<GlobalUserController>().loadCurrentUser();
//       Get.find<HomeController>().initializeSwipeItems();
//
//       print("✅ Subscription updated successfully!");
//     } catch (e) {
//       print("❌ Error updating subscription: $e");
//     }
//   }
//
//   Future<void> boostUserProfile() async {
//     final firestore = FirebaseFirestore.instance;
//     final auth = FirebaseAuth.instance;
//
//     // Get the current user's ID
//     final userId = userData.value?.uid;
//
//     if (userId == null) {
//       throw Exception("No user is logged in");
//     }
//
//     // Check if the user is already boosted
//     final boostedDoc =
//         await firestore.collection('boosted_profiles').doc(userId).get();
//
//     if (boostedDoc.exists) {
//       // User is already boosted, don't allow boosting again
//       print("Profile is already boosted.");
//       return;
//     }
//
//     // Add to boosted_profiles collection with purchase timestamp
//     final purchaseTimestamp = DateTime.now();
//
//     await firestore.collection('boosted_profiles').doc(userId).set({
//       'userId': userId,
//       'purchaseTimestamp': purchaseTimestamp, // Add the timestamp
//     });
//
//     // Update isProfileBoost in users collection
//     await firestore.collection('users').doc(userId).update({
//       'isProfileBoost': true,
//     });
//
//     print("Profile boosted successfully.");
//   }
//
//
//
//
//   void startCardPayment({required SubscriptionPlan plan, required double amount}) {
//     InAppPayments.startCardEntryFlow(
//       onCardNonceRequestSuccess: (CardDetails result) async {
//         try {
//           // Simulate payment success (normally you'd send this nonce to your backend)
//           print("✅ Payment nonce received: ${result.nonce}");
//
//           // Optional: Log payment to Firestore
//           await FirebaseFirestore.instance.collection('payments').add({
//             'userId': userData.value?.uid,
//             'plan': plan.name,
//             'amount': amount,
//             'timestamp': DateTime.now(),
//             'status': 'success',
//             'paymentMethod': 'card',
//             'nonce': result.nonce,
//           });
//
//           // Complete UI flow and update user subscription
//           InAppPayments.completeCardEntry(onCardEntryComplete: () {
//             updateUserSubscription(plan: plan);
//           });
//         } catch (e) {
//           print("❌ Payment failed: $e");
//           InAppPayments.showCardNonceProcessingError("Payment failed. Try again.");
//         }
//       },
//       onCardEntryCancel: () {
//         print("❌ User cancelled payment");
//       },
//     );
//   }
//
// }
