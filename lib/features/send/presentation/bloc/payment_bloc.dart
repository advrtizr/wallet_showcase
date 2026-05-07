import 'dart:async';
import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/core/models/payload/payout_payload.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_backup_usecase.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/entities/transfer_payment_result.dart';
import 'package:justpay/features/send/domain/usecases/send_payment_usecase.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_current_wallet_balances_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/track_pending_contract_usecase.dart';

/// Event.
abstract class PaymentEvent extends Equatable {
  const PaymentEvent();
}

class OTAPay extends PaymentEvent {
  const OTAPay({
    required this.request,
    required this.walletId,
    required this.amountStr,
  });
  final PaymentRequestData request;
  final String walletId;
  final double amountStr;

  @override
  List<Object> get props => [request, walletId, amountStr];
}

class PayoutPerform extends PaymentEvent {
  const PayoutPerform({
    required this.payoutPayload,
    required this.walletId,
  });
  final String walletId;
  final PayoutPayload payoutPayload;

  @override
  List<Object> get props => [payoutPayload];
}

/// State.
abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object> get props => [];
}

class PaymentInitial extends PaymentState {
  const PaymentInitial();
}

class PaymentInProgress extends PaymentState {
  const PaymentInProgress();
}

class PaymentSuccess extends PaymentState {
  const PaymentSuccess();
}

class PaymentError extends PaymentState {
  const PaymentError({this.cause = ''});

  final String cause;

  @override
  List<Object> get props => [cause];
}

/// Bloc.
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc(
    this._sendPaymentUseCase,
    this._getCurrentWalletUseCase,
    this._exportBackupUseCase,
    this._persistCurrentWalletBalancesUseCase,
    this._persistWalletStateUseCase,
    this._trackPendingContractUseCase,
    this._loadTransactionHistoryUseCase,
  ) : super(PaymentInitial()) {
    _setupEvents();
  }

  final SendPaymentUseCase _sendPaymentUseCase;
  final GetCurrentWalletUseCase _getCurrentWalletUseCase;
  final ExportBackupUseCase _exportBackupUseCase;
  final PersistCurrentWalletBalancesUseCase
      _persistCurrentWalletBalancesUseCase;
  final PersistWalletStateUseCase _persistWalletStateUseCase;
  final TrackPendingContractUseCase _trackPendingContractUseCase;
  final LoadTransactionHistoryUseCase _loadTransactionHistoryUseCase;

  _setupEvents() {
    on<OTAPay>(_onOTAPay);
    on<PayoutPerform>(_onPayoutPerform);
  }

  FutureOr<void> _onOTAPay(OTAPay event, Emitter<PaymentState> emit) async {
    emit(PaymentInProgress());

    /// Emit a request send. Could return Transaction instance as a result.
    final sendResult = await _sendPaymentUseCase(
        event.walletId, event.request, event.amountStr);

    await _handlePostTransferState(sendResult);

    if (sendResult.status == TransferPaymentStatus.success) {
      await _syncBackupHash();
      emit(PaymentSuccess());
      return;
    }

    if (sendResult.status == TransferPaymentStatus.invoiceExpired) {
      emit(PaymentError(cause: 'Address expired'));
      return;
    }

    emit(PaymentError(cause: 'Failed to send'));
  }

  FutureOr<void> _onPayoutPerform(
      PayoutPerform event, Emitter<PaymentState> emit) async {
    // Implementation is pending
  }

  Future<void> _syncBackupHash() async {
    final WalletEntity? wallet = _getCurrentWalletUseCase();
    if (wallet == null) {
      return;
    }

    final String? backupHash = await _exportBackupUseCase(wallet.deriversHash);
    final WalletEntity updatedWallet = WalletEntity(
      id: wallet.id,
      amountAvailable: wallet.amountAvailable,
      amountLocked: wallet.amountLocked,
      amountTotal: wallet.amountTotal,
      deriversHash: backupHash ?? wallet.deriversHash,
      isRecovered: wallet.isRecovered,
      nonZeroBalance: wallet.nonZeroBalance,
      pendingContracts: wallet.pendingContracts,
    );
    await _persistWalletStateUseCase(updatedWallet);
    await _loadTransactionHistoryUseCase(0, 0);
  }

  Future<void> _handlePostTransferState(TransferPaymentResult result) async {
    if (result.contract != null) {
      final Uint8List contract = result.contract!;
      _trackPendingContractUseCase(contract);
    }

    if (result.status != TransferPaymentStatus.invoiceExpired) {
      await _persistCurrentWalletBalancesUseCase();
    }
  }
}
