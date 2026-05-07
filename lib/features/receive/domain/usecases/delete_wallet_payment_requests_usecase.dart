import 'package:justpay/features/receive/domain/repositories/payment_request_repository.dart';

class DeleteWalletPaymentRequestsUseCase {
  const DeleteWalletPaymentRequestsUseCase(this._paymentRequestRepository);

  final PaymentRequestRepository _paymentRequestRepository;

  void call(String walletId) {
    _paymentRequestRepository.deleteAllByParent(walletId);
  }
}
