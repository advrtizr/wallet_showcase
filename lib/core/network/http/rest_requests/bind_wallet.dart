import 'dart:io';

import 'package:http/http.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/dto/api_response_dto.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';
import 'package:justpay/core/network/http/request_keys.dart';
import 'package:justpay/core/network/http/rest_requests/rest_request.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';

class BindWallet extends RestRequest {
  final String crmWalletId;
  final String invoiceBase64Url;
  final String publicKeyBase64Url;

  BindWallet(
    this.crmWalletId,
    this.invoiceBase64Url,
    this.publicKeyBase64Url, [
    IRestClient? restClient,
  ]) : super(restClient);

  @override
  Future<OperationResult> handle() async {
    final String endpoint = 'justpay/linkWallet';

    final String? url = locator<IRemoteConfigService>()
        .getString(RemoteString.payoutServiceUrl);

    if (url == null)
      return OperationResult.onError(ErrorCode.derivers_export_error,
          debugMessage: 'Payout url is null');

    final String? apiKey = locator<IRemoteConfigService>()
        .getString(RemoteString.payoutServiceApiKey);

    if (apiKey == null)
      return OperationResult.onError(ErrorCode.derivers_import_error,
          debugMessage: 'Api key is null');

    final headers = {
      HttpHeaders.contentTypeHeader: RequestKeys.applicationJson,
      RequestKeys.apiKey: apiKey,
    };

    final body = {
      "crmWalletId": crmWalletId,
      "invoiceBase64": invoiceBase64Url,
      "pubkeyBase64": publicKeyBase64Url,
    };

    final OperationResult requestResult = await restClient!.post(
      url: url + endpoint,
      body: body,
      headers: headers,
    );

    if (!requestResult.isSuccess)
      return OperationResult.onError(ErrorCode.bind_wallet_error,
          debugMessage: 'Bind wallet error');

    final Response response = requestResult.data as Response;

    final ApiResponseDto responseDto = ApiResponseDto.fromJson(response.body);

    if (!responseDto.ok) {
      Logger.error(
          message:
              'Bind wallet error ${responseDto.errorCode}: ${responseDto.message}');
      return OperationResult.onError(ErrorCode.bind_wallet_error,
          debugMessage: '${responseDto.errorCode}: ${responseDto.message}');
    }
    Logger.info(message: 'Bind wallet SUCCESS');
    return OperationResult.onSuccess(true);
  }
}
