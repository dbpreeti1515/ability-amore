import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class HelpSupportScreenView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {Get.back();},
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title:  Text('Help & Support',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SvgPicture.asset('assets/svg/images/helpAndSupport.svg',height: height*0.3,fit: BoxFit.fill,),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05, vertical: height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('How we can help you?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.04,),),
                  SizedBox(height: height * 0.01),
                  Text(
                    'Your Guide to Navigating and Maximizing Your Experience',
                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  ListTile(
                    leading: Icon(Icons.chat, size: width * 0.05),
                    title: Text(
                      'Contact Live Chat',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      Get.toNamed(Routes.LIVECHAT_SCREEN);
                      // Handle the tap for live chat
                    },
                  ),
                  Divider(color: Colors.grey,thickness: 0.1,),
                  ListTile(
                    leading: Icon(Icons.email, size: width * 0.05),
                    title: Text(
                      'Sent us an E-Mail',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      // Handle the tap to send email
                    },
                  ),
                  Divider(color: Colors.grey,thickness: 0.1,),
                  ListTile(
                    leading: Icon(Icons.help_outline, size: width * 0.05),
                    title: Text(
                      'FAQ',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      Get.toNamed(Routes.F_A_Q_SCREEN);
                      // Handle the tap for FAQ
                    },
                  ),
                  Divider(color: Colors.grey,thickness: 0.1,),
                  ListTile(
                    leading: Icon(Icons.description, size: width * 0.05),
                    title: Text(
                      'Terms & Conditions',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {

                      Get.toNamed(Routes.TERMA_AND_CONDATION_SCREEN);
                      // Handle the tap for Terms & Conditions
                    },
                  ),
                  Divider(color: Colors.grey,thickness: 0.1,),
                  ListTile(
                    leading: Icon(Icons.privacy_tip, size: width * 0.05),
                    title: Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.05),
                    onTap: () {
                      Get.toNamed(Routes.PRIVACY_PLOICY_SCREEN);
                      // Handle the tap for Privacy Policy
                    },
                  ),
                  Divider(color: Colors.grey,thickness: 0.1,),
                  ListTile(
                    leading: Icon(Icons.star_rate, size: width * 0.05),
                    title: Text(
                      'Rate us',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
                    onTap: () {
                      // Handle the tap for Rate us
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
