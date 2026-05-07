import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/send/domain/entities/payment_info.dart';
import 'package:justpay/features/send/domain/usecases/get_payment_info_usecase.dart';

abstract class PrePaymentCheckState extends Equatable {
  final double currentBalance;
  final double currentFee;

  PrePaymentCheckState(this.currentBalance, this.currentFee);
}

class PrePaymentCheckInitial extends PrePaymentCheckState {
  PrePaymentCheckInitial(double currentBalance, double currentFee)
      : super(currentBalance, currentFee);

  @override
  List<Object?> get props => [currentBalance, currentFee];
}

class PrePaymentCheckFailed extends PrePaymentCheckState {
  final String? cause;
  PrePaymentCheckFailed(this.cause, double currentBalance, double currentFee)
      : super(currentBalance, currentFee);

  @override
  List<Object?> get props => [cause];
}

class PrePaymentCheckSucceeded extends PrePaymentCheckState {
  PrePaymentCheckSucceeded(double currentBalance, double currentFee)
      : super(currentBalance, currentFee);

  @override
  List<Object?> get props => [currentBalance, currentFee];
}

class PrePaymentCheckCubit extends Cubit<PrePaymentCheckState> {
  final GetPaymentInfoUseCase getPaymentInfoUseCase;

  PrePaymentCheckCubit(this.getPaymentInfoUseCase)
      : super(PrePaymentCheckInitial(0.0, 0.0));

  void check(double amountToPay) {
    final PaymentInfo paymentInfo = getPaymentInfoUseCase(amountToPay);

    if (amountToPay == 0.0) {
      emit(PrePaymentCheckInitial(paymentInfo.balance, paymentInfo.fee));
      return;
    }
    if (paymentInfo.canPay) {
      emit(PrePaymentCheckSucceeded(paymentInfo.balance, paymentInfo.fee));
      return;
    }
    emit(PrePaymentCheckFailed(
        'Not enough funds', paymentInfo.balance, paymentInfo.fee));
  }
}
