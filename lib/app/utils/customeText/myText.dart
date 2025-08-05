import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/main.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class MyHeadingText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;

  const MyHeadingText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: globalTextScaleFactor,
      builder: (context, scaleFactor, child) {
        return Text(
          text,
          style: GoogleFonts.libreBaskerville(
            fontSize: fontSize ?? MediaQuery.sizeOf(context).width * 0.065,
            fontWeight: fontWeight ?? FontWeight.w700,
            color: color ?? AppColor.appColorPink,
            height: height ?? 1.2,
            decoration: textDecoration ?? TextDecoration.none,
          ),
          textAlign: textAlign ?? TextAlign.center,
          maxLines: maxLines ?? 2,
          overflow: TextOverflow.ellipsis,
          textScaleFactor: scaleFactor,
        );
      },
    );
  }
}

class MySubHeadingText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  const MySubHeadingText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
    this.decorationColor
  });

  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.lato(
          fontSize: fontSize ?? width*0.04,

          fontWeight: fontWeight ?? FontWeight.w400,
          fontStyle: FontStyle.normal,
          color: color ?? Colors.white,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none,
        decorationColor: decorationColor
      ),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 5,
      overflow: TextOverflow.ellipsis,
    );
  }
}



class MyTextHelvetica extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  const MyTextHelvetica({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
  });
  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: TextStyle(
          fontSize: fontSize ?? width / 28,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? Colors.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none,
          fontFamily: "Helvetica"),
      textAlign: textAlign,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}


class MyClickableText extends StatelessWidget {
  final double fontSize;
  final Function onPrivacyPolicyTap;
  final Function onCookiesPolicyTap;

  const MyClickableText({
    super.key,
    required this.fontSize,
    required this.onPrivacyPolicyTap,
    required this.onCookiesPolicyTap,
  });


  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text:
        'By tapping "Sign in", you agree to our Terms. Learn how we process your data in our ',
        style: TextStyle(
          fontSize: fontSize,
          color: Colors.white,
          // Default text color
        ),
        children: [
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(
              fontSize: fontSize,
              color: AppColor.appColorPink, // Color for "Privacy Policy"
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = onPrivacyPolicyTap as GestureTapCallback?,
          ),
          TextSpan(
            text: ' and ',
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white, // Default text color
            ),
          ),
          TextSpan(
            text: 'Cookies Policy.',
            style: TextStyle(
              fontSize: fontSize,
              color: AppColor.appColorPink, // Color for "Privacy Policy"
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = onCookiesPolicyTap as GestureTapCallback?,
          ),
        ],
      ),
    );
  }
}


// class MyHeadingText extends StatelessWidget {
//   final String text;
//   final double? fontSize;
//   final Color? color;
//   final FontWeight? fontWeight;
//   final double? height;
//   final int? maxLines;
//   final TextAlign? textAlign;
//   final TextDecoration? textDecoration;
//   const MyHeadingText({
//     super.key,
//     required this.text,
//     this.fontSize,
//     this.color,
//     this.fontWeight,
//     this.height,
//     this.maxLines,
//     this.textAlign,
//     this.textDecoration,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final heights = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Text(
//       text,
//       style: GoogleFonts.libreBaskerville(
//           fontSize: fontSize ?? width*0.065,
//           fontWeight: fontWeight ?? FontWeight.w700,
//           fontStyle: FontStyle.normal,
//           color: color ?? AppColor.appColorPink,
//           height: height ?? (heights > 650 ? heights / 600 : heights / 600),
//           decoration: textDecoration ?? TextDecoration.none),
//       textAlign: textAlign??TextAlign.center,
//       maxLines: maxLines ?? 2,
//       overflow: TextOverflow.ellipsis,
//     );
//   }
// }
