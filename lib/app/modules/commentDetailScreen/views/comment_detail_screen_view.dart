import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import '../controllers/comment_detail_screen_controller.dart';

class CommentDetailScreenView extends GetView<CommentDetailScreenController> {
  const CommentDetailScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    var width = mediaQuery.size.width;
    var height = mediaQuery.size.height;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {Get.back();},
        ),
        title:MyHeadingText(text: 'Comments',fontSize: width*0.05,color: Colors.black,),
        centerTitle: true,

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(width * 0.05),
                  child: Image.asset('assets/dummyImages/Frame 48095569.png',
                      fit: BoxFit.fill),
                ),
              ),
              SizedBox(height: height * 0.02),
              Text(
                'Comments',
                style: TextStyle(
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: height * 0.02),
              commentWidget(
                context,
                'Margaret, 26',
                'I really admire how passionate you are about your hobbies. It\'s inspiring to see you so dedicated.',
                '09:41',
                'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
              ),
              Divider(),
              commentWidget(
                context,
                'Aurora',
                'You\'re always so thoughtful and considerate. It\'s one of the things I appreciate most about you.',
                '08:54',
                'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
              ),
              Divider(),
              commentWidget(
                context,
                'Victoria',
                'You\'re always so thoughtful and considerate. It\'s one of the things I appreciate most about you.',
                '01:27',
                'assets/dummyImages/Frame 48095569.png', // Replace with your icon asset
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget commentWidget(BuildContext context, String username, String comment,
      String time, String iconPath) {
    final mediaQuery = MediaQuery.of(context);
    var width = mediaQuery.size.width;
    var height = mediaQuery.size.height;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
            child: Image.asset(
              iconPath,
              width: width * 0.12,
              height: width * 0.12,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        username,
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: width * 0.033,
                        color: Colors.grey,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.volume_down,size: width*0.05,),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: height * 0.00),
                Text(
                  comment,
                  style: TextStyle(
                    fontSize: width * 0.036,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
