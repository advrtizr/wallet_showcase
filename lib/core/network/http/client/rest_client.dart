import 'dart:async';

import 'package:justpay/core/models/operation_result.dart';

abstract class IRestClient {
  Future<OperationResult> get(
      {required String url, Map<String, String>? headers});
  Future<OperationResult> post(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body});
  Future<OperationResult> postBinary(
      {required String url, Map<String, String>? headers, List<int>? body});
  Future<OperationResult> put(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body});
  Future<OperationResult> delete(
      {required String url,
      Map<String, String>? headers,
      Map<String, dynamic>? body});
  void close();
}
