import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';
import 'package:justpay/core/network/http/request_keys.dart';
import 'package:justpay/core/network/http/rest_requests/rest_request.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';

class SendContract extends RestRequest {
  final Uint8List contract;

  SendContract(this.contract, [IRestClient? restClient]) : super(restClient);

  @override
  Future<OperationResult> handle() async {
    const String endpoint = 'contract';
    final String? url =
        locator<IRemoteConfigService>().getString(RemoteString.tagionShellUrl);

    if (url == null)
      return OperationResult.onError(ErrorCode.send_contract_error,
          debugMessage: 'Url is null');

    final headers = {
      HttpHeaders.contentTypeHeader: RequestKeys.applicationoctetStream,
    };

    final OperationResult requestResult = await restClient!.postBinary(
      url: url + endpoint,
      body: contract.toList(),
      headers: headers,
    );

    if (!requestResult.isSuccess)
      return OperationResult.onError(ErrorCode.send_contract_error,
          debugMessage: 'Request failed');

    final Response response = requestResult.data as Response;

    return OperationResult.onSuccess(Uint8List.fromList(response.bodyBytes));
  }
}
