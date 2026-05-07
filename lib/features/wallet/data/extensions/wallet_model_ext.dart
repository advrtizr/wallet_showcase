import '../../../../data/model/pending_contract.dart';
import '../../domain/entities/wallet_entity.dart';
import '../models/wallet_model.dart';

extension WalletModelExt on WalletModel {
  static WalletModel init() {
    return WalletModel(
      id: '',
      amountAvailable: '',
      amountLocked: '',
      amountTotal: '',
      deriversHash: '',
      isRecovered: false,
      nonZeroBalance: false,
      pendingContracts: const [],
    );
  }

  bool isEmpty() {
    return this.deriversHash.isEmpty;
  }

  WalletModel copyWith({
    String? id,
    String? amountAvailable,
    String? amountLocked,
    String? amountTotal,
    String? deriversHash,
    bool? isRecovered,
    bool? nonZeroBalance,
    List<PendingContract>? pendingContracts,
  }) {
    return WalletModel(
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

  WalletEntity toEntity() {
    return WalletEntity(
      id: id,
      amountAvailable: amountAvailable,
      amountLocked: amountLocked,
      amountTotal: amountTotal,
      deriversHash: deriversHash,
      isRecovered: isRecovered,
      nonZeroBalance: nonZeroBalance,
      pendingContracts: pendingContracts,
    );
  }
}
