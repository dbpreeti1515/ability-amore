import 'dart:convert';

import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
// import 'package:square_in_app_payments/in_app_payments.dart';
// import 'package:square_in_app_payments/models.dart';

import '../../../commanModels/subscription_model.dart';
import '../../../data/services/stripe_service.dart';

class SubscriptionScreenController extends GetxController {
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel
  final GlobalUserController userController = Get.find<GlobalUserController>();

  RxList<SubscriptionModel> subscriptions = <SubscriptionModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
    fetchSubscriptions();
    bindCurrentUser();
  }

  Future<void> fetchSubscriptions() async {
    try {
      isLoading.value = true;
      QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('subscriptions').get();

      final List<SubscriptionModel> subs = snapshot.docs
          .map((doc) => SubscriptionModel.fromFirestore(doc))
          .toList();

      subscriptions.assignAll(subs);
    } catch (e, st) {
      print("Error fetching subscriptions: $e\n$st");
      subscriptions.clear();
      MySnackBar.showError(message: "Failed to load subscriptions");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;
  }

  void bindCurrentUser() {
    ever(userController.currentUser, (user) {
      userData.value = user;
      userData.refresh();
    });
  }

  Future<void> updateUserSubscription({
    required SubscriptionPlan plan,
  }) async {
    final userId = userData.value?.uid;
    if (userId == null) {
      print("User ID is null. Cannot update subscription.");
      MySnackBar.showError(message: "User not logged in");

      return;
    }

    try {
      final now = DateTime.now();
      final startDate = now;
      final endDate = startDate.add(const Duration(days: 30));

      int totalLikesPerDay = 0;
      int totalSuperLikesPerDay = 0;

      switch (plan) {
        case SubscriptionPlan.Basic:
          totalLikesPerDay = 2;
          totalSuperLikesPerDay = 0;
          break;
        case SubscriptionPlan.Gold:
          totalLikesPerDay = 3;
          totalSuperLikesPerDay = 0;
          break;
        case SubscriptionPlan.Platinum:
          totalLikesPerDay = 1000000;
          totalSuperLikesPerDay = 5;
          await boostUserProfile();
          break;
      }

      final userRef = FirebaseFirestore.instance.collection('users').doc(userId);

      await userRef.update({
        'subscriptionPlan': plan.name,
        'subscriptionStartDate': startDate.toIso8601String(),
        'subscriptionEndDate': endDate.toIso8601String(),
        'isSubscriptionActive': true,
        'totalLikesPerDay': totalLikesPerDay,
        'totalSuperLikesPerDay': totalSuperLikesPerDay,
        'remainingLikes': totalLikesPerDay,
        'remainingSuperLikes': totalSuperLikesPerDay,
      });

      // Refresh current user and UI states
      await Get.find<GlobalUserController>().loadCurrentUser();
      Get.find<HomeController>().initializeSwipeItems();
      MySnackBar.showSuccess(message: "Subscription updated successfully!");

      print("✅ Subscription updated successfully!");
    } catch (e, st) {
      print("❌ Error updating subscription: $e\n$st");
      MySnackBar.showError(message: "Failed to update subscription.");

    }
  }

  Future<void> boostUserProfile() async {
    final userId = userData.value?.uid;
    if (userId == null) {
      MySnackBar.showError(message: "No logged-in user found for boosting.");

      throw Exception("No user logged in");
    }

    final firestore = FirebaseFirestore.instance;

    final boostedDoc = await firestore.collection('boosted_profiles').doc(userId).get();
    if (boostedDoc.exists) {
      print("Profile already boosted.");
      return;
    }

    final purchaseTimestamp = DateTime.now();

    await firestore.collection('boosted_profiles').doc(userId).set({
      'userId': userId,
      'purchaseTimestamp': purchaseTimestamp,
    });

    await firestore.collection('users').doc(userId).update({
      'isProfileBoost': true,
    });
    MySnackBar.showSuccess(message: "Profile boosted successfully");

    print("Profile boosted successfully.");
  }


  RxBool isSubscriptionLoading = false.obs;
  Future<void> handlePayment(BuildContext context, String amount,
      String currency, String planId,      SubscriptionPlan plan,
      ) async
  {
    isSubscriptionLoading.value = true;

    try {

      final success = await StripePaymentService.instance.makePayment(
        amount: amount,
        currency: currency,
        planId: planId,
        context: context,
      );
      if (success) {

        MySnackBar.showSuccess(
            title: "Success",
            message: "Payment successful",
        );
        updateUserSubscription(plan: plan);
        await Future.delayed(Duration(seconds: 1));
        // getSubscription();


      }
    } catch (e) {
      MySnackBar.showToast(message: 'Payment failed.');
    } finally {
      isSubscriptionLoading.value = false;
    }
  }




//   Future<void> makeSquarePayment({
//     required double amount,
//     required String currency,
//     required BuildContext context,
//     required SubscriptionPlan plan,
//   }) async
//   {
//     if (userData.value?.uid == null) {
//       MySnackBar.showError(message: "User not logged in..");
//
//       return;
//     }
//     try {
//       await InAppPayments.setSquareApplicationId("sandbox-sq0idb-11OoeaXjEtl0LzGyw0mttw");
//
//       await InAppPayments.startCardEntryFlow(
//         onCardNonceRequestSuccess: (CardDetails details) async {
//           try {
//             _showSnackBar(context, 'Processing payment...');
//
//             bool success = await sendPaymentToBackend(
//               userId: userData.value!.uid,
//               nonce: details.nonce,
//               amount: amount,
//               currency: currency,
//               plan: plan,
//               context: context,
//             );
//
// print(success);
// print("✅ Payment nonce: $details");
//             if (success) {
//               await InAppPayments.completeCardEntry(onCardEntryComplete: () {
//                 MySnackBar.showSuccess(message: "Payment processed successfully!");
//                 // _showDialog(context, 'Payment Successful', 'Your payment was processed successfully!');
//               });
//             } else {
//               await InAppPayments.showCardNonceProcessingError('Payment failed on server.');
//               MySnackBar.showError(message: "Payment failed on server.");
//               // _showDialog(context, 'Payment Failed', 'There was an issue processing your payment.');
//             }
//           } catch (error) {
//             await InAppPayments.showCardNonceProcessingError('Payment processing error.');
//             MySnackBar.showError(message: "Payment processing error.");
//             // _showDialog(context, 'Error', 'An error occurred during payment processing.');
//             print("Payment processing error: $error");
//           }
//         },
//         onCardEntryCancel: () {
//           MySnackBar.showError(message: "Payment canceled.");
//           // _showSnackBar(context, 'Payment canceled.');
//         },
//         collectPostalCode: false,
//       );
//     } catch (e) {
//       MySnackBar.showError(message: "Error initializing payment: $e");
//       // _showSnackBar(context, 'Error initializing payment: $e');
//     }
//   }


//   Future<bool> sendPaymentToBackend({
//     required String userId,
//     required String nonce,
//     required double amount,
//     required String currency,
//     required SubscriptionPlan plan,
//     required BuildContext context,
//   }) async
//   {
//     try {
//       print("✅ Payment nonce: $nonce");
//       final now = DateTime.now();
//       final paymentId = 'payment_${now.millisecondsSinceEpoch}';
//
//       final firestore = FirebaseFirestore.instance;
// print("!!!!!!!!!!!!!!!!!");
//       DocumentReference paymentDocRef = await firestore.collection('payments').add({
//         'userId': userId,
//         'paymentId': paymentId,
//         'nonce': nonce,
//         'amount': amount,
//         'currency': currency,
//         'plan': plan.name,
//         'status': 'pending',
//         'createdAt': now.toIso8601String(),
//       });
//
//       // final response = await startPayment(context, nonce, amount, currency, paymentId);
//
//       if (response.statusCode == 200) {
//         await firestore
//             .collection('payments')
//             .doc(paymentDocRef.id) // Optionally update with returned doc id
//             .update({'status': 'success'});
//         await updateUserSubscription(plan: plan);
//         return true;
//       } else {
//         await firestore
//             .collection('payments')
//             .doc(paymentDocRef.id) // update with correct id
//             .update({'status': 'failed'});
//
//         _showDialog(context, 'Payment Failed', 'Failed to process the payment. Please try again.\n${response.body}');
//         return false;
//       }
//     } catch (e, st) {
//       print('❌ Error processing payment in backend: $e\n$st');
//       _showDialog(context, 'Payment Error', 'An error occurred while processing payment.');
//       return false;
//     }
//   }

  // Future<http.Response> startPayment(
  //     BuildContext context, String nonce, double amount, String currency, String idempotencyKey)
  // {
  //   const accessToken = "EAAAl1N8poNx7QLuj6uYD9-8o-LtV3DjYl8doc1HaVY72fHQGVwPtyqiMZNijiCj";
  //
  //   return http.post(
  //     Uri.parse('https://connect.squareupsandbox.com/v2/payments'), // Sandbox endpoint
  //     headers: {
  //       'Authorization': 'Bearer $accessToken',
  //       'Content-Type': 'application/json',
  //     },
  //     body: json.encode({
  //       'idempotency_key': idempotencyKey,
  //       'amount_money': {'amount': amount.toInt(), 'currency': currency},
  //       'source_id': nonce,
  //     }),
  //   );
  //
  // }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _showDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}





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
//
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
//   Future<void> makeSquarePayment({required double amount, required String currency, required BuildContext context,  required SubscriptionPlan plan}) async {
//     try {
//       // Initialize Square SDK
//       await InAppPayments.setSquareApplicationId("sandbox-sq0idb-11OoeaXjEtl0LzGyw0mttw");
//
//       // Start Card Entry UI flow
//       await InAppPayments.startCardEntryFlow(
//         onCardNonceRequestSuccess: (CardDetails details) async {
//           try {
//             // Show processing snackbar
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Processing payment...')),
//             );
//
//             // Send nonce, amount, currency to backend
//             bool success = await sendPaymentToBackend(
//               userId: userData.value!.uid,
//               nonce: details.nonce,
//               amount: amount,
//               currency: currency,
//               plan: plan,
//               context: context
//             );
//             if (success) {
//               await InAppPayments.completeCardEntry(
//                   onCardEntryComplete: () {
//                     _showDialog('Payment Successful', 'Your payment was processed successfully.',context);
//                   });
//             } else {
//               await InAppPayments.showCardNonceProcessingError('Payment failed on server.');
//               _showDialog('Payment Failed', 'There was an issue processing your payment.',context);
//             }
//           } catch (e) {
//             await InAppPayments.showCardNonceProcessingError('Payment processing error.');
//             _showDialog('Error', 'An error occurred during payment processing.',context);
//           }
//         },
//         onCardEntryCancel: () {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Payment canceled.')),
//           );
//         },
//         collectPostalCode: false,
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error initializing payment: ${e.toString()}')),
//       );
//     }
//   }
//
//   Future<bool> sendPaymentToBackend({
//     required String userId,
//     required String nonce,
//     required double amount,
//     required String currency,
//     required SubscriptionPlan plan,
//     required BuildContext context,
//   }) async
//   {
//     try {
//       print("✅ Payment nonce: $nonce");
//       final now = DateTime.now();
//
//       // Simulate or implement your Square payment transaction via server here
//       // For demonstration, we consider payment is successful and create a paymentId
//       final String paymentId = 'payment_${now.millisecondsSinceEpoch}';
//
//       final FirebaseFirestore firestore = FirebaseFirestore.instance;
//
//       // Store payment details in a new "payments" collection with user reference
//       await firestore.collection('payments').add({
//         'userId': userId,
//         'paymentId': paymentId,
//         'nonce': nonce,
//         'amount': amount,
//         'currency': currency,
//         'plan': plan.name,
//         'status': 'success',
//         'createdAt': now.toIso8601String(),
//       });
//
//       startPayment(context, nonce, amount, currency, paymentId);
//
//       // Update user subscription after successful payment
//       // await updateUserSubscription(plan: plan);
//
//       return true;
//     } catch (e) {
//       print('❌ Error processing payment in backend: $e');
//       return false;
//     }
//   }
//
//   Future<void> startPayment(BuildContext context, String nonce, double amount, String currency, String idempotencyKey) async {
//     try {
//       String accessToken = "EAAAl1N8poNx7QLuj6uYD9-8o-LtV3DjYl8doc1HaVY72fHQGVwPtyqiMZNijiCj";
//
//
//
//       final response = await http.post(
//         Uri.parse('https://connect.squareupsandbox.com/v2/payments'), // Correct endpoint
//         headers: {
//           'Authorization': 'Bearer $accessToken', // Use your correct token
//           'Content-Type': 'application/json',
//         },
//
//         body: json.encode({
//           'idempotency_key': idempotencyKey,
//           'amount_money': {
//             'amount': amount.toInt(),
//             'currency': currency,
//           },
//           'source_id': nonce,
//         }),
//       );
//
//
//
//       print('Response Body: ${response.body}');
//       print('Response Status Code: ${response.statusCode}');
//
//       if (response.statusCode == 200) {
//         // Payment was successful
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Payment Successful'),
//             content: Text('Your payment has been processed successfully!'),
//           ),
//         );
//       } else {
//         // Handle failure
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Payment Failed'),
//             content: Text('Failed to process the payment! Please try again.'),
//           ),
//         );
//       }
//     } catch (e) {
//       print('Error: $e');
//     }
//   }
//   void _showDialog(String title, String message, BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(ctx).pop();
//             },
//             child: const Text('OK'),
//           )
//         ],
//       ),
//     );
//   }
//
//
// // Future<void> makeSquarePayment() async {
//   //   // Step 1: Initialize with your Square Application ID
//   //   await InAppPayments.setSquareApplicationId("sandbox-sq0idb-11OoeaXjEtl0LzGyw0mttw");
//   //
//   //
//   //
//   //   // Step 3: Start card entry UI
//   //   await InAppPayments.startCardEntryFlow(
//   //     onCardNonceRequestSuccess: (CardDetails details) async {
//   //       // Step 4: Get nonce and send to backend for charging
//   //       // await sendNonceToBackend(details.nonce);
//   //
//   //       // Step 5: Dismiss the Square UI
//   //       await InAppPayments.completeCardEntry(
//   //         onCardEntryComplete: () {
//   //           print('Payment complete!');
//   //         },
//   //       );
//   //     },
//   //     onCardEntryCancel: () {
//   //       print('Payment canceled by user.');
//   //     },
//   //     collectPostalCode: false,
//   //   );
//   // }
//
// }
