import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class PersistWalletStateUseCase {
  const PersistWalletStateUseCase(this._walletStateRepository);

  final WalletStateRepository _walletStateRepository;

  Future<void> call(WalletEntity? wallet) {
    return _walletStateRepository.persist(wallet);
  }
}
