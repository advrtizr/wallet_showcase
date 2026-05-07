import 'dart:typed_data';

import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/features/wallet/data/extensions/wallet_model_ext.dart';
import 'package:justpay/features/wallet/data/models/wallet_model.dart';
import 'package:justpay/features/wallet/data/services/wallet_lifecycle_service.dart';
import 'package:justpay/features/wallet/data/services/wallet_state_coordinator_service.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_lifecycle_repository.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_local_repository.dart';
import 'package:justpay/features/wallet/constants/constants.dart';

class WalletLifecycleRepositoryImpl implements WalletLifecycleRepository {
  const WalletLifecycleRepositoryImpl(
    this._walletStateCoordinatorService,
    this._walletLifecycleService,
    this._walletLocalRepository,
  );

  final WalletStateCoordinatorService _walletStateCoordinatorService;
  final WalletLifecycleService _walletLifecycleService;
  final WalletLocalRepository _walletLocalRepository;

  @override
  Stream<WalletEntity?>? get walletState => _walletStateCoordinatorService.walletState?.map(_mapWalletModel);

  @override
  WalletEntity? get walletData => _mapWalletModel(_walletStateCoordinatorService.walletData);

  @override
  Future<OperationResult> create(
    Uint8List pinCode,
    Uint8List mnemonic,
    bool isRecovered,
  ) async {
    final isCreated = await _walletLifecycleService.create(pinCode, mnemonic);
    if (!isCreated) {
      return OperationResult.onError(ErrorCode.wallet_create_error);
    }

    final wallet = WalletModel(
      id: tagionWalletId,
      amountAvailable: '',
      amountLocked: '',
      amountTotal: '',
      deriversHash: '',
      isRecovered: isRecovered,
      nonZeroBalance: false,
      pendingContracts: const [],
    );
    await _walletLocalRepository.create(wallet.toEntity());
    _walletStateCoordinatorService.initialize(wallet);
    return OperationResult.onSuccess(wallet.toEntity());
  }

  @override
  Future<OperationResult> load(String walletId) async {
    final canLoadWallet = await _walletLifecycleService.canLoadWallet();
    if (!canLoadWallet) {
      return OperationResult.onError(
        ErrorCode.wallet_not_found,
        debugMessage: 'Wallet not found',
      );
    }

    final storedWallet = await _walletLocalRepository.get(walletId);
    final wallet = WalletModel.fromEntity(
      storedWallet ??
          const WalletEntity(
            id: tagionWalletId,
            amountAvailable: '',
            amountLocked: '',
            amountTotal: '',
            deriversHash: '',
            isRecovered: false,
            nonZeroBalance: false,
            pendingContracts: [],
          ),
    );
    if (storedWallet == null) {
      await _walletLocalRepository.create(wallet.toEntity());
    }

    _walletStateCoordinatorService.initialize(wallet);
    return OperationResult.onSuccess(wallet.toEntity());
  }

  @override
  Future<bool> delete(String walletId) async {
    final isDeleted = await _walletLifecycleService.delete();
    if (!isDeleted) {
      return false;
    }

    await _walletLocalRepository.delete(walletId);
    _walletStateCoordinatorService.clear();
    return true;
  }

  @override
  Future<bool> sync(String walletId) {
    return _walletStateCoordinatorService.sync();
  }

  @override
  void refreshBalance() {
    _walletStateCoordinatorService.refreshBalance();
  }

  @override
  Future<void> persist(WalletEntity? wallet) {
    return _walletStateCoordinatorService.persist(wallet != null ? WalletModel.fromEntity(wallet) : null);
  }

  WalletEntity? _mapWalletModel(WalletModel? wallet) => wallet?.toEntity();
}
