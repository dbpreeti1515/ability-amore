import 'package:flutter/material.dart';

import '../../widgets/customeDropDownWidget.dart';
import 'app_image.dart';
import 'app_svg.dart';

class CommonList {
  static List<CustomDropdownModel> genderList = [
    CustomDropdownModel(text: 'Female', icon: Icons.female),
    CustomDropdownModel(text: 'Male', icon: Icons.male),
    CustomDropdownModel(text: 'Non-Binary', icon: Icons.transgender),
  ];
  static List<CustomDropdownModel> pronounsList = [
    CustomDropdownModel(text: 'He/Him'),
    CustomDropdownModel(text: 'She/Her'),
  ];
  static List<CustomDropdownModel> religionList = [
    CustomDropdownModel(text: 'Christianity'),
    CustomDropdownModel(text: 'Islam'),
    CustomDropdownModel(text: 'Hinduism'),
    CustomDropdownModel(text: 'Buddhism'),
  ];
  static  List<CustomDropdownModel> smokeTypeList = [
    CustomDropdownModel(text: 'Non-Smoker'),
    CustomDropdownModel(text: 'Regular Smoker'),
    CustomDropdownModel(text: 'Occasional Smoker'),
    CustomDropdownModel(text: 'Trying to Quit Smoking'),
  ];
  static List<CustomDropdownModel> alcoholTypeList = [
    CustomDropdownModel(text: 'Non-Drinker'),
    CustomDropdownModel(text: 'Regular Drinker'),
    CustomDropdownModel(text: 'Occasional Drinker'),
    CustomDropdownModel(text: 'Trying to Cut Down Drinking'),
  ];
  static List<CustomDropdownModel> exerciseTypeList = [
    CustomDropdownModel(text: 'Regularly Exercise'),
    CustomDropdownModel(text: 'Sometimes Exercise'),
    CustomDropdownModel(text: 'Rarely Exercise'),
    CustomDropdownModel(text: 'Never Exercise'),
  ];
  static List<CustomDropdownModel> disabilityTypeList = [
    CustomDropdownModel(text: 'Physical Disability'),
    CustomDropdownModel(text: 'Visual Impairment'),
    CustomDropdownModel(text: 'Hearing Impairment'),
    CustomDropdownModel(text: 'Cognitive Disability'),
    CustomDropdownModel(text: 'Mental Health Condition'),
    CustomDropdownModel(text: 'Non Disabled'),
  ];
  static List<CustomDropdownModel> relationshipTypeList = [
    CustomDropdownModel(text: 'Single'),
    CustomDropdownModel(text: 'In a Relationship'),
    CustomDropdownModel(text: 'Married'),
    CustomDropdownModel(text: 'Divorced'),
    CustomDropdownModel(text: 'Widowed'),
  ];
  static List<CustomDropdownModel> connectWithList = [
    CustomDropdownModel(text: 'Male'),
    CustomDropdownModel(text: 'Female'),
    CustomDropdownModel(text: 'Non-Binary'),
    CustomDropdownModel(text: 'Everyone'),

  ];
  static List<CustomDropdownModel> searchTypeList = [
    CustomDropdownModel(text: 'Friendship'),
    CustomDropdownModel(text: 'Casual Dating'),
    CustomDropdownModel(text: 'Short-Term Relationship'),
    CustomDropdownModel(text: 'Long-Term Relationship'),
    CustomDropdownModel(text: 'Activity Partner'),
    CustomDropdownModel(text: 'Explore All Options'),
  ];
  static List<CustomDropdownModel> searchTypeList1 = [
    CustomDropdownModel(text: 'Friendship'),
    // CustomDropdownModel(text: 'Casual Dating'),
    // CustomDropdownModel(text: 'Short-Term Relationship'),
    // CustomDropdownModel(text: 'Long-Term Relationship'),
    CustomDropdownModel(text: 'Activity Partner'),
    CustomDropdownModel(text: 'Explore All Options'),
  ];

  static List<CustomDropdownModel> searchForList = [
    CustomDropdownModel(text: 'Friends'),
    CustomDropdownModel(text: 'Dating'),
    CustomDropdownModel(text: 'Marriage'),


  ];

  static List<CustomDropdownModel> heightType = [
    CustomDropdownModel(text: 'cm'),
    CustomDropdownModel(text: 'Feet'),
  ];
  static  List<Map<String, String>> hobbies = [
    {'text': 'Writing', 'imagePath': 'assets/icons/writing.png'},
    {'text': 'Card Games', 'imagePath': AppImage.cards},
    {'text': 'Shopping', 'imagePath': AppImage.shoping},
    {'text': 'Long Drive', 'imagePath': AppImage.drive},
    {'text': 'Gardening', 'imagePath': AppImage.gardening},
  ];
  static List<Map<String, String>> lifeStyle = [
    {'text': 'Non-Drinker', 'imagePath': AppSvg.drink},
    {'text': 'Non-smoker', 'imagePath': AppSvg.smoke},
    {'text': 'Sometimes', 'imagePath': AppSvg.sometime},

  ];
  static List<String> cardList = [

    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',

  ];
  static List<Map<String, String>> users = [
    {
      'name': 'Margaret',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/z.png', // Replace with your image path
    },
    {
      'name': 'Melinda Tremblay',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/y.png', // Replace with your image path
    },
    {
      'name': 'May Jast',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/x.png', // Replace with your image path
    },
    {
      'name': 'Sonja Quigley',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/v.png', // Replace with your image path
    },
  ];
  static List<Map<String, String>> superLikesUsers = [

    {
      'name': 'May Jast',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/u.png', // Replace with your image path
    },
    {
      'name': 'Sonja Quigley',
      'location': 'Lives in Portland, Illinois',
      'distance': '1.5 KMs',
      'image': 'assets/images/x.png', // Replace with your image path
    },
  ];
}