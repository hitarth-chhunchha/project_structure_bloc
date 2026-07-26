import 'dart:async';
import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/cubit/internet_cubit.dart';
import '../../core/extension/context_extension.dart';
import '../../core/extension/string_extension.dart';
import '../../core/navigation_key/global_key.dart';
import '../../core/service_locator/service_locator.dart';
import '../../core/utils/logger_utils.dart';
import '../../local_repository/local_repository.dart';
import '../api_result_constant.dart';

class ApiInterceptor extends Interceptor {
  final Dio dio;

  // Global state to pause concurrent requests when offline
  static Completer<void>? _offlineCompleter;

  ApiInterceptor({required this.dio});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final localRepo = ServiceLocator.locator<LocalRepository>();
    final String token = await localRepo.getData(LocalStorageKey.bearerToken) as String? ?? '';
    
    logger.w("Token :- $token");

    ///TODO: Additional headers can be passed here
    options.headers.addAll({
      "Accept-Language": Localizations.localeOf(
        GlobalVariable.appContext,
      ).toString(),
      "Platform": Platform.isAndroid ? "Android" : "iOS",
      "AppVersion": "1.0.0",
    });
    if (token.isNotEmpty) {
      options.headers.addAll({"Authorization": "Bearer $token"});
    }
    final internetCubit = GlobalVariable.appContext.read<InternetCubit>();
    bool hasInternet = await internetCubit.checkForInternet();
    bool showNoInternetScreen = options.extra['showNoInternetScreen'] ?? true;
    if (!hasInternet) {
      if (!showNoInternetScreen) {
        return handler.reject(
          DioException(
            requestOptions: options,
            error: DioExceptionType.connectionError,
            type: DioExceptionType.connectionError,
          ),
        );
      }
      // 1. Thread Synchronization: Only the FIRST offline request triggers the UI
      final isFirstOfflineRequest = _offlineCompleter == null;
      if (isFirstOfflineRequest) {
        _offlineCompleter = Completer<void>();

        internetCubit.showInternetScreen(
          onRetry: () async {
            // When they tap retry, we test the connection again
            if (await internetCubit.checkForInternet()) {
              internetCubit.hideInternetScreen();

              // Unblock ALL pending requests simultaneously
              if (_offlineCompleter != null &&
                  !_offlineCompleter!.isCompleted) {
                _offlineCompleter!.complete();
              }
              _offlineCompleter = null;
            }
          },
        );
      }

      // 2. All offline requests (first and subsequent) wait here
      await _offlineCompleter!.future;

      // 3. Automatically fetch the request again once unblocked
      try {
        final response = await dio.fetch(options);
        return handler.resolve(response);
      } catch (e) {
        if (e is DioException) {
          return handler.reject(e);
        } else {
          return handler.reject(
            DioException(requestOptions: options, error: e),
          );
        }
      }
    } else {
      return handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _handleError(err);
    return handler.next(err);
  }

  void _handleError(DioException e) {
    final localRepo = ServiceLocator.locator<LocalRepository>();
    switch (e.response?.statusCode) {
      case APIResultConstant.userUnauthorised:
        localRepo.clearLoginData();
        GlobalVariable.appContext.tr.sessionExpiredMsg.toast();
        // navigateToPageAndRemoveAllPage(const SignInScreen()); // todo:
        break;
      case APIResultConstant.notFound:
        GlobalVariable.appContext.tr.error.toast();
        break;
      case APIResultConstant.userDeleted:
        localRepo.clearLoginData();
        GlobalVariable.appContext.tr.error.toast();
        // navigateToPageAndRemoveAllPage(const SignInScreen()); // todo:
        break;
      case APIResultConstant.underMaintenance:
        // navigateToPageAndRemoveAllPage(const UnderMaintenanceScreen()); // todo:
        break;
      case APIResultConstant.forceUpdate:
        // navigateToPageAndRemoveAllPage(const ForceUpdateScreen()); // todo:
        break;
      default:
        break;
    }
  }
}
