import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class RefreshWalletBalanceUseCase {
  final WalletStateRepository _walletStateRepository;

  const RefreshWalletBalanceUseCase(this._walletStateRepository);

  void call() {
    _walletStateRepository.refreshBalance();
  }
}
