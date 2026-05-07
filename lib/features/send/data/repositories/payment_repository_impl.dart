import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/entities/transfer_payment_result.dart';
import 'package:justpay/features/send/data/datasources/payment_transfer_remote_data_source.dart';
import 'package:justpay/features/send/domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentTransferRemoteDataSource _paymentTransferRemoteDataSource;

  const PaymentRepositoryImpl(this._paymentTransferRemoteDataSource);

  @override
  Future<TransferPaymentResult> sendPayment(
    String walletId,
    PaymentRequestData request,
    double amount,
  ) {
    return _paymentTransferRemoteDataSource.transfer(request, amount);
  }
}
