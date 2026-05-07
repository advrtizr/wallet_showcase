import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/client/http_lib_rest_client.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';

abstract class RestRequest {
  IRestClient? restClient;

  RestRequest([this.restClient]) {
    restClient ??= HttpLibRestClient();
  }

  Future<OperationResult> handle();
}
