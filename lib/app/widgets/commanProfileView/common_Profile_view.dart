import 'package:ability_amore/app/commanModels/commanMethods.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/utils/common/divider.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/widgets/commanProfileView/info_row.dart';
import 'package:ability_amore/app/widgets/commanProfileView/otherImage.dart';
import 'package:ability_amore/app/widgets/commanProfileView/profileImage.dart';
import 'package:ability_amore/app/widgets/commanProfileView/volume_text.dart';
import 'package:ability_amore/app/widgets/commonTagWidget.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';

class CommanProfileView extends StatelessWidget {
  UserModel currentUserData;
  bool isAllowComment;
  CommanProfileView({super.key, required this.currentUserData, required this.isAllowComment});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileImage(
          imagePath: currentUserData.profilePhotoUrls[0],
          index: 0.toString(),
          isAllowComment: isAllowComment,
        ),
        SizedBox(height: height * 0.02),
        VolumeText(
          text: currentUserData.name!,
          holeText:
              '${currentUserData.gender} (${currentUserData.pronouns}), ${currentUserData.height}, ${currentUserData.location}',
        ),
        SizedBox(height: height * 0.012),
        InfoRow(
          imagePath: getGenderIcon(currentUserData.gender),
          info: '${currentUserData.gender} (${currentUserData.pronouns})',
          //info: 'Woman (she/her)',
        ),
        SizedBox(height: height * 0.01),
        InfoRow(
          imagePath: AppSvg.scale,
          info: currentUserData.height.toString(),
        ),
        SizedBox(height: height * 0.01),
        // InfoRow(
        //   imagePath: AppSvg.house,
        //   info: currentUserData.location!,
        // ),
        SizedBox(height: height * 0.02),
        const DIviderWidget(),
        SizedBox(height: height * 0.015),
        VolumeText(
          text: 'About Bio',
          holeText: currentUserData.whoAreYou,
        ),
        const SizedBox(height: 8.0),
        Text(
          currentUserData.whoAreYou,
          style:
              theme.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: height * 0.02),
        const DIviderWidget(),
        SizedBox(height: height * 0.02),
        VolumeText(
          text: 'Relationship Goals',
          holeText: currentUserData.whatAreYouSearchingFor,
        ),
        SizedBox(height: height * 0.02),
        CommonTagWidget(text: currentUserData.whatAreYouSearchingFor),
        SizedBox(height: height * 0.02),
        const DIviderWidget(),
        if(currentUserData.religion.isNotEmpty)...[
        VolumeText(
          text: 'Religion',
          holeText: currentUserData.religion,
        ),
        SizedBox(height: height * 0.02),
          CommonTagWidget(text: currentUserData.religion),

        ],

        const DIviderWidget(),
        SizedBox(height: height * 0.03),
        OtherImage(
            height: height, currentUserData: currentUserData, width: width,isAllowComment: isAllowComment,),
        SizedBox(height: height * 0.02),
        const DIviderWidget(),
        SizedBox(height: height * 0.03),
        VolumeText(
          text: 'Hobbies & Interests',
          holeText: currentUserData.hobbies!
              .map((hobby) => hobby.hobbiesName) // Extract the hobby name
              .join(', '),
        ),
        SizedBox(height: height * 0.02),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.start,
          runSpacing: height * 0.005,
          children: [
            for (var item in currentUserData.hobbies!)
              CommonTagWidget(
                text: item.hobbiesName!,
                image: item.url,
              ),
          ],
        ),
        SizedBox(height: height * 0.02),
        const DIviderWidget(),
        SizedBox(height: height * 0.02),
        VolumeText(
          text: 'Lifestyle',
          holeText:
              '${currentUserData.doYouDrinkAlcohol}, ${currentUserData.doYouSmoke}, ${currentUserData.doYouExercise}',
        ),
        SizedBox(height: height * 0.02),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.start,
          runSpacing: height * 0.005,
          children: [
            // for (var item in CommonList.lifeStyle)
            CommonTagWidget(
              text: currentUserData.doYouDrinkAlcohol!,
            ),
            CommonTagWidget(
              text: currentUserData.doYouSmoke!,
            ),
            CommonTagWidget(
              text: currentUserData.doYouExercise!,
            ),
          ],
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}
