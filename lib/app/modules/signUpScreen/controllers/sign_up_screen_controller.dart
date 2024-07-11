import 'package:ability_amore/app/modules/signUpScreen/model/tagModel.dart';
import 'package:ability_amore/app/widgets/customeDropDownWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../utils/constants/list.dart';


class SignUpScreenController extends GetxController {
  static SignUpScreenController instance = Get.find();

  var minAgeIndex = 0.0.obs;
  var maxAgeIndex = 4.0.obs;

  void updateAgeRange(double min, double max) {
    minAgeIndex.value = min;
    maxAgeIndex.value = max;
  }


  var ageRange = 26.0.obs;
  var distanceRange = 20.0.obs;
  var gender = ''.obs;
  var searchingFor = ''.obs;
  var height = ''.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;

  void updateRange(double value) => ageRange.value = value;
  void updateDistanceRange(double value) => distanceRange.value = value;
  void updateGender(String value) => gender.value = value;
  void updateSearchingFor(String value) => searchingFor.value = value;
  void updateHeight(String value) => height.value = value;
  void updateSmoking(String value) => smoking.value = value;
  void updateAlcohol(String value) => alcohol.value = value;


  //uplode Photo
  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i <= 5; i++) {
      imageList.add(Rx<XFile?>(null));
    }
  }
  //remove image
  void removeImage(int index) {
    imageList[index].value = null;
  }
  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  Future<void> pickImage(int index) async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      imageList[index].value = XFile(pickedImage.path);
    }
  }




  //percnality Tags

  void changeSelectedItems(var selectedItems, TagModel item,) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
  }

  List<TagModel> listOfTage = [
    TagModel(text: 'Reading', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Gardening', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Photography', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Cooking', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Drawing', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Music', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Yoga', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Traveling', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Board Games', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Movie/web series', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Video game', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Long Drive', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Riding', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Camping', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Dancing', image: "assets/percnalityTags/yoga (1).svg"),
    TagModel(text: 'Skin care', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Writing', image: "assets/icons/insta_icon.svg"),
    TagModel(text: 'Trading', image: "assets/icons/insta_icon.svg"),

  ];
  RxList<TagModel> selectedOptions = <TagModel>[].obs;
}
