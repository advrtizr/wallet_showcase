import 'package:justpay/features/transactions/data/models/transaction_history_snapshot_model.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_snapshot.dart';

extension TransactionHistorySnapshotModelExt
    on TransactionHistorySnapshotModel {
  TransactionHistorySnapshot toEntity() {
    return TransactionHistorySnapshot(
      id: id,
      historyHash: historyHash,
      historyJson: historyJson,
    );
  }
}

extension TransactionHistorySnapshotEntityExt on TransactionHistorySnapshot {
  TransactionHistorySnapshotModel toModel() {
    return TransactionHistorySnapshotModel(
      id: id,
      historyHash: historyHash,
      historyJson: historyJson,
    );
  }
}
