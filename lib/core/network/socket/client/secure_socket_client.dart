import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/socket/client/secure_socket_wrapper.dart';
import 'package:justpay/core/network/socket/client/socket_client.dart';
import 'package:justpay/core/constants/constants.dart';

class SecureSocketClient implements ISocketClient {
  final SecureSocketWrapper _secureSocketWrapper;

  SecureSocketClient(this._secureSocketWrapper);

  @override
  Future<OperationResult> send({
    required dynamic host,
    required int port,
    required List<int> data,
  }) async {
    SecureSocket? socket;

    try {
      socket = await _secureSocketWrapper.connect(
        host,
        port,
        context: SecurityContext(withTrustedRoots: true),
        onBadCertificate: (c) => true,
        timeout: socketRequestTimeout,
      );

      socket.add(data);

      List<int> response = await _receive(socket).timeout(
        socketRequestTimeout,
        onTimeout: () => Uint8List.fromList([]),
      );

      if (response.isEmpty) throw SocketException('Empty response');

      return OperationResult.onSuccess(response);
    } on SocketException catch (e) {
      return OperationResult.onError(ErrorCode.socket_result_error, debugMessage: 'Socket send error: ${e.toString()}');
    } catch (e) {
      return OperationResult.onError(ErrorCode.network_socket_error,
          debugMessage: 'Socket send error: ${e.toString()}');
    } finally {
      socket?.destroy();
    }
  }

  // Unable to include _receive method in unit tests, because the value is return by the internal Completer, which can't be mocked.
  Future<List<int>> _receive(SecureSocket socket) {
    final responseCompleter = Completer<Uint8List>();

    socket.listen(
        (data) {
          responseCompleter.complete(data);
        },
        cancelOnError: false,
        onError: (e) {
          responseCompleter.complete(Uint8List.fromList([]));
        });

    return responseCompleter.future;
  }
}
