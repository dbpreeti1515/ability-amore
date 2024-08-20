import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/app_appearance_screen_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppAppearanceScreenView extends StatelessWidget {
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
        title:  Column(
          children: [
            Text('App Appearance',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Divider(),
            ListTile(
              title: Text(
                'Theme',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.04,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
              onTap: () {
                // Handle the tap to navigate to Theme settings
              },
            ),
            Divider(),
            ListTile(
              title: Text(
                'Text Magnification',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.04,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: width * 0.04),
              onTap: () {
                // Handle the tap to navigate to Text Magnification settings
              },
            ),
          ],
        ),
      ),
    );
  }
}
