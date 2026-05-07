import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';
import 'package:http/io_client.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/client/rest_client.dart';
import 'package:justpay/core/constants/constants.dart';

class HttpLibRestClient implements IRestClient {
  late Client _client;

  HttpLibRestClient([Client? client]) {
    final httpClient = HttpClient(context: SecurityContext.defaultContext);
    httpClient.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
    _client = client == null ? IOClient(httpClient) : client;
  }

  Future<Response> _addTimeout(Future<Response> response) {
    return response.timeout(httpRequestTimeout,
        onTimeout: () => throw TimeoutException(
            'Request has exceeded allowed ${httpRequestTimeout.inSeconds} seconds.'));
  }

  Future<OperationResult> _handleErrors(
      Future<Response> Function() restCall) async {
    try {
      Response response = await _addTimeout(restCall());

      Logger.info(
        message:
            'RESPONSE. StatusCode: ${response.statusCode}. Headers: ${response.headers}. Body: ${response.body}',
      );

      if (response.statusCode >= HttpStatus.ok &&
          response.statusCode < HttpStatus.multipleChoices) {
        return OperationResult.onSuccess(response);
      }
      return OperationResult.onError(ErrorCode.network_bad_status_code_error,
          debugMessage: 'Bad response status code ${response.statusCode}',
          data: response.statusCode);
    } on TimeoutException catch (e) {
      return OperationResult.onError(ErrorCode.network_timeout_error,
          debugMessage: e.message);
    } on Exception catch (e) {
      return OperationResult.onError(ErrorCode.network_other_error,
          debugMessage: e.toString());
    } catch (e) {
      return OperationResult.onError(ErrorCode.network_other_error,
          debugMessage: e.toString());
    } finally {
      close();
    }
  }

  @override
  Future<OperationResult> get(
      {required String url, Map<String, String>? headers}) {
    Logger.info(
      message: 'REQUEST Get. Url: $url. Headers: $headers',
    );
    return _handleErrors(
        () => _client.get(Uri.parse(url.trim()), headers: headers));
  }

  @override
  Future<OperationResult> post(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body}) {
    Logger.info(
      message: 'REQUEST Post. Url: $url. Headers: $headers. Body: $body',
    );
    return _handleErrors(() => _client.post(Uri.parse(url.trim()),
        headers: headers, body: jsonEncode(body)));
  }

  @override
  Future<OperationResult> postBinary(
      {required String url, Map<String, String>? headers, List<int>? body}) {
    Logger.info(
      message: 'REQUEST PostBinary. Url: $url. Headers: $headers. Body: $body',
    );
    return _handleErrors(() =>
        _client.post(Uri.parse(url.trim()), headers: headers, body: body));
  }

  @override
  Future<OperationResult> put(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body}) {
    Logger.info(
      message: 'REQUEST Put. Url: $url. Headers: $headers. Body: $body',
    );
    return _handleErrors(() => _client.put(Uri.parse(url.trim()),
        headers: headers, body: jsonEncode(body)));
  }

  @override
  Future<OperationResult> delete(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body}) {
    Logger.info(
      message: 'REQUEST Delete. Url: $url. Headers: $headers. Body: $body',
    );
    return _handleErrors(() => _client.delete(Uri.parse(url.trim()),
        headers: headers, body: jsonEncode(body)));
  }

  @override
  void close() {
    _client.close();
  }
}
