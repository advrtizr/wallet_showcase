import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/services/app_state_service.dart';
import 'package:justpay/features/connectivity/domain/services/connection_status_service.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/features/wallet/domain/usecases/has_wallet_usecase.dart';
import 'package:justpay/core/constants/constants.dart';

/// Event.
abstract class ConnectivityEvent {
  const ConnectivityEvent();
}

class ConnectivityCheck extends ConnectivityEvent {
  ConnectivityCheck({this.useDelay = false});

  bool useDelay;
}

class _ConnectivityUpdate extends ConnectivityEvent {
  const _ConnectivityUpdate(this.state);

  final ConnectivityState state;
}

/// State.
abstract class ConnectivityState {
  const ConnectivityState(this.isWalletExist);

  final bool isWalletExist;
}

class ConnectivityInitial extends ConnectivityState {
  const ConnectivityInitial() : super(false);
}

class ConnectivityChecking extends ConnectivityState {
  const ConnectivityChecking(this.isWalletExist) : super(isWalletExist);

  final bool isWalletExist;
}

class ConnectivityLost extends ConnectivityState {
  const ConnectivityLost(this.isWalletExist) : super(isWalletExist);

  final bool isWalletExist;
}

class ConnectivityOk extends ConnectivityState {
  const ConnectivityOk(this.isWalletExist) : super(isWalletExist);

  final bool isWalletExist;
}

/// Bloc.
class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final ConnectionStatusService _connectionStatus;
  final HasWalletUseCase _hasWalletUseCase;
  StreamSubscription? _connectivitySub;
  final AppStateService _appStateService;
  final IRemoteConfigService _remoteConfigService;

  ConnectivityBloc(
    this._connectionStatus,
    this._hasWalletUseCase,
    this._appStateService,
    this._remoteConfigService,
  ) : super(const ConnectivityInitial()) {
    _setupEvents();
  }

  void _setupEvents() {
    on<ConnectivityCheck>(_onConnectivityCheck);
    on<_ConnectivityUpdate>(_onConnectivityUpdate);
  }

  FutureOr<void> _onConnectivityCheck(
      ConnectivityCheck event, Emitter<ConnectivityState> emit) async {
    bool isWalletExist = _hasWalletUseCase();
    emit(ConnectivityChecking(isWalletExist));
    if (event.useDelay) {
      await Future.delayed(connectivityCheckDelay);
    }
    bool connectionStatus = await _connectionStatus.checkConnection(null);
    Logger.info(
        message:
            'Internet connection: ${connectionStatus ? '' : 'dis'}connected');

    if (connectionStatus) {
      emit(ConnectivityOk(isWalletExist));
      _remoteConfigService.fetchAndActivate();
    } else {
      emit(ConnectivityLost(isWalletExist));
    }
    _subscribeOnConnectivity();
  }

  FutureOr<void> _onConnectivityUpdate(
      _ConnectivityUpdate event, Emitter<ConnectivityState> emit) {
    emit(event.state);
  }

  void _subscribeOnConnectivity() {
    _connectivitySub?.cancel();
    _connectivitySub =
        _connectionStatus.connectionChange.listen((bool hasConnection) {
      Logger.info(message: 'Connection stream: $hasConnection');
      bool isWalletExist = _hasWalletUseCase();

      if (hasConnection && _appStateService.appIsActive) {
        _remoteConfigService.fetchAndActivate();
      }

      if (hasConnection) {
        add(_ConnectivityUpdate(ConnectivityOk(isWalletExist)));
        return;
      }
      add(_ConnectivityUpdate(ConnectivityLost(isWalletExist)));
    });
  }

  @override
  Future<void> close() {
    _connectivitySub?.cancel();
    _connectionStatus.dispose();
    return super.close();
  }
}
