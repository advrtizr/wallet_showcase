import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/features/wallet/data/extensions/wallet_model_ext.dart';
import 'package:justpay/features/wallet/data/models/wallet_model.dart';
import 'package:justpay/features/wallet/data/services/wallet_state_coordinator_service.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_lifecycle_repository.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';

class WalletStateRepositoryImpl implements WalletStateRepository {
  const WalletStateRepositoryImpl(
    this._walletLifecycleRepository,
    this._walletStateCoordinatorService,
  );

  final WalletLifecycleRepository _walletLifecycleRepository;
  final WalletStateCoordinatorService _walletStateCoordinatorService;

  @override
  Stream<WalletEntity?>? get walletState =>
      _walletStateCoordinatorService.walletState?.map((wallet) => wallet?.toEntity());

  @override
  WalletEntity? get currentWallet => _walletStateCoordinatorService.walletData?.toEntity();

  @override
  bool hasWallet() {
    return _walletStateCoordinatorService.walletData != null;
  }

  @override
  Future<OperationResult> load(String walletId) {
    return _walletLifecycleRepository.load(walletId);
  }

  @override
  void refreshBalance() {
    _walletStateCoordinatorService.refreshBalance();
  }

  @override
  Future<bool> sync(String walletId) {
    return _walletStateCoordinatorService.sync();
  }

  @override
  Future<void> persist(WalletEntity? wallet) {
    return _walletStateCoordinatorService
        .persist(wallet != null ? WalletModel.fromEntity(wallet) : null);
  }
}
