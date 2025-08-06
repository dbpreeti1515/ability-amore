import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import '../controllers/privacy_ploicy_screen_controller.dart';
class PrivacyPloicyScreenView extends GetView<PrivacyPloicyScreenController> {
  const PrivacyPloicyScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
controller.fetchPrivacyPolicy();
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
          'Privacy Policy',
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

  // Widget _buildSectionTitle(BuildContext context, String title) {
  //   return Text(
  //     title,
  //     style: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: MediaQuery.of(context).size.width * 0.045,
  //     ),
  //   );
  // }

  Widget _buildSectionContent(BuildContext context, String content) {
    print(content);
    print("!!!!!!!!!!!!!");
    return  Html(
      data: content,
      shrinkWrap: true,
    );
  }
}

// class PrivacyPloicyScreenView extends GetView<PrivacyPloicyScreenController> {
//   const PrivacyPloicyScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back_ios_new_outlined,
//             size: width * 0.05,
//           ),
//         ),
//         centerTitle: true,
//         title: Text(
//           'Privacy Policy',
//           style: TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(
//               horizontal: width * 0.05, vertical: height * 0.02),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildSectionTitle(context, '1. Data Collection'),
//               _buildBulletPoint(context,
//                   'Stang collects user data, including personal information, to provide and improve our services.'),
//               _buildBulletPoint(context,
//                   'Information collected may include profile data, location, and usage patterns.'),
//               SizedBox(height: height * 0.02),
//               _buildSectionTitle(context, '2. Data Use'),
//               _buildBulletPoint(context,
//                   'We use data to facilitate matching, communication, and personalization of the app.'),
//               _buildBulletPoint(context,
//                   'Your data may be shared with third-party service providers for app functionality.'),
//               SizedBox(height: height * 0.02),
//               _buildSectionTitle(context, '3. Data Protection'),
//               _buildBulletPoint(context,
//                   'Stang employs security measures to protect user data. However, no system is entirely foolproof, and we cannot guarantee absolute security.'),
//               SizedBox(height: height * 0.02),
//               _buildSectionTitle(context, '4. Cookies and Analytics'),
//               _buildSectionContent(
//                   context,
//                   'We use cookies and analytics tools to gather information about app usage, improve our services, and deliver targeted content.'),
//               SizedBox(height: height * 0.02),
//               _buildSectionTitle(context, '5. Third-Party Links'),
//               _buildSectionContent(
//                   context,
//                   'Stang may contain links to third-party websites or services. We are not responsible for their privacy practices.'),
//               SizedBox(height: height * 0.02),
//               _buildSectionTitle(context, '6. Data Retention'),
//               _buildBulletPoint(context,
//                   'We retain user data as long as necessary for app functionality or as required by law.'),
//               _buildBulletPoint(context,
//                   'Users can request data deletion through the app settings.'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionTitle(BuildContext context, String title) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontWeight: FontWeight.bold,
//         fontSize: MediaQuery.of(context).size.width * 0.045,
//       ),
//     );
//   }
//
//   Widget _buildSectionContent(BuildContext context, String content) {
//     return Text(
//       content,
//       style: TextStyle(
//         fontSize: MediaQuery.of(context).size.width * 0.04,
//         color: Colors.grey[700],
//       ),
//     );
//   }
//
//   Widget _buildBulletPoint(BuildContext context, String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("• ",
//             style: TextStyle(
//                 fontSize: MediaQuery.of(context).size.width * 0.04)),
//         Expanded(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: MediaQuery.of(context).size.width * 0.04,
//               color: Colors.grey[700],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
