import 'package:ability_amore/app/widgets/customeImageView.dart';
import 'package:ability_amore/app/repository/chatRepo.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';

class ChatList extends GetView<ChatController> {
  ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    // print(controller.chatRoomDisplayList.value[0].lastMessageTime);
    return Obx(() => ListView.builder(
          itemCount: controller.chatRoomDisplayList.length,
          itemBuilder: (context, index) {
            // final chat = controller.chatsRoom[index];
            // final lastMessage = chat.lastMessage!.message;
            final bool hasUnreadMessages = controller.chatRoomDisplayList.value[index].unreadCount > 0;

            return InkWell(
              onTap: () {
                Get.toNamed(
                  Routes.CHATE_DETAIL_SCREEN,
                  arguments: {
                    'Value':
                        controller.chatRoomDisplayList.value[index].chatRoom,
                    'UserName':
                        controller.chatRoomDisplayList.value[index].userName,
                  },
                );
                ChatRepository().markMessagesAsSeen(controller
                    .chatRoomDisplayList.value[index].chatRoom.chatRoomId!);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ListTile(
                    leading: CustomeImageview(
                        imageUrl: controller
                            .chatRoomDisplayList.value[index].userProfileUrl),
                    title: Padding(
                      padding: EdgeInsets.symmetric(vertical: height * 0.01),
                      child: Text(
                          controller.chatRoomDisplayList.value[index].userName,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    subtitle: MySubHeadingText(
                      text: controller
                          .chatRoomDisplayList.value[index].lastMessage,
                      fontWeight:
                          hasUnreadMessages ? FontWeight.w600 : FontWeight.w500,
                      color: Colors.black,
                      fontSize: width * 0.035,
                      textAlign: TextAlign.start,
                    ),
                    // Text(controller
                    //     .chatRoomDisplayList.value[index].lastMessage),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MySubHeadingText(
                          text: controller.chatRoomDisplayList.value[index]
                                  .lastMessageTime.isNotEmpty
                              ? controller.formatMessageDateTime(controller
                                  .chatRoomDisplayList
                                  .value[index]
                                  .lastMessageTime)
                              : '',
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                          fontSize: width * 0.028,
                        ),
                        if (controller
                                .chatRoomDisplayList.value[index].unreadCount >
                            0)
                          Container(
                            margin: EdgeInsets.only(top: height * 0.005),
                            padding: EdgeInsets.symmetric(
                                horizontal: width * 0.04,
                                vertical: height * 0.0035),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.pink,
                            ),
                            child: Text(
                              controller
                                  .chatRoomDisplayList.value[index].unreadCount
                                  .toString(),
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.05, vertical: height * 0.01),
                    child: Divider(),
                  ),
                ],
              ),
            );
          },
        ));
  }
}

// import 'package:ability_amore/theme/theme.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../routes/app_pages.dart';
// import '../../../../utils/common/divider.dart';
// import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';
// class ChatList extends StatelessWidget {
//   final  controller = Get.find<ChatController>();
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Obx(() => ListView.builder(
//         itemCount: controller.chats.length,
//         itemBuilder: (context, index) {
//           final chat = controller.chats[index];
//           return InkWell(
//             onTap: (){
//               Get.toNamed(Routes.CHATE_DETAIL_SCREEN);
//             },
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 ListTile(
//                   leading: CircleAvatar(
//                     radius: 35.0,
//                     backgroundImage: AssetImage('assets/dummyImages/Frame 48095569.png'),
//                   ),
//                   title: Padding(
//                     padding:  EdgeInsets.symmetric(vertical: height*0.01),
//                     child: Text(chat.name, style: TextStyle(fontWeight: FontWeight.bold)),
//                   ),
//                   titleTextStyle:theme.textTheme.bodyLarge!.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87
//                   ),
//                   subtitleTextStyle: theme.textTheme.bodyMedium!.copyWith(
//                     color: Colors.grey.shade700
//                   ),
//                   subtitle: Text(chat.message),
//
//                   trailing: Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(chat.time,   style: theme.textTheme.labelMedium!
//                           .copyWith(color: Colors.black54)),
//                       if (chat.unreadCount > 0)
//                         Container(
//                           margin: EdgeInsets.only(top: height * 0.005),
//                           padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.0035),
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Colors.pink,
//
//                           ),
//                           child: Text(
//                             chat.unreadCount.toString(),
//                             style: theme.textTheme.labelLarge!.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w500
//                             )
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//                 Padding(padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.01),
//                     child: DIviderWidget()),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
