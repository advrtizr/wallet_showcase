import 'dart:async';

import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/features/wallet/data/extensions/wallet_model_ext.dart';
import 'package:justpay/features/wallet/data/models/wallet_model.dart';
import 'package:justpay/features/wallet/data/services/pending_contracts_tracker_service.dart';
import 'package:justpay/features/wallet/data/services/wallet_remote_update_service.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_local_repository.dart';
import 'package:justpay/features/wallet/domain/services/balance_service.dart';
import 'package:rxdart/rxdart.dart';

class WalletStateCoordinatorService {
  WalletStateCoordinatorService(
    this._walletLocalRepository,
    this._balanceService,
    this._walletRemoteUpdateService,
    this._pendingContractsTrackerService,
  );

  final WalletLocalRepository _walletLocalRepository;
  final BalanceService _balanceService;
  final WalletRemoteUpdateService _walletRemoteUpdateService;
  final PendingContractsTrackerService _pendingContractsTrackerService;

  BehaviorSubject<WalletModel?>? _walletController;

  Stream<WalletModel?>? get walletState => _walletController?.stream;

  WalletModel? get walletData => _walletController?.valueOrNull;

  void initialize(WalletModel wallet) {
    _pendingContractsTrackerService.restore(wallet.pendingContracts);
    _walletController?.close();
    _walletController = BehaviorSubject<WalletModel?>.seeded(
      _balanceService.applyCurrentBalances(wallet),
    );
  }

  Future<void> persist(WalletModel? wallet) async {
    if (wallet == null) {
      return;
    }

    final walletWithContracts = wallet.copyWith(
      pendingContracts: _pendingContractsTrackerService.snapshot(),
    );
    _walletController?.add(walletWithContracts);
    await _walletLocalRepository.update(walletWithContracts.toEntity());
  }

  Future<bool> sync() async {
    final bool isUpdated = await _walletRemoteUpdateService.syncRemoteState();
    final bool isContractStatusChecked =
        await _pendingContractsTrackerService.unlockFailedContracts();

    if (!isUpdated && !isContractStatusChecked) {
      Logger.info(message: 'Update wallet state FAILURE');
      return false;
    }

    _walletController?.add(_balanceService.applyCurrentBalances(walletData));
    await persist(walletData);
    Logger.info(message: 'Update wallet state SUCCESS');
    return true;
  }

  void refreshBalance() {
    _walletController?.add(_balanceService.applyCurrentBalances(walletData));
  }

  void clear() {
    Logger.info(message: 'Close wallet controller');
    _pendingContractsTrackerService.restore(const []);
    _walletController?.close();
    _walletController = null;
  }
}
