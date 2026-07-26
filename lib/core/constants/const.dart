import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../extension/string_extension.dart';

class Const {
  static const int paginationLimit = 10;
  static const double kButtonHeight = 52;
  static const int kCodeLength = 6;
  static const int otpResendSeconds = 60;


  static const String defaultCountryDialCode = "+91";
  static const String defaultCountryCode = "IN";



  static const String dummyImageUrl =
      "https://images.unsplash.com/photo-1529665253569-6d01c0eaf7b6?q=80&w=1985&auto=format&fit=crop";


  static DateTime? backButtonPressedTime;

  static Future<bool> showExitPopup(BuildContext context) async {
    DateTime currentTime = DateTime.now();

    bool backButton =
        backButtonPressedTime == null || currentTime.difference(backButtonPressedTime!) > const Duration(seconds: 3);

    if (backButton) {
      backButtonPressedTime = currentTime;
      'Press again to exit'.toast();
      return false;
    } else {
      SystemNavigator.pop();
      return true;
    }
  }
}
