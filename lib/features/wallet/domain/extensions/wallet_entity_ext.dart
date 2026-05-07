import '../../../../data/model/pending_contract.dart';
import '../entities/wallet_entity.dart';

extension WalletEntityExt on WalletEntity {
  WalletEntity copyWith({
    String? id,
    String? amountAvailable,
    String? amountLocked,
    String? amountTotal,
    String? deriversHash,
    bool? isRecovered,
    bool? nonZeroBalance,
    List<PendingContract>? pendingContracts,
  }) =>
      WalletEntity(
        id: id ?? this.id,
        amountAvailable: amountAvailable ?? this.amountAvailable,
        amountLocked: amountLocked ?? this.amountLocked,
        amountTotal: amountTotal ?? this.amountTotal,
        deriversHash: deriversHash ?? this.deriversHash,
        isRecovered: isRecovered ?? this.isRecovered,
        nonZeroBalance: nonZeroBalance ?? this.nonZeroBalance,
        pendingContracts: pendingContracts ?? this.pendingContracts,
      );
}
