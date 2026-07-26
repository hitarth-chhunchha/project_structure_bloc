import 'package:flutter/material.dart';

class CustomAppBar {
  static PreferredSizeWidget backActionAppBar({
    required String title,
    bool isLeadingClose = false,
    Widget? customLeading,
  }) {
    return AppBar(
      title: Text(title),
      leading: customLeading,
    );
  }
}
