import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/size/size_utils.dart';
import '../widgets/chat_list.dart';
import '../widgets/new_connection.dart';

class ChatScreen extends GetView<ChatController> {
  ChatScreen({super.key});

  final controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        shadowColor: Colors.black,
        elevation: 1.5,
        centerTitle: true,
        title: const Text(AppText.chats),
        titleTextStyle: GoogleFonts.libreBaskerville(
          color: AppColor.appColorPink,
          fontSize: mediaQueryData.size.width * 0.071,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          NewConnectionsSection(),
          SizedBox(height: height * 0.01),
          Divider(),
          SizedBox(height: height * 0.012),
          Expanded(child: ChatList()),
        ],
      ),
    );
  }
}
