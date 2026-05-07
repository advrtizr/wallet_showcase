import 'package:justpay/features/transactions/domain/entities/transaction_history_snapshot.dart';

abstract class TransactionHistorySnapshotRepository {
  Future<TransactionHistorySnapshot?> get(String id);

  Future<void> save(TransactionHistorySnapshot snapshot);

  Future<void> delete(String id);

  Future<void> clear();
}
