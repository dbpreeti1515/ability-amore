import 'package:ability_amore/app/modules/chat/controllers/chat_controller.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/application_colors.dart';
class NewConnectionsSection extends StatelessWidget {
  final controller = Get.find<ChatController>();
   NewConnectionsSection({super.key});
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.only(
          left: width * 0.04, right: width * 0.025, top: height * 0.025),
      height: height * 0.155,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New Connections',
                style: theme.textTheme.headlineSmall,
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.NEWCONNECTION_SCREEN);
                },
                child: Padding(
                  padding: EdgeInsets.only(right: height * 0.011),
                  child: Text(
                    'See All',
                    style: theme.textTheme.titleMedium!.copyWith(
                        color: AppColor.appColorDartPink,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                children: controller.connections
                    .map(
                      (url) => InkWell(
                        onTap: () {
                          Get.toNamed(Routes.CHATE_DETAIL_SCREEN);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                          child: CircleAvatar(
                            radius: 35.0,
                            backgroundImage: const AssetImage(
                                'assets/dummyImages/Frame 48095569.png'),
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: Container(
                                margin: EdgeInsets.only(right: width * 0.013),
                                height: height * 0.015,
                                width: width * 0.03,
                                decoration: const BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white,
                                      blurRadius: 0.5,
                                      spreadRadius: 1.5,
                                    ),
                                  ],
                                  color: AppColor.appColorPink,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
