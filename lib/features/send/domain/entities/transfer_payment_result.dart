import 'dart:typed_data';

enum TransferPaymentStatus {
  success,
  invoiceExpired,
  failure,
}

class TransferPaymentResult {
  final Uint8List? contract;
  final String? debugMessage;
  final TransferPaymentStatus status;

  const TransferPaymentResult._(
    this.status, {
    this.contract,
    this.debugMessage,
  });

  const TransferPaymentResult.success(Uint8List contract)
      : this._(TransferPaymentStatus.success, contract: contract);

  const TransferPaymentResult.invoiceExpired()
      : this._(TransferPaymentStatus.invoiceExpired);

  const TransferPaymentResult.failure({String? debugMessage})
      : this._(TransferPaymentStatus.failure, debugMessage: debugMessage);

  bool get isSuccess => status == TransferPaymentStatus.success;
}
