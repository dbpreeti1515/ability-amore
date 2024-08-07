import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../app/utils/constants/application_colors.dart';
import '../app/utils/size/size_utils.dart';
ThemeData get theme => ThemeHelper().themeData();
class ThemeHelper {


 

  /// Returns the lightCode colors for the current theme.


  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme = ColorSchemes.primaryColorScheme;
    // _supportedColorScheme[_appTheme] ?? ColorSchemes.primaryColorScheme;
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColor.appColorPink,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColor.appColorPink,
          selectionHandleColor: AppColor.appColorPink,
          selectionColor: AppColor.appColorPink.withOpacity(0.5),
        ),
      scaffoldBackgroundColor: AppColor.white,

      appBarTheme: AppBarTheme(
        //backgroundColor: AppColor.white,
        elevation: 5,
        actionsIconTheme: IconThemeData(
          color: AppColor.black,
        ),

        surfaceTintColor: AppColor.white,
        color: AppColor.white,
      ),
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
      textTheme: TextThemes.textTheme(colorScheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: colorScheme.primaryContainer.withOpacity(0.1),
          elevation: 4,
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          side: BorderSide(
            color: colorScheme.primary,
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return AppColor.black.withOpacity(0.4);
        }),
        visualDensity: const VisualDensity(
          vertical: -4,
          horizontal: -4,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return Colors.transparent;
        }),
        side: BorderSide(
          color: AppColor.black,
          width: 1,
        ),
        visualDensity: const VisualDensity(
          vertical: -4,
          horizontal: -4,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: Colors.grey,
        thickness: 1,
        space: 1,
      ),
    );
  }



  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}
/// Class containing the supported color schemes.
class ColorSchemes {
  static const primaryColorScheme = ColorScheme.light(
    // Primary colors
    primary: Color(0xFFFF4081),
    secondary: Color(0xFFF8C6FF),

    primaryContainer: Color(0xFFFF69B4),
    secondaryContainer: Color(0xFFFFD3DE),

    // Error colors
    errorContainer: Color(0X2600AA5B),
    onError: Color(0XFFD1D1D6),

    // On colors(text colors)
    onPrimary: Color(0xFFFF93A6),
    onPrimaryContainer: Color(0X7FFFFFFF),
  );
}
class TextThemes {
  static TextTheme textTheme(ColorScheme colorScheme) => TextTheme(
    bodyLarge: TextStyle(
      color: AppColor.black,
      fontSize:mediaQueryData.size.width * 0.041,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.036,//14
      fontFamily: 'Lato',
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.031,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w400,
    ),
    headlineLarge: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.081,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.071,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w700,
    ),
    headlineSmall: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.051,//20
      fontFamily: 'Lato',
      fontWeight: FontWeight.w700,
    ),
    labelLarge: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.031,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w500,
    ),
    labelMedium: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.031,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w400,
    ),
    labelSmall: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.026,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w400,
    ),
    titleLarge: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.046,//18
      fontFamily: 'Lato',
      fontWeight: FontWeight.w500,
    ),
    titleMedium: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.041,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w500,
    ),
    titleSmall: TextStyle(
      color: AppColor.black,
      fontSize: mediaQueryData.size.width  * 0.036,
      fontFamily: 'Lato',
      fontWeight: FontWeight.w500,
    ),
  );
}
