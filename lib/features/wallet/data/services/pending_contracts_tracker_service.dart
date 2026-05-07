import 'dart:typed_data';

import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/data/model/pending_contract.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/rest_requests/contract_status_check.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class PendingContractsTrackerService {
  final IWalletClient _walletApi;
  final INetworkWrapper _networkWrapper;
  final IRemoteConfigService _remoteConfigService;

  final List<PendingContract> _pendingContracts = [];

  PendingContractsTrackerService(
    this._walletApi,
    this._networkWrapper,
    this._remoteConfigService,
  );

  void restore(Iterable<PendingContract> contracts) {
    _pendingContracts
      ..clear()
      ..addAll(contracts);
  }

  void add(Uint8List contract) {
    _pendingContracts.add(
      PendingContract(
        time: DateTime.now().toUtc(),
        contract: contract,
      ),
    );
  }

  List<PendingContract> snapshot() => _pendingContracts.toList();

  Future<bool> unlockFailedContracts() async {
    if (_pendingContracts.isEmpty) {
      Logger.info(message: 'All contracts checked');
      return false;
    }

    try {
      final currentTime = DateTime.now().toUtc();
      final toRemoveFromPending = <PendingContract>[];
      final String contractExecutionTimeoutString =
          _remoteConfigService.getString(RemoteString.contractExecutionTimeout);
      final Duration contractExecutionTimeout =
          Duration(seconds: int.parse(contractExecutionTimeoutString));

      for (final pendingContract in _pendingContracts) {
        final bool checkContractStatusTimeoutElapsed =
            currentTime.difference(pendingContract.time).inSeconds >
                contractExecutionTimeout.inSeconds;
        if (!checkContractStatusTimeoutElapsed) {
          continue;
        }

        final request =
            _walletApi.createContractCheckRequest(pendingContract.contract);
        final OperationResult contractStatusCheckResult =
            await _networkWrapper.performRest(ContractStatusCheck(request));
        if (!contractStatusCheckResult.isSuccess) {
          throw Exception('${contractStatusCheckResult.debugMessage}');
        }

        _walletApi.unlockBillsByIndices(contractStatusCheckResult.data);
        toRemoveFromPending.add(pendingContract);
      }

      _pendingContracts
          .removeWhere((element) => toRemoveFromPending.contains(element));

      return true;
    } catch (e) {
      Logger.error(message: 'Check contract status FAILURE: ${e.toString()}');
      return false;
    }
  }
}
