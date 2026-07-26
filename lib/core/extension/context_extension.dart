import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../constants/text_styles.dart';

extension LocalizationExt on BuildContext {
  AppLocalizations get tr => AppLocalizations.of(this)!;
}

extension NavigatorExt on BuildContext {
  Future<T?> push<T>(Route<T> route) => Navigator.push(this, route);

  void pop<T extends Object>([T? result]) => Navigator.pop(this, result);

  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) =>
      Navigator.pushNamed<T?>(this, routeName, arguments: arguments);

  bool canPop() => Navigator.canPop(this);

  void popUntil(RoutePredicate predicate) =>
      Navigator.popUntil(this, predicate);
}

extension ScreenSizeExt on BuildContext {
  double get height => MediaQuery.sizeOf(this).height;
  double get width => MediaQuery.sizeOf(this).width;
}

extension TextStyleExt on BuildContext {
  TextStyle? get fontStyleSemiBold14 => TextStyles.textSmMedium.copyWith(fontWeight: FontWeight.w600);
  TextStyle? get fontStyleMedium12 => TextStyles.textXsMedium;
  TextStyle? get fontStyleRegular12 => TextStyles.textXsRegular;
  TextStyle? get fontStyleMedium14 => TextStyles.textSmMedium;
}
