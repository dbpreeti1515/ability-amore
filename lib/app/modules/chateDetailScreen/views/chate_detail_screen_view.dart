import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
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
          icon: Icon(Icons.arrow_back, size: width * 0.06),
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
                fontSize: width * 0.05,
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.add_circle_outline, size: width * 0.07),
                  onPressed: () {
                    // Handle add action
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: 'Start typing...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(fontSize: width * 0.04),
                    ),
                    style: TextStyle(fontSize: width * 0.04),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, size: width * 0.07),
                  onPressed: () {
                    if (_textController.text.trim().isNotEmpty) {
                      controller.sendMessage(_textController.text.trim());
                      _textController.clear();
                    }
                  },
                ),
                IconButton(
                  icon: Icon(Icons.mic, size: width * 0.07),
                  onPressed: () {
                    // Handle voice input
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.02), // Padding at the bottom of the screen
        ],
      ),
    );
  }
}
