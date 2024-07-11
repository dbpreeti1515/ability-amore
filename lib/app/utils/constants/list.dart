import 'package:flutter/material.dart';

import '../../widgets/customeDropDownWidget.dart';

class CommonList {
  static List<CustomDropdownModel> genderList = [
    CustomDropdownModel(text: 'women', icon: Icons.female),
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
    CustomDropdownModel(text: 'Trying to Quit'),
  ];
  static List<CustomDropdownModel> alcoholTypeList = [
    CustomDropdownModel(text: 'Non-Drinker'),
    CustomDropdownModel(text: 'Regular Drinker'),
    CustomDropdownModel(text: 'Occasional Drinker'),
    CustomDropdownModel(text: 'Trying to Cut Down'),
  ];
  static List<CustomDropdownModel> exerciseTypeList = [
    CustomDropdownModel(text: 'Regularly'),
    CustomDropdownModel(text: 'Sometimes'),
    CustomDropdownModel(text: 'Rarely'),
    CustomDropdownModel(text: 'Never'),
  ];
  static List<CustomDropdownModel> disabilityTypeList = [
    CustomDropdownModel(text: 'Physical Disability'),
    CustomDropdownModel(text: 'Visual Impairment'),
    CustomDropdownModel(text: 'Hearing Impairment'),
    CustomDropdownModel(text: 'Cognitive Disability'),
    CustomDropdownModel(text: 'Mental Health Condition'),
  ];
  static List<CustomDropdownModel> relationshipTypeList = [
    CustomDropdownModel(text: 'Single'),
    CustomDropdownModel(text: 'In a Relationship'),
    CustomDropdownModel(text: 'Married'),
    CustomDropdownModel(text: 'Divorced'),
    CustomDropdownModel(text: 'Widowed'),
  ];
  static List<CustomDropdownModel> connectWithList = [
    CustomDropdownModel(text: 'Men'),
    CustomDropdownModel(text: 'Women'),
    CustomDropdownModel(text: 'Non-Binary'),
    CustomDropdownModel(text: 'Everyone'),

  ];
  static List<CustomDropdownModel> searchTypeList = [
    CustomDropdownModel(text: 'Friendship'),
    CustomDropdownModel(text: 'Casual Dating'),
    CustomDropdownModel(text: 'Short-Term Relationship'),
    CustomDropdownModel(text: 'Long-Term Relationship'),
    CustomDropdownModel(text: 'Activity Partner'),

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
}