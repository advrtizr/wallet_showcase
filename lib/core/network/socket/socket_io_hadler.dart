import 'dart:async';

import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:socket_io_client/socket_io_client.dart';

class SocketIOHandler {
  /// Socket events.
  final String sendDataEvent = 'send';
  final String getStatusEvent = 'status';

  final int reconnectionDelay = 30000;
  final int reconnectionAttempts = 30;

  Socket? _socketClient;

  SocketIOHandler();

  void configure(String url) {
    _socketClient = io(
        url,
        OptionBuilder()
            .setTransports(['websocket'])
            .setReconnectionDelay(reconnectionDelay)
            .setReconnectionAttempts(reconnectionAttempts)
            .build());

    _socketClient?.connect();
  }

  Future<bool> sendData(String dataJson) async {
    if (_socketClient == null)
      throw Exception('Socket client is not configured');
    if (!_socketClient!.connected)
      throw Exception('Socket client is not connected');
    // Pass a ramdom value from a checkSum.
    _socketClient?.emit(sendDataEvent, dataJson);

    final responseCompleter = Completer<bool>();

    _socketClient?.on(getStatusEvent, (response) {
      if (response == null) return;

      // Parse status to figure out it's value.
      final bool isSuccess = response['status'];

      // Terminate socket connection.
      _socketClient?.disconnect();
      _socketClient?.dispose();
      responseCompleter.complete(isSuccess);
    });

    return await responseCompleter.future.timeout(
      socketRequestTimeout,
      onTimeout: () {
        // Show error.
        Logger.error(message: 'Socket request timeout');
        return false;
      },
    );
  }
}
