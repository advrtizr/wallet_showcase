import 'package:justpay/data/model/pending_contract.dart';

class WalletEntity {
  final String id;
  final String amountAvailable;
  final String amountLocked;
  final String amountTotal;
  final String deriversHash;
  final bool isRecovered;
  final bool nonZeroBalance;
  final List<PendingContract> pendingContracts;

  const WalletEntity({
    required this.id,
    required this.amountAvailable,
    required this.amountLocked,
    required this.amountTotal,
    required this.deriversHash,
    required this.isRecovered,
    required this.nonZeroBalance,
    required this.pendingContracts,
  });
}
