import 'package:justpay/core/utils/typedefs.dart';
import 'package:justpay/data/model/pending_contract.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/wallet_entity.dart';

class WalletModel extends WalletEntity {
  final String amountAvailable;
  final String amountLocked;
  final String amountTotal;
  final String deriversHash;
  final bool isRecovered;
  final bool nonZeroBalance;
  final List<PendingContract> pendingContracts;

  WalletModel({
    String? id,
    required this.amountAvailable,
    required this.amountLocked,
    required this.amountTotal,
    required this.deriversHash,
    required this.isRecovered,
    required this.nonZeroBalance,
    required this.pendingContracts,
  }) : super(
          id: id ?? const Uuid().v4(),
          amountAvailable: amountAvailable,
          amountLocked: amountLocked,
          amountTotal: amountTotal,
          deriversHash: deriversHash,
          isRecovered: isRecovered,
          nonZeroBalance: nonZeroBalance,
          pendingContracts: pendingContracts,
        );

  DataMap toMap() => {
        "id": this.id,
        "amountAvailable": this.amountAvailable,
        "amountLocked": this.amountLocked,
        "amountTotal": this.amountTotal,
        "deriversHash": this.deriversHash,
        "isRecovered": this.isRecovered,
        "nonZeroBalance": this.nonZeroBalance,
        "pendingContracts": this.pendingContracts.map((e) => e.toJson()).toList(),
      };

  factory WalletModel.fromMap(DataMap json) => WalletModel(
        id: json["id"],
        amountAvailable: json["amountAvailable"],
        amountLocked: json["amountLocked"],
        amountTotal: json["amountTotal"],
        deriversHash: json["deriversHash"],
        isRecovered: json["isRecovered"],
        nonZeroBalance: json["nonZeroBalance"],
        pendingContracts: (json["pendingContracts"] as List<dynamic>).map((e) => PendingContract.fromJson(e)).toList(),
      );

  factory WalletModel.fromEntity(WalletEntity entity) {
    return WalletModel(
      id: entity.id,
      amountAvailable: entity.amountAvailable,
      amountLocked: entity.amountLocked,
      amountTotal: entity.amountTotal,
      deriversHash: entity.deriversHash,
      isRecovered: entity.isRecovered,
      nonZeroBalance: entity.nonZeroBalance,
      pendingContracts: entity.pendingContracts.map((e) => e).toList(),
    );
  }

  @override
  String toString() {
    return 'WalletModel{id: $id, amountAvailable: $amountAvailable, amountLocked: $amountLocked, amountTotal: $amountTotal, deriversHash: $deriversHash, canPay: $nonZeroBalance, isRecovered: $isRecovered, pendingContracts amount: ${pendingContracts.length}}';
  }
}
