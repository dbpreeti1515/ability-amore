import 'dart:convert';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;


import '../../utils/constants/stripe_keys.dart';


class StripePaymentService {
  // Singleton pattern
  StripePaymentService._privateConstructor();

  static final StripePaymentService instance =
      StripePaymentService._privateConstructor();

  // final AuthRepo authRepo = AuthRepo();

  // Create payment intent on Stripe server
  Future<Map<String, dynamic>> createPaymentIntent({
    required String amount,
    required String currency,
  }) async {
    final body = {
      'amount': calculateAmount(amount),
      'currency': currency,
      'payment_method_types[]': 'card',
    };

    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        body: body,
        headers: {
          'Authorization': "Bearer $stripeSecretKey",
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to create payment intent: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating payment intent: $e');
    }
  }

  // Convert amount string to integer cents (Stripe expects integer amount)
  String calculateAmount(String amount) {
    final intAmount = (double.tryParse(amount) ?? 0) * 100;
    return intAmount.toInt().toString();
  }

  // Initialize payment sheet
  Future<void> initPaymentSheet({
    required String clientSecret,
    String merchantDisplayName = 'Trimify Fitness',
    BuildContext? context,
  }) async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: merchantDisplayName,
          googlePay: PaymentSheetGooglePay(merchantCountryCode: 'US'),
          style: ThemeMode.system,
        ),
      );
    } catch (e) {
      if (context != null) {
        _showErrorDialog(context, 'Failed to initialize payment sheet: $e');
      }
      rethrow;
    }
  }

  // Present payment sheet and handle payment result
  Future<bool> presentPaymentSheet({
    required String paymentIntentId,
    required String clientSecret,
    required String planId,
    required String amount,
    required String currency,
    required BuildContext context,
  }) async {
    try {
      await Stripe.instance.presentPaymentSheet(
        options: PaymentSheetPresentOptions(),
      );

      // Add transaction info to your database after successful payment
      await addTransactionToDatabase(
        transactionId: paymentIntentId,
        amount: amount,
        currency: currency,
        status: 'success',
        planId: planId,
      );

      if (context.mounted) {
        // AppSnackBar.showSnackbar(context: context, title: "Success", message: "Payment successful",type: SnackbarType.success);

        // _showSuccessDialog(context, 'Payment Successful!');
      }
      return true;
    } on StripeException catch (e) {
      debugPrint('Stripe error: ${e.error.localizedMessage}');

      if (e.error.localizedMessage == 'The payment flow has been canceled' ||
          e.error.localizedMessage == 'The payment has been canceled') {
        MySnackBar.showToast(
            message: e.error.localizedMessage ?? 'Something went wrong');
      } else {
        await addTransactionToDatabase(
          transactionId: paymentIntentId,
          amount: amount,
          currency: currency,
          status: 'failed',
          planId: planId,
        );
      }
      return false;
    } catch (e) {
      await addTransactionToDatabase(
        transactionId: paymentIntentId,
        amount: amount,
        currency: currency,
        status: 'failed',
        planId: planId,
      ); // _showErrorDialog(context, 'Payment error occurred. Please try again.');
      return false;
    }
  }

  // Add transaction details to your backend/database

  Future<void> addTransactionToDatabase({
    required String transactionId,
    required String amount,
    required String currency,
    required String status,
    required String planId,
  }) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;

      // Keep one doc per transactionId; update if re-run
      final docRef =
      FirebaseFirestore.instance.collection('payments').doc(transactionId);

      await docRef.set({
        'transactionId': transactionId,
        'userId': uid,                        // nullable if not signed in
        'planId': planId,
        'amount': double.tryParse(amount) ?? 0.0,  // store as number
        'currency': currency.toUpperCase(),
        'status': status,                     // 'success' | 'failed'
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),

      }, SetOptions(merge: true));

      debugPrint('Transaction saved to Firestore: $transactionId ($status)');
    } catch (e) {
      debugPrint('Error saving transaction to Firestore: $e');
      // You may want to surface this to the UI/logging service
    }
  }
  // Future<void> addTransactionToDatabase({
  //   required String transactionId,
  //   required String amount,
  //   required String currency,
  //   required String status,
  //   required String planId,
  // }) async
  // {
  //   try {
  //     final body = {
  //       'plan_id': planId,
  //       'transaction_id': transactionId,
  //       'amount': amount,
  //       'currency': currency,
  //       'status': status,
  //     };
  //
  //     final response = await authRepo.addTransaction(body);
  //
  //     if (response == null || response['success'] != true) {
  //       print('Add transaction failed: $response');
  //       print("############################");
  //       // throw Exception('Failed to save transaction.');
  //     }
  //
  //     debugPrint('Transaction saved successfully.');
  //   } catch (e) {
  //     debugPrint('Error saving transaction: $e');
  //     // Optional: rethrow or handle error as needed
  //   }
  // }

  // Wrapper dialog for errors
  void _showErrorDialog(BuildContext context, String message) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Payment Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // Wrapper dialog for success
  void _showSuccessDialog(BuildContext context, String message) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.check_circle, color: Colors.green, size: 100),
            SizedBox(height: 10),
            Text('Payment Successful!'),
          ],
        ),
      ),
    );
  }

  // Master method to call from UI/controller
  Future<bool> makePayment({
    required String amount,
    required String currency,
    required String planId,
    required BuildContext context,
  }) async {
    try {
      final paymentIntentData =
          await createPaymentIntent(amount: amount, currency: currency);

      final clientSecret = paymentIntentData['client_secret'] as String?;
      final paymentIntentId = paymentIntentData['id'] as String?;

      if (clientSecret == null || paymentIntentId == null) {
        throw Exception('Invalid payment intent data.');
      }

      await initPaymentSheet(clientSecret: clientSecret, context: context);

      final success = await presentPaymentSheet(
        paymentIntentId: paymentIntentId,
        clientSecret: clientSecret,
        planId: planId,
        amount: amount,
        currency: currency,
        context: context,
      );

      return success;
    } catch (e) {
      debugPrint('Payment failed: $e');
      if (context.mounted) {
        _showErrorDialog(context, 'Payment failed: $e');
      }
      return false;
    }
  }
}

