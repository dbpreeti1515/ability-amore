import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import '../controllers/third_party_integration_screen_controller.dart';

class ThirdPartyIntegrationScreenView
    extends GetView<ThirdPartyIntegrationScreenController> {
  const ThirdPartyIntegrationScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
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
        title:  Text('Third Party Integrations',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: width * 0.04),
        children: [
          _buildIntegrationTile(
            context,
            'Google',
            'Connected',
            Icons.check_circle_outline,
            Colors.green,
           AppSvg.googleIcon, // Replace with your asset path
          ),
          _buildIntegrationTile(
            context,
            'Facebook',
            'Connected',
            Icons.check_circle_outline,
            Colors.green,
            AppSvg.faceBookIconIcon, // Replace with your asset path
          ),
          _buildIntegrationTile(
            context,
            'Instagram',
            'Connect',
            Icons.add_circle_outline,
            Colors.pink,
            AppSvg.instagramIcon, // Replace with your asset path
            // Replace with your asset path
          ),
          _buildIntegrationTile(
            context,
            'Twitter',
            'Connect',
            Icons.add_circle_outline,
            Colors.pink,
            AppSvg.xIcon, // Replace with your asset path
          ),
        ],
      ),
    );
  }

  Widget _buildIntegrationTile(BuildContext context, String title, String status,
      IconData statusIcon, Color statusColor, String iconPath) {
    double width = MediaQuery.of(context).size.width;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: width * 0.05),
      leading: SvgPicture.asset(
        iconPath,
        width: width * 0.08,
        height: width * 0.08,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: width * 0.045,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: width * 0.02),
          Icon(
            statusIcon,
            color: statusColor,
            size: width * 0.05,
          ),
        ],
      ),
      onTap: () {
        // Add your logic to handle the integration action
      },
    );
  }
}
