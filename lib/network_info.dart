import 'package:web/web.dart' as web;
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    if (kIsWeb) {
      // استخدم window.navigator.onLine من package:web
      return web.window.navigator.onLine ?? false;
    } else {
      final result = await connectivity.checkConnectivity();
      return result != ConnectivityResult.none;
    }
  }
}
