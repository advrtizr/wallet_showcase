import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class GetCurrentWalletUseCase {
  const GetCurrentWalletUseCase(this._walletStateRepository);

  final WalletStateRepository _walletStateRepository;

  WalletEntity? call() {
    return _walletStateRepository.currentWallet;
  }
}
