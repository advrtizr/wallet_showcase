import 'dart:io';
import 'dart:typed_data';

import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';
import 'package:justpay/core/network/http/request_keys.dart';
import 'package:justpay/core/network/http/rest_requests/rest_request.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';

class ExportBackup extends RestRequest {
  final String publicKeyHash;
  final Uint8List backupData;

  ExportBackup({
    required this.publicKeyHash,
    required this.backupData,
    IRestClient? restClient,
  }) : super(restClient);

  @override
  Future<OperationResult> handle() async {
    final String? url = locator<IRemoteConfigService>()
        .getString(RemoteString.backupServiceUrl);
    if (url == null)
      return OperationResult.onError(ErrorCode.derivers_export_error,
          debugMessage: 'Backup url is null');

    final String? apiKey = locator<IRemoteConfigService>()
        .getString(RemoteString.backupServiceApiKey);

    if (apiKey == null)
      return OperationResult.onError(ErrorCode.derivers_import_error,
          debugMessage: 'Api key is null');

    final headers = {
      HttpHeaders.contentTypeHeader: RequestKeys.applicationJson,
      RequestKeys.apiKey: apiKey,
      RequestKeys.publicKey: publicKeyHash,
    };

    final body = {"data": backupData.toList()};

    final OperationResult requestResult = await restClient!.post(
      url: url,
      body: body,
      headers: headers,
    );

    if (!requestResult.isSuccess)
      return OperationResult.onError(ErrorCode.derivers_export_error,
          debugMessage: 'Request failed');

    return OperationResult.onSuccess(true);
  }
}
