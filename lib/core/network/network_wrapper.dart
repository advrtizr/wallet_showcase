import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/rest_requests/rest_request.dart';
import 'package:justpay/core/network/socket/request/socket_request.dart';
import 'package:justpay/features/connectivity/domain/services/connection_status_service.dart';

abstract class INetworkWrapper {
  Future<OperationResult> performRest(RestRequest request);
  Future<OperationResult> performSocket(SecureSocketRequest request);
}

class NetworkWrapper implements INetworkWrapper {
  final ConnectionStatusService _connectionStatus;

  const NetworkWrapper(this._connectionStatus);

  @override
  Future<OperationResult> performRest(RestRequest request) async {
    bool hasConnection = await _connectionStatus.checkConnection(null);
    if (!hasConnection) {
      return OperationResult.onError(
        ErrorCode.network_error,
        debugMessage: 'No internet connection',
      );
    }
    return request.handle();
  }

  @override
  Future<OperationResult> performSocket(SecureSocketRequest request) async {
    bool hasConnection = await _connectionStatus.checkConnection(null);
    if (!hasConnection) {
      return OperationResult.onError(
        ErrorCode.network_error,
        debugMessage: 'No internet connection',
      );
    }
    return request.handle();
  }
}
