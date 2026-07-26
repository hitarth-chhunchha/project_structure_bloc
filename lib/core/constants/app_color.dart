import 'package:flutter/material.dart';

class AppColor {
  static Color shimmerBaseColor = Colors.grey.shade200;
  static Color shimmerHighLightColor = Colors.grey.shade400;

  static const Color transparentColor = Color(0x00000000);
  static const Color whiteColor = Color(0xffffffff);
  static const Color blackColor = primaryBg;
  static const Color systemBlueLightColor = Color(0xff007AFF);
  static const Color errorColor = Colors.red;

  static const Color primaryBg = Color(0xff181614);
  static const Color secondaryBg = Color(0xffF8F3EF);
  static const Color lightGold = Color(0xffC8AA84);
  static const Color lightGold12 = Color(0x1FC8AA84);
  static const Color titleText = Color(0xff8C7458);
  static const Color subText = Color(0xffA8A196);
  static const Color borderColor = Color(0xffD4CFC6);
  static const Color border30Color = Color(0x4DD4CFC6);
  static const Color dividerColor = Color(0xffEDE9E2);
  static const Color primaryBgFont = Color(0xffF6F3EE);
  static const Color greenPositive = Color(0xff4A7A57);
  static const Color redNegative = Color(0xff8B0000);
  static const Color yellow = Color(0xffEBA400);


  /// Blend a color with white
  static Color blendOverWhite(Color color, double opacityPercent) {
    final alpha = (255 * opacityPercent).round();
    color.withValues();
    return Color.alphaBlend(color.withAlpha(alpha), Colors.white);
  }
}
