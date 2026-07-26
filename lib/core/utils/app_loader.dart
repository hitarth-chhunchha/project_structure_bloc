import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lottie/lottie.dart';

import '../constants/app_color.dart';

class Loader {
  Loader._();

  static final instance = Loader._();

  Future<void> init() async {
    // print("Inside loader init");
    // EasyLoading.init();
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      // ..loadingStyle = EasyLoadingStyle.custom
      ..backgroundColor = AppColor.transparentColor
      ..indicatorColor = AppColor.whiteColor
      ..indicatorType = EasyLoadingIndicatorType.ripple
      ..indicatorSize = 60
      ..maskType = EasyLoadingMaskType.black
      ..dismissOnTap = false
      ..textColor = Colors.transparent
      ..boxShadow = <BoxShadow>[]
      ..userInteractions = false;
  }
}
