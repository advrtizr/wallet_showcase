import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/periodic_task_service.dart';
import '../../../backup_sync/domain/usecases/export_backup_usecase.dart';
import '../../../transactions/domain/usecases/load_transaction_history_usecase.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/extensions/wallet_entity_ext.dart';
import '../../domain/usecases/persist_wallet_state_usecase.dart';
import '../../domain/usecases/sync_wallet_usecase.dart';

/// State.
abstract class WalletSyncState extends Equatable {
  const WalletSyncState(this.wallet);

  final WalletEntity? wallet;

  @override
  List<Object?> get props => [wallet];
}

class WalletUpdateInitial extends WalletSyncState {
  const WalletUpdateInitial() : super(null);
}

class WalletSyncronising extends WalletSyncState {
  const WalletSyncronising(WalletEntity? wallet) : super(wallet);
}

class WalletSyncSuccess extends WalletSyncState {
  const WalletSyncSuccess(this.wallet) : super(wallet);

  final WalletEntity wallet;
}

class WalletSyncError extends WalletSyncState {
  const WalletSyncError(this.errorCode, WalletEntity? wallet) : super(wallet);

  final int errorCode;

  @override
  List<Object?> get props => [errorCode, wallet];
}

class WalletSyncCubit extends Cubit<WalletSyncState> {
  WalletSyncCubit(
    this._syncWalletUseCase,
    this._exportBackupUseCase,
    this._persistWalletStateUseCase,
    this._loadTransactionHistoryUseCase,
    this._periodicTaskService,
  ) : super(WalletUpdateInitial()) {
    _subscribeOnWallet();
  }

  final SyncWalletUseCase _syncWalletUseCase;
  final ExportBackupUseCase _exportBackupUseCase;
  final PersistWalletStateUseCase _persistWalletStateUseCase;
  final LoadTransactionHistoryUseCase _loadTransactionHistoryUseCase;
  final PeriodicTaskService _periodicTaskService;

  StreamSubscription? _walletSubscription;

  Future<void> manualUpdate(String walletId) async {
    emit(WalletSyncronising(state.wallet));
    bool isUpdated = await _syncWalletUseCase(walletId);
    if (!isUpdated) {
      emit(WalletSyncError(0, state.wallet));
    }
  }

  Future<void> _syncWallet(WalletEntity? wallet) async {
    if (wallet != null) {
      final String? deriversHash = await _exportBackupUseCase(wallet.deriversHash);
      wallet.copyWith(deriversHash: deriversHash);
      await _persistWalletStateUseCase(wallet);
      await _loadTransactionHistoryUseCase(0, 0);
      emit(WalletSyncSuccess(wallet));
      return;
    }
    emit(WalletSyncError(0, state.wallet));
  }

  void _subscribeOnWallet() {
    _walletSubscription?.cancel();
    _walletSubscription = _syncWalletUseCase.walletState?.listen((state) {
      _syncWallet(state);
    });
  }

  void startPolling(String walletId) {
    _periodicTaskService.start(() async {
      await _syncWalletUseCase(walletId);
    });
  }

  void stopPolling() {
    _periodicTaskService.stop();
  }

  @override
  Future<void> close() {
    _periodicTaskService.stop();
    _walletSubscription?.cancel();
    return super.close();
  }
}
