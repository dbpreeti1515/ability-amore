import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
import 'package:ability_amore/app/modules/home/views/widgets/appbar.dart';
import 'package:ability_amore/app/modules/home/views/widgets/borderIcon.dart';
import 'package:ability_amore/app/modules/home/views/widgets/info_row.dart';
import 'package:ability_amore/app/modules/home/views/widgets/otherImage.dart';
import 'package:ability_amore/app/modules/home/views/widgets/profileImage.dart';
import 'package:ability_amore/app/modules/home/views/widgets/volume_text.dart';
import 'package:ability_amore/app/utils/constants/app_image.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../theme/theme.dart';
import '../../../../utils/common/divider.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';

class ProfileContent extends StatelessWidget {
  ProfileContent({super.key});
  //final controller = HomeController.instance;
  static HomeController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: AppBarWidget(
          width: width,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            left: width * 0.05, right: width * 0.045, top: height * 0.025),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              profileImage(height: height, width: width),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Dawn Howell, 23',
              ),
              SizedBox(height: height * 0.012),
              const InfoRow(
                imagePath: AppSvg.male,
                info: 'Woman (she/her)',
              ),
              SizedBox(height: height * 0.01),
              const InfoRow(
                imagePath: AppSvg.scale,
                info: '153 cm',
              ),
              SizedBox(height: height * 0.01),
              const InfoRow(
                imagePath: AppSvg.house,
                info: 'Lives in London',
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.015),
              const VolumeText(
                text: 'About Bio',
              ),
              const SizedBox(height: 8.0),
              Text(
                'Living life one pose at a time. As a model, I\'ve traveled the world and met incredible people. Excited to connect with more like-minded souls.',
                style: theme.textTheme.titleLarge!
                    .copyWith(fontWeight: FontWeight.w400),
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Relationship Goals',
              ),
              SizedBox(height: height * 0.02),
              BorderIcon(
                text: 'Long-term Relationship',
                imagePath: 'assets/svg/icons/long_term.svg',
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.025),
              const VolumeText(
                text: 'Religion',
              ),
              SizedBox(height: height * 0.02),
              BorderIcon(
                text: 'Christianity',
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.03),
              OtherImage(height: height, controller: controller, width: width),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.03),
              const VolumeText(
                text: 'Hobbies & Interests',
              ),
              SizedBox(height: height * 0.02),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.start,
                runSpacing: height * 0.005,
                children: [
                  for (var item in CommonList.hobbies)
                    BorderIcon(
                      text: item['text']!,
                      imagePath: item['imagePath']!,
                    ),
                ],
              ),
              SizedBox(height: height * 0.02),
              const DIviderWidget(),
              SizedBox(height: height * 0.02),
              const VolumeText(
                text: 'Lifestyle',
              ),
              SizedBox(height: height * 0.02),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.start,
                runSpacing: height * 0.005,
                children: [
                  for (var item in CommonList.lifeStyle)
                    BorderIcon(
                      text: item['text']!,
                      imagePath: item['imagePath']!,
                    ),
                ],
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
