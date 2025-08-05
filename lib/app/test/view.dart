import 'package:ability_amore/app/test/controller.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';


class CardSliderPage extends StatelessWidget {
  final CardSliderController controller = Get.put(CardSliderController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Card Slider'),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () => controller.nextCard(),
          child: Obx(() => AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            child: Card(
              key: ValueKey<int>(controller.currentIndex.value),
              elevation: 4.0,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(
                  child: CustomImageView(
                    imagePath:
                    controller.cardList[controller.currentIndex.value],

                  ),
                ),
              ),
            ),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(1.0, 0.0),
                  end: Offset.zero,

                ).animate(animation),
                child: child,
              );
            },
          )),
        ),
      ),
    );
  }
}




//{
//  "project_info": {
//    "project_number": "932180165432",
//    "project_id": "abilityamore-bf309",
//    "storage_bucket": "abilityamore-bf309.appspot.com"
//  },
//  "client": [
//    {
//      "client_info": {
//        "mobilesdk_app_id": "1:932180165432:android:c3e9e8b2b3b91a9196b7cd",
//        "android_client_info": {
//          "package_name": "com.abilityAmore.ability_amore"
//        }
//      },
//      "oauth_client": [],
//      "api_key": [
//        {
//          "current_key": "AIzaSyBzMCz2nlnjUulmevRL02LeSRg_6EQW34E"
//        }
//      ],
//      "services": {
//        "appinvite_service": {
//          "other_platform_oauth_client": []
//        }
//      }
//    }
//  ],
//  "configuration_version": "1"
//}