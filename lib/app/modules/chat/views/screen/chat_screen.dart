import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/size/size_utils.dart';
import '../widgets/chat_list.dart';
import '../widgets/new_connection.dart';
class ChatScreen extends GetView<ChatController> {
  ChatScreen({super.key});
  @override
  final controller = Get.put(ChatController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;




    controller.loadChatRoomsInRealTime();
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            shadowColor: Colors.black,
            elevation: 1.5,
            centerTitle: true,
            toolbarHeight: height * 0.1,
            title: const Text(AppText.chats),
            titleTextStyle: GoogleFonts.libreBaskerville(
              color: AppColor.appColorPink,
              fontSize: mediaQueryData.size.width * 0.071,
              fontWeight: FontWeight.bold,
            ),
            backgroundColor: Colors.white,
          ),
          body: Obx(
            () => Column(
              children: [
                controller.newConnectionList.value.isNotEmpty
                    ? const NewConnectionsSection()
                    : Container(),
                SizedBox(height: height * 0.02),
                controller.newConnectionList.value.isNotEmpty
                    ? const Divider()
                    : Container(),
                controller.chatRoomDisplayList.value.isNotEmpty
                    ? Expanded(child: ChatList())
                    : Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/svg/icons/empty-box.svg',
                              width: width * 0.3,
                            ),
                            MySubHeadingText(
                              text: 'No Chat Found',
                              fontSize: width * 0.036,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
        ),
        Obx(() => controller.isLoadingOver.value
            ? Container(
                width: width,
                height: height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.appColorDartPink,
                    strokeWidth: width * 0.0025,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }
}
