import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/repository/auth_repository.dart';
import '../../features/notifications/cubit/notifications_cubit.dart';
import '../../local_repository/local_repository.dart';
import '../../network/api_client.dart';
import '../cubit/internet_cubit.dart';

class ServiceLocator {
  static GetIt locator = GetIt.instance;

  static void setupAppScope(SharedPreferences sharedPreferences) {
    /// App-wide singletons (never reset on logout)
    locator.registerSingleton<LocalRepository>(LocalRepositoryImpl(sharedPreferences));

    // Register ApiClient
    locator.registerLazySingleton<ApiClient>(() => ApiClient.instance);

    // Register AuthRepository
    locator.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(locator<ApiClient>(), locator<LocalRepository>()),
    );

    locator.registerLazySingleton<InternetCubit>(() => InternetCubit());
  }

  static void initUserScope() {
    locator.pushNewScope();

    /// Single Instance

    /// New Instances
    locator.registerFactory<NotificationsCubit>(() => NotificationsCubit());

  }

  static Future<void> resetLocator() async {
    await locator.popScope();
    initUserScope();
  }
}
