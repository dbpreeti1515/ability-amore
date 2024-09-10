import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialIconsWidget extends StatelessWidget {
  const SocialIconsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;

    return SizedBox(
      width: width * 0.68,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
              onPressed: () {
                FirebaseAuthService().signInWithGoogle();
              },
              icon: SvgPicture.asset(
                AppSvg.googleIcon,
                width: width * 0.08,
              )),
          // IconButton(
          //     onPressed: () {},
          //     icon: SvgPicture.asset(AppSvg.faceBookIconIcon,
          //         width: width * 0.08)),
          // IconButton(
          //     onPressed: () {},
          //     icon:
          //         SvgPicture.asset(AppSvg.instagramIcon, width: width * 0.08)),
          // IconButton(
          //     onPressed: () {},
          //     icon: SvgPicture.asset(AppSvg.xIcon, width: width * 0.08)),
        ],
      ),
    );
  }
}
