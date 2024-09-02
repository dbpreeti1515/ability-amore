import 'dart:io';
import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/widgets/edit_bio.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/widgets/excercise_screen.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/widgets/smoke_screen.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/app/widgets/commonTagWidget.dart';
import 'package:ability_amore/app/widgets/customeDatePicker.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../utils/common/divider.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../../../widgets/customeDropDownWidget.dart';
import 'widgets/alcohol_screen.dart';
import 'widgets/personality_tags_screen_view.dart';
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
            Text('Profile Essentials', style: theme.textTheme.headlineSmall),
            ProfileEssentialsForm(),
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hobbies & Interests', style: theme.textTheme.headlineSmall),
                SvgPicture.asset('assets/svg/icons/edit.svg'),
                InkWell(
                    onTap: () {
                      Get.to(PersonalityTagsWidgetView());
                    },
                    child: SvgPicture.asset(
                      'assets/svg/icons/Edit.svg',
                      color: AppColor.appColorPurple,
                      width: width * 0.06,
                    )),

                // CustomImageView(imagePath: AppSvg.profile,)
              ],
            ),
            HobbiesInterestsTags(),
            SizedBox(height: height * 0.02),
            const AboutBio(),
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

   ProfilePictureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: height * 0.03, horizontal: width * 0.03),
      child: SizedBox(
        height: height * 0.44, // Define a height
        width: double.infinity, // Define a width
        child: GridView.builder(
          itemCount: 6,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: width * 0.0017,
            crossAxisSpacing: width * 0.05,
            mainAxisSpacing: width * 0.05,
            crossAxisCount: 3,
          ),
          itemBuilder: (context, index) {
            return InkWell(
                onTap: () {
                  controller.pickImage(index);
                },
                child: Obx(() => controller.imageList[index].value == null
                    ? CustomePhotoContainer(height, width)
                    : CustomePhotoContainerWithImage(height, width, index))
                // CustomePhotoContainer(height, width)
                );
          },
        ),
      ),
    );
  }

  Widget CustomePhotoContainer(double height, double width) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Center(
        child: Icon(
          Icons.add,
          size: width * 0.07,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget CustomePhotoContainerWithImage(double height, double width, index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.03),
            child: Image.file(
              File(controller.imageList[index].value!.path),
              width: width * 0.25,
              fit: BoxFit.fill,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: InkWell(
              onTap: () {
                controller.removeImage(index);
              },
              child: Container(
                  width: width * 0.07,
                  height: width * 0.07,
                  decoration: const BoxDecoration(
                    color: AppColor.appColorPink, // Background color
                    shape: BoxShape.circle, // Shape of the container
                  ),
                  child: Center(
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: width * 0.045,
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }
}

class ProfileEssentialsForm extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

   ProfileEssentialsForm({super.key});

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
              child: Obx(() => CustomDatePicker(
                    hintText: 'Birthday',
                    controller: TextEditingController(
                        text: controller.selectedDate.value),
                    onDateChanged: (pickedDate) {
                      controller
                          .setSelectedDate(pickedDate); // Update selected date
                    },
                    iconSize:
                        width * 0.05, // Adjust icon size based on your design
                  )),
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
        ),
        SizedBox(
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

   HobbiesInterestsTags({super.key});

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
              CommonTagWidget(
                text: item['text']!,
                image: item['imagePath'],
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
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        const DIviderWidget(),
        SizedBox(height: height * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('About Bio',
                style: theme.textTheme.headlineSmall!.copyWith(
                    color: AppColor.black,
                    fontSize: Get.width * .061,
                    fontWeight: FontWeight.w600)),

            InkWell(
                onTap: () {
                  Get.to(const EditBio());
                },
                child: SvgPicture.asset(
                  'assets/svg/icons/Edit.svg',
                  color: AppColor.appColorPurple,
                  width: width * 0.06,
                )),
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
          style:
              theme.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}

class LifestyleSection extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

   LifestyleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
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
                Get.to(SmokeWidget());
                // Handle update logic here
              },
            )),
        Obx(() => LifestyleItem(
              title: 'Drinking Habits',
              imagePath: AppSvg.drink, // Replace with your icon path
              value: controller.drinkingHabits.value,
              onTap: () {
                // Handle update logic here
                Get.to(AlcoholWidget());
              },
            )),
        Obx(() => LifestyleItem(
              title: 'Workout',
              imagePath: AppSvg.smoke, // Replace with your icon path
              value: controller.workout.value,
              onTap: () {
                // Handle update logic here
                Get.to(ExerciseWidget());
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

  LifestyleItem({super.key,
    required this.title,
    required this.imagePath,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: CustomImageView(
          imagePath: imagePath,
        ),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value.isEmpty ? 'Select' : value,
              style:
                  TextStyle(color: value.isEmpty ? Colors.grey : Colors.black),
            ),
            SizedBox(
              width: width * 0.025,
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: width * 0.04,
            )
          ],
        ),
      ),
    );
  }
}
