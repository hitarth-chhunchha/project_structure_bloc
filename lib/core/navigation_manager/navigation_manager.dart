import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../navigation_key/global_key.dart';

Future<dynamic> navigateToPageAndRemoveAllPage(
  Widget routePage, {
  Widget? currentWidget,
}) {
  return Navigator.of(GlobalVariable.appContext).pushAndRemoveUntil(
    CupertinoPageRoute(
      builder: (context) => routePage,
      settings: RouteSettings(name: "/$routePage"),
    ),
    (route) => false,
  );
}

void popUntilFirstRoute({BuildContext? context}) {
  return Navigator.of(
    context ?? GlobalVariable.appContext,
  ).popUntil((route) => route.isFirst);
}

Future<dynamic> navigateToPage(Widget routePage, {Widget? currentWidget}) {
  try {
    FocusManager.instance.primaryFocus!.unfocus();
  } catch (e) {
    //  FirebaseCrashlytics.instance.recordError(e, s);
  }
  return Navigator.push(
    GlobalVariable.appContext,
    CupertinoPageRoute(
      builder: (context) => routePage,
      settings: RouteSettings(name: "/$routePage"),
    ),
  );
}

Future<dynamic> navigateToPageAndRemoveCurrentPage(
  Widget routePage, {
  Widget? currentWidget,
}) {
  return Navigator.pushReplacement(
    GlobalVariable.appContext,
    CupertinoPageRoute(
      builder: (context) => routePage,
      settings: RouteSettings(name: "/$routePage"),
    ),
  );
}

bool isCurrentScreen(Widget screen) {
  bool isCurrent = false;
  Navigator.popUntil(GlobalVariable.appContext, (route) {
    if (route.settings.name == "/$screen") {
      isCurrent = true;
    }
    return true;
  });
  return isCurrent;
}
