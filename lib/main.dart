import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/service_locator/service_locator.dart';
import 'features/main_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await requiredInitialization();
  setOrientations();
  runApp(const MainApp());
}

void setOrientations() {
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}

Future<void> requiredInitialization() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  ServiceLocator.setupAppScope(sharedPreferences);
  ServiceLocator.initUserScope();
}
