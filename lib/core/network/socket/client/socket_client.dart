import 'dart:async';

import 'package:justpay/core/models/operation_result.dart';

abstract class ISocketClient {
  Future<OperationResult> send(
      {required dynamic host, required int port, required List<int> data});
}
