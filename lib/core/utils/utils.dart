import 'package:connectivity_plus/connectivity_plus.dart';

class Utils {
  Utils._();

  static final instance = Utils._();

  Future<bool> isConnected() async {
    List<ConnectivityResult> connectivityResult = await (Connectivity()
        .checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return false;
    }
    return true;
    // return await InternetConnectionChecker.instance.hasConnection;
  }
}
