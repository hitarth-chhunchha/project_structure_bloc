import 'package:flutter/material.dart';

import '../../../core/common_widgets/app_annotated_region_widget.dart';
import '../../../core/navigation_manager/navigation_manager.dart';
import '../../../core/utils/app_loader.dart';
import '../../../generated/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.wait([_initLoader()]);

    Future.delayed(const Duration(seconds: 3), () {
      _navigateToApp();
    });
  }

  Future<void> _initLoader() async {
    await Loader.instance.init();
  }

  void _navigateToApp() {
    // todo: navigation
    // final Widget destination;

    // navigateToPageAndRemoveAllPage(destination);
  }

  @override
  Widget build(BuildContext context) {
    return AppAnnotatedRegion(
      systemUiOverlayMode: SystemUiOverlayMode.light,
      child: Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
