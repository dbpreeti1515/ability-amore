import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/match_controller.dart';
class MatchScreen extends StatelessWidget {
   MatchScreen({super.key});
  final controller = Get.put(MatchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child:  Text('This is match screen'),),);
  }
}
