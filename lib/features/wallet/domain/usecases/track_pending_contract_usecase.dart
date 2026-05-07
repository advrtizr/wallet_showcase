import 'dart:typed_data';

import 'package:justpay/features/wallet/data/services/pending_contracts_tracker_service.dart';

class TrackPendingContractUseCase {
  final PendingContractsTrackerService _pendingContractsTrackerService;

  const TrackPendingContractUseCase(this._pendingContractsTrackerService);

  void call(Uint8List contract) {
    _pendingContractsTrackerService.add(contract);
  }
}
