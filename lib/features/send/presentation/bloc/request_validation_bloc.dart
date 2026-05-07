import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/send/domain/services/ota_validation_util.dart';

///Events.
abstract class RequestValidationEvent {
  const RequestValidationEvent();
}

class RequestValidate extends RequestValidationEvent {
  const RequestValidate({
    required this.walletId,
    required this.request,
    this.restrictLocalPayment = false,
  });

  final String walletId;
  final String? request;
  final bool restrictLocalPayment;
}

class ResetValidation extends RequestValidationEvent {
  const ResetValidation();
}

///States.
abstract class RequestValidationState extends Equatable {
  const RequestValidationState();

  @override
  List<Object?> get props => [];
}

class RequestValidationInitial extends RequestValidationState {
  const RequestValidationInitial();
}

class RequestValidating extends RequestValidationState {
  const RequestValidating();
}

/// Request validated.
class RequestInvalid extends RequestValidationState {
  final String cause;

  const RequestInvalid(this.cause);

  @override
  List<Object?> get props => [cause];
}

/// Request validated.
class RequestValid extends RequestValidationState {
  final String request;

  const RequestValid(this.request);

  @override
  List<Object?> get props => [request];
}

///Bloc.
class RequestValidationBloc
    extends Bloc<RequestValidationEvent, RequestValidationState> {
  final OTAValidationUtil validator;

  RequestValidationBloc(this.validator) : super(RequestValidationInitial()) {
    _setupEvents();
  }

  void _setupEvents() {
    on<RequestValidate>(_onRequestValidate);
    on<ResetValidation>(_onResetValidation);
  }

  FutureOr<void> _onRequestValidate(
      RequestValidate event, Emitter<RequestValidationState> emit) async {
    emit(RequestValidating());

    OTAStatus status = await validator.validate(
        event.request, event.walletId, event.restrictLocalPayment);

    // Probably this await is used to fake increase validation duratio and show loader.
    await Future.delayed(const Duration(seconds: 1));

    switch (status) {
      case OTAStatus.incorrect:
        emit(RequestInvalid('Address has incorrect type'));
        break;
      case OTAStatus.expired:
        emit(RequestInvalid('This address has expired'));
        break;
      case OTAStatus.used:
        emit(RequestInvalid('This address has been already used'));
        break;
      case OTAStatus.local:
        emit(RequestInvalid('You cannot pay to yourself'));
        break;
      case OTAStatus.ok:
        emit(RequestValid(event.request!));
        break;
    }
  }

  FutureOr<void> _onResetValidation(
      ResetValidation event, Emitter<RequestValidationState> emit) {
    emit(RequestValidationInitial());
  }
}
