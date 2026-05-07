import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/socket/client/secure_socket_client.dart';
import 'package:justpay/core/network/socket/client/secure_socket_wrapper.dart';
import 'package:justpay/core/network/socket/client/socket_client.dart';

abstract class SecureSocketRequest {
  ISocketClient? socketClient;

  SecureSocketRequest([this.socketClient]) {
    socketClient ??= SecureSocketClient(SecureSocketWrapper());
  }

  Future<OperationResult> handle();
}
