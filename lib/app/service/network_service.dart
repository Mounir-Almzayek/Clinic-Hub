import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

class NetworkService {
  static final Connectivity _connectivity = Connectivity();

  static Future<void> init() async {
    try{
      _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    }catch (e){
      if (kDebugMode) {
        print("NetworkService initialization failed: $e");
      }
    }
  }

  static void _updateConnectionStatus(List<ConnectivityResult> connectivityResults) {
    //connectivityResults.contains(ConnectivityResult.none)
    //TODO
  }
}