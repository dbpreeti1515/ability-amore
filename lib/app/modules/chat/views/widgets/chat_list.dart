import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/divider.dart';
import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';
class ChatList extends StatelessWidget {
  final  controller = Get.find<ChatController>();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Obx(() => ListView.builder(
        itemCount: controller.chats.length,
        itemBuilder: (context, index) {
          final chat = controller.chats[index];
          return InkWell(

            onTap: (){
              Get.toNamed(Routes.CHATE_DETAIL_SCREEN);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ListTile(
                  leading: CircleAvatar(
                    radius: 35.0,
                    backgroundImage: AssetImage('assets/dummyImages/Frame 48095569.png'),
                  ),
                  title: Padding(
                    padding:  EdgeInsets.symmetric(vertical: height*0.01),
                    child: Text(chat.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  titleTextStyle:theme.textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87
                  ),
                  subtitleTextStyle: theme.textTheme.bodyMedium!.copyWith(
                    color: Colors.grey.shade700
                  ),
                  subtitle: Text(chat.message),
            
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(chat.time,   style: theme.textTheme.labelMedium!
                          .copyWith(color: Colors.black54)),
                      if (chat.unreadCount > 0)
                        Container(
                          margin: EdgeInsets.only(top: height * 0.005),
                          padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.0035),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.pink,
            
                          ),
                          child: Text(
                            chat.unreadCount.toString(),
                            style: theme.textTheme.labelLarge!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500
                            )
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.01),
                    child: DIviderWidget()),
              ],
            ),
          );
        },
      ),
    );
  }
}