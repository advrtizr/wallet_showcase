import 'package:justpay/features/send/domain/entities/payment_info.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class GetPaymentInfoUseCase {
  final IWalletClient _walletApi;

  const GetPaymentInfoUseCase(this._walletApi);

  PaymentInfo call(double amountToPay) {
    final paymentInfo = _walletApi.getPaymentInfo(amountToPay);
    final fee = paymentInfo['fee'] as double;
    final canPay = paymentInfo['canPay'] as bool;
    final balance = _walletApi.getTotalBalance();
    return PaymentInfo(fee, amountToPay, balance, canPay);
  }
}
