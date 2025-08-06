import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import '../controllers/terma_and_condation_screen_controller.dart';

class TermaAndCondationScreenView
    extends GetView<TermaAndCondationScreenController> {

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    controller.fetchTermsAndCondation();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Terms & Conditions',
          style: TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
      ),


      body: Obx(
            () {
          if (controller.isLoading.value) {
            // Display loading indicator while fetching data
            return Center(child: CircularProgressIndicator());
          } else {
            // Display fetched data once loading is done
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.02),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // _buildSectionTitle(context, 'Privacy Policy Content'),
                    _buildSectionContent(context, controller.privacyPolicy.value.content),
                    SizedBox(height: height * 0.02),
                    // _buildSectionTitle(context, 'Page Name'),
                    // _buildSectionContent(context, controller.privacyPolicy.value.pageName),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }


  Widget _buildSectionContent(BuildContext context, String content) {
    print(content);
    print("!!!!!!!!!!!!!");
    return  Html(
      data: content,
      shrinkWrap: true,
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   double width = MediaQuery.of(context).size.width;
  //   double height = MediaQuery.of(context).size.height;
  //
  //   return Scaffold(
  //     appBar: AppBar(
  //       leading: IconButton(
  //         onPressed: () {
  //           Get.back();
  //         },
  //         icon: Icon(
  //           Icons.arrow_back_ios_new_outlined,
  //           size: width * 0.05,
  //         ),
  //       ),
  //       centerTitle: true,
  //       title: Text(
  //         'Terms & Conditions',
  //         style: TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
  //       ),
  //     ),
  //     body: SingleChildScrollView(
  //       child: Padding(
  //         padding: EdgeInsets.symmetric(
  //             horizontal: width * 0.05, vertical: height * 0.02),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             _buildSectionTitle(context, '1. Acceptance of Terms'),
  //             _buildSectionContent(
  //                 context,
  //                 'By using the Stang app, you agree to abide by these Terms & Conditions. '
  //                     'If you do not agree, please refrain from using the app.'),
  //             SizedBox(height: height * 0.02),
  //             _buildSectionTitle(context, '2. Eligibility'),
  //             _buildSectionContent(
  //                 context,
  //                 'You must be at least 18 years old to use Stang. '
  //                     'By using the app, you confirm that you meet this age requirement.'),
  //             SizedBox(height: height * 0.02),
  //             _buildSectionTitle(context, '3. Account Creation'),
  //             _buildBulletPoint(
  //                 context, 'You are responsible for the accuracy of the information provided during account creation.'),
  //             _buildBulletPoint(
  //                 context, 'You agree not to impersonate others or create multiple accounts.'),
  //             SizedBox(height: height * 0.02),
  //             _buildSectionTitle(context, '4. App Usage'),
  //             _buildBulletPoint(context,
  //                 'Stang is for personal use only. Commercial use, unauthorized access, and data scraping are prohibited.'),
  //             _buildBulletPoint(
  //                 context, 'Users must adhere to our community guidelines and respect other users.'),
  //             SizedBox(height: height * 0.02),
  //             _buildSectionTitle(context, '5. Privacy'),
  //             _buildSectionContent(context,
  //                 'Your privacy is important to us. Please review our Privacy Policy for details on data collection, use, and protection.'),
  //             SizedBox(height: height * 0.02),
  //             _buildSectionTitle(context, '6. Safety'),
  //             _buildBulletPoint(
  //                 context, 'We prioritize user safety. Report any suspicious or inappropriate behavior promptly.'),
  //             _buildBulletPoint(context,
  //                 'Do not share personal or financial information with other users.'),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  //
  // Widget _buildSectionTitle(BuildContext context, String title) {
  //   return Text(
  //     title,
  //     style: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: MediaQuery.of(context).size.width * 0.045,
  //     ),
  //   );
  // }
  //
  // Widget _buildSectionContent(BuildContext context, String content) {
  //   return Text(
  //     content,
  //     style: TextStyle(
  //       fontSize: MediaQuery.of(context).size.width * 0.04,
  //       color: Colors.grey[700],
  //     ),
  //   );
  // }
  //
  // Widget _buildBulletPoint(BuildContext context, String text) {
  //   return Row(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text("• ",
  //           style: TextStyle(
  //               fontSize: MediaQuery.of(context).size.width * 0.04)),
  //       Expanded(
  //         child: Text(
  //           text,
  //           style: TextStyle(
  //             fontSize: MediaQuery.of(context).size.width * 0.04,
  //             color: Colors.grey[700],
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
