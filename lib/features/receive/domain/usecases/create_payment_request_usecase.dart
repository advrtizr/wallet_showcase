import 'package:justpay/features/receive/domain/repositories/payment_request_repository.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';

class CreatePaymentRequestUseCase {
  final PaymentRequestRepository _paymentRequestRepository;

  const CreatePaymentRequestUseCase(this._paymentRequestRepository);

  PaymentRequestData? call({
    required String walletId,
    required String label,
  }) {
    final paymentRequest = _paymentRequestRepository.createRequest(
      walletId: walletId,
      label: label,
    );
    if (paymentRequest == null) {
      return null;
    }
    return PaymentRequestData.fromPaymentRequestEntity(paymentRequest);
  }
}
