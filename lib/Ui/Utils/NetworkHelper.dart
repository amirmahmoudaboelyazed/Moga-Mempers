// utils/network_helper.dart
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  static final NetworkHelper _instance = NetworkHelper._internal();
  factory NetworkHelper() => _instance;
  NetworkHelper._internal();

  StreamSubscription<ConnectivityResult>? _subscription;

  void onReconnect(Function onConnected) {
    _subscription = Connectivity().onConnectivityChanged.listen((result) {
      if (result != ConnectivityResult.none) {
        onConnected(); // Trigger action when connected
      }
    });
  }

  void dispose() {
    _subscription?.cancel();
  }

  Future<bool> isConnected() async {
    final status = await Connectivity().checkConnectivity();
    return status != ConnectivityResult.none;
  }


  Future<bool> isWifiConnected() async {
    final status = await Connectivity().checkConnectivity();
    return status == ConnectivityResult.wifi;
  }

  Future<ConnectivityResult> connectionType() async {
    return await Connectivity().checkConnectivity();
  }

}
