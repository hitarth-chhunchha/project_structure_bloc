import 'dart:async';
import 'dart:ui';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import './../common_screen/no_internet_screen.dart';
import './../common_widgets/app_overlay.dart';
import './../navigation_key/global_key.dart';

class InternetCubit extends Cubit<bool> {
  InternetCubit() : super(true);

  StreamSubscription<List<ConnectivityResult>>? _streamSubscription;
  final Connectivity _connectivity = Connectivity();

  void showInternetScreen({required VoidCallback onRetry}) {
    if (!AppOverlay().isVisible) {
      AppOverlay().show(
        GlobalVariable.appContext,
        NoInternetScreen(onRetry: onRetry),
      );
    }
  }

  void hideInternetScreen() {
    if (AppOverlay().isVisible) {
      AppOverlay().hide();
    }
  }

  Future<bool> checkForInternet() async {
    final res = await _connectivity.checkConnectivity();
    if (res.isEmpty || res.contains(ConnectivityResult.none)) {
      return false;
    } else {
      return true;
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
