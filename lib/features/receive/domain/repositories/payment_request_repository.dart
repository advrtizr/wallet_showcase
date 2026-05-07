import 'dart:async';

import 'package:justpay/features/receive/domain/entities/payment_request_entity.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/features/receive/constants/constants.dart';

abstract class PaymentRequestRepository {
  Stream<void> get changes;

  Future<void> populate();

  void deleteAllByParent(String id);

  PaymentRequestEntity? createRequest({
    required String walletId,
    required String label,
    double amount = 0.0,
    int timeOutMillis = requestTimeOutMillis,
    String currencyName = tgnCurrencyName,
  });

  Stream<PaymentRequestEntity?> watchLastPendingRequest(String parentId);
}
