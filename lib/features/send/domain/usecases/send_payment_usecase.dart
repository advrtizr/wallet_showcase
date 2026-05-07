import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/entities/transfer_payment_result.dart';
import 'package:justpay/features/send/domain/repositories/payment_repository.dart';

class SendPaymentUseCase {
  final PaymentRepository _paymentRepository;

  const SendPaymentUseCase(this._paymentRepository);

  Future<TransferPaymentResult> call(
    String walletId,
    PaymentRequestData request,
    double amount,
  ) async {
    if (_isExpired(request)) {
      return const TransferPaymentResult.invoiceExpired();
    }
    return _paymentRepository.sendPayment(walletId, request, amount);
  }

  bool _isExpired(PaymentRequestData request) {
    try {
      final expiresAt = DateTime.parse(request.expiresAt).toUtc();
      return !expiresAt.isAfter(DateTime.now().toUtc());
    } catch (_) {
      return false;
    }
  }
}