// class StripePaymentService {
//   static Map<String, dynamic>? paymentIntentClientSecret;
//
//   StripePaymentService._();
//
//   static final StripePaymentService instance = StripePaymentService._();
//
//   Future<void> makePayment(
//       String amount, String currency, BuildContext context) async {
//     print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
//     try {
//       paymentIntentClientSecret = await createPaymentIntent(amount, currency);
//       if (paymentIntentClientSecret == null ||
//           paymentIntentClientSecret?['client_secret'] == null) {
//         return;
//       }
//       print("(((((((((object)))))))))");
//       print(paymentIntentClientSecret);
//       await initPaymentSheet(paymentIntentClientSecret!, context);
//     } catch (e) {}
//   }
//
//   // Function to create payment intent
//   static Future<Map<String, dynamic>?> createPaymentIntent(
//       String amount, String currency) async {
//     try {
//       Map<String, dynamic> body = {
//         'amount': calculateAmount(amount),
//         'currency': currency,
//         'payment_method_types[]': 'card'
//       };
//
//       var response = await http.post(
//         Uri.parse('https://api.stripe.com/v1/payment_intents'),
//         body: body,
//         headers: {
//           'Authorization': "Bearer $stripeSecretKey",
//           'Content-Type': 'application/x-www-form-urlencoded'
//         },
//       );
//
//       // Check the status of the response
//       if (response.statusCode == 200) {
//         // Parse the response
//         Map<String, dynamic> responseData = json.decode(response.body);
//         print(responseData);
//         print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ffffffffffff^^^^^^^^^^^^");
//         return responseData; // Return the payment intent data
//       } else {
//         print("Error creating payment intent: ${response.body}");
//         return null; // Return null if the API call fails
//       }
//     } catch (e) {
//       print("Exception during payment intent creation: $e");
//       return null;
//     }
//   }
//
//   // Function to calculate amount (convert to cents)
//   static String calculateAmount(String amount) {
//     final price = int.parse(amount) * 100; // Stripe expects the amount in cents
//     return price.toString();
//   }
//
//   // Function to initialize the payment sheet
//   static Future<void> initPaymentSheet(
//       Map<String, dynamic> paymentIntentData, BuildContext context) async {
//     try {
//       await Stripe.instance.initPaymentSheet(
//         paymentSheetParameters: SetupPaymentSheetParameters(
//             paymentIntentClientSecret: paymentIntentData['client_secret'],
//             googlePay: PaymentSheetGooglePay(merchantCountryCode: 'US'),
//             merchantDisplayName: 'Trimify Fitness',
//             // Replace with your actual business name
//             style: ThemeMode.system),
//       );
//
//       await displayPaymentSheet((result) {print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");print("Payment result: $result");
//         // print("Transaction ID: $transactionId");
//       }, paymentIntentData['id'], context);
//     } catch (e) {
//       print("Error initializing payment sheet: $e");
//     }
//   }
//
//   static Future<void> displayPaymentSheet(
//     void Function(String) onPaymentResult,
//     String paymentIntentClientSecret,
//     BuildContext context,
//
//   ) async {
//     try {
//
//       // String transactionId = paymentIntentClientSecret.contains('_secret_')
//       //     ? paymentIntentClientSecret.split('_secret_')[0]
//       //     : paymentIntentClientSecret;
//       print(paymentIntentClientSecret);
//       print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
//
//       print("&^^^^^^^^^^^^^^");
//       await Stripe.instance.presentPaymentSheet(
//         options: PaymentSheetPresentOptions(timeout: 5),
//       );
//
//       addTransactionToDatabase(
//         transactionId: paymentIntentClientSecret,
//         amount: paymentIntentClientSecret.split('_secret_')[1].split('_')[0],
//         currency: paymentIntentClientSecret.split('_secret_')[1].split('_')[1],
//         status: paymentIntentClientSecret.split('_secret_')[1].split('_')[2],
//         planId: paymentIntentClientSecret.split('_secret_')[1].split('_')[3],
//
//       );
//
//
//
//
//       // If payment succeeds, show success dialog
//       if (context.mounted) {
//         showDialog(
//           context: context,
//           builder: (_) => AlertDialog(
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: const [
//                 Icon(Icons.check_circle, color: Colors.green, size: 100),
//                 SizedBox(height: 10),
//                 Text("Payment Successful!"),
//               ],
//             ),
//           ),
//         );
//       }
//
//
//
//
//       onPaymentResult('success');
//     } on StripeException catch (e) {
//       // Handle Stripe-specific errors
//       debugPrint('StripeException: ${e.error.localizedMessage}');
//       _showErrorDialog(context, 'Payment failed: ${e.error.localizedMessage}');
//       onPaymentResult('failed');
//     } on Exception catch (e, stack) {
//       // Handle all other exceptions
//       debugPrint('Exception during payment: $e\n$stack');
//       _showErrorDialog(
//           context, 'An unexpected error occurred. Please try again.');
//       onPaymentResult('failed');
//     } catch (e) {
//       // Catch any other errors not covered above
//       debugPrint('Unknown error during payment: $e');
//       _showErrorDialog(context, 'An unknown error occurred. Please try again.');
//       onPaymentResult('failed');
//     }
//   }
//
//   static void _showErrorDialog(BuildContext context, String message) {
//     if (context.mounted) {
//       showDialog(
//         context: context,
//         builder: (_) => AlertDialog(
//           title: const Text('Payment Error'),
//           content: Text(message),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   AuthRepo authRepo = AuthRepo();
//
//   RxString errorMessage = ''.obs;
//   RxBool isLoading = false.obs;
//
//   Future<void> addTransactionToDatabase({
//     required String transactionId,
//     required String amount,
//     required String currency,
//     required String status,
//     required String planId,
//   }) async {
//     errorMessage.value = ''; // Reset error message
//     try {
//       isLoading.value = true;
//
//       MapSS body = {
//         "plan_id": planId,
//         "transaction_id": transactionId,
//         "amount": amount,
//         "currency": currency,
//         "status": status
//       };
//
//       // Call your repository method to add transaction (replace with your actual method)
//       final response = await authRepo.addTransaction(body);
//
//       // Handle response — assuming response is a Map or success indicator
//       if (response != null && response['success'] == true) {
//         print('Transaction added successfully');
//         // Optionally update your local state or refresh data here
//       } else {
//         // Handle error case from response
//         errorMessage.value = 'Failed to add transaction. Please try again.';
//         print('Add transaction failed: $response');
//       }
//
//       isLoading.value = false;
//     } catch (e) {
//       isLoading.value = false;
//       errorMessage.value = '${e.toString()} Please try again later.';
//       print('Error addTransactionInDatabase: $e');
//     }
//   }
// }
