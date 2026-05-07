import 'package:justpay/features/connectivity/domain/services/connection_status_service.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class SyncWalletUseCase {
  final WalletStateRepository _walletStateRepository;
  final ConnectionStatusService _connectionStatusService;

  const SyncWalletUseCase(
    this._walletStateRepository,
    this._connectionStatusService,
  );

  Stream<WalletEntity?>? get walletState => _walletStateRepository.walletState;

  Future<bool> call(String walletId) async {
    if (!_connectionStatusService.hasConnection) {
      return false;
    }

    return _walletStateRepository.sync(walletId);
  }
}
