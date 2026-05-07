import 'package:justpay/features/transactions/data/datasources/transaction_history_local_data_source.dart';
import 'package:justpay/features/transactions/data/extensions/transaction_history_snapshot_model_ext.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_snapshot.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_snapshot_repository.dart';

class TransactionHistorySnapshotRepositoryImpl
    implements TransactionHistorySnapshotRepository {
  final TransactionHistoryLocalDataSource _localDataSource;

  const TransactionHistorySnapshotRepositoryImpl(this._localDataSource);

  @override
  Future<TransactionHistorySnapshot?> get(String id) async {
    final map = await _localDataSource.get(id);
    if (map == null) {
      return null;
    }

    return _localDataSource.fromMap(map).toEntity();
  }

  @override
  Future<void> save(TransactionHistorySnapshot snapshot) {
    return _localDataSource.update(snapshot.toModel());
  }

  @override
  Future<void> delete(String id) {
    return _localDataSource.delete(id);
  }

  @override
  Future<void> clear() {
    return _localDataSource.clearAll();
  }
}
