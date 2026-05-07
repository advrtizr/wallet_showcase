import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';

/// Events.
abstract class TXHistoryEvent {
  const TXHistoryEvent();
}

class TXHistoryLoad extends TXHistoryEvent {
  TXHistoryLoad(this.from, this.count);

  final int from;
  final int count;
}

class _TXHistoryRefresh extends TXHistoryEvent {
  const _TXHistoryRefresh({required this.txData});

  final List<TransactionHistoryDetails> txData;
}

/// States.
abstract class TXHistoryState extends Equatable {
  const TXHistoryState();

  @override
  List<Object?> get props => [];
}

class TXHistoryInitial extends TXHistoryState {
  const TXHistoryInitial();
}

class TXHistoryLoading extends TXHistoryState {
  const TXHistoryLoading();
}

/// Takes (optional) [transactions] as a parameter.
class TXHistoryLoaded extends TXHistoryState {
  const TXHistoryLoaded({required this.transactions});

  final List<TransactionHistoryDetails> transactions;

  @override
  List<Object> get props => [transactions];
}

/// Takes (optional) [cause] as a parameter.
class TXHistoryNotLoaded extends TXHistoryState {
  const TXHistoryNotLoaded({this.cause = ''});

  final String cause;

  @override
  List<Object> get props => [cause];
}

class TXHistoryBloc extends Bloc<TXHistoryEvent, TXHistoryState> {
  TXHistoryBloc(this.loadTransactionHistoryUseCase)
      : super(TXHistoryInitial()) {
    this._setupEvents();
  }

  final LoadTransactionHistoryUseCase loadTransactionHistoryUseCase;

  StreamSubscription<List<TransactionHistoryDetails>>? _txHistorySub;

  void _setupEvents() {
    on<TXHistoryLoad>(_onHistoryLoad);
    on<_TXHistoryRefresh>(_onTransactionsRefresh);
  }

  FutureOr<void> _onHistoryLoad(
      TXHistoryLoad event, Emitter<TXHistoryState> emit) async {
    _txHistorySub?.cancel();
    _txHistorySub = loadTransactionHistoryUseCase.history.listen((txData) {
      this.add(_TXHistoryRefresh(txData: txData));
    });
    await loadTransactionHistoryUseCase(event.from, event.count);
  }

  FutureOr<void> _onTransactionsRefresh(
      _TXHistoryRefresh event, Emitter<TXHistoryState> emit) async {
    emit(TXHistoryLoading());

    if (event.txData.isEmpty) {
      emit(TXHistoryNotLoaded());
    } else {
      emit(TXHistoryLoaded(transactions: event.txData));
    }
  }

  /// Cancel all subscriptions on bloc close.
  @override
  Future<void> close() {
    _txHistorySub?.cancel();
    return super.close();
  }
}
