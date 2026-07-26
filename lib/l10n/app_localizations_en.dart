// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'App Name';

  @override
  String welcome(String name) {
    return 'Welcome, $name';
  }

  @override
  String get noInternetAvailable => 'No Internet Available';

  @override
  String get pleaseConnectInternet => 'Please connect to an internet connection to continue using the application.';

  @override
  String get retry => 'Retry';

  @override
  String pleaseEnter(String fieldName) {
    return 'Please enter $fieldName';
  }

  @override
  String pleaseSelect(String fieldName) {
    return 'Please select $fieldName';
  }

  @override
  String get sessionExpiredMsg => 'Your session has expired or authentication failed. Please log in again to continue.';

  @override
  String get error => 'Something went wrong';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotificationsYet => 'No Notifications Yet';

  @override
  String get noNotificationsMsg => 'You have no notifications at the moment. Check back later!';

  @override
  String get markAllAsRead => 'Mark all as read';
}
