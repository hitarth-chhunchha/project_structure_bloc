import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import '../core/common_widgets/app_annotated_region_widget.dart';
import '../core/constants/app_themes.dart';
import '../core/cubit/internet_cubit.dart';
import '../core/navigation_key/global_key.dart';
import '../core/service_locator/service_locator.dart';
import '../generated/fonts.gen.dart';

import '../l10n/app_localizations.dart';
import 'splash/presentation/splash_screen.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return AppAnnotatedRegion(
      systemUiOverlayMode: SystemUiOverlayMode.dark,
      child:  MultiBlocProvider(
        providers: [
          BlocProvider<InternetCubit>(create: (_) => ServiceLocator.locator<InternetCubit>()),
        ],
        child: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: MaterialApp(
            localizationsDelegates: [
              ...AppLocalizations.localizationsDelegates,
              CountryLocalizations.getDelegate(enableLocalization: false),
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            title: "App Name",
            themeMode: ThemeMode.light,
            theme: lightThemeData(FontFamily.dMSans),
            darkTheme: darkThemeData(FontFamily.dMSans),
            navigatorKey: GlobalVariable.navigatorKey,
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            builder: EasyLoading.init(
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: child!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
