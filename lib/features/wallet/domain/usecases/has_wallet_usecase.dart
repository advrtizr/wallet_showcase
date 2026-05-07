import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class HasWalletUseCase {
  final WalletStateRepository _walletStateRepository;

  const HasWalletUseCase(this._walletStateRepository);

  bool call() {
    return _walletStateRepository.hasWallet();
  }
}
