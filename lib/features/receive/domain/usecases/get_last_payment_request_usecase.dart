import 'package:justpay/features/receive/domain/repositories/payment_request_repository.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';

class GetLastPaymentRequestUseCase {
  final PaymentRequestRepository _paymentRequestRepository;

  const GetLastPaymentRequestUseCase(this._paymentRequestRepository);

  Stream<PaymentRequestData?> call(String walletId) {
    return _paymentRequestRepository.watchLastPendingRequest(walletId).map(
        (entity) => entity == null
            ? null
            : PaymentRequestData.fromPaymentRequestEntity(entity));
  }
}
