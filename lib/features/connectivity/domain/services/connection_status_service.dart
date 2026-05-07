import 'dart:async'; //For StreamController/Stream
import 'dart:io'; //InternetAddress utility

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class ConnectionStatusService {
  final Connectivity _connectivity;
  final InternetConnectionChecker _internetConnectionChecker;

  ConnectionStatusService(this._connectivity, this._internetConnectionChecker) {
    _initialize();
  }

  late final StreamController<bool> _connectionChangeController;
  Stream<bool> get connectionChange => _connectionChangeController.stream;

  //This tracks the current connection status
  bool _hasConnection = false;
  bool get hasConnection => _hasConnection;

  //Hook into flutter_connectivity's Stream to listen for changes
  void _initialize() {
    _connectionChangeController = StreamController.broadcast();
    _connectivity.onConnectivityChanged.listen(checkConnection);
  }

  void dispose() {
    _connectionChangeController.close();
  }

  /// Function that actually checks if there is a connection.
  /// We listen only to changes of the connectivity, we don't use the value of the connectivityResult. To be able to use the function without arguments, we set the default value to null.
  Future<bool> checkConnection([ConnectivityResult? _]) async {
    bool previousConnection = _hasConnection;

    try {
      _hasConnection = await _internetConnectionChecker.hasConnection;
    } on SocketException catch (_) {
      _hasConnection = false;
    }

    //The connection status changed send out an update to all listeners
    if (previousConnection != _hasConnection) {
      _connectionChangeController.add(_hasConnection);
    }

    return _hasConnection;
  }
}
