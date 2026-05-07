import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';
import 'package:justpay/core/network/http/request_keys.dart';
import 'package:justpay/core/network/http/rest_requests/rest_request.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';

class ImportBackup extends RestRequest {
  final String publicKeyHash;

  ImportBackup({
    required this.publicKeyHash,
    IRestClient? restClient,
  }) : super(restClient);

  @override
  Future<OperationResult> handle() async {
    final String? url = locator<IRemoteConfigService>()
        .getString(RemoteString.backupServiceUrl);
    if (url == null)
      return OperationResult.onError(ErrorCode.derivers_import_error,
          debugMessage: 'Backup url is null');

    final String? apiKey = locator<IRemoteConfigService>()
        .getString(RemoteString.backupServiceApiKey);

    if (apiKey == null)
      return OperationResult.onError(ErrorCode.derivers_import_error,
          debugMessage: 'Api key is null');

    final Map<String, String> headers = {
      RequestKeys.apiKey: apiKey,
      RequestKeys.publicKey: publicKeyHash,
    };

    final OperationResult requestResult = await restClient!.get(
      url: url,
      headers: headers,
    );
    if (!requestResult.isSuccess) {
      return OperationResult.onError(ErrorCode.derivers_import_error,
          debugMessage: 'Request failed');
    }

    // Account hibon binary in result.data.
    try {
      final Response response = requestResult.data as Response;
      final decodedData = jsonDecode(response.body);
      final backupData = Uint8List.fromList(decodedData['data'].cast<int>());
      if (backupData.isEmpty) {
        throw FormatException();
      }
      return OperationResult.onSuccess(backupData);
    } on FormatException catch (_) {
      // Respond with null.
      return OperationResult.onError(ErrorCode.item_not_found,
          debugMessage: 'No backup found');
    }
  }
}
