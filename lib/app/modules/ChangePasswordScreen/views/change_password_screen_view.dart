import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/customeButtons/customeElevatedButton.dart';
import '../controllers/change_password_screen_controller.dart';
class ChangePasswordScreenView extends GetView<ChangePasswordScreenController> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {Get.back();},
            icon: Icon(
              Icons.arrow_back_ios_new_outlined,
              size: width * 0.05,
            ),
          ),
          centerTitle: true,

          title:  Text('Change Password',style: TextStyle(fontSize: width*0.045,fontWeight: FontWeight.w600),),
        ),
        body: Center(
          child: SizedBox(
            width: width * 0.9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                SizedBox(height: height * 0.02),
                MyTextFeild(hintText: 'Enter old Password',validator: "Password",),
                SizedBox(height: height * 0.03),

                MyTextFeild(hintText: 'Enter New Password',validator: "Password",),
                SizedBox(height: height * 0.03),
                MyTextFeild(hintText: 'Re-enter New Password',validator: "Password",),
                SizedBox(height: height * 0.03),
                CustomButton(
                  text: 'Save',
                  onPressed: () {},
                ),
                SizedBox(height: height * 0.05
                ),
              ],
            ),
          ),
        ));
  }
}
