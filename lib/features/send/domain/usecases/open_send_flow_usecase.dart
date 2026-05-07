import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';

enum SendFlowDestination { send, blocked }

class OpenSendFlowUseCase {
  const OpenSendFlowUseCase(this._getCurrentWalletUseCase);

  final GetCurrentWalletUseCase _getCurrentWalletUseCase;

  SendFlowDestination call() {
    final wallet = _getCurrentWalletUseCase();
    if (wallet == null || !wallet.nonZeroBalance) {
      return SendFlowDestination.blocked;
    }

    return SendFlowDestination.send;
  }
}
