import 'dart:io';
import 'package:ability_amore/app/modules/editProfile/controllers/edit_profile_controller.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/widgets/edit_bio.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:ability_amore/app/widgets/commonTagWidget.dart';
import 'package:ability_amore/app/widgets/currentLocationPicker.dart';
import 'package:ability_amore/app/widgets/customeDatePicker.dart';
import 'package:ability_amore/theme/theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/common/divider.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/constants/application_colors.dart';
import '../../../../utils/constants/list.dart';
import '../../../../utils/customeTextField/myTextField.dart';
import '../../../../widgets/customeDropDownWidget.dart';
import 'widgets/personality_tags_screen_view.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  EditProfileScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Scaffold(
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
                horizontal: width * 0.04, vertical: height * 0.02),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfilePictureGrid(),
                  ProfileEssentialsForm(),
                  SizedBox(height: height * 0.02),
                  HobbiesInterestsTags(),
                  SizedBox(height: height * 0.02),
                  AboutBio(),
                  SizedBox(height: height * 0.02),
                  LifestyleSection(),
                  SizedBox(height: height * 0.04),
                  DisablityWidget(),
                  Align(
                    alignment: Alignment.center,
                    child: CustomButton(
                      text: 'Update',
                      onPressed: () {

                        bool allImagesSelected = !controller.currentUserData.value!.profilePhotoUrls
                            .asMap()
                            .entries
                            .any((entry) =>
                        entry.value.isEmpty && controller.imageList[entry.key].value == null);
                        // bool x = true;
                        // for (int i = 0; i < controller.imageList.length; i++) {
                        //   if (controller.currentUserData.value!.profilePhotoUrls[i]
                        //           .isEmpty &&
                        //       controller.imageList[i].value == null) {
                        //     print('%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                        //     x = false;
                        //     break;
                        //   } else {
                        //     x = true;
                        //
                        //     print("____________________________");
                        //   }
                        // }

                        if (allImagesSelected) {
                          if (_formKey.currentState!.validate()) {
                            controller.currentUserData.value =
                                controller.currentUserData.value!.copyWith(
                                    height:
                                        "${controller.heightController.text} ${controller.heightType.value}");
                            controller.uploadProfilePhotos();
                          }
                        } else {
                          MySnackBar.showToast(message: 'Please Select All Images');
                        }
                      },
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                ],
              ),
            ),
          ),
        ),
        Obx(() => controller.isLoading.value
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
        height: height * 0.38, // Define a height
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
                child: Obx(() => controller.currentUserData.value!
                        .profilePhotoUrls[index].isNotEmpty
                    ? CustomePhotoContainerWithNetworkImage(
                        height, width, index)
                    : controller.imageList[index].value == null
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
              width: width,
              height: height,
              fit: BoxFit.cover,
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

  Widget CustomePhotoContainerWithNetworkImage(
      double height, double width, index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.03),
            child: CachedNetworkImage(
              imageUrl:
                  controller.currentUserData.value!.profilePhotoUrls[index],
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              placeholder: (context, url) => Center(
                  child: CircularProgressIndicator(
                strokeWidth: 1.5,
              )),
              errorWidget: (context, url, error) =>
                  Center(child: Icon(Icons.error)),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: InkWell(
              onTap: () {
                controller.currentUserData.value!.profilePhotoUrls[index] = '';
                controller.currentUserData.refresh();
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MySubHeadingText(
          text: 'Profile Essentials',
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: width * 0.052,
        ),
        MyTextFeild(
          hintText: 'Name',
          validator: "Name",
          controller: controller.nameController,
          onChange: (value) {
            controller.currentUserData.value =
                controller.currentUserData.value!.copyWith(name: value);
          },
        ),
        SizedBox(height: height * 0.02),
        Obx(() => CurrentLocationPicker(
              hintText:
                  (controller.currentUserData.value?.location?.isEmpty ?? true)
                      ? 'Location'
                      : controller.currentUserData.value!.location,
              onAddressChanged: (address) {
                print('***************************');
                print(address);
                controller.currentUserData.value = controller
                    .currentUserData.value!
                    .copyWith(location: address);
              },
              iconSize: width * 0.05, // Adjust icon size based on your design
            )),
        SizedBox(
          height: height * 0.02,
        ),
        Obx(
          () => MyTextFeild(
            controller: controller.heightController,
            hintText: 'Height',
            heightFormat: controller.heightType.value,
            keyboardType: TextInputType.number,
            suffix: SizedBox(
                // margin: EdgeInsets.only(top: height * 0.025),
                width: width * 0.23,
                child: CustomeDropDownForHeightWidget(
                  hint: controller.heightType.value,
                  list: CommonList.heightType,
                  onSelected: (p0, p1) {
                    print(p1);
                    print(p0);
                    controller.heightType.value = p0;
                    // controller.heightType.value = p0;
                    // print('oooooooooo');
                    // print(controller.heightType.value);
                  },
                )),
            validator: 'Height',
          ),
        ),
        SizedBox(height: height * 0.02),
        Row(
          children: [
            SizedBox(
              width: width * 0.07,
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
                isGrey: true,
                hint:
                    (controller.currentUserData.value?.gender?.isEmpty ?? true)
                        ? 'Gender'
                        : controller.currentUserData.value!.gender,
                onSelected: (String value, IconData? icon) {
                  controller.currentUserData.value =
                      controller.currentUserData.value!.copyWith(gender: value);
                },
              ),
            ),
            SizedBox(
              width: width * 0.07,
            ),
            Expanded(
              child: CustomeDropDownWidget(
                hint: (controller.currentUserData.value?.pronouns?.isEmpty ??
                        true)
                    ? 'Pronouns'
                    : controller.currentUserData.value!.pronouns,
                isGrey: true,
                // hint: 'Pronouns',
                list: CommonList.pronounsList,
                onSelected: (String value, IconData? icon) {
                  controller.currentUserData.value = controller
                      .currentUserData.value!
                      .copyWith(pronouns: value);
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
            Obx(() {
              return Expanded(
                child: CustomDatePicker(
                  hintText:
                      (controller.currentUserData.value?.dob.isEmpty ?? true)
                          ? 'Birthday'
                          : controller.currentUserData.value!.dob,
                  onDateChanged: (pickedDate) {
                    controller.setSelectedDate(pickedDate);
                  },
                  iconSize:
                      width * 0.05, // Adjust icon size based on your design
                ),
              );
            }),
            SizedBox(
              width: width * 0.07,
            ),
            Expanded(
              child: CustomeDropDownWidget(
                hint: (controller.currentUserData.value?.religion?.isEmpty ??
                        true)
                    ? 'Religion'
                    : controller.currentUserData.value!.religion,
                isGrey: true,
                // hint: 'Religion',
                list: CommonList.religionList,
                onSelected: (String value, IconData? icon) {
                  controller.currentUserData.value = controller
                      .currentUserData.value!
                      .copyWith(religion: value);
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MySubHeadingText(
              text: 'Hobbies & Interests',
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: width * 0.052,
            ),

            SvgPicture.asset('assets/svg/icons/Edit.svg'),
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
        SizedBox(height: height * 0.025),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.start,
          runSpacing: height * 0.005,
          children: [
            for (var item in controller.hobbiesList)
              CommonTagWidget(
                text: item.hobbiesName,
                image: item.url,
              ),
          ],
        ),
        SizedBox(height: height * 0.005),
      ],
    );
  }
}

class AboutBio extends GetView<EditProfileController> {
  const AboutBio({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DIviderWidget(),
        SizedBox(height: height * 0.02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MySubHeadingText(
              text: 'About Bio',
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: width * 0.052,
            ),

            SvgPicture.asset('assets/svg/icons/Edit.svg'),
            InkWell(
                onTap: () {
                  Get.to(EditBio());
                },
                child: SvgPicture.asset(
                  'assets/svg/icons/Edit.svg',
                  color: AppColor.appColorPurple,
                  width: width * 0.06,
                )),

            // CustomImageView(imagePath: AppSvg.profile,)
          ],
        ),
        SizedBox(height: height * 0.01),
        Obx(
          () => MySubHeadingText(
            text: controller.currentUserData.value!.whoAreYou,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.start,
            fontSize: width * 0.042,
          ),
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
        MySubHeadingText(
          text: 'Lifestyle',
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: width * 0.052,
        ),

        CustomeDropDownWidget(
          downIcon: Icons.keyboard_arrow_down,
          hint: (controller.currentUserData.value?.doYouSmoke?.isEmpty ?? true)
              ? 'Smoking...'
              : controller.currentUserData.value!.doYouSmoke,

          isGrey: true,
          // hint: 'Smoking...',

          list: CommonList.smokeTypeList,
          onSelected: (String value, IconData? icon) {
            controller.currentUserData.value =
                controller.currentUserData.value!.copyWith(doYouSmoke: value);
          },
        ),
        SizedBox(
          height: height * 0.02,
        ),
        CustomeDropDownWidget(
          downIcon: Icons.keyboard_arrow_down,
          hint: (controller.currentUserData.value?.doYouDrinkAlcohol?.isEmpty ??
                  true)
              ? 'Alcohol...'
              : controller.currentUserData.value!.doYouDrinkAlcohol,
          isGrey: true,
          // hint: 'Alcohol...',
          list: CommonList.alcoholTypeList,
          onSelected: (String value, IconData? icon) {
            controller.currentUserData.value = controller.currentUserData.value!
                .copyWith(doYouDrinkAlcohol: value);
          },
        ),
        SizedBox(
          height: height * 0.02,
        ),

        CustomeDropDownWidget(
          downIcon: Icons.keyboard_arrow_down,
          isGrey: true,
          hint:
              (controller.currentUserData.value?.doYouExercise?.isEmpty ?? true)
                  ? 'Exercise...'
                  : controller.currentUserData.value!.doYouExercise,
          // hint: 'Exercise....',
          list: CommonList.exerciseTypeList,
          onSelected: (String value, IconData? icon) {
            controller.currentUserData.value = controller.currentUserData.value!
                .copyWith(doYouExercise: value);
          },
        ),

        // Obx(() => LifestyleItem(
        //       title: 'Smoking Habits',
        //       imagePath: AppSvg.smoke, // Replace with your icon path
        //       value: controller.smokingHabits.value,
        //       onTap: () {
        //         Get.to(SmokeWidget());
        //         // Handle update logic here
        //       },
        //     )),
        // Obx(() => LifestyleItem(
        //       title: 'Drinking Habits',
        //       imagePath: AppSvg.drink, // Replace with your icon path
        //       value: controller.drinkingHabits.value,
        //       onTap: () {
        //         // Handle update logic here
        //         Get.to(AlcoholWidget());
        //       },
        //     )),
        // Obx(() => LifestyleItem(
        //       title: 'Workout',
        //       imagePath: AppSvg.smoke, // Replace with your icon path
        //       value: controller.workout.value,
        //       onTap: () {
        //         // Handle update logic here
        //         Get.to(ExerciseWidget());
        //       },
        //     )),
      ],
    );
  }
}

// class LifestyleItem extends StatelessWidget {
//   final String title;
//   final String imagePath;
//   final String value;
//   final VoidCallback onTap;
//
//   LifestyleItem({
//     super.key,
//     required this.title,
//     required this.imagePath,
//     required this.value,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return InkWell(
//       onTap: onTap,
//       child: ListTile(
//         leading: CustomImageView(
//           imagePath: imagePath,
//         ),
//         title: Text(title),
//         trailing: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               value.isEmpty ? 'Select' : value,
//               style:
//                   TextStyle(color: value.isEmpty ? Colors.grey : Colors.black),
//             ),
//             SizedBox(
//               width: width * 0.025,
//             ),
//             Icon(
//               Icons.arrow_forward_ios,
//               size: width * 0.04,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

class DisablityWidget extends GetView<EditProfileController> {
  DisablityWidget({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Center(
      child: SizedBox(
        width: width * 0.9,
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MySubHeadingText(
                    text: 'Your Disability Type',
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: width * 0.052,
                  ),
                  Text(
                    '(Optional)',
                    style: GoogleFonts.lato(
                      fontSize: Get.width * 0.028,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      color: AppColor.blue,
                      decoration: TextDecoration.none,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),
              CustomeDropDownWidget(
                downIcon: Icons.keyboard_arrow_down,
                hint: (controller.currentUserData.value?.yourDisabilityType
                            ?.isEmpty ??
                        true)
                    ? 'Select your disability type'
                    : controller.currentUserData.value!.yourDisabilityType,
                isGrey: true,
                // hint: 'Select your disability type',
                list: CommonList.disabilityTypeList,
                onSelected: (String value, IconData? icon) {
                  controller.currentUserData.value = controller
                      .currentUserData.value!
                      .copyWith(yourDisabilityType: value);
                },
              ),
              SizedBox(height: height * 0.025),
              MyTextFeild(
                controller: controller.describeDisabilityController,
                hintText: 'Describe your disability',
                maxLines: 5,
                maxLength: 250,
                onChange: (value) {
                  controller.currentUserData.value = controller
                      .currentUserData.value!
                      .copyWith(describeDisability: value);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
