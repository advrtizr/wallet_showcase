import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/receive/domain/usecases/create_payment_request_usecase.dart';
import 'package:justpay/features/receive/domain/usecases/get_last_payment_request_usecase.dart';
import 'package:justpay/features/send/domain/entities/payment_request_data.dart';
import 'package:justpay/features/send/domain/services/invoice_pub_key_provider.dart';
import 'package:rxdart/rxdart.dart';

/// Events.
abstract class PaymentRequestEvent extends Equatable {
  const PaymentRequestEvent();

  List<Object?> get props => [];
}

class RequestCreate extends PaymentRequestEvent {
  RequestCreate({
    required this.walletId,
    this.label = '',
    this.toClipboard = false,
  });

  final String walletId;
  final String label;
  final toClipboard;

  List<Object> get props => [walletId, label];
}

class RequestLoadLast extends PaymentRequestEvent {
  RequestLoadLast({required this.walletId});

  final String walletId;
}

class RequestRefresh extends PaymentRequestEvent {
  const RequestRefresh({
    required this.walletId,
    required this.request,
  });
  final String walletId;
  final PaymentRequestData request;

  @override
  List<Object?> get props => [walletId, request];
}

/// States.
// abstract class PaymentRequestState extends Equatable {
abstract class PaymentRequestState extends Equatable {
  const PaymentRequestState();

  List<Object?> get props => [];
}

class RequestInitial extends PaymentRequestState {
  const RequestInitial();
}

class RequestLoading extends PaymentRequestState {
  const RequestLoading();
}

/// Takes required [request] as a parameter.
class RequestLoaded extends PaymentRequestState {
  const RequestLoaded(this.request, this.pubKeyBase64, this.toClipboard);

  final PaymentRequestData request;
  final String pubKeyBase64;
  final bool toClipboard;
}

/// Takes optional [cause] as a parameter.
class RequestNotLoaded extends PaymentRequestState {
  const RequestNotLoaded({this.cause = ''});

  final String cause;
}

class PaymentRequestBloc
    extends Bloc<PaymentRequestEvent, PaymentRequestState> {
  final CreatePaymentRequestUseCase _createPaymentRequestUseCase;
  final GetLastPaymentRequestUseCase _getLastPaymentRequestUseCase;
  final InvoicePubKeyProvider invoicePubKeyProvider;

  StreamSubscription? _requestSubscription;
  PaymentRequestBloc(
    this._createPaymentRequestUseCase,
    this._getLastPaymentRequestUseCase,
    this.invoicePubKeyProvider,
  ) : super(RequestInitial()) {
    _setupEvents();
  }

  void _setupEvents() {
    on<RequestCreate>(_onRequestCreate,
        transformer: throttle(const Duration(seconds: 5)));
    on<RequestLoadLast>(_onRequestLoadLast);
    on<RequestRefresh>(_onRequestRefresh);
  }

  EventTransformer<T> throttle<T>(Duration duration) {
    return (events, mapper) => events.throttleTime(duration).switchMap(mapper);
  }

  void _onRequestCreate(
      RequestCreate event, Emitter<PaymentRequestState> emit) {
    emit(RequestLoading());
    final paymentRequest = _createPaymentRequestUseCase(
      walletId: event.walletId,
      label: event.label,
    );

    if (paymentRequest != null) {
      emit(RequestLoaded(
          paymentRequest,
          invoicePubKeyProvider.getPubKeyBase64(paymentRequest.invoiceBase64),
          event.toClipboard));
    } else
      emit(RequestNotLoaded());
  }

  void _onRequestLoadLast(
      RequestLoadLast event, Emitter<PaymentRequestState> emit) async {
    emit(RequestLoading());
    _requestSubscription?.cancel();
    _requestSubscription =
        _getLastPaymentRequestUseCase(event.walletId).listen((request) {
      if (request != null) {
        this.add(RequestRefresh(
          walletId: event.walletId,
          request: request,
        ));
      } else {
        this.add(RequestCreate(
          walletId: event.walletId,
          label: '',
        ));
      }
    });
  }

  void _onRequestRefresh(
      RequestRefresh event, Emitter<PaymentRequestState> emit) async {
    emit(RequestLoaded(
        event.request,
        invoicePubKeyProvider.getPubKeyBase64(event.request.invoiceBase64),
        false));
  }

  /// Cancel all subscriptions on bloc close.
  @override
  Future<void> close() {
    _requestSubscription?.cancel();
    return super.close();
  }
}
