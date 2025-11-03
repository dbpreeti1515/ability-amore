import 'package:ability_amore/app/repository/textToSpeechController.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../theme/theme.dart';
class VolumeText extends StatelessWidget {
   VolumeText({
    super.key, required this.text,required this.holeText, this.textSize, this.fontWeight = FontWeight.w600, this.color = AppColor.black
  });
  final String text;
  final String holeText;
  final double? textSize;
  final FontWeight fontWeight;
  final Color color;
  var isPlaying = true.obs;


  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    TTSController ttsController = Get.put(TTSController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width*0.75,
          child: Text(
            text,
            style: theme.textTheme.headlineSmall!
                .copyWith(color: color,
                fontSize: textSize??Get.width*.061,
                fontWeight: fontWeight),
          ),
        ),
        IconButton(onPressed: (){
          if(isPlaying.value) {
            print("speaking--==--");
            ttsController.speak('$text$holeText');
            isPlaying.value= false;
            print("not speaking--==--");
          }else {
            print("else part--==--");
            ttsController.stop();
            isPlaying.value= true;
          }
        }, icon: SvgPicture.asset(AppSvg.volume),iconSize: Get.width*0.03,),
      ],
    );
  }
}