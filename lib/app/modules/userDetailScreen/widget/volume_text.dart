import 'package:ability_amore/app/repository/textToSpeechController.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
class VolumeText extends StatelessWidget {
   VolumeText({
    super.key, required this.text,required this.holeText
  });
  final String text;
  final String holeText;
  var isPlaying = true.obs;

  @override
  Widget build(BuildContext context) {
    TTSController ttsController = Get.put(TTSController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: theme.textTheme.headlineSmall!
              .copyWith(color: AppColor.black,
              fontSize: Get.width*.061,
              fontWeight: FontWeight.w600),
        ),
        IconButton(onPressed: (){
          if(isPlaying.value) {
            ttsController.speak('$text$holeText');
            isPlaying.value= false;
          }else {
            ttsController.stop();
            isPlaying.value= true;
          }
        }, icon: SvgPicture.asset(AppSvg.volume),iconSize: Get.width*0.03,),
      ],
    );
  }
}