import 'package:justpay/core/utils/typedefs.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/base_local_data_source.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/features/transactions/data/models/transaction_history_snapshot_model.dart';

class TransactionHistoryLocalDataSource
    extends BaseLocalDataSource<TransactionHistorySnapshotModel> {
  TransactionHistoryLocalDataSource(
    AppDatabase appDatabase,
    DBStoreWrapper dbStoreWrapper,
  ) : super(appDatabase, dbStoreWrapper);

  @override
  TransactionHistorySnapshotModel fromMap(DataMap map) {
    return TransactionHistorySnapshotModel.fromMap(map);
  }

  @override
  String getId(TransactionHistorySnapshotModel model) => model.id;

  @override
  DataMap toMap(TransactionHistorySnapshotModel model) => model.toMap();
}
