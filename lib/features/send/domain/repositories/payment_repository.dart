import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/entities/transfer_payment_result.dart';

abstract class PaymentRepository {
  Future<TransferPaymentResult> sendPayment(
    String walletId,
    PaymentRequestData request,
    double amount,
  );
}
