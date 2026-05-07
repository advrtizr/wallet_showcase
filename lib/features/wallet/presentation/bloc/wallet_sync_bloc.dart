import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/core/services/periodic_task_service.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_backup_usecase.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/extensions/wallet_entity_ext.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/sync_wallet_usecase.dart';
import 'package:rxdart/rxdart.dart';

abstract class WalletSyncEvent {
  const WalletSyncEvent();
}

class ManualWalletUpdate extends WalletSyncEvent {
  const ManualWalletUpdate({required this.walletId});

  final String walletId;
}

class _SyncWallet extends WalletSyncEvent {
  const _SyncWallet({required this.wallet});

  final WalletEntity? wallet;
}

enum WalletSyncStatus { initial, loading, success, failure }

class WalletSyncState extends Equatable {
  const WalletSyncState({
    this.status = WalletSyncStatus.initial,
    this.wallet,
    this.errorCode,
  });

  final WalletSyncStatus status;
  final WalletEntity? wallet;
  final int? errorCode;

  WalletSyncState copyWith({
    WalletSyncStatus? status,
    WalletEntity? wallet,
    int? errorCode,
  }) =>
      WalletSyncState(
        status: status ?? this.status,
        wallet: wallet ?? this.wallet,
        errorCode: errorCode ?? this.errorCode,
      );

  @override
  List<Object?> get props => [wallet, errorCode, status];
}

class WalletSyncBloc extends Bloc<WalletSyncEvent, WalletSyncState> {
  final SyncWalletUseCase _syncWalletUseCase;
  final ExportBackupUseCase _exportBackupUseCase;
  final PersistWalletStateUseCase _persistWalletStateUseCase;
  final LoadTransactionHistoryUseCase _loadTransactionHistoryUseCase;
  final PeriodicTaskService _periodicTaskService;

  StreamSubscription? _walletSubscription;

  WalletSyncBloc(
    this._syncWalletUseCase,
    this._exportBackupUseCase,
    this._persistWalletStateUseCase,
    this._loadTransactionHistoryUseCase,
    this._periodicTaskService,
  ) : super(const WalletSyncState()) {
    on<ManualWalletUpdate>(_onManualWalletUpdate);
    on<_SyncWallet>(_onSyncWallet,
        transformer:
            throttle(const Duration(milliseconds: 1000))); // Use throttle to prevent multiple updates in a short time.
    _subscribeOnWallet();
  }

  EventTransformer<T> throttle<T>(Duration duration) {
    return (events, mapper) => events.throttleTime(duration).flatMap(mapper);
  }

  Future<void> _onManualWalletUpdate(ManualWalletUpdate event, Emitter<WalletSyncState> emit) async {
    emit(state.copyWith(status: WalletSyncStatus.loading));
    bool isUpdated = await _syncWalletUseCase(event.walletId);

    if (!isUpdated) {
      emit(state.copyWith(status: WalletSyncStatus.failure, errorCode: 0));
    }
  }

  Future<void> _onSyncWallet(_SyncWallet event, Emitter<WalletSyncState> emit) async {
    final wallet = event.wallet;
    if (wallet != null) {
      final String? deriversHash = await _exportBackupUseCase(wallet.deriversHash);
      wallet.copyWith(deriversHash: deriversHash);
      await _persistWalletStateUseCase(wallet);
      await _loadTransactionHistoryUseCase(0, 0);
      emit(state.copyWith(wallet: wallet, status: WalletSyncStatus.success));
      return;
    }
    emit(state.copyWith(status: WalletSyncStatus.failure, errorCode: 0));
  }

  void _subscribeOnWallet() {
    _walletSubscription?.cancel();
    _walletSubscription = _syncWalletUseCase.walletState?.listen((state) {
      this.add(_SyncWallet(wallet: state));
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
