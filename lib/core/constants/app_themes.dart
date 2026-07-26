import 'package:flutter/material.dart';
import 'package:project_setup/generated/fonts.gen.dart';

import 'app_color.dart';

class AppThemes {
  static Map<AppTheme, ThemeData> appThemeData(String fontFamily) => {
    AppTheme.lightTheme: lightThemeData(fontFamily),
    AppTheme.darkTheme: darkThemeData(fontFamily),
  };
}

enum AppTheme { lightTheme, darkTheme }

ThemeData lightThemeData(String? fontFamily) {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.secondaryBg,
    brightness: Brightness.light,
    colorScheme: lightThemeColors(),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.secondaryBg,
      elevation: 0.0,
      iconTheme: const IconThemeData(color: AppColor.whiteColor),
      titleTextStyle: TextStyle(
        fontSize: 22,
        color: AppColor.whiteColor,
        fontWeight: FontWeight.w600,
        fontFamily: FontFamily.dMSans,
      ),
      toolbarTextStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      // systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.light),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        backgroundColor: Colors.transparent,
        textStyle: TextStyle(
          fontSize: 16,
          color: AppColor.titleText,
          fontWeight: FontWeight.w500,
          fontFamily: FontFamily.dMSans,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        // side: const BorderSide(color: AppColor.borderColor),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColor.borderColor),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    fontFamily: fontFamily ?? FontFamily.dMSans,
    dividerColor: AppColor.borderColor,
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 20,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineLarge: TextStyle(
        fontSize: 18,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineMedium: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineSmall: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodyLarge: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodyMedium: TextStyle(
        fontSize: 12,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w600,
        fontFamily: FontFamily.dMSans,
      ),
    ),
    extensions: <ThemeExtension<dynamic>>[],
  );
}

ThemeData darkThemeData(String? fontFamily) {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.blackColor,
    fontFamily: fontFamily,
    brightness: Brightness.dark,
    datePickerTheme: DatePickerThemeData(
      headerBackgroundColor: AppColor.whiteColor,
      headerForegroundColor: AppColor.whiteColor,
      backgroundColor: AppColor.whiteColor,
      rangePickerHeaderForegroundColor: AppColor.whiteColor,
      rangePickerHeaderBackgroundColor: AppColor.whiteColor,
      rangeSelectionBackgroundColor: AppColor.whiteColor.withOpacity(0.1),
      rangePickerBackgroundColor: AppColor.whiteColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      iconTheme: IconThemeData(
        color: AppColor.whiteColor, // Set the color of the back icon
      ),
      // systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.light),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        backgroundColor: Colors.transparent,
        textStyle: TextStyle(
          fontSize: 12,
          color: AppColor.blackColor,
          fontWeight: FontWeight.w400,
          fontFamily: FontFamily.dMSans,
        ),
      ),
    ),
    dividerColor: AppColor.borderColor,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    colorScheme: darkThemeColors(),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 20,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineLarge: TextStyle(
        fontSize: 18,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineMedium: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      headlineSmall: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodyLarge: TextStyle(
        fontSize: 14,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodyMedium: TextStyle(
        fontSize: 12,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.dMSans,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        color: AppColor.blackColor,
        fontWeight: FontWeight.w600,
        fontFamily: FontFamily.dMSans,
      ),
    ),
  );
}

ColorScheme lightThemeColors() {
  return const ColorScheme(
    brightness: Brightness.light,
    primary: AppColor.titleText,
    onPrimary: AppColor.primaryBg,
    secondary: AppColor.secondaryBg,
    onSecondary: AppColor.blackColor,
    primaryContainer: AppColor.whiteColor,
    onPrimaryContainer: AppColor.blackColor,
    error: AppColor.errorColor,
    onError: AppColor.whiteColor,
    surface: AppColor.whiteColor,
    onSurface: AppColor.borderColor,
    outline: AppColor.borderColor,
  );
}

ColorScheme darkThemeColors() {
  return const ColorScheme(
    brightness: Brightness.dark,
    primary: AppColor.primaryBg,
    onPrimary: AppColor.whiteColor,
    secondary: AppColor.whiteColor,
    onSecondary: AppColor.blackColor,
    primaryContainer: AppColor.blackColor,
    onPrimaryContainer: AppColor.blackColor,
    error: AppColor.errorColor,
    onError: AppColor.whiteColor,
    surface: AppColor.blackColor,
    onSurface: AppColor.borderColor,
    outline: AppColor.borderColor,
  );
}
