import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import '../constants/app_color.dart';
import '../navigation_key/global_key.dart';
import '../utils/enum.dart';
import 'num_extension.dart';

extension StringExtension on String {
  //* -----------------function------------------

  String toCurrency(BuildContext context) {
    return (num.tryParse(this) ?? 0).toCurrency(context);
  }

  ///Capital first latter
  ///Ex: james bond => James bond
  String capitalizeFirst() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String toTitleCase() {
    // Normalize to lowercase and replace underscores/dashes with spaces
    String cleaned = replaceAllMapped(RegExp(r'[_\-]'), (match) => ' ');

    // Insert space before camelCase/PascalCase transitions
    cleaned = cleaned.replaceAllMapped(
      RegExp(r'(?<=[a-z])(?=[A-Z])'),
      (match) => ' ',
    );

    // Capitalize each word
    return cleaned
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }


  Future<bool?> toast({
    Toast length = Toast.LENGTH_LONG,
    ToastDisplayGravity gravity = ToastDisplayGravity.bottom,
    Color bgColor = AppColor.blackColor,
    Color textColor = AppColor.whiteColor,
  }) {
    if (isEmpty) return Future.value(false);

    return Fluttertoast.showToast(
      msg: this,
      toastLength: length,
      gravity: setToastGravity(gravity),
      timeInSecForIosWeb: 1,
      backgroundColor: bgColor,
      textColor: textColor,
      fontSize: 16.0,
    );
  }
}

ToastGravity setToastGravity(ToastDisplayGravity gravity) {
  final keyboardHeight = MediaQuery.of(
    GlobalVariable.appContext,
  ).viewInsets.bottom;

  switch (gravity) {
    case ToastDisplayGravity.center:
      return ToastGravity.CENTER;
    case ToastDisplayGravity.bottom:
      return keyboardHeight > 0 ? ToastGravity.TOP : ToastGravity.BOTTOM;
    case ToastDisplayGravity.top:
      return ToastGravity.TOP;
  }
}
