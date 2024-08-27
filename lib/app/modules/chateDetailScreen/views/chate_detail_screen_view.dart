import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controllers/chate_detail_screen_controller.dart';
class ChateDetailScreenView extends GetView<ChateDetailScreenController> {
  final TextEditingController _textController = TextEditingController();
  ChateDetailScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05),
          onPressed: () {
            Get.back();
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Margaret',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.045,
              ),
            ),
            Text(
              'Today',
              style: TextStyle(
                fontSize: width * 0.03,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.video_call, size: width * 0.06),
            onPressed: () {
              Get.toNamed(Routes.VEDIO_CALL_SCREEN);
              // Handle video call
            },
          ),
          IconButton(
            icon: Icon(Icons.call, size: width * 0.06),
            onPressed: () {
              Get.toNamed(Routes.AUDIO_CALL_SCREEN);
              // Handle voice call
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, size: width * 0.06),
            onPressed: () {
              // Handle options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Displaying the list of messages
          Expanded(
            child: Obx(
                  () => ListView.builder(
                padding: EdgeInsets.all(width * 0.04),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  var message = controller.messages[index];
                  bool isSent = message["isSent"];
                  return Align(
                    alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      width: width * 0.6,
                      padding: EdgeInsets.all(width * 0.03),
                      margin: EdgeInsets.only(bottom: width * 0.03),
                      decoration: BoxDecoration(
                        color: isSent
                            ? Colors.pinkAccent.shade100
                            : Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(width * 0.04),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.mic, size: width * 0.05, color: isSent ? Colors.white : Colors.black54),
                          SizedBox(width: width * 0.02),
                          SizedBox(
                            width: width * 0.3,
                            child: Text(
                              message["text"],
                              style: TextStyle(color: isSent ? Colors.white : Colors.black),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // Message input field and buttons
          Container(
            color: AppColor.chatScreenBlue,
            height: height*0.1,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(width*0.1)

                      ),
                      child: TextField(
                        controller: _textController,
                        decoration: InputDecoration(
                          prefixIcon:IconButton(icon:  SvgPicture.asset('assets/svg/icons/chatDetailScreen/smileIcon.svg'),onPressed: (){},),
                      suffixIcon: SizedBox(
                        width: width*0.3,
                        child: Row(children: [
                          IconButton(onPressed: (){}, icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/clipIcon.svg'),),
                          IconButton(onPressed: (){}, icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Send.svg'),)
                        ],),
                      ),
                          fillColor: Colors.white,
                          hintText: 'Start typing...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15), // Match the Container's borderRadius
                            borderSide: BorderSide.none, // No border for InputDecoration
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 14.0),
                          hintStyle: TextStyle(fontSize: width * 0.04),
                        ),

                        style: TextStyle(fontSize: width * 0.04),
                      ),
                    ),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(vertical: height*0.01,horizontal: width*0.03),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColor.appColorPurple,
                        shape: BoxShape.circle
                      ),
                      child: IconButton(
                        icon: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
                        onPressed: () {
                          // Handle voice input
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: height * 0.02), // Padding at the bottom of the screen
        ],
      ),
    );
  }
}
