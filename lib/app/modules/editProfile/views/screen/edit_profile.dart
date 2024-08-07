import 'dart:io';

import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/widgets/edit_bio.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../utils/common/divider.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../../../utils/size/size_utils.dart';
import '../../../../widgets/customeDropDownWidget.dart';
import '../../../home/views/widgets/borderIcon.dart';
import '../../../home/views/widgets/volume_text.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.black,
        elevation: 1.5,
        centerTitle: true,
        title: const Text(AppText.edit_profile),
        titleTextStyle: theme.textTheme.headlineSmall,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            size: width * 0.04,
            weight: 3,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.06, vertical: height * 0.022),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfilePictureGrid(),
            SizedBox(height: height * 0.02),
            Text('Profile Essentials', style: theme.textTheme.headlineSmall),
            ProfileEssentialsForm(),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                Text('Hobbies & Interests',
                    style: theme.textTheme.headlineSmall),
               SvgPicture.asset('assets/svg/icons/edit.svg')
               // CustomImageView(imagePath: AppSvg.profile,)
              ],
            ),
            HobbiesInterestsTags(),
            SizedBox(height: height * 0.02),
            AboutBio(),
            SizedBox(height: height * 0.02),
            LifestyleSection(),


          ],
        ),
      ),
    );
  }
}

class ProfilePictureGrid extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Obx(() {
      return GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: controller.profilePictures.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: height * 0.015,
          crossAxisSpacing: width * 0.03,
          childAspectRatio: 0.72, // Adjust the aspect ratio to change height
        ),
        itemBuilder: (context, index) {
          return Card(
            color: AppColor.grey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: controller.profilePictures[index] != null
                      ? Image.file(
                          File(controller.profilePictures[index]!),
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        )
                      : GestureDetector(
                          onTap: () {
                            controller.takePicture(index);
                          },
                          child: Center(
                              child: Icon(
                            Icons.add,
                            size: width * 0.065,
                            weight: 0.1,
                          )),
                        ),
                ),
                if (controller.profilePictures[index] != null)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: () {
                        controller.removeProfilePicture(index);
                      },
                      child: CircleAvatar(
                        radius: width * 0.025,
                        backgroundColor: AppColor.appColorPink,
                        child: Icon(
                          Icons.close,
                          size: width * 0.032,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );
    });
  }
}

class ProfileEssentialsForm extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MyTextFeild(
                hintText: 'Name',
                validator: "Name",
              ),
            ),
            SizedBox(
              width: width * 0.07,
            ),
            Expanded(
              child: MyTextFeild(
                  hintText: 'Birthday',
                  keyboardType: TextInputType.datetime,
                  suffix: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.calendar_today_outlined,
                        size: width * 0.05,
                      ))),
            ),
          ],
        ),
        SizedBox(
          height: height * 0.02,
        ),
        Row(
          children: [
            Expanded(
              child: CustomeDropDownWidget(
                list: CommonList.genderList,
                hint: 'Gender',
                onSelected: (String value, IconData? icon) {
                  print(value);
                },
              ),
            ),
            SizedBox(
              width: width * 0.07,
            ),
            Expanded(
              child: CustomeDropDownWidget(

                hint: 'Pronouns',
                list: CommonList.pronounsList,
                onSelected: (String value, IconData? icon) {
                  print(value);
                },
              ),
            )
          ],
        ),    SizedBox(
          height: height * 0.02,
        ),
        Row(
          children: [
            Expanded(
              child: CustomeDropDownWidget(
                list: CommonList.heightType,
                hint: 'Height',
                onSelected: (String value, IconData? icon) {
                  print(value);
                },
              ),
            ),
            SizedBox(
              width: width * 0.07,
            ),
            Expanded(
              child: CustomeDropDownWidget(

                hint: 'Religion',
                list: CommonList.religionList,
                onSelected: (String value, IconData? icon) {
                  print(value);
                },
              ),
            )
          ],
        ),
        SizedBox(height: height * 0.033),
        const DIviderWidget(),
        SizedBox(height: height * 0.005),

      ],
    );
  }
}

class HobbiesInterestsTags extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

      return Column(
        children: [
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
          SizedBox(height: height * 0.005),
  


        ],
      );

  }
}
class AboutBio extends StatelessWidget {
  const AboutBio({super.key});

  @override
  Widget build(BuildContext context) {  final height = MediaQuery.sizeOf(context).height;
  final width = MediaQuery.sizeOf(context).width;

    return Column(
      children: [
        const DIviderWidget(),
        SizedBox(height: height * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('About Bio',    style: theme.textTheme.headlineSmall!
                  .copyWith(color: AppColor.black,
              fontSize: Get.width*.061,
              fontWeight: FontWeight.w600)),

          InkWell(
            onTap: (){
              Get.to(EditBio());

            },
              child: Image.asset('assets/icons/Edit.png',color: Colors.black,width: width * 0.06,)),
          // CustomImageView(
          //     imagePath: 'assets/svg/icons/edit.svg',
          //     width: width * 0.06,
          //   color: Colors.black,
          //   ),
     
            
          ],
        ),

        const SizedBox(height: 8.0),
        Text(
          'Living life one pose at a time. As a model, I\'ve traveled the world and met incredible people. Excited to connect with more like-minded souls.',
          style: theme.textTheme.titleLarge!
              .copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}
class LifestyleSection extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lifestyle',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Obx(() => LifestyleItem(
          title: 'Smoking Habits',
          imagePath: AppSvg.smoke, // Replace with your icon path
          value: controller.smokingHabits.value,
          onTap: () {
            // Handle update logic here
            controller.updateSmokingHabits('YourValue');
          },
        )),
        Obx(() => LifestyleItem(
          title: 'Drinking Habits',
          imagePath:AppSvg.drink, // Replace with your icon path
          value: controller.drinkingHabits.value,
          onTap: () {
            // Handle update logic here
            controller.updateDrinkingHabits('YourValue');
          },
        )),
        Obx(() => LifestyleItem(
          title: 'Workout',
          imagePath: AppSvg.smoke, // Replace with your icon path
          value: controller.workout.value,
          onTap: () {
            // Handle update logic here
            controller.updateWorkout('YourValue');
          },
        )),
      ],
    );
  }
}


class LifestyleItem extends StatelessWidget {
  final String title;
  final String imagePath;
  final String value;
  final VoidCallback onTap;

  LifestyleItem({
    required this.title,
    required this.imagePath,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return ListTile(
      leading:    CustomImageView(
        imagePath: imagePath,
      ),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value.isEmpty ? 'Select' : value,
            style: TextStyle(color: value.isEmpty ? Colors.grey : Colors.black),
          ),
          IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios,size: width *0.04 ,))

        ],
      ),
      onTap: onTap,
    );
  }
}
